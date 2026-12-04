#!/usr/bin/env bash5 

set -u # unset var = error

#~/Virtual Machines.localized/vmware-virtmachines/v2v-proxmox-datacenter-mgr.vmwarevm 

cd ~/Virtual\ Machines.localized/vmware-virtmachines/ || exit 44;

OIFS=$IFS
#IFS=$'\n'

# bash array
#declare -a vmlist=$(ls -1) # starts at 0
#IFS=$OIFS

tmpfile=/tmp/vmlist
ls -1 > $tmpfile

vmnum=1

# getting line number from file is LITERALY easier than dealing with array errors!!
#set -x
#for i in ${vmlist[@]}; do
#  echo "$vmnum = $i"
#  ((vmnum++))
#done #|column -t

while IFS= read -r line || [[ -n "$line" ]]; do
  echo "$vmnum = $line"
  ((vmnum++))
done < $tmpfile

read -p "Enter VM number to snapshot or ^C: " vmtosnap
#set -x
#vm=${vmlist[2]} # where TF did the data go??
#vm=${vmlist[$vmtosnap]}

# get line number X
vm=$(awk 'NR=='$vmtosnap' {print; exit}' $tmpfile)
echo "o Snapshotting $PWD/$vm" #$vmtosnap]}

mydt=$(gdate +%Y%m%d@%H%M_%S)

time vmrun snapshot "$PWD/$vm" a"${mydt}"
date;

# cleanup
/bin/rm -f "$tmpfile"
