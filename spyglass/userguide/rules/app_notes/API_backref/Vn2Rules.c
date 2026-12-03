/* Copyright (c) Atrenta, Inc. */

#include <stdio.h>
#include <assert.h>
#include <stdlib.h>
#include <string.h>

#include "vn2PI.h"

/* function to handle cases where fileName returned by an API is NULL */
static char * printFileName(char *str)
{
    if(str == NULL)
	return " ";
    else
	return str;
}

static int printTopLevelPortInfo(vn2Root root)
{
    vn2Iter       portList = 0;
    vn2Port       port;
    int           i = -1;
    char          portName[256];
    
    printf("\n");
    printf(" TOP_MODULE: \"%s\" , FileName: \"%s\" , LineNo: \"%d\"\n",
	    brfVn2RootGetRtlName(root),
	    printFileName(brfVn2RootGetFileName(root)),
	    brfVn2RootGetStartLineNumber(root));
    
    printf(" PortList: (");
    portList = vn2RootGetPortList(root); 
    portName[0] = '\0';
    while((port=vn2ListGetNextNode(portList)) != 0)
    {
	i++;
	/* first time */
	if( i == 0 )
	{
	    /* if vector port, print it only once */
	    if(vn2PortIsVector(port))
	    {
		if( strcmp(portName,vn2PortGetName(port)) != 0 )
		{
		    printf(" %s",vn2PortGetName(port));
		    strcpy(portName,vn2PortGetName(port));
		}
	    }
	    else
		printf(" %s",vn2PortGetName(port));
	}
	else
	{
	    /* if vector port, print it only once */
	    if(vn2PortIsVector(port))
	    {
		if( strcmp(portName,vn2PortGetName(port)) != 0 )
		{
		    printf(",%s",vn2PortGetName(port));
		    strcpy(portName,vn2PortGetName(port));
		}
	    }
	    else
		printf(",%s",vn2PortGetName(port));
	}
    }
    printf(" )\n");
    return 0;
}

static void printFlatInstanceInfo(vn2Root root) 
{
   vn2Iter      instList ; 
   vn2Inst      inst ; 
   int          instCount = 0;
   
   instList = vn2RootGetInstanceList(root) ; 
   
   while (( inst = vn2ListGetNextNode(instList)) != 0)
   { 
       char        *temp2 = 0 ; 
       void        *attr = 0 ;
       vn2Iter      termList ; 
       vn2Term      terminal ; 
       vn2Net       connNet;
       
       /* printing info for only  flop and tristate type instances */
       if(!vn2IsAFlop(inst) && !vn2IsATristate(inst))
	   continue;
       
       instCount++;
       printf("-------------------------------------------------------------------\n");
       
       printf("\n%d. INSTANCE: \"%s\" (Master: \"%s\" )\n",
	       instCount,
	       vn2InstanceGetName(inst),
	       vn2MasterGetName((vn2Master)vn2InstanceGetMaster(inst)));
       
       printf("   FileName: \"%s\" , LineNo: \"%d\"\n\n",
	       printFileName(brfVn2InstGetFileName(inst)),
	       brfVn2InstGetLineNumber(inst));
       
       /* if flop */
       if(vn2IsAFlop(inst))
       {
	    printf("      Additional data for FLOP:\n");
	    if((char*)brfVn2InstGetFileNameByTermFunc(inst,BRF_TERM_D) != NULL )
	    {
		printf("          DATA Terminal Info\n");
		printf("              FileName: \"%s\" , LineNo: \"%d\"\n",
			brfVn2InstGetFileNameByTermFunc (inst,BRF_TERM_D),
			brfVn2InstGetLineNumberByTermFunc(inst,BRF_TERM_D));
	    }
			
	    if((char*)brfVn2InstGetFileNameByTermFunc(inst,BRF_TERM_CP) != NULL )
	    {
		printf("          CLOCK Terminal Info\n");
		printf("              FileName: \"%s\" , LineNo: \"%d\"\n",
			brfVn2InstGetFileNameByTermFunc (inst,BRF_TERM_CP),
			brfVn2InstGetLineNumberByTermFunc(inst,BRF_TERM_CP));
	    }
	    
	    if((char*)brfVn2InstGetFileNameByTermFunc(inst,BRF_TERM_RESET) != NULL )
	    {
		printf("          RESET Terminal Info\n");
		printf("              FileName: \"%s\" , LineNo: \"%d\"\n",
			brfVn2InstGetFileNameByTermFunc (inst,BRF_TERM_RESET),
			brfVn2InstGetLineNumberByTermFunc(inst,BRF_TERM_RESET));
	    }
	    
	    if((char*)brfVn2InstGetFileNameByTermFunc(inst,BRF_TERM_Q) != NULL )
	    {
		printf("          OUTPUT Terminal Info\n");
		printf("              FileName: \"%s\" , LineNo: \"%d\"\n\n",
			brfVn2InstGetFileNameByTermFunc (inst,BRF_TERM_Q),
			brfVn2InstGetLineNumberByTermFunc(inst,BRF_TERM_Q));
	    }
       }

       /* if tristate gate */
       if(vn2IsATristate(inst))
       {
	    printf("      Additional data for TRISTATE :\n");
			
	    if((char*)brfVn2InstGetFileNameByTermFunc(inst,BRF_TERM_D) != NULL )
	    {
		printf("          DATA Terminal Info\n");
		printf("              FileName: \"%s\" , LineNo: \"%d\"\n",
			brfVn2InstGetFileNameByTermFunc (inst,BRF_TERM_D),
			brfVn2InstGetLineNumberByTermFunc(inst,BRF_TERM_D));
	    }
	    
	    if((char*)brfVn2InstGetFileNameByTermFunc(inst,BRF_TERM_EN) != NULL )
	    {
		printf("          ENABLE Terminal Info\n");
		printf("              FileName: \"%s\" , LineNo: \"%d\"\n\n",
			brfVn2InstGetFileNameByTermFunc (inst,BRF_TERM_EN),
			brfVn2InstGetLineNumberByTermFunc(inst,BRF_TERM_EN));
	    }
	    
       }
                    
       termList = vn2InstanceGetFaninList(inst) ;
       /* iterating over fanin terminals of each instance */
       while (( terminal = vn2ListGetNextNode(termList)) != 0 )
       { 
	    
		 printf("      TERMINAL: \"%s\" , FileName: \"%s\" , LineNo: \"%d\"\n",
			 vn2TerminalGetName(terminal),printFileName(brfVn2TermGetFileName(terminal)),
			 brfVn2TermGetLineNumber(terminal));
		 
		 connNet = vn2TerminalGetConnectedNet(terminal) ;
		 if(connNet)
		 {
		     printf("          CONNENCTED NET: \"%s\"\n",vn2NetGetName(connNet));
		     printf("              Net_ConnPointName: \"%s\"\n",
			    vn2NetGetConnPointName(connNet,terminal));
		     printf("              Net_set_FileName: \"%s\" , Net_set_LineNo: \"%d\"\n",
			    printFileName(brfVn2NetGetSetFileName(connNet)),
			    brfVn2NetGetSetLineNumber(connNet));
		     
		    printf("              Net_use_FileName: \"%s\" , Net_use_LineNo: \"%d\"\n",
			    printFileName(brfVn2NetGetUseFileName(connNet)),
			    brfVn2NetGetUseLineNumber(connNet));
		    if(vn2NetIsVector(connNet))
		    {
			printf("                  Additional info for vector net :\n");
			printf("                  Net_bit_name: \"%s\" , Net_bit_width: \"%d\" , lsb: \"%d\" , msb: \"%d\" \n",
			     vn2NetGetBitName(connNet),vn2NetGetWidth(connNet),
			     vn2NetGetLSB(connNet),vn2NetGetMSB(connNet));
		    }
		 }
       }
       vn2FreeList(termList) ; 
       /*
       * for black_box type instances, each port occurs in both fan_in and fan_out list,
       * hence duplicate information is avoided
       */
       if(vn2IsKnown(inst) == 0)
       	   continue;
       
       termList = vn2InstanceGetFanoutList(inst) ;
       /* iterating over fanout terminals of each instance */
       while (( terminal = vn2ListGetNextNode(termList)) != 0 )
       { 
	    
		 printf("     TERMINAL: \"%s\" , FileName: \"%s\" , LineNo: \"%d\"\n",
			 vn2TerminalGetName(terminal),printFileName(brfVn2TermGetFileName(terminal)),
			 brfVn2TermGetLineNumber(terminal));
		 
		 connNet = vn2TerminalGetConnectedNet(terminal) ;
		 if(connNet)
		 {
		     printf("          CONNENCTED NET: \"%s\"\n",vn2NetGetName(connNet));
		     printf("              Net_ConnPointName: \"%s\"\n",
			    vn2NetGetConnPointName(connNet,terminal));
		     printf("              Net_set_FileName: \"%s\" , Net_set_LineNo: \"%d\"\n",
			    printFileName(brfVn2NetGetSetFileName(connNet)),
			    brfVn2NetGetSetLineNumber(connNet));
		     printf("              Net_use_FileName: \"%s\" , Net_use_LineNo: \"%d\"\n",
			    printFileName(brfVn2NetGetUseFileName(connNet)),
			    brfVn2NetGetUseLineNumber(connNet));
		    if(vn2NetIsVector(connNet))
		    {
			printf("                  Additional info for vector net :\n");
			printf("                  Net_bit_name: \"%s\" , Net_bit_width: \"%d\" , lsb: \"%d\" , msb: \"%d\" \n",
			     vn2NetGetBitName(connNet),vn2NetGetWidth(connNet),
			     vn2NetGetLSB(connNet),vn2NetGetMSB(connNet));
		    }
		 }
       }
   
	vn2FreeList(termList) ;
   }
   
   vn2FreeList(instList) ;
}



   


int testVn2APIsInit(ruleInfo_p ruleInfo)
{
    return 0;
}

int testVn2APIs(vn2Root root , ruleInfo_p ruleInfo)
{
	
	/*printing Name, FileName , LineNo , and PortList of top-level modules.*/
	printTopLevelPortInfo(root);
	
	/* printing Name, FileName and LineNumbers of Flatinstances, their Terminals, 
         * and the Connected Nets */
	printFlatInstanceInfo(root);
	
	printf("------------------------------------------------------------------\n");
	    
	return 0;
}

int testVn2APIsExit( ruleInfo_p ruleInfo )
{
    return 0;
}

	


	
	
