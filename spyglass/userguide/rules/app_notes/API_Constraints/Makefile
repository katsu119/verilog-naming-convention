################################################################################
# Copyright (c) 2005-2006, Atrenta, Inc.
# Any information contained in this file and any of the files in the current
# directory is proprietery to Atrenta Inc.
#################################################################################
#
#======================================================
#                                                     #
#              Makefile for UserRules                 #
#                                                     #
#======================================================
# Note: This makefile doesNot use any GNU-make specific
# stuff, so one can use both the system's native make
# utility or GNU-make.
#
# !!!!!!!!!!CAUTION!!!!!!!!!!!
#**************************************************************************
#
#THIS MAKEFILE WORKS ONLY WITH gcc COMPILER IN Linux
#
#**************************************************************************


#======================================================

#######################################################
# Platform Specific
#######################################################

OS := $(shell uname -s)

arch = 32

ifeq ($(64bit),yes)
	arch = 64
endif

#######################################################
# Default Parameter Settings for 32bit platforms
#######################################################

ifeq ($(arch),32)
	CC = gcc   # use gcc version 3.4.2
	PICFLAGS   = -fPIC 
	DEBUGFLAGS = -g
	SPYFLAGS   = -DNO_OLD_PI -I. -I$(SPYGLASS_HOME)/include 
    SHLIBOPT   = -shared -m32
	CCFLAGS    = $(PICFLAGS) \
				 $(DEBUGFLAGS) \
			 	 $(SPYFLAGS) -m32

	
	ifeq ($(OS), Linux)
		plat=Linux2
	endif
	
	ARCH_ARG = -32bit 
endif

#######################################################
# Default Parameter Settings for 64bit platforms
#######################################################

ifeq ($(arch),64)
	SPYFLAGS   = -DNO_OLD_PI -I. -I$(SPYGLASS_HOME)/include 
	CCFLAGS = $(DEBUGFLAGS) \
			  $(SPYFLAGS) -m64		
	
	
	ifeq ($(OS), Linux)
		plat=Linux4
		CC = gcc
		PICFLAGS   = -fPIC
		DEBUGFLAGS = -g
		SHLIBOPT   = -shared
		CCFLAGS    += -m64 \
					 $(PICFLAGS) \

	endif
	
	ARCH_ARG =  -64bit
endif

LIBRARIES += -L $(SPYGLASS_HOME)/lib -lspyglassSDC-$(plat)
LD_LIBRARY_PATH := $(PWD):$(SPYGLASS_HOME)/lib:$(SPYGLASS_HOME)/lib/multi-tcl/lib/$(plat):$(LD_LIBRARY_PATH)

#######################################################
# User Object files
#######################################################
 
OBJFILES    = coincidentConstr.o createClkWithMultPort.o delayconnected.o uncertOnSameClockLine.o 

#######################################################
# User Object files
#######################################################
SOFILE  = libsdc_example-$(plat).so
SPYSOFILE  = libsdc_example-$(plat).spyso

#######################################################
# Build SOFILE
#######################################################
all: $(SPYGLASS_HOME)/bin/spygenlib $(SOFILE)

$(SPYGLASS_HOME)/bin/spygenlib:
	@echo "ERROR: Environment variable SPYGLASS_HOME is not set"
	@echo " "
	@echo "   For csh/tcsh users: "
	@echo "        setenv SPYGLASS_HOME spyglass_install_directory"
	@echo " "
	@echo "   For sh/ksh/bash users: "
	@echo "        SPYGLASS_HOME=spyglass_install_directory"
	@echo "        export SPYGLASS_HOME"
	@exit 1

$(SOFILE): $(OBJFILES)
	@echo "Building $(SOFILE) Dynamic Library..."
	$(CC)  $(PICFLAGS) $(SHLIBOPT) $(LIBRARIES) -o $(SOFILE) $(OBJFILES)
	$(SPYGLASS_HOME)/bin/spygenlib -sobuild    -outfile libsdc_example-$(plat).spyso -infile $(SOFILE) -cprimfile sdc_example.toc $(ARCH_ARG) 

%.c : %.h
%.o : %.c
	$(CC) -c $(CCFLAGS) $< -o $@

clean:
	\rm -f $(OBJFILES) $(SOFILE) $(SPYSOFILE)


