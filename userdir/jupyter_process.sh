#!/bin/bash

## jupyter_process.sh target connection
_COM=$1
_CONNECTION=$2

_VGLRUN=

if [ -n "${VGL_DISPLAY}" ]; then
    _VGLRUN=vglrun
fi

_CON_OPT_=
if [ -n "${_CONNECTION}" ]; then
    _CON_OPT_="--jupyter-connection ${_CONNECTION}"
fi

#source /choreonoid_ws/install/setup.bash
if [ -e /irsl_entryrc ]; then
    source /irsl_entryrc
fi

CNOID_WS="$(dirname $(which choreonoid))/.."
CNOID_VER="${CNOID_WS}/share -maxdepth 1 -name choreonoid-*) | sed -e 's@.*choreonoid-\(.*\)@\1@g')"

if [ "${_COM}" == "assembler" ]; then
    ${_VGLRUN} choreonoid ${_CON_OPT_} \
               ${CNOID_WS}/share/choreonoid-${CNOID_VER}/robot_assembler/layout/assembler.cnoid \
               --assembler ${CNOID_WS}/share/choreonoid-${CNOID_VER}/robot_assembler/irsl/irsl_assembler_config.yaml \
               --original-project ${CNOID_WS}/share/choreonoid-${CNOID_VER}/robot_assembler/layout/original.cnoid
elif [ "${_COM}" == "choreonoid" ]; then
    ${_VGLRUN} choreonoid ${_CON_OPT_}
elif [ "${_COM}" == "irsl_choreonoid" ]; then
    ${_VGLRUN} choreonoid ${_CON_OPT_} \
               --jupyter-initialization-script ${CNOID_WS}/share/irsl_choreonoid/sample/irsl_import.py
elif [ "${_COM}" == "roboprog" ]; then
    ${_VGLRUN} choreonoid ${_CON_OPT_} \
               ${CNOID_WS}/share/irsl_choreonoid/settings/only_scene.cnoid
fi
