#!/data/data/com.termux/files/usr/bin/bash

clear

# COLORS
red='\033[1;31m'
blue='\033[1;34m'
green='\033[1;32m'
yellow='\033[1;33m'
cyan='\033[1;36m'
white='\033[1;37m'

# BANNER
toilet -f big "PI SCANNER" -F border | lolcat

echo ""
echo -e "${blue}             CREATER : BHAT WAKAS${white}"
echo ""

echo -e "${red}=========================================${white}"
echo -e "${green}         NETWORK SCANNER TOOL${white}"
echo -e "${red}=========================================${white}"
echo ""

echo -e "${yellow}[1] Scan Full Network${white}"
echo -e "${yellow}[2] Scan Single IP${white}"
echo -e "${yellow}[3] Exit${white}"
echo ""

read -p "Choose Option : " option

if [ $option -eq 1 ]
then
    echo ""
    read -p "Enter Network Range (example 192.168.1.0/24) : " net

    echo ""
    echo -e "${cyan}Scanning Network...${white}"
    echo ""

    nmap -sn $net

elif [ $option -eq 2 ]
then
    echo ""
    read -p "Enter Target IP : " ip

    echo ""
    echo -e "${cyan}Scanning Target...${white}"
    echo ""

    nmap $ip

elif [ $option -eq 3 ]
then
    echo ""
    echo -e "${red}Exiting PI SCANNER...${white}"

else
    echo ""
    echo -e "${red}Invalid Option!${white}"
fi
