#include <stdlib.h>

#include "spyglass.h"
#include "tcPIExt.h"


extern "C" sgIter sgGetCurrSdcSchemaList(ruleInfo_p ruleInfo);

typedef struct ClkContainer{
  tcNode clk;
  tcIter uncertlist;
  struct ClkContainer * next;
} ClkContainer;

typedef ClkContainer * ClkContainer_p;

ClkContainer_p makeClockContainer(tcIter creaClks, tcIter genClks )
{
  tcNode creaClk, genClk;
  ClkContainer_p current,head, last;
  head = current = (ClkContainer_p)malloc(sizeof(ClkContainer));
  last = NULL;
  tcListRewind(creaClks);
  tcListRewind(genClks);
  while( (creaClk = tcListGetNextNode(creaClks)) != 0 )
    {
      current->clk = creaClk;
      // the index of the clock node
      current->uncertlist=tcCreateList();
      current->next = (ClkContainer_p)malloc(sizeof(ClkContainer));
      last = current;
      current = current->next;
    }
  while((genClk = tcListGetNextNode(genClks)) != 0 )
    {
      current->clk = genClk;
      // the index of the clock node
      current->uncertlist=tcCreateList();
     current->next = (ClkContainer_p)malloc(sizeof(ClkContainer));
      last = current;
      current = current->next;
    }
  if( last == NULL ) 
    {
      free(head);
      head = NULL;
    }
  else
    {
      free(current);
      last->next = NULL;
    }
  return head;

}

static void deleteClkContainers(ClkContainer_p head)
{
  ClkContainer_p tmp;
  while( head != NULL )
    {
      tmp = head->next;
      tcListFree(head->uncertlist);
      free(head);
      head = tmp;
    }
  return;
}


static void insertUncerttoclocks(ClkContainer_p clkL, tcIter clks, tcNode cmd){
     tcNode clk=0;
//     ClkContainer_p currentClk = clkL;
     tcListRewind(clks);
     while(0!=(clk=tcListGetNextNode(clks))){
         ClkContainer_p currentClk = clkL;
         while(currentClk){
             if(currentClk->clk==clk){
                 tcAppendToList(cmd,currentClk->uncertlist);
             }

             currentClk=currentClk->next;
         }   
     }
}
static void insertDesignObj(ClkContainer_p clkL, tcNode obj, tcNode unc)
{
  tcIter flats=tcDesignObjectGetFlatObjectList(obj);
  void * fs=0;
  tcListRewind(flats);
  while(0!=(fs=tcListGetNextNode(flats))){
   tcIter cls=0;
   if(vn2NodeGetObjType(fs)==VN2_INSTANCE) continue;// cell not supported now
   cls=tcGetClockOnObject(fs);
   insertUncerttoclocks(clkL, cls,unc); 
   tcListFree(cls);    
 }


}
static void populateUncert(ClkContainer_p  clkL,tcNode schema){

    tcIter unserts=tcSchemaGetUncertCmdList(schema);
    tcNode unc=0;
    tcListRewind(unserts);
    while(0!=(unc=tcListGetNextNode(unserts))){

        tcIter objlist=tcClockUncertaintyGetObjectList(unc);
        tcNode obj=0;
        tcListRewind(objlist);
        while(0!=(obj=tcListGetNextNode(objlist))){
            if(tcNodeGetObjType(obj)==TC_CLOCK){
                tcIter ppl=0;
                tcNode cobj=0;
                tcNode clk =0;
                clk=tcClockGetTCNode(obj);
               
                if(tcNodeGetObjType(clk)== CREATE_CLOCK)
                { ppl=tcCreateClockGetPortPinList(clk);
                }
                else if(tcNodeGetObjType(clk)==CREATE_GENERATED_CLOCK) 
                {   ppl=tcGeneratedClockGetPortPinList(clk);
                }
                
                tcListRewind(ppl);
                while(0!=(cobj=tcListGetNextNode(ppl))){
                    if(tcNodeGetObjType(cobj)==TC_DESIGN_OBJECT)
                       insertDesignObj(clkL,cobj,unc);

                }
               
            }
            else if(tcNodeGetObjType(obj)==TC_DESIGN_OBJECT){

                         insertDesignObj(clkL,obj,unc);
                }
        }
    }
}

static void printViol(ClkContainer_p clkL, ruleInfo_p ruleInfo){
    ClkContainer_p dummy=clkL;

    while(dummy){
        if(dummy->uncertlist && tcListGetCount(dummy->uncertlist)>1){
          tcNode node=0;
          char * clkname=0;
          SG_ML_HANDLE ml=sgCreateMultiLineHandle();
          sgMultiLineAddFileNLine(ml,tcNodeGetFileName(dummy->clk), tcNodeGetLineNumber(dummy->clk));

          tcListRewind(dummy->uncertlist);
          while(0!=(node=tcListGetNextNode(dummy->uncertlist))){  
          sgMultiLineAddFileNLine(ml,tcNodeGetFileName(node), tcNodeGetLineNumber(node));
          }
          clkname=(char*)tcClockCommGetClockName(dummy->clk);
          setMsgArgFormat("s", ruleInfo);
          sgHandleMessageWithMultiFileNLine(ml,ruleInfo,clkname);
          sgDestroyMultiLineHandle(ml);

        }
        dummy=dummy->next;
    }
}
extern "C" int uncertOnSameClockLineInit(ruleInfo_p ruleInfo){
    return 0;
}

extern "C" int uncertOnSameClockLineExec(vn2Root root, ruleInfo_p ruleInfo){

  nomNode du=0;
 tcNode currDes=0;
 tcNode tcroot=0;
 sgIter sgSchL=0;
sgConstrNode sgSch;

 du= vn2NodeGetNomNode(root);
 currDes=tcNomModuleGetCurrDesign(du);
 // if constraints is not set on design return
 if(!currDes) return 0;
 tcroot= tcGetRoot();
 sgSchL= sgGetCurrSdcSchemaList(ruleInfo);
  sgIterRewind(sgSchL);


  if(0!=(sgSch=(sgConstrNode)sgIterGetNextNode(sgSchL)))
    {
        tcNode schema= tcGetSchemaForSgconstrNode(sgSch);
        ClkContainer_p clkL;
        tcIter ccs=tcSchemaGetCreateClockList(schema);
        tcIter gcs=tcSchemaGetGeneratedClockList(schema);
        clkL=makeClockContainer(ccs,gcs);
        tcLinkSchemaClockObjectWithDesign(schema);
        populateUncert(clkL,schema);
        printViol(clkL, ruleInfo);
        deleteClkContainers(clkL);
    }
  //sgIterFree(sgSchL);
 return 0;   
}






