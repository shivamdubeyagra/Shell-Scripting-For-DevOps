#!/bin/bash
<<'readme'
This is a script for backup with 5 day rotation
Useage:
	./backup.sh <path to your source> <path to backup folder>
readme

set -e 

function display_usage {
	echo "Useage: ./backup.sh <path to you source> <path to backup foler>"
}

if [ $# -eq 0 ]; then
	display_usage
fi

source_dir=$1
timestamp=$(date '+%Y-%m-%d-%H-%M-%S')
backup_dir=$2

function create_backup {
	zip -r "${backup_dir}/backup_${timestamp}.zip" "${source_dir}" > /dev/null
	echo "backup generated successfully for ${timestamp}"
}
function perform_rotaion {
	backups=($(ls -t "${backup_dir}/backup_"*.zip))
	#echo "${backups[@]}"
	if [ "${#backups[@]}" -gt 5 ]; then
		echo "performing rotaion for 5 days"
		backups_to_remove=("${backups[@]:5}")
		for backup in "${backups_to_remove[@]}";
		do
			rm -f ${backup}
		done
	fi
}
create_backup
perform_rotaion
	
