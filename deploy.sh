#!/bin/bash

echo "+--------- Starting $0 ---------+"
curl -L -O https://download.vulnhub.com/ica/ica1.zip
unzip ica1.zip
VBoxManage import ica1.ova --vsys 0 --cpus 3 --memory 4048 --vmname ica1 --eula=accept; echo $? > exitstatus

if [[ `cat exitstatus` -eq 1 ]]
then
	echo "Deploy ERROR!"
	echo "Cannot import ova file"
	rm exitstatus
	exit 1
fi

rm exitstatus

function networking_interface(){
	ip a | fgrep 'state UP'| cut -d':' -f2
	return 0
}

VBoxManage modifyvm "ica1" --nic1 bridged --bridgeadapter1 `networking_interface`
VBoxManage startvm "ica1" --type headless
echo "+--------- Deploy Ok ---------+"
