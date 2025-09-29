#!/bin/sh
# ------------------------------------------------------#
# Author: Yukulel			       		#
# Date: 28/09/2025			       		#
# Utility: Generate basic C++ files to start a project  #
# ------------------------------------------------------#
NOW=$(date +%d-%m-%Y)
while true; do
	MAINMENU=$(dialog --clear \
		--title "C++ Template Generator" \
		--menu "What do you want to do?" 15 30 6 \
		1 "Use C++ " \
		2 "Leave" \
		3>&1 1>&2 2>&3)
	QUIT=$?
	if [ $QUIT -ne 0 ]; then
        	break
	fi
	case $MAINMENU in
		1)
			while true; do
				TEMPLATEMENU=$(dialog --clear\
					--title "Chose a Template" \
					--menu "Templates" 15 30 6 \
					1 "Minimal" \
					2 "Hello World!" \
					3 "for loop" \
					4 "While loop" \
					5 "Leave" \
					3>&1 1>&2 2>&3)
				case $TEMPLATEMENU in 
					1)
						TEMPLATE=template1
						break
						;;
					2)
						TEMPLATE=template2
						break
						;;
					3)
						TEMPLATE=template3
						break
						;;
					4)
						TEMPLATE=template4
						break
						;;
					5)
						clear
						exit
						;;
				esac
			done
			;;
		2)
			break
			;;
	esac
	TITLE=default
	PRENOM=default
	NOM=default
	EMAIL=default@default.com
	TMP_FORM=$(mktemp)
	dialog --title "Who are you?" \
		--form "Please fill the fields bellow" \
		15 50 4 \
		"Project Title" 	1 1 "" 1 15 50 0 \
		"Name" 	2 1 "" 2 15 50 0 \
		"Surname" 		3 1 "" 3 15 50 0 \
		"E-Mail" 	4 1 "" 4 15 50 0 \
		3>&1 1>&2 2>"$TMP_FORM"

		read -r TITLE < "$TMP_FORM"
		read -r PRENOM < <(tail -n +2 "$TMP_FORM")
		read -r NOM < <(tail -n +3 "$TMP_FORM")
		read -r EMAIL < <(tail -n +4 "$TMP_FORM")
		rm -f "$TMP_FORM"

		if test -f $TEMPLATE; then
			FORM=$(cat << EOF
/*******************************************
	Auteur : $NOM $PRENOM
	E-mail : $EMAIL
	Creer le : $NOW
*******************************************/			
EOF
)
			echo "$FORM" > $TITLE.cpp
			cat $TEMPLATE >> $TITLE.cpp
			break
		else
			clear
			echo an error occured, $TEMPLATE Doesn\'t exist. > error.log
			break

		fi


done
clear
