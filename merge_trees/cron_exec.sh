#!/bin/bash

VERSION="ver15_batch01"
MODE="run"
# MODE="merge"

if [ "$MODE" == "run" ]; then
    swif2 modify-jobs -ram add 4gb -workflow analysis_2021-11_${VERSION} -problems SLURM_OUT_OF_MEMORY
    swif2 modify-jobs -time add 4h -workflow analysis_2021-11_${VERSION} -problems SLURM_TIMEOUT
    swif2 retry-jobs -workflow analysis_2021-11_${VERSION} -problems SLURM_FAILED SLURM_CANCELLED SLURM_TIMEOUT SLURM_NODE_FAIL SITE_REAP_FAIL SITE_LAUNCH_FAIL SITE_PREP_FAIL SWIF_INPUT_FAIL SWIF_OUTPUT_FAIL SWIF_SYSTEM_ERROR
elif [ "$MODE" == "merge" ]; then
    date
    source /group/halld/Software/build_scripts/gluex_env_boot_jlab.sh
    gxenv $HALLD_VERSIONS/version.xml
    export PATH=/usr/local/bin:${PATH} #because .login isn't executed, and need this path for SWIF
    python /work/halld2/home/boyu/src_analysis_launch/merge_trees/merge_trees.py /work/halld2/home/boyu/src_analysis_launch/merge_trees/configs/jobs_merge_2021-11_${VERSION}.cfg 0
fi

