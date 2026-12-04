#!/usr/bin/env bash5 

cd ~/Virtual\ Machines.localized/vmware-virtmachines

for vm in $(ls -1); do 
  echo $vm; vmrun listSnapshots $vm;
  echo '-----'
done
pwd