/* Copyright (c) Atrenta, Inc. */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "spyglass.h"
#include "vn2PI.h"

/*
 * C-primitive: vnInferFF
 *
 * Purpose:  For each of the flat instance in design, reports a message in vdb, along
 *           with it's output net and clock net. 
 *           Since this c-primitve does not use any of the bus merge APIs, for flops
 *           connected to bus nets, each bit of the bus would produce a violation.
 *  
 */
int vnInferFF(vn2Root root, ruleInfo_p ruleInfo)
{
    vn2Inst inst;
    vn2Iter instlist;
    int lineNum;
    char *fileName;
    vn2Term qterm, clkterm;
    vn2Net  qnet, clknet;
    char *qNetName, *clkNetName;

    /* Get an iterator for all flat instances */
    instlist = vn2RootGetInstanceList(root);

    /* iterate over all flat instances */
    while ((inst = (vn2Inst)vn2ListGetNextNode(instlist)) != 0)
    {
        /* If instance is not a flop, then skip it */
        if ( !vn2IsAFlop(inst) ) continue;

        /* Get the output "Q" terminal of instance. Skip the instance if it is null */
        qterm = vn2InstanceGetNamedTerminal(inst, "Q");
        if (!qterm) continue;

        /* Get net connected to terminal "Q". If it is null, then skip
         * the current flop instance.
         */
        qnet  = vn2TerminalGetConnectedNet(qterm);
        if (!qnet) continue;

        /* Get the clock terminal of instance. Skip the instance 
         * if it is null */
        clkterm = vn2InstanceGetNamedTerminal(inst, "-clock");
        if (!clkterm) continue;

        /* Get net connected to clock terminal. If it is null, then skip
         * the current flop instance.
         */
        clknet  = vn2TerminalGetConnectedNet(clkterm);
        if (!clknet) continue;

        /* Get name of clock and Q net */
        qNetName = vn2NetGetBitName(qnet);
        clkNetName = vn2NetGetBitName(clknet);
        
        /* Get file name and line number of RTL code, from where the flop
         * was inferred using back-referencing APIs.
         */
        fileName = brfVn2NetGetSetFileName(qnet);
        lineNum =  brfVn2NetGetSetLineNumber(qnet);

        /* Report a message in violation database (vdb). Since bus-mering PIs
         * are not being used, this would cause messages for different bits
         * of a bus to be reported individually */
        sgHandleMessageWithFileNLine(fileName, lineNum, ruleInfo, qNetName, clkNetName);

        /* Any of vn2 PI returning a name should be freed using sgFree,
         * otherwise it would result in memory leaks 
         */
        sgFree(qNetName);
        sgFree(clkNetName);
    }
    return 1;
}

/*
 * C-primitive: vnInferFFWithBusMerge
 *
 * Purpose:  For each of the flat instance in design, reports a message in vdb, along
 *           with it's output net and clock net. 
 *           
 * Note:     This c-primitve uses bus merge APIs, and hence for flops connected to 
 *           bus nets, a single violation would be reported (provided the merging 
 *           criteria as described in Bus Merge document are satisfied).
 *  
 */
int vnInferFFWithBusMerge(vn2Root root, ruleInfo_p ruleInfo)
{
    vn2Inst inst;
    vn2Iter instlist;
    int lineNum;
    char *fileName;
    vn2Term qterm, clkterm;
    vn2Net  qnet, clknet;
    char *clkNetName, *qNetName;
    SGBM_HANDLE bmHandle;
    sgBMIter bmIter;
    sgBMNode *node;

    /* Create and initialize a Bus Merge container. This is the first PI to
     * be called in order to use the Bus Merge capability of SpyGlass engine.
     * The handle returned by PI is used in subsequenct calls of other 
     * Bus Merge APIs.
     */
    bmHandle = sgBusMergeInit();
    
    /* Get an iterator for all flat instances */
    instlist = vn2RootGetInstanceList(root);

    /* iterate over all flat instances */
    while ((inst = (vn2Inst)vn2ListGetNextNode(instlist)) != 0)
    {    
        /* If instance is not a flop, then skip it */
        if ( !vn2IsAFlop(inst) ) continue;

        /* Get the output "Q" terminal of instance. Skip the instance if it is null */
        qterm = vn2InstanceGetNamedTerminal(inst,"Q");
        if (!qterm) continue;

        /* Get net connected to terminal "Q". If it is null, then skip
         * the current flop instance.
         */
        qnet  = vn2TerminalGetConnectedNet(qterm);
        if (!qnet) continue;
        
        /* Get the clock terminal of instance. Skip the instance 
         * if clock terminal is null */
        clkterm = vn2InstanceGetNamedTerminal(inst, "-clock");
        if (!clkterm) continue;

        /* Get net connected to clock terminal. If it is null, then skip
         * the current flop instance.
         */
        clknet  = vn2TerminalGetConnectedNet(clkterm);
        if (!clknet) continue;

        /* Get name of clock net */
        clkNetName = vn2NetGetBitName(clknet);
        
        /* Add Q net to the Bus Merge container using sgBusMergeAddElement API.
         * In previous c-primitive "vnInferFF", we were calling sgHandleMessage
         * over here. So, instead of reporting violation message, we add it to
         * the bus merge container, and would do the reporting at the end,
         * after applying bus-merging on all the elements of the Bus Merge container.
         *
         * sgBusMergeAddElement API accepts following 5 arguments:
         *  1) first arg:   bmHandle => it is SGBM_HANDLE created thru
         *                  call of sgBusMergeInit() API
         *  2) Second arg:  Type of element, which is passed as third argument.
         *                  Passing a value "1" indicates that the element if of
         *                  type VN2_NET (and that is the only value supported currently)
         *  3) Third arg:   Element for which bus merging is to be done
         *                  Currently, only a vn2Net type of object may be passed.
         *  4) Fourth arg:  Schematic data handle 
         *  5) Fifth arg:   Tag name: If tag names attached to the bits of a bus do not
         *                  match, then bus merging would not be done for them.
         *                  A value of 0 or empty string "" may be passed, if user 
         *                  is not interested in tag-based bus merging.
         *                  Since our c-primitive reports clock-net name in the violation
         *                  message, we can not merge those violation messages for which 
         *                  clock nets are different, and we have to specify the clock
         *                  net name as tag.
         */ 
        sgBusMergeAddElement(bmHandle, 1, qnet, 0, clkNetName);

        /* Set the clock net as named attribute on Q net, which will be used later
         * on while reporting violation on it */
        // With 3.4.1 tagName can be retrieved from bus-merged node, so vn2 attribute not required  
        // vn2NodeSetNamedAttribute(qnet, "CLK_NET_NAME", clknet);

        /* Free clock net name. Note that sgBusMergeAddElement creates an internal copy
         * of tag string, so we do not need to preserve that string.
         */
        sgFree(clkNetName);
    }

    /* Now, cprimitve has completed it's job of doing rule checking, and added all
     * violation message in the Bus Merge container. Now, we should extract all the
     * elements from Bus Merge container, and report violation on each of them
     * one by one
     */

    /* Apply bus merging on all the elements in bmHandle, and return an iterator
     */
    bmIter = sgBusMergeCloseGetIter(bmHandle);

    /* Iterator over all the nodes in bus merged container */
    while ((node = sgBusMergeIterGetNextNode(bmIter)) != 0) {

        /* node returned by sgBusMergeIterGetNextNode() contains
         */
        vn2Net net = node->elementsArray[0];
        
        /* Get file name and line number of RTL code, from where the flop
         * was inferred using back-referencing APIs.
         */
        fileName = brfVn2NetGetSetFileName(net);
        lineNum  = brfVn2NetGetSetLineNumber(net);

        /* The clock net was stored as a named attribute on the q net, so get it back */
        // With 3.4.1 tagName can be retrieved from bus-merged node, so vn2 attribute not required  
        //clknet = vn2NodeGetNamedAttribute(net, "CLK_NET_NAME");

        /* Get the name clock net */
        //clkNetName = vn2NetGetBitName(clknet);
        if (node->tagName)
            clkNetName = node->tagName;

        /* Call message handler function to report violation */
        sgHandleMessageWithFileNLine(fileName, lineNum, ruleInfo, node->fullName, clkNetName);
        
        /* Remove the named attribute from net, to free up the corresponding memory */
        //vn2NodeRemoveNamedAttribute(net, "CLK_NET_NAME");

        /* Any of vn2 PI returning a name should be freed using sgFree,
         * otherwise it would result in memory leaks 
         */
        // With 3.4.1 tagName retrieved through busMerged Node which will be freed by sgBusMergeIterFree
        //sgFree(clkNetName);
    }
    
    /* Free up the memory of bus merge iterator */
    sgBusMergeIterFree(bmIter);
    
    sgBusMergeDestroy(bmHandle);

    return 1;
}

/* vim: ts=60 sts=4 sw=4
 */
