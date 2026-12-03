/* Copyright (c) Atrenta, Inc. */

#include <stdio.h>
#include <assert.h>
#include <stdlib.h>
#include <string.h>

#include "spyglass.h" // for schematic APIs
#include "vn2PI.h"    // for vn2 APIs

static int isFlopinFanin(vn2Net net, void *sp,
        SCH_STACK_HANDLE stack)
{
    vn2Iter  fiList;
    void    *fi;
    int      status = 0;

    if (!net) return 0;

    if (vn2NetGetState1(net)) return 0; /*Return if the net is already traversed*/

    vn2NetSetState1(net, 1); /*Set Net as Traversed*/

    if (vn2NetGetFaninCount(net) == 0) {
        schStackPush(stack, sp);
        schStackPush(stack, net);
        vn2NetSetState1(net, 0);
        return 0;
    }
    fiList = vn2NetGetFaninList(net);
    while ((fi = vn2ListGetNextNode(fiList)) != 0) {
        vn2Inst   inst;
        vn2Iter   ifiList;
        vn2Term   ifi;

        if (fi == sp) continue; /*Checking for INOUT terminals & ports */

        if (vn2NodeGetObjType(fi) == VN2_PORT) { 
            // If a port is encountered during fanin traversal, then dump
            // the net-segment made by this port, net 'net' and terminal/port 'sp'.
            schStackPush(stack, sp); // |
            schStackPush(stack, net);// | -----> net-segment
            schStackPush(stack, fi); // | 
            continue;
        }

        if (vn2NodeGetObjType(fi) != VN2_TERMINAL) continue; 
        // just making sure that if the fanin node is not a port, then it is a terminal.
        // If it is not a terminal too (this should never happen, but just in case), we 
        // ignore it.

        inst = vn2TerminalGetParentInstance(fi); /*Get Terminal's Parent Instance*/
        if (vn2IsAFlop(inst)) { 
            // If the parent instance is a flop, then the original output port 
            // is 'registered'. Hence we set the status flag to 1 and break.
            status = 1;
            break;
        }
        if (!vn2IsKnown(inst)) { /*For Blackbox, add instance to Schematic Stack and return*/ 
            schStackPush(stack, sp); // |
            schStackPush(stack, net);// | -----> net-segment
            schStackPush(stack, fi);//  |
            schStackPush(stack, inst); 
            continue;
        }

        schStackPush(stack, sp); // |
        schStackPush(stack, net);// | ---> net segment
        schStackPush(stack, fi); // |
        schStackPush(stack, inst);//  the non-black-box, non-flop instance. 

        ifiList = vn2InstanceGetFaninList(inst); /*Get Instance's fanin list*/

        while ((ifi = vn2ListGetNextNode(ifiList)) != 0) {
            vn2Net inet = 0;

            if (fi == ifi) continue; /*Check for INOUT port*/
            inet = vn2TerminalGetConnectedNet(ifi); /*Get Terminal's connected net*/
            if (!inet) continue; /*If no connected net, end*/ 
            status = isFlopinFanin(inet, ifi, stack); /*Call the same function for the connect net*/
            if (status) break; /*If Flip-flop found in path, break*/
        }
        vn2FreeList(ifiList); /*Destroy instance's Fanin list*/
    }
    vn2FreeList(fiList); /*Destroy passed net's Fanin list*/

    vn2NetSetState1(net, 0);
    // Re-setting state1's of all nets touched during fanin traversal, starting 
    // from an output port, is important. This way conditions will be the same 
    // everytime we start fanin traversal from a new output port.
    return status;
}

int isInstanceAflop(vn2Root root, ruleInfo_p ruleInfo)
{
    vn2Iter instList;
    vn2Inst inst;
    SCH_ATTR_HANDLE   attrib;

    instList = vn2RootGetInstanceList(root);

    while ((inst = vn2ListGetNextNode(instList)) != 0) {
        char              *fname, *instName;
        int                line;
        SCH_HL_HANDLE      hl;    /*Declare SpyGlass Schematic Data Structure*/

        fname = brfVn2InstGetFileName(inst); /*Get Instance's File Name*/
        line = brfVn2InstGetLineNumber(inst); /*Get Instance's Line Number*/
        instName = vn2InstanceGetName(inst);
        hl = schInit((char*)"VN", 0); /*Create SpyGlass Schematic Data Structure*/
        if (vn2IsAFlop(inst)) {
            attrib = schCreateAttr("COLOR=>2;");
            schAddInstance(hl, inst, attrib); /*Instance is a Flop - VIOLATION*/
            sgHandleMessageDisplayWithFileNLine(hl, fname, line,
                    ruleInfo, instName); /*Print Violation and dump Schematic Data*/
            schDeleteAttr(attrib);
        }
        schEnd(hl); /*Close SpyGlass Schematic Data Structure*/
        sgFree(instName);
    }
    vn2FreeList(instList); /*Destroy Port List*/

    return 1;
}

int isoutPortBuffered(vn2Root root, ruleInfo_p ruleInfo)
{
    vn2Iter portList, fiList;
    vn2Port port;
    vn2Inst inst;
    SCH_ATTR_HANDLE   attrib;

    portList = vn2RootGetPortList(root);

    while ((port = vn2ListGetNextNode(portList)) != 0) {
        char              *fname, *pname,*name;
        int                line;
        SCH_HL_HANDLE      hl;    /*Declare SpyGlass Schematic Data Structure*/
        vn2Net             net;
        void    *fi;
        if (vn2PortGetDirection(port) == VN2_INPUT || 
                vn2PortGetDirection(port) == VN2_UNKNOWN) continue; 
        // Consider only OUTPUT and INOUT ports.

        fname = brfVn2PortGetFileName(port); /*Get Port's File Name*/
        line = brfVn2PortGetLineNumber(port); /*Get Port's Line Number*/
        pname = vn2PortGetBitName(port); /*For handling Vectored Port bits*/
        net = vn2PortGetConnectedNet(port); /*Get Connected Net*/
        fiList = vn2NetGetFaninList(net);
        while ((fi = vn2ListGetNextNode(fiList)) != 0) {
            if (vn2NodeGetObjType(fi) == VN2_TERMINAL) {
                inst = vn2TerminalGetParentInstance(fi); /*Get Terminal's Parent Instance*/
                name = vn2MasterGetName(vn2InstanceGetMaster(inst));
                if (strcmp(name, "RTL_BUF") == 0) {/*VIOLATION - if the port is connected to a buffer.*/
                    hl = schInit((char*)"VN", 0); /*Create SpyGlass Schematic Data Structure*/
                    attrib = schCreateAttr("TEXT=>[Buffered-Port];COLOR=>2;");
                    schAddPort(hl, port, attrib); 
                    sgHandleMessageDisplayWithFileNLine(hl, fname, line,
                            ruleInfo, pname); /*Print Violation and dump Schematic Data*/
                    schDeleteAttr(attrib);
                    schEnd(hl); /*Close SpyGlass Schematic Data Structure*/
                }
            }
        }
        vn2FreeList(fiList); /* Destroy FanIn List */
    }
    vn2FreeList(portList); /*Destroy Port List*/

    return 1;
}


int isRegisteredOutput(vn2Root root, ruleInfo_p ruleInfo)
{
    vn2Iter portList;
    vn2Port port;

    vn2RootSetState1(root, 0); /*Sets the State1 attribute for all nets*/

    portList = vn2RootGetPortList(root);

    while ((port = vn2ListGetNextNode(portList)) != 0) {
        char              *fname, *pname;
        int                line;
        vn2Net             net;
        SCH_HL_HANDLE      hl;    /*Declare SpyGlass Schematic Data Structure*/
        SCH_STACK_HANDLE   stack; /*Declare Temporary Schematic Stack*/  

        if (vn2PortGetDirection(port) == VN2_INPUT || 
                vn2PortGetDirection(port) == VN2_UNKNOWN) continue; 
        // Consider only OUTPUT and INOUT ports.

        fname = brfVn2PortGetFileName(port); /*Get Port's File Name*/
        line = brfVn2PortGetLineNumber(port); /*Get Port's Line Number*/

        pname = vn2PortGetBitName(port); /*For handling Vectored Port bits*/

        net = vn2PortGetConnectedNet(port); /*Get Connected Net*/

        hl = schInit((char*)"VN", 0); /*Create SpyGlass Schematic Data Structure*/
        stack = schCreateStack(); /*Create Temporary Schematic Stack*/

        if (!net) {
            schAddPort(hl, port, 0); /*No connected net- VIOLATION*/
            sgHandleMessageDisplayWithFileNLine(hl, fname, line,
                    ruleInfo, pname); /*Print Violation and dump Schematic Data*/
        } else {
            int status = 0;

            status = isFlopinFanin(net, port, stack); /*Get Violation Status*/

            if (!status) {/* VIOLATION - No flip-flop pin encountered in any path*/
                schAddPort(hl, port, 0); /* Add port */
                schAddStack(hl, stack, 0); 
                sgHandleMessageDisplayWithFileNLine(hl, fname,
                        line, ruleInfo, pname); /*Print Violation and dump Schematic Data*/
            }
        }
        schDeleteStack(stack); /*Destroy Temporary Schematic Stack*/
        schEnd(hl); /*Close SpyGlass Schematic Data Structure*/

    }
    vn2FreeList(portList); /*Destroy Port List*/

    return 1;
}
