##
## load NVidia 26
##

echo "module reset"
module -t purge
module -t reset
# module -t list
module -t load TACC

echo "module unload intel and others"
module -t unload intel oneapi gcc nvidia cuda impi openmpi mvapich2 python3 python2 2>/dev/null

export VICTOR_WORK=${WORK}
export MODULEROOT=${VICTOR_WORK}/modulefiles

export VICTOR_MODULEPATH_ROOT=${MODULEROOT}
module use ${VICTOR_MODULEPATH_ROOT}/Core

nvidiaversion=26.5
echo "loading nvidia ${nvidiaversion}"
module -t load nvidia/${nvidiaversion}
module -t load nvpl
module -t load openmpi

module -t list 2>&1 | sort | awk '{v=v" "$0} END {print v}'

export PATH=${STOCKYARD}/MrPackMod:${PATH}
export PYTHONPATH=${STOCKYARD}:${PYTHONPATH}
