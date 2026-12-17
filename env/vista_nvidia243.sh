##
## Basic setup
##
module purge
module reset

## export MODULEPATH=/opt/apps/modulefiles:/opt/apps/cuda12_4/modulefiles
## :/opt/apps/nvidia24/openmpi_5/modulefiles:/opt/apps/nvidia24/modulefiles

##
## for openmpi
##
## export MODULEPATH=/opt/apps/nvidia24/modulefiles

##
## My modules
##
export MODULEPATH=${SCRATCH}/modulefiles/${TACC_SYSTEM}/Core:${MODULEPATH}
module load nvhpc-hpcx/24.3
module load nvpl
