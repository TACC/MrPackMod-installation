################################################################
####
#### Makefile for yafyaml installation
####
#### building block for MAPL
####
################################################################

PACKAGE = yafyaml
ABOUT = Yet Another Fortran YAML
URL = https://github.com/Goddard-Fortran-Ecosystem/yaFyaml
PACKAGEVERSION = 1.2.0
PACKAGEVERSION_MAJORMINOR = 1.2
# note 1.9.0 out

MODE = mpi
MODULES = 

include ${MAKEINCLUDES}/Make.info

##
## cmake version
##
include ${MAKEINCLUDES}/Make.cmake
CMAKEPREFIXPATHSET = 1
INSTALLEXTRAPATH = YAFYAML-${PACKAGEVERSION_MAJORMINOR}
include ${MAKEINCLUDES}/Make.cbuild

.PHONY: default_install
default_install : configure build

DOWNLOADURL = https://github.com/Goddard-Fortran-Ecosystem/yaFyaml/archive/refs/tags/v${PACKAGEVERSION}.tar.gz
include ${MAKEINCLUDES}/Make.download

include ${MAKEINCLUDES}/Make.clean

