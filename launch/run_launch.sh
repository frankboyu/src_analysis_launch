#!/bin/bash

VERSION=$1
BATCH=$2
TARGET=$3
MODE=$4

source /group/halld/Software/build_scripts/gluex_env_boot_jlab.sh
gxenv $HALLD_VERSIONS/version.xml

if   [ ${MODE} == "validate" ]
then
    if [ ${BATCH} == "01" ]
    then
        mkdir /volatile/halld/analysis/RunPeriod-2021-11/ver${VERSION}
        mkdir /farm_out/boyu/src_analysis_launch/launch/ver${VERSION}
        mkdir /farm_out/boyu/src_analysis_launch/merge_trees/ver${VERSION}
    fi

    mkdir /volatile/halld/analysis/RunPeriod-2021-11/ver${VERSION}/batch${BATCH}
    mkdir /farm_out/boyu/src_analysis_launch/launch/ver${VERSION}/batch${BATCH}
    mkdir /farm_out/boyu/src_analysis_launch/merge_trees/ver${VERSION}/batch${BATCH}

    swif2 create -workflow analysis_2021-11_ver${VERSION}_batch${BATCH}
    swif2 create -workflow analysis_2021-11_ver${VERSION}_batch${BATCH}_merge

    if   [ ${TARGET} == "2H"  ]
    then
        python launch.py configs/jobs_analysis/jobs_analysis_2021-11_ver${VERSION}_batch${BATCH}.cfg 90211 90213
    elif [ ${TARGET} == "4He" ]
    then
        python launch.py configs/jobs_analysis/jobs_analysis_2021-11_ver${VERSION}_batch${BATCH}.cfg 90061 90061  # diamond,   172 evio files
        python launch.py configs/jobs_analysis/jobs_analysis_2021-11_ver${VERSION}_batch${BATCH}.cfg 90062 90062  # amorphous, 184 evio files
    elif [ ${TARGET} == "12C" ]
    then
        python launch.py configs/jobs_analysis/jobs_analysis_2021-11_ver${VERSION}_batch${BATCH}.cfg 90290 90290  # diamond,   184 evio files
        python launch.py configs/jobs_analysis/jobs_analysis_2021-11_ver${VERSION}_batch${BATCH}.cfg 90288 90288  # amorphous, 196 evio files
    fi
elif [ ${MODE} == "production" ]
then
    if   [ ${TARGET} == "2H"  ]
    then
        python launch.py configs/jobs_analysis/jobs_analysis_2021-11_ver${VERSION}_batch${BATCH}.cfg 90001 90210
        python launch.py configs/jobs_analysis/jobs_analysis_2021-11_ver${VERSION}_batch${BATCH}.cfg 90214 90662
    elif [ ${TARGET} == "4He" ]
    then
        python launch.py configs/jobs_analysis/jobs_analysis_2021-11_ver${VERSION}_batch${BATCH}.cfg 90061 90061  # diamond,   172 evio files
        python launch.py configs/jobs_analysis/jobs_analysis_2021-11_ver${VERSION}_batch${BATCH}.cfg 90062 90062  # amorphous, 184 evio files
    elif [ ${TARGET } == "12C" ]
    then
        python launch.py configs/jobs_analysis/jobs_analysis_2021-11_ver${VERSION}_batch${BATCH}.cfg 90290 90290  # diamond,   184 evio files
        python launch.py configs/jobs_analysis/jobs_analysis_2021-11_ver${VERSION}_batch${BATCH}.cfg 90288 90288  # amorphous, 196 evio files
    fi
else
    echo "Unknown mode: ${MODE}"
fi

swif2 run -workflow analysis_2021-11_ver${VERSION}_batch${BATCH}