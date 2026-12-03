
/*
 * Objective: To catch constraints, defining one clock_name to multiple ports in create_clock command.   
 * create_clock -name CLKA -period 5.0 -waveform {0 2.5} [get_ports {ckpin1 ckpin2}]
 */

#include "tcPIExt.h"
#include "spyglass.h"
#include "sdcNl_to_NOM_PI.h"

// Init function
extern "C" int tcCreateClockWithMultPortInit(ruleInfo_p ruleInfo)
{
    return 0;
}

// Exac function
extern "C" int tcCreateClockWithMultPortExec(nomNode du, ruleInfo_p ruleInfo)
{
    // get current design associated with nom module du
    // currDes will be null if no constraints is set on module du using sdcachema -type in sgdc file
    tcNode currDes=tcNomModuleGetCurrDesign(du);
    tcIter schemalist=0;
    tcNode schema=0;

    if(!currDes)return 0;
    // get the schema list of current design
    schemalist=tcCurrDesignGetSchemaList(currDes);
    // always rewind list
    tcListRewind(schemalist); 
     while(0!=(schema=tcListGetNextNode(schemalist))){
         // get the create_clock list associated with schema 
         tcIter clkList=tcSchemaGetCreateClockList(schema);
         tcNode clk=0;
         tcListRewind(clkList);
         while(0!=(clk=tcListGetNextNode(clkList))){
             tcIter pplist=tcCreateClockGetPortPinList(clk);
             if(tcListGetCount(pplist)>1 )
             {    char * file=tcNodeGetFileName(clk);
                 int    line=tcNodeGetLineNumber(clk);
                 char * clock= tcCreateClockGetName(clk);
                 if(!file || !clock) continue;
                 if(ruleInfo){
                     setMsgArgFormat("s", ruleInfo);
                     sdcNl_handleMessageWithFileNLine(file,line,ruleInfo,clock);
                 }}
         }
     }

     return 1;
}

