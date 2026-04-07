#!/bin/bash

function target(){
	grep -B 7 'Oracle VirtualBox virtual' hosts.nmap | head -n1 | cut -d' ' -f5
}

function db_username(){
	grep username databases.yml | cut -d':' -f2| sed 's/ //' | tr -d '\r\n'
}

function db_password(){
	grep password databases.yml | awk -F'(' '{print($2)}' | awk -F')' '{print $1}' | sed "s/'//g"
}

