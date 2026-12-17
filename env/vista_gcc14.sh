## module load lmod
module reset
module use ${SCRATCH}/modulefiles/${TACC_SYSTEM}/Core
module load gcc/14.2
module load openmpi/5.0.5_nvc249
module load cuda nvpl nvidia_math



