#!/bin/bash
echo "Log archive tool"
log=$1
# Check whether input empty or not
if [ -z "$log" ]; then
	echo "Empty"
	exit 1
fi
# Check whether input directory or not
if [ ! -d "$log" ]; then 
	echo "Not a directory"
	exit 1
fi
# Create a directory to contain tar.gz file
archive_directory="./archives"
mkdir -p "$archive_directory"
#Create a time stamp
time_stamp=$(date +"%Y:%m:%d_%H:%M:%S")
# Create a tar.gz file
archive_file="$archive_directory/${time_stamp}_log_archive_file.tar.gz"
tar -czf "$archive_file" "$log"
# Save logs
echo "[$time_stamp] $log archives to $archive_file in $archive_directory" >> $archive_directory/file.log
