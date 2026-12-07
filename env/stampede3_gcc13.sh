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

gccversion=13.2.0
impiversion=21.9
echo "loading gcc ${gccversion}"
module load gcc/${gccversion}
module load mkl
module unload impi
module load impi/${impiversion}
# /21.9 or 21.11?

# why do we need this?
export PATH=${HOME}/bin/gcc15:${PATH}

# append for libisl
export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}:/opt/apps/gcc/15.1.0/lib

module -t list 2>&1 | sort | awk '{v=v" "$0} END {print v}'

export PATH=${STOCKYARD}/MrPackMod:${PATH}
export PYTHONPATH=${STOCKYARD}:${PYTHONPATH}
