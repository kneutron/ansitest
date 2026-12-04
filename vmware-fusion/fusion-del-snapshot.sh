#!/usr/bin/env bash5 

echo "arg1 = vmname , arg2 = snapname
====="

fusion-list-all-snapshots.sh

vmrun deleteSnapshot ~/Virtual\ Machines.localized/vmware-virtmachines/$1 $2

# TODO no args, select
