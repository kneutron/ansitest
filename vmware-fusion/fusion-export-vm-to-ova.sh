#!/usr/bin/env bash5 

# created for lack of GUI functionality
date

# xxx TODO EDITME
#vmname="~/Virtual Machines.localized "
vmdir="/Volumes/ironwolf-4tb-m1air/vmware-virtmachines"
vmname="v2v-proxmox-datacenter-mgr.vmwarevm"
exportto=/Volumes/zintelssd800

time '/Applications/VMware Fusion.app/Contents/Library/VMware OVF Tool/ovftool' --acceptAllEulas \
 "$vmdir/$vmname"/*.vmx "$exportto"/Exported-"$vmname".ova

# ~/Path/To/VM/VM\ Name.vmx /Path/To/Exported.ova
date
