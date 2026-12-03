/* Copyright (c) Atrenta Inc. */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "spyglass.h"
#include "SpyGlass_NOM_PI.h"

/*
 * C-primitive: vsInferFFOneWay
 *
 * Purpose:  For each of the VS instance in design, reports a message in vdb, along
 *           with it's output net and clock net. 
 *           Since this c-primitve does not use any of the bus merge APIs, for flops
 *           connected to bus nets, each bit of the bus would produce a violation.
 *  
 */
int vsInferFFOneWay(nomNode module, ruleInfo_p ruleInfo)
{
    nomNode inst, qnet, clknet, qterm, clkterm;
    nomIter instlist;
    int lineNum;
    char *fileName;
    char *qNetName, *clkNetName;

    /* Get an iterator for all the instances */
    instlist = nomModuleGetInstanceList(module);

    /* iterate over all the instances */
    while ((inst = nomListGetNextNode(instlist)) != 0)
    {
        /* Get the output "Q" terminal of instance. Skip the instance if it is null */
        qterm = nomInstanceGetNamedTerminal(inst, "Q");
        if (!qterm) continue;

        /* Get net connected to terminal "Q". If it is null, then skip
         * the current flop instance.
         */
        qnet = nomScalarTerminalGetConnectedNet(qterm);
        if (!qnet) continue;

        /* Get the clock terminal of instance. Skip the instance 
         * if it is null */
        clkterm = nomInstanceGetNamedTerminal(inst, "-clock");
        if (!clkterm) continue;

        /* Get net connected to clock terminal. If it is null, then skip
         * the current flop instance.
         */
        clknet = nomScalarTerminalGetConnectedNet(clkterm);
        if (!clknet) continue;

        /* Get name of clock and Q net */
        qNetName = nomNetGetName(qnet);
        clkNetName = nomNetGetName(clknet);
        
        /* Get file name and line number of RTL code, from where the flop
         * was inferred using back-referencing APIs.
         */
        fileName = brfVsNetGetSetFileName(qnet);
        lineNum  = brfVsNetGetSetLineNumber(qnet);

        /* Report a message in violation database (vdb). Since bus-mering PIs
         * are not being used, this would cause messages for different bits
         * of a bus to be reported individually */
        sgHandleMessageWithFileNLine(fileName, lineNum, ruleInfo, qNetName, clkNetName);
    }

    nomListDestroy(instlist);
    return 1;
}

/*
 * C-primitive: vsInferFFWithOneWayBusMerge
 *
 * Purpose:  For each of the VS instances in design, reports a message in vdb, along
 *           with it's output net and clock net. 
 *           
 * Note:     This c-primitve uses the new bus merge APIs, and hence for flops connected to 
 *           bus nets, a single violation would be reported (provided the merging 
 *           criteria as described in Bus Merge document are satisfied).
 *  
 */
int vsInferFFWithOneWayBusMerge(nomNode module, ruleInfo_p ruleInfo)
{
    nomNode inst;
    nomIter instlist;
    int lineNum;
    char *fileName;
    nomNode qterm, clkterm;
    nomNode qnet, clknet;
    char *clkNetName, *qNetName;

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
    sgRuleSetMsgArgFormat(ruleInfo, "1:s 2:s");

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
     * 3) third arg:   This argument should always be NULL (Reserved for future use).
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

    
    /* Get an iterator for all the instances */
    instlist = nomModuleGetInstanceList(module);

    /* iterate over all the instances */
    while ((inst = nomListGetNextNode(instlist)) != 0)
    {    
        /* Get the output "Q" terminal of instance. Skip the instance if it is null */
        qterm = nomInstanceGetNamedTerminal(inst, "Q");
        if (!qterm) continue;

        /* Get net connected to terminal "Q". If it is null, then skip
         * the current flop instance.
         */
        qnet = nomScalarTerminalGetConnectedNet(qterm);
        if (!qnet) continue;
        
        /* Get the clock terminal of instance. Skip the instance 
         * if clock terminal is null */
        clkterm = nomInstanceGetNamedTerminal(inst, "-clock");
        if (!clkterm) continue;

        /* Get net connected to clock terminal. If it is null, then skip
         * the current flop instance.
         */
        clknet = nomScalarTerminalGetConnectedNet(clkterm);
        if (!clknet) continue;

        /* Get name of clock net and Q net*/
        qNetName = nomNetGetName(qnet);
        clkNetName = nomNetGetName(clknet);

        fileName = brfVsNetGetSetFileName(qnet);
        lineNum  = brfVsNetGetSetLineNumber(qnet);

        /* 
         * Bus Merging will be handled automatically by sgHandleMessage* PI's.
         */
        sgHandleMessageWithFileNLine(fileName, lineNum, ruleInfo, qNetName, clkNetName);
        
    }

    nomListDestroy(instlist);
    return 1;
}

/*
 * C-primitive: vsInferFFTwoWay
 *
 * Purpose:  For each of the VS instance in design, reports a message in vdb, along
 *           with its output net, data net and clock net.
 *            
 *           Since this c-primitive does not use any of the bus merge APIs, for instances
 *           connected to bus nets, each bit of the bus would produce a violation.
 *  
 */
int vsInferFFTwoWay(nomNode module, ruleInfo_p ruleInfo)
{
    nomNode inst, qnet, clknet, qterm, clkterm, dataterm, datanet;
    nomIter instlist;
    int lineNum;
    char *fileName;
    char *qNetName, *clkNetName, *dataNetName;

    /* Get an iterator for all the instances */
    instlist = nomModuleGetInstanceList(module);

    /* iterate over all the instances */
    while ((inst = nomListGetNextNode(instlist)) != 0)
    {
        /* Get the output "Q" terminal of instance. Skip the instance if it is null */
        qterm = nomInstanceGetNamedTerminal(inst, "Q");
        if (!qterm) continue;

        /* Get net connected to terminal "Q". If it is null, then skip
         * the current instance.
         */
        qnet = nomScalarTerminalGetConnectedNet(qterm);
        if (!qnet) continue;

        /* Get the data terminal of instance. Skip the instance 
         * if it is null */
        dataterm = nomInstanceGetNamedTerminal(inst, "-data");
        if (!dataterm) continue;

        /* Get net connected to data terminal. If it is null, then skip
         * the current instance.
         */
        datanet  = nomScalarTerminalGetConnectedNet(dataterm);
        if (!datanet) continue;

        /* Get the clock terminal of instance. Skip the instance 
         * if it is null */
        clkterm = nomInstanceGetNamedTerminal(inst, "-clock");
        if (!clkterm) continue;

        /* Get net connected to clock terminal. If it is null, then skip
         * the current instance.
         */
        clknet = nomScalarTerminalGetConnectedNet(clkterm);
        if (!clknet) continue;

        /* Get name of Q net, clock net and data net */
        qNetName = nomNetGetName(qnet);
        clkNetName = nomNetGetName(clknet);
        dataNetName = nomNetGetName(datanet);

        /* Get file name and line number of RTL code, from where the
         * instance was inferred using back-referencing APIs.
         */
        fileName = brfVsNetGetSetFileName(qnet);
        lineNum  = brfVsNetGetSetLineNumber(qnet);

        /* Report a message in violation database (vdb). Since bus-mering PIs
         * are not being used, this would cause messages for different bits
         * of a bus to be reported individually */
        sgHandleMessageWithFileNLine(fileName, lineNum, ruleInfo, qNetName, dataNetName, clkNetName);

    }

    nomListDestroy(instlist);

    return 1;
}

/*
 * C-primitive: vsInferFFWithTwoWayBusMerge
 *
 * Purpose:  For each of the VS instances in design, reports a message in vdb, along
 *           with its output net, data net and clock net.
 *           
 * Note:     This c-primitive uses the new bus merge APIs, and hence for instances
 *           connected to bus nets, a single violation would be reported
 *           (provided the merging criteria as described in Bus Merge document are satisfied).
 *  
 */
int vsInferFFWithTwoWayBusMerge(nomNode module, ruleInfo_p ruleInfo)
{
    nomNode inst;
    nomIter instlist;
    int lineNum;
    char *fileName;
    nomNode qterm, clkterm, dataterm;
    nomNode qnet, clknet, datanet;
    char *clkNetName, *qNetName, *dataNetName;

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
    sgRuleSetMsgArgFormat(ruleInfo, "1:s 2:s 3:s");

    /* This API marks arguments of sgHandleMessage* call for bus merging.
     * The arguments that this API expects -
     * 1) first arg:   RuleInfo pointer
     * 2) second arg:  String containing bus merge argument name.
     * Argument name can either be ARG1/ARG2 for argument or TAG for tagname.
     */
    sgRuleSetBusMergeArgs(ruleInfo, "ARG1", 1);
    sgRuleSetBusMergeArgs(ruleInfo, "ARG2", 2);
    sgRuleSetBusMergeArgs(ruleInfo, "TAG", 3);

    /* This API can be used to describe the format of the merged elements
     * name.
     * The arguments that this API expects -
     * 1) first arg:   RuleInfo pointer.
     * 2) second arg:  Integer specifying the bus merged format type.
     * 3) third arg:   This argument should always be NULL.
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
     */
    sgRuleSetBusMergeAttribute(ruleInfo, "EnforceHierarchyMatch", "on");
    sgRuleSetBusMergeAttribute(ruleInfo, "EnforceFileNLineMatch", "on");
    sgRuleSetBusMergeAttribute(ruleInfo, "EnforceOtherArgsMatch", "on");
    sgRuleSetBusMergeAttribute(ruleInfo, "DumpLsbSchematicOnly", "off");
    sgRuleSetBusMergeAttribute(ruleInfo, "DisplayHierPathInMessage", "off");
    sgRuleSetBusMergeAttribute(ruleInfo, "EnforceAuxiViolIDMatch", "on");
    sgRuleSetBusMergeAttribute(ruleInfo, "DisplayStringForCrossMerge", "off");
    sgRuleSetBusMergeAttribute(ruleInfo, "DisplayStringForParallelMerge", "off");

    /* Get an iterator for all the instances */
    instlist = nomModuleGetInstanceList(module);

    /* iterate over all the instances */
    while ((inst = nomListGetNextNode(instlist)) != 0)
    {
        /* Get the output "Q" terminal of instance. Skip the instance if it is null */
        qterm = nomInstanceGetNamedTerminal(inst, "Q");
        if (!qterm) continue;

        /* Get net connected to terminal "Q". If it is null, then skip
         * the current instance.
         */
        qnet = nomScalarTerminalGetConnectedNet(qterm);
        if (!qnet) continue;

        /* Get the data terminal of instance. Skip the instance 
         * if it is null */
        dataterm = nomInstanceGetNamedTerminal(inst, "-data");
        if (!dataterm) continue;

        /* Get net connected to data terminal. If it is null, then skip
         * the current instance.
         */
        datanet  = nomScalarTerminalGetConnectedNet(dataterm);
        if (!datanet) continue;

        /* Get the clock terminal of instance. Skip the instance 
         * if clock terminal is null */
        clkterm = nomInstanceGetNamedTerminal(inst, "-clock");
        if (!clkterm) continue;

        /* Get net connected to clock terminal. If it is null, then skip
         * the current instance.
         */
        clknet = nomScalarTerminalGetConnectedNet(clkterm);
        if (!clknet) continue;

        /* Get name of clock net, Q net and data net*/
        qNetName = nomNetGetName(qnet);
        clkNetName = nomNetGetName(clknet);
        dataNetName = nomNetGetName(datanet);

        fileName = brfVsNetGetSetFileName(qnet);
        lineNum  = brfVsNetGetSetLineNumber(qnet);

        /* 
         * Bus Merging will be handled automatically by sgHandleMessage* PI's.
         */
        sgHandleMessageWithFileNLine(fileName, lineNum, ruleInfo, qNetName, dataNetName, clkNetName);
    }

    nomListDestroy(instlist);

    return 1;
}

/* vim: ts=60 sts=4 sw=4
 */
