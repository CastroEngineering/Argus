#!/bin/bash

source .env
exitFunction ()
{

local L_exitLoop=true
while [[ $L_exitLoop == true ]]; do

read -p "Do you wish to continue? [Y/n]" exitChoice

if [ "$exitChoice" == "Y" ]; then
    echo "Continuing..."
    return 0


elif [ "$exitChoice" == "n" ]; then
    exitLoop=true
    echo "Script finished"
    return 0

else
    echo "Check your spelling"

fi

done

}


exitLoop=false
until $exitLoop; do

read -p "Choose an attribute (All/CPU/RAM/Storage/Uptime/Connection)" Choice


CPU=$(lscpu)
RAM=$(free -h)
Storage=$(df -h)
Uptime=$(uptime)
Connection=$(ping -c 1 $SERVER_IP)

if [ "$Choice" == "All" ]; then

    echo "CPU status: $CPU"
    echo "RAM usage: $RAM"
    echo "Storage capacity: $Storage"
    echo "Uptime: $Uptime"
    echo "Connection test: $Connection"
    exitFunction


elif [ "$Choice" == "CPU" ]; then

    echo "CPU status: $CPU"
    exitFunction


elif [ "$Choice" == "RAM" ]; then

    echo "RAM usage: $RAM"
    exitFunction


elif [ "$Choice" == "Storage" ]; then

    echo "Available memory: $Storage"
    exitFunction


elif [ "$Choice" == "Uptime" ]; then

    echo "Uptime: $Uptime"
    exitFunction


elif [ "$Choice" == "Connection" ]; then

    echo "Connection with the server: $Connection"
    exitFunction


else 

    echo "No choice made, certified you have typed exactly as writen on the menu options"


fi

done
