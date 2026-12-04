#!/bin/bash

#Hanieh vaziri

#This script help manengers to see a short analysis system such as:
# 1- analysis users
# 2- system information
# 3- configs & logs
# 4- permissions

mkdir -p exam_results/audit
touch exam_results/audit/notes.txt
echo -e "#current working directory \n\n$(pwd)" > exam_results/audit/cwd.txt

# script interface menu

echo "----------------SYSTEM ANALYSIS----------------"
echo ""
echo "[1] START OPERATION "
echo "[2] Clear files"
echo ""
read -p "Please enter please enter an option number: " choice

case $choice in

1) 
	#user analysis with
	echo -e "#system users 
	\n\n$(awk -F: '{print $1}' /etc/passwd)" > exam_results/audit/users.txt
	echo -e "#bash users 
	\n\n$(awk -F: '$7 == "/bin/bash" {print $1}' /etc/passwd)" > exam_results/audit/bash_users.txt
	echo -e "#replace users shell with zsh 
	\n\n$(sed 's|/bin/bash|/bin/zsh|g' /etc/passwd | head -n 5)" > exam_results/audit/shell_perview.txt


	#system information
	echo -e "#system infomation 
	\n\n$(uname -sr) \n$(arch)" > exam_results/audit/sysinfo.txt
	echo -e "#Gruop summary 
	\n\n$(head -3 /etc/group) 
	\n\n$(tail -2 /etc/group)" > exam_results/audit/group_summary.txt


	#logs & configs
	echo -e "#logs & configs 
	\n\n$(ls /etc/*.conf)" > exam_results/audit/conf_fils.txt
	echo -e "#Top 10 big files in /var/log 
	\n\n$( ls -lhS /var/log | awk 'NR > 1 && $1 !~ /^d/ {print $9 "|" $5}' | head -n 10)" > exam_results/audit/top_logs.txt


	# permissions
	cp /etc/hosts exam_results/audit/hosts.bak
	chmod 600 exam_results/audit/hosts.bak
	echo -e "#hosts 
	\n\n$(ls -l exam_results/audit/hosts.bak)" > exam_results/audit/hosts_perm.txt

	echo "operation is DONE! ";;

2)
	#clearing
	ls -1 exam_results/audit/*.txt | 
	awk '$0 != "exam_results/audit/hosts_perm.txt" && $0 != "exam_results/audit/notes.txt" {print}' | 
	xargs -r rm --
	
	echo "all options file has been cleaned :) ";;
	
*) 
	echo "Please Enter the correct number !! ";;

esac


