/* Copyright (c) Atrenta, Inc. */

#include "vn2PI.h"
#include "sglePI.h"

/* test_case specific values for testing purpose only */
# define net_1_event "1010"
# define net_2_event "0011"
# define net_1_name  "test.a"
# define net_2_name  "test.b"

/* 
 * Following are the equivalent C-API functions for Objects 
 * methods using LE
*/
static int watch(vn2Root ,sgLeHandleType );
static int getwatch(vn2Root ,sgLeHandleType );
static int event(vn2Root ,sgLeHandleType );

int leFlowInObjects(vn2Root root,ruleInfo_p ruleInfo) {
    sgLeHandleType   hl = 0;
    vn2Iter          netList;
    vn2Net           net;
    
    if( !root ) return 1;
    printf("\n=======================================================\n");
    printf("   SpyGlass C Rule-Primitive Based Rules Report\n");
    printf("=======================================================\n");    
    sgLeInit(root, &hl);         // enables LE and initializes with 'U' state
    if(!hl) return 1;            // sanity check to ensure hl is initialised by sgLeInit
    printf("    Logic Evaluator Initialized Successfully.\n");
    event(root,hl);              // sets event on flat nets
    watch(root,hl);              // sets watch on flat nets
    sgLeResetCircuit(hl,SGLE_X); // initializes design with 'X' for simulation
    sgLeSimulate(hl);            // simulates design
    getwatch(root,hl);           // prints simulation value for 'watched' nets
    sgLeExit(hl);                // exit from LE
    printf("    Logic Evaluator Exited.\n");
    
}

/* C-API Equivalent function for $obj->watch  */
static int watch(vn2Root root,sgLeHandleType hl) {
    vn2Iter netList;
    vn2Net  net;
    
    if( !root ) return 1; 
    netList = vn2RootGetNetList(root);
    vn2RewindList(netList);
    if(!netList) 
        return 1;
    while ((net = (vn2Net)vn2ListGetNextNode(netList)) != 0){
        char*   netName = (char*)vn2NetGetPathName(net);
        if(!netName) continue;
        printf("    Setting Watch on: %s\n",netName);
        sgLeNetSetWatch(hl,net);
        sgFree(netName);
    }
    vn2FreeList(netList);
    return 0;
}

/* C-API Equivalent function for $obj->getwatch */
static int getwatch(vn2Root root,sgLeHandleType hl) {
    vn2Iter netList;
    vn2Net  net;
    
    if( !root ) return 1;
    netList = vn2RootGetNetList(root);
    vn2RewindList(netList);
    if(!netList) 
        return 1;
    printf("    Printing Watch Values of all Nets ...\n");
    while ((net = vn2ListGetNextNode(netList)) != 0){
        char *netName = vn2NetGetPathName(net);
        char *watchVal = (char*)sgLeNetGetWatch(hl,net);
        if( !netName ) continue;
        if( watchVal ) 
            printf("      %s : %s\n",netName,watchVal);
        sgFree(netName);
    }
    vn2FreeList(netList);
    return 0;
}

/* C-API Equivalent function for $obj->event */
static int event(vn2Root root,sgLeHandleType hl) {
    vn2Iter netList;
    vn2Net  net;
    
    netList = vn2RootGetNetList(root);
    vn2RewindList(netList);
    if(!netList) 
        return 1;
    while ((net = vn2ListGetNextNode(netList)) != 0){
        char     *netName = vn2NetGetPathName(net);
        if( (!netName) || (vn2NodeGetObjType(net) != VN2_NET) ) continue;
        if( (strcmp(netName, net_1_name)==0) ) {
            printf("    Setting Event %s on: %s\n", net_1_event, net_1_name);
            sgLeNetSetEvent(hl,net,net_1_event);
        }
        if( (strcmp(netName, net_2_name)==0) ) {
            printf("    Setting Event %s on: %s\n", net_2_event, net_2_name);
            sgLeNetSetEvent(hl,net,net_2_event);
        }
        sgFree(netName);
    }
    vn2FreeList(netList);
    return 0;
}
