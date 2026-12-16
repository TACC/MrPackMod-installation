##
## Basic setup
##
module purge
module reset

##
## My modules
##
export MODULEPATH=${SCRATCH}/modulefiles/${TACC_SYSTEM}/Core:${MODULEPATH}
module load nvidia/24.7
module load nvpl
