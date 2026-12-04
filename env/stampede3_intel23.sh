##
## load OneAPI intel compiler
##

echo "module reset"
module purge
module reset
# module list
module load TACC

echo "module unload intel and others"
module unload intel oneapi gcc impi mvapich2 python3 python2 2>/dev/null
# module list

export VICTOR_WORK=/scratch/00434/eijkhout
## /work2/00434/eijkhout/stampede3
export MODULEROOT=${VICTOR_WORK}/modulefiles/${TACC_SYSTEM}
export VICTOR_MODULEPATH_ROOT=${VICTOR_WORK}/modulefiles/${TACC_SYSTEM}

module use ${VICTOR_MODULEPATH_ROOT}/Core

intelversion=23.1
echo "loading intel ${intelversion}"

module load intel/${intelversion}
export TACC_CC=icc
export TACC_CXX=icpc
export TACC_FC=ifort
module load impi/21.9

echo "Loaded:"
module -t list
