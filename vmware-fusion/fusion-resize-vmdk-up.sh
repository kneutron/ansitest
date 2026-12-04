#!/usr/bin/env bash5 

echo "o Args: 1 = vmdk . 2 = end-size in GB"
# PWD should be in the vm you want to resize
time vmware-vdiskmanager -x ${2}GB $1 

date

