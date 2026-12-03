/* Copyright (c) Atrenta, Inc. */

#include <stdio.h>
#include <string.h>
#include <stdlib.h>

#include "sglePI.h"
#include "SpyGlass_NOM_PI.h"

/*
 * Sets watch on the net connected to the given named terminal for all instances
 */
static int leSetWatchOnNamedTerminal(vn2Root root, sgLeHandleType hl, char *namedTerm)
{
    vn2Inst         inst = 0;
    vn2Net          net  = 0;
    vn2Term         term = 0;
    vn2Iter         instanceList;

    instanceList = vn2RootGetInstanceList(root);
    while (0 != (inst = (vn2Inst)vn2ListGetNextNode(instanceList))) {
        term = vn2InstanceGetNamedTerminal(inst, namedTerm);
        if (term) net = vn2TerminalGetConnectedNet(term);

        //setting watch
        if (net) sgLeNetSetWatch(hl, net);
    }
    vn2FreeList(instanceList);
    return 1;
}

/*
 * Prints the watch value for the given named terminal
 */
static int lePrintWatchforNamedTerminal (vn2Root root, sgLeHandleType hl, char *namedTerm, char *printText)
{
    vn2Inst          inst = 0;
    vn2Net           net  = 0;
    vn2Net           netq  = 0;
    vn2Term          term = 0;
    vn2Term          termq = 0;
    vn2Iter          instanceList;
    char             fullname[100];

    instanceList = vn2RootGetInstanceList(root);

    printf("\n\n-- Printing the values for %s --\n", printText);
    printf("         NETNAME (FLOP NAME)            VALUE\n");

    while (0 != (inst = (vn2Inst)vn2ListGetNextNode(instanceList))) {
        term = vn2InstanceGetNamedTerminal(inst, namedTerm);

        if (term) net = vn2TerminalGetConnectedNet(term);

        if (net) {
            char    *name;
            char    *nameq;
            char    *val;

            name = vn2NetGetPathName(net);

            //retriving value of watch
            val = sgLeNetGetWatch(hl, net);

            if (!val) val = "NULL";

            termq = vn2InstanceGetNamedTerminal(inst, "Q");

            if(termq) netq = vn2TerminalGetConnectedNet(termq);
            if(netq) nameq = vn2NetGetPathName(netq);

            fullname[0] = '\0';
            strcat(fullname, name);
            strcat(fullname, " (");
            strcat(fullname, nameq);
            strcat(fullname, ")");

            printf("        %-30s %s\n", fullname, val);
            free(name);
            free(nameq);
        }
    }

    vn2FreeList(instanceList);
    return 1;
}

static int leSetWatchOnAllNets(sgLeHandleType hl, vn2Root root)
{
    vn2Net     net  = NULL;
    vn2Iter    list = vn2RootGetNetList(root);

    while (0 != (net = vn2ListGetNextNode(list))) {
        sgLeNetSetWatch(hl, net);
    }

    vn2FreeList(list);
    return 0;
}

static int lePrintWatchValueOnAllNets(sgLeHandleType hl, vn2Root root)
{
    vn2Net     net  = NULL;
    vn2Iter    list = vn2RootGetNetList(root);

    printf("\n\n-- Printing the values for Data pins --\n");
    printf("         NETNAME (FLOP NAME)            VALUE\n");

    while (0 != (net = vn2ListGetNextNode(list))) {
        char  *netName = vn2NetGetPathName(net);
        printf("        %-30s %s\n", netName, sgLeNetGetWatch(hl, net));
        sgFree(netName);
    }

    vn2FreeList(list);
    return 0;
}

static int leReadTestModeConstraints(sgLeHandleType hl, vn2Root root)
{
    sgConstrNode        node;
    vn2Net              net      = NULL;
    sgConstrIter        iter;

    sgConstrSelectEnvironmentWithObj("current_design", SG_FLAT_OBJ, root);

    iter = sgConstrRootGetIter("test_mode") ;

    printf("\n\n-- Printing the test_mode values --\n");
    printf("         NETNAME                        VALUE\n");

    while ((node = sgConstrIterGetNextNode(iter)) != 0) {
        int            eventStringLen  = 0;
        sgIter         valueIter;
        char          *eventString     = 0;
        char          *chunk           = 0;
        vn2Iter        netList         = 0;
        char          *netName         = 0;

        if (!sgConstrIsFieldDefined(node,"-name")) continue;

        valueIter = sgConstrGetFieldAsIter(node,"-value") ;

        while ((chunk = (char*)sgIterGetNextNode(valueIter)) != 0) {
            eventStringLen += strlen(chunk);
        }

        sgIterRewind(valueIter);
        eventString = (char*)malloc(sizeof(char) * (eventStringLen + 1));
        eventString[0] = '\0';

        while (0 != (chunk = (char*)sgIterGetNextNode(valueIter))) {
            strcat(eventString, chunk);
        }
        sgIter nameIter = sgConstrGetFieldAsIter(node,"-name");
        while ((netName = (char*)sgIterGetNextNode(nameIter)) != 0) {
            netList = vn2RootGetNetIterByName(root, netName);
            while (0 != (net = (vn2Net)vn2ListGetNextNode(netList))) {
                char   *name = vn2NetGetPathName(net);

                sgLeNetSetEvent(hl, net, eventString);

                printf("        %-30s %s\n", name, eventString);
                free(name);
            }
            vn2FreeList(netList);
        }
        if (nameIter)    sgIterFree(nameIter);
        if (valueIter)   sgIterFree(valueIter);
        if (eventString) free(eventString);
    }
    if (iter) sgConstrIterFree(iter);

    return 0;
}

int leExampleRule1(vn2Root root, ruleInfo_p ruleInfo)
{
    sgLeHandleType      hl;

    /* Step 1: Initialize LE */
    sgLeInit(root, &hl);

    /* Step 2: Set watch on all Pins */
    leSetWatchOnAllNets(hl, root);

    /* Step 3: reading test_mode constraints from sgdc file*/
    leReadTestModeConstraints(hl, root);

    /* Step 4: Simulate */
    sgLeSimulate(hl);

    /* Step 5: Get and Print the value on All Pins */
    lePrintWatchValueOnAllNets(hl, root);

    /* Step 6: Exit LE */
    sgLeExit(hl);

    return 0;
}

int leExampleRule2(vn2Root root, ruleInfo_p ruleInfo)
{
    sgLeHandleType      hl;

    /* Step 1: Initialize LE */
    sgLeInit(root, &hl);

    /* Step 2: Set watch on all Data Pins */
    leSetWatchOnNamedTerminal(root, hl, "D");

    /* Step 3: reading test_mode constraints from sgdc file*/
    leReadTestModeConstraints(hl, root);

    /* Step 4: Simulate */
    sgLeSimulate(hl);

    /* Step 5: Get and Print the value on Data Pins */
    lePrintWatchforNamedTerminal(root, hl, "D", "Data pins");

    /* Step 6: Exit LE */
    sgLeExit(hl);

    return 1;
}

static int cycleNo = -1;
// C Call Back Function.
static int sensitizedClockPath(vn2Net net, int cycle, char ps, char cs)
{
    char *name = sgStrdup(vn2NetGetPathName(net));

    if (cycle != cycleNo) {
        printf("       ----------------------- Cycle %d ------------------------\n", cycle);
        printf("         NETNAME            Previous State       Current State\n");
        cycleNo = cycle;
    }
    printf("        %-25s %c \t\t      %c\n", name, ps, cs);
    free(name);
    return 0;
}

int leExampleRuleWithCCallBack(vn2Root root, ruleInfo_p ruleInfo)
{
    sgLeHandleType hl;

    /* Step 1: Initialize LE */
    sgLeInit(root, &hl);

    /* Step 2: reading test_mode constraints from sgdc file*/
    leReadTestModeConstraints(hl, root);

    /* Step 3: Simulate with C Call Back */
    sgLeSimulateWithCCallBack(hl, sensitizedClockPath);

    /* Step 4: Exit LE */
    sgLeExit(hl);

    return 0;
}

int leExampleRuleWithPerlCallBack(vn2Root root, ruleInfo_p ruleInfo)
{
    sgLeHandleType hl;

    /* Step 1: Initialize LE */
    sgLeInit(root, &hl);

    /* Step 2: reading test_mode constraints from sgdc file*/
    leReadTestModeConstraints(hl, root);

    /* Step 3: Simulate with Perl Call Back */
    sgLeSimulateWithPerlCallBack(hl, "le_perl_func");

    /* Step 4: Exit LE */
    sgLeExit(hl);

    return 0;
}

