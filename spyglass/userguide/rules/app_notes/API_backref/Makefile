# Copyright (c) Atrenta, Inc.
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
# !!!!!!!!!! CAUTION !!!!!!!!!!!
#**************************************************************************
#
# This makefile requires "gcc" compiler
# The makefile will work only for SUNOS 5.5.1 or higher,
# Linux 6.2 or higher, and HP-UX 10.20 platforms.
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
	PICFLAGS   = -fPIC -m32
	DEBUGFLAGS = -g
	SPYFLAGS   = -DNO_OLD_PI -I. -I$(SPYGLASS_HOME)/include
	SHLIBOPT   = -shared -m32
	CCFLAGS    = $(PICFLAGS) \
				 $(DEBUGFLAGS) \
			 	 $(SPYFLAGS)

	ifeq ($(OS), SunOS)
                CC = cc
                PICFLAGS = -KPIC
                SHLIBOPT = -G
                CCFLAGS += -xCC
		plat=SunOS5
	endif
	
	ifeq ($(OS), Linux)
		plat=Linux2
	endif
	
	ifeq ($(OS), HP-UX)
		plat=HPUX10
	endif
	ARCH_ARG = -32bit 
endif

#######################################################
# Default Parameter Settings for 64bit platforms
#######################################################

ifeq ($(arch),64)
	ifeq ($(OS), SunOS)
	SPYFLAGS   = -KPIC -DNO_OLD_PI -I. -I$(SPYGLASS_HOME)/include
	CCFLAGS = $(DEBUGFLAGS) \
			  $(SPYFLAGS)		
	
		CC = cc
		plat=SunOS7
		PICFLAGS = -KPIC
		DEBUGFLAGS = -g
		CCFLAGS += 	-xarch=v9 \
					-xCC
		SHLIBOPT   = -xarch=v9 -G -i
	endif
	
	ifeq ($(OS), Linux)
	SPYFLAGS   = -DNO_OLD_PI -I. -I$(SPYGLASS_HOME)/include
	CCFLAGS = $(DEBUGFLAGS) \
			  $(SPYFLAGS)		
		plat=Linux4
		CC = gcc
		PICFLAGS   = -fPIC
		DEBUGFLAGS = -g
		SHLIBOPT   = -shared
		CCFLAGS    += -m64 \
					 $(PICFLAGS) \

	endif
	
	ifeq ($(OS), HP-UX)
		plat=HPUX11
		CC = cc
		DEBUGFLAGS =
		CCFLAGS    += +DA2.0W -Ae
		SHLIBOPT   = -b +DA2.0W
	endif
	ARCH_ARG =  -64bit
endif


#######################################################
# User Object files
#######################################################
 
OBJFILES = Vn2Rules.o

#######################################################
# User Object files
#######################################################
SOFILE  = libVn2Rules-$(plat).so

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
	$(CC) $(PICFLAGS) $(SHLIBOPT) -o $(SOFILE) $(OBJFILES)
	$(SPYGLASS_HOME)/bin/spygenlib -verilog -sorev 30000 -infile $(SOFILE) -cprimfile Vn2Rules-policy.toc $(ARCH_ARG)

%.c : %.h
%.o : %.c
	$(CC) -c $(CCFLAGS) $< -o $@

clean:
	\rm -rf $(OBJFILES) $(SOFILE) spyglass.log spyglass.vdb libVn2Rules-$(plat).spyso spyglass_spysch


