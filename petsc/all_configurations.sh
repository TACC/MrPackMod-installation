#!/bin/bash

function usage () {
    echo "Usage: $1 [ -h ] [ -j 123 ] [ -l : list only ] [ -t : trace ]"
    echo "    [ -f : skip fortran ]"
    # echo "    [ --install big/small]"
}

export petscversion=$( mpm.py version )
export installation=big
fortran=ON
jcount=6
dolist=
traceflag=
while [ $# -gt 0 ] ; do
    if [ $1 = "-h" ] ; then
	usage && exit
    elif [ $1 == "--install" ] ; then
    	shift && installation=$1 && shift
    elif [ "$1" = "-f" ] ; then
	fortran=OFF && shift
    elif [ "$1" = "-j" ] ; then
	shift && jcount=$1 && shift
    elif [ "$1" = "-l" ] ; then
	dolist=1 && shift
    elif [ "$1" = "-t" ] ; then
	traceflag="-t" && shift
    else
	echo "Unknown option <<$1>>" && usage && exit 1
    fi
done

for cuda in ON OFF ; do
    for i in 64 32 ; do
	export INTSIZE=$i
	for s in single real complex ; do
	    export SCALAR=$s
	    for d in OFF ON ; do

		ext=""
		if [ "$s" != "real" ]   ; then ext="${ext}$s" ; fi
		if [ "$i" = "64" ]      ; then ext="${ext}i64" ; fi
		if [ "${cuda}" = "ON" ] ; then ext="${ext}cuda" ; fi
		if [ "$d" = "ON" ]      ; then ext="${ext}debug" ; fi
		moduleversion=${petscversion}$( if [ ! -z "${ext}" ] ; then echo "-" ; fi )${ext}

		if [ ! -z "${dolist}" ] ; then
		    echo -e "Extension: $ext"
		    luaversion=${petscversion}$( if [ ! -z "${ext}" ] ; then echo "%-" ; fi )${ext}
		    module -t -r avail petsc/${luaversion}'$' 2>&1		    
		    continue
		fi

		echo -e "================\nInstalling with:\ncuda=${cuda}\nint=${i}\nscalar=${s}\ndebug=${d}\nfortran=${fortran}"
		echo -e "\n\nExtension: $ext\n================\n"

		scriptsdir=${PWD}/mpm_scripts_${ext}		   
		SCRIPTSDIR=${scriptsdir} \
       		INSTALLATION=${installation} \
		HAS_FORTRAN=${fortran} \
		\
		HAS_CUDA=${cuda} INTSIZE=$i SCALAR=${SCALAR} DEBUG=${d} \
	        \
	        mpm.py -j ${jcount} install
		echo "(see logs in ${scriptsdir})"
	    done
	done
    done
done

