/* Copyright (c) Atrenta Inc. */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "spyglass.h"
#include "vn2PI.h"

/*
 * C-primitive: vnInferFFOneWay
 *
 * Purpose:  For each of the flat instance in design, reports a message in vdb, along
 *           with it's output net and clock net. 
 *           Since this c-primitve does not use any of the new or old bus merge APIs, for flops
 *           connected to bus nets, each bit of the bus would produce a violation.
 *  
 */
int vnInferFFOneWay(vn2Root root, ruleInfo_p ruleInfo)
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
    vn2FreeList(instlist);
    return 1;
}

/*
 * C-primitive: vnInferFFWithBusMerge
 *
 * Purpose:  For each of the flat instance in design, reports a message in vdb, along
 *           with it's output net and clock net. 
 *           
 * Note:     This c-primitve uses the new bus merge APIs, and hence for flops connected to 
 *           bus nets, a single violation would be reported (provided the merging 
 *           criteria as described in Bus Merge document are satisfied).
 *  
 */
int vnInferFFWithOneWayBusMerge(vn2Root root, ruleInfo_p ruleInfo)
{
    vn2Inst inst;
    vn2Iter instlist;
    int lineNum;
    char *fileName;
    vn2Term qterm, clkterm;
    vn2Net  qnet, clknet;
    char *clkNetName;

    /* This API selects appropriate Bus-Merging algorithim 
     * for the exec function.
     * The arguments that this API expects -
     * 1) first arg:    RuleInfo pointer
     * 2) second arg:   SGBM_ONEWAY
     */
    sgRuleSetBusMergeMethod(ruleInfo, SGBM_ONEWAY);

    /* This API sets argument format for variable argument passed to
     * sgHandleMessage* API call
     * The arguments that this API expects -
     * 1) first arg:    RuleInfo pointer
     * 2) second arg:   String containing position and type of all variable 
     *                  arguments passed to sgHandleMessage* PI's
     * Valid variable types and their notation -
     * TYPE             NOTATION
     * VN2_NODE         VN
     * VS_NODE          VS
     * VE_NODE          VE
     * VH_NODE          VH
     * INTEGER          D
     * STRING           S
     * FLOAT            F
     * CHARACTER        C
     * LONG             L
     */
    sgRuleSetMsgArgFormat(ruleInfo, "1:vn 2:s");

    /* This API marks arguments of sgHandleMessage* call for bus merging.
     * The arguments that this API expects -
     * 1) first arg:   RuleInfo pointer
     * 2) second arg:  String containing bus merge argument name.
     * Argument name can be either ARG for argument or TAG tagname.
     */
    sgRuleSetBusMergeArgs(ruleInfo, "ARG", 1);
    sgRuleSetBusMergeArgs(ruleInfo, "TAG", 2);

    /* This API can be used to describe the format of the merged elements
     * name.
     * The arguments that this API expects -
     * 1) first arg:   RuleInfo pointer.
     * 2) second arg:  Integer specifying the bus merged format type.
     * 3) third arg:   This argument should always be NULL.
     * Valid format types can be -
     * Format Type     Format String                         Example
     * 11              It will use ',' as separator          a[1:3,5,7:9,11]
     *                 for non-adjacent bits and ':' for
     *                 bits range
     * 12              It is similar to the format above,    a[1:3,5,7:9,...]
     *                 except that it will display only 10
     *                 bits for non-adjacent bits string 
     *                 and append '...' in string
     * 13              This format also displays the actual  a[1:3,5,7:9,11]
     *                 range of the bus                      of a[1:20]
     * 14              It is similar to the above format     a[1:3,5,7:9,...]
     *                 except that it will display only 10   of a[1:20]
     *                 bits for non-adjacent bits string 
     *                 and append '...' in string
     */
    sgRuleSetDisplayMessageFormat(ruleInfo, 11, NULL);
    
    /* This API associates an attribute with Bus-Merging that customizes the
     * behavior of this as determined by the attribute being set.
     *
     * The arguments that this API expects -
     * 1) first arg:   RuleInfo pointer.
     * 2) second arg:  String containing attribute name.
     * 3) third arg:   String containing the value of the attribute.
     *
     * Valid Attributes -
     *
     * Attribute Name             Attribute Values   Default Value
     * -----------------------------------------------------------
     * EnforceHierarchyMatch      off/on             on
     * EnforceFileNLineMatch      off/on             on
     * EnforceOtherArgsMatch      off/on             on
     * DumpLsbSchematicOnly       off/on             off
     * DisplayHierPathInMessage   off/on             off
     * DisplayNonAdjacentBits     off/on             on
     *
     * Note=>The attributes have been set to their default values (it's redundant
     * as it is the default setting). However, the attributes can be set to any
     * of the possible values depending on the custom rule requirement.
     */
    sgRuleSetBusMergeAttribute(ruleInfo, "EnforceHierarchyMatch", "on");
    sgRuleSetBusMergeAttribute(ruleInfo, "EnforceFileNLineMatch", "on");
    sgRuleSetBusMergeAttribute(ruleInfo, "EnforceOtherArgsMatch", "on");
    sgRuleSetBusMergeAttribute(ruleInfo, "DumpLsbSchematicOnly", "off");
    sgRuleSetBusMergeAttribute(ruleInfo, "DisplayHierPathInMessage", "off");
    sgRuleSetBusMergeAttribute(ruleInfo, "DisplayNonAdjacentBits", "on");

    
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

        /* Get name of clock*/
        clkNetName = vn2NetGetBitName(clknet);
        
        /* Get file name and line number of RTL code, from where the flop
         * was inferred using back-referencing APIs.
         */
        fileName = brfVn2NetGetSetFileName(qnet);
        lineNum =  brfVn2NetGetSetLineNumber(qnet);

        /* 
         * Bus Merging will be handled automatically by sgHandleMessage* PI's.
         */
        sgHandleMessageWithFileNLine(fileName, lineNum, ruleInfo, qnet, clkNetName);

        /* Any of vn2 PI returning a name should be freed using sgFree,
         * otherwise it would result in memory leaks 
         */
        sgFree(clkNetName);
    }
    vn2FreeList(instlist);
    return 1;
}

/*
 * C-primitive: vnInferFFTwoWay
 *
 * Purpose:  For each of the flat instance in design, reports a message in vdb, along
 *           with its output net, data net and clock/control net depending on the type of instance
 *           (flop/mux). 
 *           Since this c-primitve does not use any of the new or old bus merge APIs, for flops 
 *           or multiplexers connected to bus nets, each bit of the bus would produce a violation.
 *  
 */

int vnInferFFTwoWay(vn2Root root, ruleInfo_p ruleInfo)
{
    vn2Inst inst;
    vn2Iter instlist, datatermlist, controltermlist;
    int lineNum;
    char *fileName;
    vn2Term qterm, clkterm, dataterm, outputterm, controlterm;
    vn2Net  qnet, clknet, datanet, outputnet, controlnet;
    char *qNetName, *clkNetName, *dataNetName, *outputNetName, *ctrlNetName;

    /* Get an iterator for all flat instances */
    instlist = vn2RootGetInstanceList(root);

    /* iterate over all flat instances */
    while ((inst = (vn2Inst)vn2ListGetNextNode(instlist)) != 0)
    {
        if (vn2IsAFlop(inst)) {
            /* Get the output "Q" terminal of instance. Skip the instance if it is null */
            qterm = vn2InstanceGetNamedTerminal(inst, "Q");
            if (!qterm) continue;

            /* Get net connected to terminal "Q". If it is null, then skip
             * the current flop instance.
             */
            qnet  = vn2TerminalGetConnectedNet(qterm);
            if (!qnet) continue;

            /* Get the data terminal of instance. Skip the instance 
             * if it is null */
            dataterm = vn2InstanceGetNamedTerminal(inst, "-data");
            if (!dataterm) continue;

            /* Get net connected to data terminal. If it is null, then skip
             * the current flop instance.
             */
            datanet  = vn2TerminalGetConnectedNet(dataterm);
            if (!datanet) continue;

            /* Get the clock terminal of instance. Skip the instance 
             * if it is null */
            clkterm = vn2InstanceGetNamedTerminal(inst, "-clock");
            if (!clkterm) continue;

            /* Get net connected to clock terminal. If it is null, then skip
             * the current flop instance.
             */
            clknet  = vn2TerminalGetConnectedNet(clkterm);
            if (!clknet) continue;

            /* Get name of clock,Q and data net */
            qNetName = vn2NetGetBitName(qnet);
            clkNetName = vn2NetGetBitName(clknet);
            dataNetName = vn2NetGetBitName(datanet);

            /* Get file name and line number of RTL code, from where the flop
             * was inferred using back-referencing APIs.
             */
            fileName = brfVn2NetGetSetFileName(qnet);
            lineNum =  brfVn2NetGetSetLineNumber(qnet);

            /* Report a message in violation database (vdb). Since bus-mering PIs
             * are not being used, this would cause messages for different bits
             * of a bus to be reported individually */
            sgHandleMessageWithFileNLine(fileName, lineNum, ruleInfo, "flop", "output", qNetName, "data", dataNetName, "clock", clkNetName);

            /* Any of vn2 PI returning a name should be freed using sgFree,
             * otherwise it would result in memory leaks 
             */
            sgFree(qNetName);
            sgFree(clkNetName);
            sgFree(dataNetName);
        }
        else if (vn2IsAMux(inst)) {
            /* Get the output terminal of instance. Skip the instance if it is null */
            outputterm = vn2InstanceGetNamedTerminal(inst, "-output");
            if (!(outputterm)) continue; 

            /* Get net connected to output terminal. If it is null, then skip
             * the current mux instance.
             */
            outputnet = vn2TerminalGetConnectedNet(outputterm);
            if(!outputnet) continue;

            /*Get name of the output net*/
            outputNetName = vn2NetGetBitName(outputnet);

            /* Get the control terminal list of the mux instance. Skip the instance if the list is null */
            controltermlist = vn2InstanceGetNamedTerminalList(inst, "-control");
            if (!controltermlist) continue;

            /* Get the data terminal of mux instance. Skip the instance 
             * if it is null */
            datatermlist = vn2InstanceGetNamedTerminalList(inst, "-data");
            if (!datatermlist) continue;

            /* Get file name and line number of RTL code, from where the multiplexer
             * was inferred using back-referencing APIs.
             */
            fileName = brfVn2NetGetSetFileName(outputnet);
            lineNum =  brfVn2NetGetSetLineNumber(outputnet);
           
            while(0 != (controlterm = vn2ListGetNextNode(controltermlist))) {
                /* Get the net connected to the control terminal. If the net is NULL, skip the terminal */
                controlnet  = vn2TerminalGetConnectedNet(controlterm);
                if (!controlnet) continue;
                /* Get the name of the control net*/
                ctrlNetName = vn2NetGetBitName(controlnet);
                while(0 != (dataterm = vn2ListGetNextNode(datatermlist))) {
                    /*Get the net connected to the data terminal. If the net is NULL, skip the terminal */
                    datanet  = vn2TerminalGetConnectedNet(dataterm);
                    if (!datanet) continue;
                    /*Get the name of the data net*/
                    dataNetName = vn2NetGetBitName(datanet);
                    /* Report a message in violation database (vdb). Since bus-mering PIs
                     * are not being used, this would cause messages for different bits
                     * of a bus to be reported individually */
                    sgHandleMessageWithFileNLine(fileName, lineNum, ruleInfo, "mux", "control", ctrlNetName,"data", dataNetName, "output", outputNetName);
                    sgFree(dataNetName);
                }
                vn2RewindList(datatermlist);
                sgFree(ctrlNetName);
            }
            /* Any of vn2 PI returning a name should be freed using sgFree and the lists should 
             * be freed too, otherwise it would result in memory leaks 
             */
            sgFree(outputNetName);
            vn2FreeList(datatermlist);
            vn2FreeList(controltermlist);
        }
        else {
            /* If instance is not a flop or mux, then skip it */
            continue;
        }
    }
    vn2FreeList(instlist);
    return 1;
}

/*
 * C-primitive: vnInferFFWithTwoWayBusMerge
 *
 * Purpose:  For each of the flat instance in design, reports a message in vdb, along
 *           with its output net, data net and clock/control net depending on the type of instance
 *           (flop/mux). 
 *           
 * Note:     This c-primitve uses the new bus merge APIs, and hence for flops/multiplexers connected to 
 *           bus nets, a single violation would be reported (provided the merging 
 *           criteria as described in Bus Merge document are satisfied).
 *  
 */
int vnInferFFWithTwoWayBusMerge(vn2Root root, ruleInfo_p ruleInfo)
{
    vn2Inst inst;
    vn2Iter instlist;
    int lineNum;
    char *fileName;
    vn2Term qterm, clkterm, dataterm, outputterm, controlterm;
    vn2Net  qnet, clknet, datanet, outputnet, controlnet;
    char *clkNetName, *outputNetName;
    vn2Iter datatermlist, controltermlist;

    /* This API selects appropriate Bus-Merging algorithim 
     * for the exec function.
     * The arguments that this API expects -
     * 1) first arg:    RuleInfo pointer
     * 2) second arg:   SGBM_TWOWAY
     */
    sgRuleSetBusMergeMethod(ruleInfo, SGBM_TWOWAY);

    /* This API sets argument format for variable argument passed to
     * sgHandleMessage* API call
     * The arguments that this API expects -
     * 1) first arg:    RuleInfo pointer
     * 2) second arg:   String containing position and type of all variable 
     *                  arguments passed to sgHandleMessage* PI's
     * Valid variable types and their notation -
     * TYPE             NOTATION
     * VN2_NODE         VN
     * VS_NODE          VS
     * VE_NODE          VE
     * VH_NODE          VH
     * INTEGER          D
     * STRING           S
     * FLOAT            F
     * CHARACTER        C
     * LONG             L
     */
    sgRuleSetMsgArgFormat(ruleInfo, "1:s 2:s 3:vn 4:s 5:vn 6:s 7:s");

    /* This API marks arguments of sgHandleMessage* call for bus merging.
     * The arguments that this API expects -
     * 1) first arg:   RuleInfo pointer
     * 2) second arg:  String containing bus merge argument name.
     * Argument name can be either ARG1 or ARG2 for argument or TAG for tagname.
     */
    sgRuleSetBusMergeArgs(ruleInfo, "ARG1", 3);
    sgRuleSetBusMergeArgs(ruleInfo, "ARG2", 5);
    sgRuleSetBusMergeArgs(ruleInfo, "TAG", 7);

    /* This API can be used to describe the format of the merged elements
     * name.
     * The arguments that this API expects -
     * 1) first arg:   RuleInfo pointer.
     * 2) second arg:  Integer specifying the bus merged format type.
     * 3) third arg:   This argument should always be NULL (Reserved for future use).
     * Valid format types can be -
     * Format Type     Format String                         Example
     * 21              It will use ',' as separator          a[1:3,5,7:9,11]
     *                 for non-adjacent bits and ':' for
     *                 bits range
     * 22              This format also displays the actual  a[1:3,5,7:9,11]
     *                 range of the bus                      of a[1:20]
     */
    sgRuleSetDisplayMessageFormat(ruleInfo, 21, NULL);
    
    /* This API associates an attribute with Bus-Merging that customizes the
     * behavior of this as determined by the attribute being set.
     *
     * The arguments that this API expects -
     * 1) first arg:   RuleInfo pointer.
     * 2) second arg:  String containing attribute name.
     * 3) third arg:   String containing the value of the attribute.
     *
     * Valid Attributes -
     *
     * Attribute Name             Attribute Values   Default Value
     * -----------------------------------------------------------
     * EnforceHierarchyMatch          off/on             on
     * EnforceFileNLineMatch          off/on             on
     * EnforceOtherArgsMatch          off/on             on
     * DumpLsbSchematicOnly           off/on             off
     * DisplayHierPathInMessage       off/on             off
     * EnforceAuxiViolIDMatch         off/on             on
     * DisplayStringForCrossMerge     off/on             off
     * DisplayStringForParallelMerge  off/on             off
     *
     * Note=>The attributes have been set to their default values (it's redundant
     * as it is the default setting). However, the attributes can be set to any
     * of the possible values depending on the custom rule requirement.
     *
     */
    sgRuleSetBusMergeAttribute(ruleInfo, "EnforceHierarchyMatch", "on");
    sgRuleSetBusMergeAttribute(ruleInfo, "EnforceFileNLineMatch", "on");
    sgRuleSetBusMergeAttribute(ruleInfo, "EnforceOtherArgsMatch", "on");
    sgRuleSetBusMergeAttribute(ruleInfo, "DumpLsbSchematicOnly", "off");
    sgRuleSetBusMergeAttribute(ruleInfo, "DisplayHierPathInMessage", "off");
    sgRuleSetBusMergeAttribute(ruleInfo, "EnforceAuxiViolIDMatch", "on");
    sgRuleSetBusMergeAttribute(ruleInfo, "DisplayStringForCrossMerge", "off");
    sgRuleSetBusMergeAttribute(ruleInfo, "DisplayStringForParallelMerge", "off");

    /* Get an iterator for all flat instances */
    instlist = vn2RootGetInstanceList(root);

    /* iterate over all flat instances */
    while ((inst = (vn2Inst)vn2ListGetNextNode(instlist)) != 0)
    {
        if (vn2IsAFlop(inst)) {
            /* Get the output "Q" terminal of instance. Skip the instance if it is null */
            qterm = vn2InstanceGetNamedTerminal(inst, "Q");
            if (!qterm) continue;

            /* Get net connected to terminal "Q". If it is null, then skip
             * the current flop instance.
             */
            qnet  = vn2TerminalGetConnectedNet(qterm);
            if (!qnet) continue;

            /* Get the data terminal of instance. Skip the instance 
             * if it is null */
            dataterm = vn2InstanceGetNamedTerminal(inst, "-data");
            if (!dataterm) continue;

            /* Get net connected to data terminal. If it is null, then skip
             * the current flop instance.
             */
            datanet  = vn2TerminalGetConnectedNet(dataterm);
            if (!datanet) continue;

            /* Get the clock terminal of instance. Skip the instance 
             * if it is null */
            clkterm = vn2InstanceGetNamedTerminal(inst, "-clock");
            if (!clkterm) continue;

            /* Get net connected to clock terminal. If it is null, then skip
             * the current flop instance.
             */
            clknet  = vn2TerminalGetConnectedNet(clkterm);
            if (!clknet) continue;

            /* Get name of clock*/
            clkNetName = vn2NetGetBitName(clknet);

            /* Get file name and line number of RTL code, from where the flop
             * was inferred using back-referencing APIs.
             */
            fileName = brfVn2NetGetSetFileName(qnet);
            lineNum =  brfVn2NetGetSetLineNumber(qnet);

            /* 
             * Bus Merging will be handled automatically by sgHandleMessage* PI's.
             */
            sgHandleMessageWithFileNLine(fileName, lineNum, ruleInfo, "flop", "output", qnet, "data", datanet, "clock", clkNetName);

            /* Any of vn2 PI returning a name should be freed using sgFree,
             * otherwise it would result in memory leaks 
             */
            sgFree(clkNetName);
        }
        else if (vn2IsAMux(inst)) {
            /* Get the output terminal of instance. Skip the instance if it is null */
            outputterm = vn2InstanceGetNamedTerminal(inst, "-output");
            if (!(outputterm)) continue; 

            /* Get net connected to output terminal. If it is null, then skip
             * the current mux instance.
             */
            outputnet = vn2TerminalGetConnectedNet(outputterm);
            if(!outputnet) continue;

            /*Get name of the output net*/
            outputNetName = vn2NetGetBitName(outputnet);

            /* Get the control terminal of the mux instance. Skip the instance if it is null */
            controltermlist = vn2InstanceGetNamedTerminalList(inst, "-control");
            if (!controltermlist) continue;

            /* Get the data terminal of mux instance. Skip the instance 
             * if it is null */
            datatermlist = vn2InstanceGetNamedTerminalList(inst, "-data");
            if (!datatermlist) continue;
           
            /* Get file name and line number of RTL code, from where the multiplexer
             * was inferred using back-referencing APIs.
             */
            fileName = brfVn2NetGetSetFileName(outputnet);
            lineNum =  brfVn2NetGetSetLineNumber(outputnet);

            while(0 != (controlterm = vn2ListGetNextNode(controltermlist))) {
                /* Get the net connected to the control terminal. If it is NULL, skip the terminal */
                controlnet  = vn2TerminalGetConnectedNet(controlterm);
                if (!controlnet) continue;
                while(0 != (dataterm = vn2ListGetNextNode(datatermlist))) {
                    /* Get the net connected to the control terminal. If it is NULL, skip the terminal */
                    datanet  = vn2TerminalGetConnectedNet(dataterm);
                    if (!datanet) continue;
                    /* 
                     * Bus Merging will be handled automatically by sgHandleMessage* PI's.
                     */
                    sgHandleMessageWithFileNLine(fileName, lineNum, ruleInfo, "mux", "control", controlnet, "data", datanet, "output", outputNetName);
                }
                vn2RewindList(datatermlist);
            }
            /* Any of vn2 PI returning a name should be freed using sgFree and the lists should
             * be freed too, otherwise it would result in memory leaks 
             */
            sgFree(outputNetName);
            vn2FreeList(controltermlist);
            vn2FreeList(datatermlist);
        }
        else {
            /* If instance is not a flop or mux, then skip it */
            continue;
        }
    }
    vn2FreeList(instlist);
    return 1;
}

/* vim: ts=60 sts=4 sw=4
 */
