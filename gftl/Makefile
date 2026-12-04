################################################################
####
#### Makefile for Mapl installation
####
#### building block for Mapl
####
################################################################

SKIPPACKAGE = 1
PACKAGE = gftl
URL = https://github.com/Goddard-Fortran-Ecosystem/gFTL
PACKAGEVERSION = 1.12.0
PACKAGEVERSION_MAJORMINOR = 1.12
note 1.18.0 out

MODE = seq
MODULES = 

include ${MAKEINCLUDES}/Make.info

##
## cmake version
##
include ${MAKEINCLUDES}/Make.cmake
CMAKEPREFIXPATHSET = 1
INSTALLEXTRAPATH = GFTL-${PACKAGEVERSION_MAJORMINOR}
NOLIB = 1
include ${MAKEINCLUDES}/Make.cbuild

.PHONY: default_install
default_install : configure build

DOWNLOADURL = https://github.com/Goddard-Fortran-Ecosystem/gFTL/archive/refs/tags/v${PACKAGEVERSION}.tar.gz
include ${MAKEINCLUDES}/Make.download

include ${MAKEINCLUDES}/Make.clean

