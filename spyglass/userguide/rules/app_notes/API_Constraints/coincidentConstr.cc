
/*
 * Objective of the rule: To catch the coinsident constraints e.g. "-through {fred/in} -to {fred/regA/D} 
 * will not be accepted if the hierarchical boundary pin is the same net as the destination pin"
 */

#include "tcPIExt.h"
#include "spyglass.h"
#include "SpyGlass_NOM_PI.h"
#include "sdcNl_to_NOM_PI.h"
static tcIter getToList(tcNode);
static tcIter getThroughList(tcNode);
extern "C" int coincidentConstr_Init(ruleInfo_p ruleInfo)
{
    return 0;
}

extern "C" int coincidentConstr_Exec(nomNode du, ruleInfo_p ruleInfo)
{
    
    tcNode currDes=0;
    tcIter schemaList=0;
    tcNode schema=0;    
     currDes=tcNomModuleGetCurrDesign(du);
    //if constraints is not set on du return
    if(!currDes) return 0;

    schemaList=tcCurrDesignGetSchemaList(currDes);
    tcListRewind(schemaList);

    while(0!=(schema=tcListGetNextNode(schemaList))){
        tcNode cmd=0;
        tcIter cmdlist= tcSchemaGetCommandList(schema);
        tcListRewind(cmdlist);

        while(0!=(cmd=tcListGetNextNode(cmdlist)))
        {   tcNode node=0;
            tcObjType type=tcNodeGetObjType(cmd);
            tcIter tolist=0;
            tcIter throughs=0;
            int flag=0;
            // check only for set_false_path and set_multicycle_path
            if(type != SET_FALSE_PATH && type != SET_MULTICYCLE_PATH ) continue;
              tolist=getToList(cmd);

              throughs=getThroughList(cmd);
              // check only if -to and -through are specify
              if(!tcListGetCount(tolist) || !tcListGetCount(throughs) )    continue;

              tcListRewind(throughs);
             while (0!=(node=tcListGetNextNode(throughs)) && !flag){
                 tcNode path=0;
                 tcIter pathlist= tcPathGetObjectList(node);
                 tcListRewind(pathlist);
               while(0!=(path=tcListGetNextNode(pathlist)) && !flag)
                 {   
               tcIter thr_hierlist=0;
               tcNode thr_hier=0;
               nomNode dh=0;
               nomNode connet=0;
               nomIter fanouts=0;
               if(tcNodeGetObjType(path)!= TC_DESIGN_OBJECT) continue;
               dh= tcDesignObjectGetDesignHandle(path);

               if(!dh)continue;

               // check only for scalar terminal
               if(nomNodeGetObjType(dh) != NOM_SCALARTERMINAL) continue;
               connet= nomScalarTerminalGetConnectedNet(dh); 
               if(!connet) continue;
               fanouts=nomScalarNetGetFanoutList(connet);

               thr_hierlist= tcDesignObjectGetHierList(path);
               tcListRewind(thr_hierlist);
               while(0!=(thr_hier=tcListGetNextNode(thr_hierlist)) && !flag){
               tcNode node1=0;
               tcListRewind(tolist);

                while(0!=(node1=tcListGetNextNode(tolist)) && !flag){
                  tcIter  to_hierlist=0;
                  tcNode hier=0;

                  if(tcNodeGetObjType(node1)!= TC_DESIGN_OBJECT) continue;
                   to_hierlist = tcDesignObjectGetHierList(node1);
                   tcListRewind(to_hierlist);
                   while(0!=(hier=tcListGetNextNode(to_hierlist)) && !flag){
                       nomNode nn=0;
                     
                      if(hier!=thr_hier) break;
                       nomListSeekHead(fanouts);
                       while(0!=(nn=nomListGetNextNode(fanouts)) && !flag)
                       {  nomNode nInst=0;
                           if(nomNodeGetObjType(nn)!= NOM_SCALARTERMINAL) continue;
                           nInst=nomTerminalGetParentInstance(nn);
                           while(0!=(hier=tcListGetNextNode(to_hierlist)) && !flag){
                               char * file=0;
                               int   line=0;
                               char * pin1=0;
                               char * pin2=0; 
                               if(nInst!= hier) continue;
                               file= tcNodeGetFileName(cmd);
                               line= tcNodeGetLineNumber(cmd);
                               pin1=tcDesignObjectGetName(path);
                               pin2=tcDesignObjectGetName(node1);
                               if(!file|| !pin1||!pin2) continue;
                               if(ruleInfo)
                               {
                               setMsgArgFormat("ss", ruleInfo);
                               sdcNl_handleMessageWithFileNLine(file,line,ruleInfo,pin1,pin2);
                               flag=1; 
                               sgFree(pin1);
                               sgFree(pin2);
                               }
                           }
                       }

                       
                   }


               }
              }
	       nomListDestroy(fanouts);
             }
            }   
                    
        }
           
    }


    
       return 1;
}

static tcIter getToList(tcNode cmd)
{
    tcIter rets=0;
    if(tcNodeGetObjType(cmd)== SET_FALSE_PATH)
        rets= tcFalsePathGetToList(cmd);
    else if(tcNodeGetObjType(cmd)== SET_MULTICYCLE_PATH)
        rets= tcMulticycleGetToList(cmd);
    return rets;
}

static tcIter getThroughList(tcNode cmd)
{
    tcIter rets=0;
    if(tcNodeGetObjType(cmd)== SET_FALSE_PATH)
        rets= tcFalsePathGetPathList(cmd);
    else if(tcNodeGetObjType(cmd)== SET_MULTICYCLE_PATH)
        rets= tcMulticycleGetPathList(cmd);
    return rets;
}
