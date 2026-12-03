/*
Purpose: Check combinational port has input and output delay set
 */
#include "spyglass.h"
#include "tcPIExt.h"

static short tag=0;
static void traverse_fanin(void * p, tcNode schema, ruleInfo_p ruleInfo, tcNode cmd, void * port);

extern "C" int DelayConnected_Init(ruleInfo_p ruleInfo)
{
    return 0;
}


extern "C" int DelayConnected_Exec(vn2Root root,ruleInfo_p ruleInfo){

 nomNode du=0;
 tcNode currDes=0;
 tcNode tcroot=0;
 tcIter schemalist=0;
 tcNode schema=0;
 vn2Iter portlist=0;
 void * port=0;

 du= vn2NodeGetNomNode(root);
 currDes=tcNomModuleGetCurrDesign(du);
 // if constraints is not set on design return
 if(!currDes) return 0;
 tcroot= tcGetRoot();
 // get the port list
 portlist= vn2RootGetPortList(root);
 
 vn2RootSetState1(root,0);
 // linking flat object with constraints
 
 schemalist = tcCurrDesignGetSchemaList(currDes);
 
 tcListRewind(schemalist);

 while(0!=(schema=tcListGetNextNode(schemalist))){
    while(0!=(port=vn2ListGetNextNode(portlist))){
      tcIter  cmdlist=0;
      tcNode  cmd=0;  
      nomNode nPort=0;
      vn2Net  n=0;
      int     delayset=0;
      // start from only output port  
      if(vn2PortGetDirection((vn2Port_t*)port)!= VN2_OUTPUT) continue;
      // get the nomNode associated with vn2Node
      nPort= vn2NodeGetNomNode(port);
      n=vn2PortGetConnectedNet((vn2Port_t*)port);
      if(!n) continue;

      // get all command set on port
      cmdlist=tcGetAttrFromNomCorresSchema(nPort, schema);
      tcListRewind(cmdlist);
      while(0!=(cmd=tcListGetNextNode(cmdlist))){
          // check if port has output delay set
          if(tcNodeGetObjType(cmd)!= SET_OUTPUT_DELAY) continue;
          delayset=1;
          break;
       }

     // if output delay is set on port find out if there is combinational path to inputput port
     // and check if input port has set_input_delay
     if(delayset){
         tag=(short)(tag+1);
       traverse_fanin(port,schema,ruleInfo, cmd, port);
     }

        

    }
 }
 vn2FreeList(portlist);
 return 0;
}

static void traverse_fanin(void * p , tcNode schema, ruleInfo_p ruleInfo, tcNode sod, void * output)
{
 vn2Iter fis=0;
 void * fi=0; 
 vn2Net n=0;
 int seqfound=0;
 int donttag=0;
 if(vn2NodeGetObjType(p)== VN2_PORT)
     n=vn2PortGetConnectedNet((vn2Port_t*)p);
 if(vn2NodeGetObjType(p)== VN2_TERMINAL)
     n=vn2TerminalGetConnectedNet((vn2Term_t*)p);
  if(!n) return;
  
  // loop detection
  if(vn2NetGetState1(n)== tag) return;

   
  if(vn2NodeGetObjType(p)== VN2_PORT){
          // reach input port
          if(vn2PortGetDirection((vn2Port_t*)p)== VN2_INPUT)
          {  nomNode nNode= vn2NodeGetNomNode(p);
             tcIter cmdlist=0;
             tcNode cmd=0;
             // get all constraints set on input port
             cmdlist= tcGetAttrFromNomCorresSchema(nNode, schema); 
             tcListRewind(cmdlist);
             while(0!=(cmd=tcListGetNextNode(cmdlist))){
                if(tcNodeGetObjType(cmd)== SET_INPUT_DELAY) 
                {  SG_ML_HANDLE  hl=0;
                   char * file=0;
                   char * file1=0;
                   char * file2=0;
                   int    line=0;
                   int    line1=0;
                   int    line2=0;
                   char * inpPort=0;
                   char * opPort=0;

                   file=brfVn2PortGetFileName((vn2Port_t*)p);
                   line=brfVn2PortGetLineNumber((vn2Port_t*)p);
                   file1= tcNodeGetFileName(cmd);
                   line1= tcNodeGetLineNumber(cmd);
                   file2= tcNodeGetFileName(sod);
                   line2= tcNodeGetLineNumber(sod);
                   inpPort=tcVn2NodeGetHierName(p);
                   opPort= tcVn2NodeGetHierName(output); 
                   if(!file || !file1 || !file2 || !inpPort || !opPort) continue;
                   hl = sgCreateMultiLineHandle();
                   setMsgArgFormat("ss", ruleInfo);
                   sgMultiLineAddFileNLine(hl, file, line);
                   sgMultiLineAddFileNLine(hl, file1, line1);
                   sgMultiLineAddFileNLine(hl, file2, line2);
                   sgHandleMessageWithMultiFileNLine(hl, ruleInfo,inpPort,opPort );

                   sgDestroyMultiLineHandle(hl);

                   break;
                }  
                else continue;
                  
             }
          }else if(vn2PortGetDirection((vn2Port_t*)p)== VN2_OUTPUT)
          {   donttag=1;

              fis=vn2NetGetFaninList(n);
          }
          
          
  }

     if(vn2NodeGetObjType(p)== VN2_TERMINAL){
          vn2Inst inst= vn2TerminalGetParentInstance((vn2Term_t*)p);
          // stop traversing at sequential cell
          if( tcVn2IsASeqElem(inst))
              seqfound=1;
          // stop traversing at black box
          if(! vn2InstGetArcType(inst))
              seqfound=1;

          if(vn2TerminalGetDirection((vn2Term_t*)p)== VN2_OUTPUT && seqfound==0)
	  {  
	      if(fis) 
		  vn2FreeList(fis);
	      fis=vn2TerminalGetFaninListWithInternalPins((vn2Term_t*)p);

	  }
          if(vn2TerminalGetDirection((vn2Term_t*)p)== VN2_INPUT && seqfound==0)
          { 
	      if(fis) 
		  vn2FreeList(fis);
	      fis=vn2NetGetFaninList(n);
              donttag=1;

          }

    }
  
 if(donttag==0) 
 { 
     vn2NetSetState1(n,tag);
 }

 if(fis)vn2RewindList(fis);
 while(0!=(fi=vn2ListGetNextNode(fis))){
    vn2Net nn=0; 
    if(vn2NodeGetObjType(fi)== VN2_PORT)
      nn=vn2PortGetConnectedNet((vn2Port_t*)fi);
    if(vn2NodeGetObjType(fi)== VN2_TERMINAL)
      nn=vn2TerminalGetConnectedNet((vn2Term_t*)fi);
     if(!nn) continue;

     if(fi==p) continue; // inout

     traverse_fanin(fi , schema, ruleInfo,sod,output);
     if(nn==n)
        vn2NetSetState1(nn,0); 

 }
 vn2NetSetState1(n,tag);
 if(fis) vn2FreeList(fis); 

}
