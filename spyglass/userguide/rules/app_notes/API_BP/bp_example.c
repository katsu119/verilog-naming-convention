/* Copyright (c) Atrenta, Inc. */

#include <stdio.h>
#include <string.h>
#include <stdlib.h>

#include "sglePI.h"
#include "sgBPPI.h"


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

static char* attrVisited = "been_here_before";

static void removeAttributes(vn2Root root)
{
    vn2Iter netList = vn2RootGetNetList(root);
    vn2Net  net;

    while (0 != (net = vn2ListGetNextNode(netList))) {
        vn2NodeRemoveNamedAttribute(net, attrVisited);
    }
    vn2FreeList(netList);
    return;
}

// This function travels on fanout cone of given net and prints whether each terminal 
// is Blocked or not. If a terminal is blocked then traversal for that branch is stopped there.
static int util_TraverseFanoutOf(vn2Net net, sgLeHandleType leHandle, sgBPHandle bpHandle)
{
     vn2Iter   foList = 0 ;
     void*     node   = 0 ;

     if(vn2NodeGetNamedAttribute(net, attrVisited))
         return 1;

     vn2NodeSetNamedAttribute(net, attrVisited, (void*)1);

     foList = vn2NetGetFanoutList(net) ;
     while (( node = vn2ListGetNextNode(foList)) != 0){
         vn2Inst   pInst   = 0 ;
         vn2Iter   tfoList = 0 ;
         vn2Term   iTerm   = 0 ;
         char*     instName;
         char*     termName;

         if (vn2NodeGetObjType(node) != VN2_TERMINAL) continue ;
         pInst = vn2TerminalGetParentInstance(node) ;

         instName = vn2InstanceGetPathName(pInst);
         termName = vn2TerminalGetName(node);
         printf("Terminal - %s.%s is ", instName, termName);
         sgFree(instName);
         sgFree(termName);

         if (sgBPQueryTermIsBlocked(bpHandle,leHandle,node)) {
             printf("blocked\n");
             continue ;
         }
         printf("not blocked\n");

         tfoList = vn2TerminalGetFanoutList(node) ;
         while (( iTerm = vn2ListGetNextNode(tfoList)) != 0){
             vn2Net   iNet = vn2TerminalGetConnectedNet(iTerm);

             if (!iNet) continue ;
             util_TraverseFanoutOf(iNet,leHandle,bpHandle);
         }
         vn2FreeList(tfoList) ;
     }
     vn2FreeList(foList);
     return 0 ;
}

static void printBPInfo (vn2Root root, sgBPHandle bpHandle, sgLeHandleType leHandle)
{
    vn2Iter           portList = vn2RootGetPortList(root) ;
    vn2Port           port = 0 ;

    while ((port = vn2ListGetNextNode(portList))) {
        vn2Direction    portDir = vn2PortGetDirection(port) ;
        vn2Net          portNet = (portDir == VN2_INPUT) ? vn2PortGetConnectedNet(port) : 0;
        char*           portName;

        if (!portNet) continue ;
        portName = vn2PortGetBitName(port);
        fprintf (stderr,"\n.... Processing port '%s'\n", portName);
        sgFree(portName);
        util_TraverseFanoutOf(portNet, leHandle, bpHandle) ;
    }
    removeAttributes(root);
    vn2FreeList(portList) ;
}

int bpExampleRule(vn2Root root, ruleInfo_p ruleInfo)
{
    sgBPHandle      hl;
    sgLeHandleType  leHandle;

    /* Step 1: Initialize BP */
    sgBPInitialize(root, &hl, "bpHandle");

    /* Step 2: Initialize and set LE Handle */
    sgLeInit(root, &leHandle);
    leReadTestModeConstraints(leHandle, root);
    sgLeSimulate(leHandle);

    /* Step 3: Evaluate for Design*/
    sgBPEvaluateForDesign(hl, leHandle);

    /* Step 4: Get and Print the value on All Pins */
    printBPInfo(root, hl, leHandle);

    /* Step 5: Exit BP */
    sgLeExit(leHandle);
    sgBPExit(hl);

    return 0;
}

