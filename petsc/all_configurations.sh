#!/bin/bash

function usage () {
    echo "Usage: $1 [ -h ] [ -j 123 ] [ -l : list only ] [ -t : trace ]"
    echo "    [ -f : skip fortran ] [ -c : do cuda ] [ --small : no external ]"
}

export petscversion=$( mpm.py version )
cudachoices=OFF
fortran=ON
jcount=6
dolist=
installation="big"
traceflag=
while [ $# -gt 0 ] ; do
    if [ $1 = "-h" ] ; then
	usage && exit
    elif [ "$1" = "-c" ] ; then
	cudachoices="ON OFF" && shift
    elif [ "$1" = "-f" ] ; then
	fortran=OFF && shift
    elif [ "$1" = "-j" ] ; then
	shift && jcount=$1 && shift
    elif [ "$1" = "-l" ] ; then
	dolist=1 && shift
    elif [ "$1" = "--small" ] ; then
	installation="small" && shift
    elif [ "$1" = "-t" ] ; then
	traceflag="-t" && shift
    else
	echo "Unknown option <<$1>>" && usage && exit 1
    fi
done

function setversions () {
    ext=""
    if [ "$p" = "single" ]  ; then ext="${ext}${p}"; fi
    if [ "$s" != "real" ]   ; then ext="${ext}$s" ; fi
    if [ "$i" = "64" ]      ; then ext="${ext}i64" ; fi
    if [ "${cuda}" = "ON" ] ; then ext="${ext}cuda" ; fi
    if [ "$d" = "ON" ]      ; then ext="${ext}debug" ; fi
    if [ -z "${petscversion}" ] ; then
	echo "ERROR: set petsc version" && exit 1
    fi
    moduleversion=${petscversion}$( if [ ! -z "${ext}" ] ; then echo "-" ; fi )${ext}
    luaversion=${petscversion}$( if [ ! -z "${ext}" ] ; then echo "%-" ; fi )${ext}
}

for cuda in ${cudachoices} ; do
    if [ "${cuda}" = "ON" ] ; then
	hasfortran=OFF
    else
	hasfortran=${fortran}
    fi
    for i in 64 32 ; do
	export INTSIZE=$i
	for s in real complex ; do
	    for p in single double ; do
		export PRECISION=$p
		for d in OFF ON ; do

		    setversions # this sets: ext, moduleversion, luaversion
		    if [ ! -z "${dolist}" ] ; then 
			echo -e "Extension: $ext"
			module -t -r avail petsc/${luaversion}'$' 2>&1		    
			continue
		    fi

		    settings="HAS_CUDA=${cuda} INTSIZE=$i SCALAR=$s PRECISION=$p DEBUG=${d} HAS_FORTRAN=${hasfortran}"
		    echo -e "================\nInstalling with:\n${settings}"
		    echo -e "\nExtension: $ext\n================\n"

		    if [ -z "${ext}" ] ; then
			scriptsdirextra="vanilla"
		    else
			scriptsdirextra="${ext}"
		    fi
		    eval SCRIPTSDIREXTRA=${scriptsdirextra} \
       		    INSTALLATION=${installation} \
		    HAS_FORTRAN=${hasfortran} \
		    \
		    ${settings} \
		    \
		    mpm.py -j ${jcount} install

		    echo "(see logs in ${scriptsdir})"
		done
	    done
	done
    done
done
