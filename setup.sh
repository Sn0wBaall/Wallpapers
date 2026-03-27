#!/bin/bash

# ---- Colors ----

greenColor="\e[0;32m"
endColor="\033[0m\e[0m"
redColor="\e[0;31m"
blueColor="\e[0;34m"
yellowColor="\e[0;33m"
purpleColor="\e[0;35m"
turquoiseColor="\e[0;36m"
grayColor="\e[0;37m"


BgreenColor="\e[1;32m"
BendColor="\033[0m\e[0m"
BredColor="\e[1;31m"
BblueColor="\e[1;34m"
ByellowColor="\e[1;33m"
BpurpleColor="\e[1;35m"
BturquoiseColor="\e[1;36m"
BgrayColor="\e[1;37m"

# ---- Colors ----

route=$(pwd)
user=$(whoami)

if [ ! -d /home/$user/Desktop ];then
  echo -e "\n${BredColor}[!]${endColor}${grayColor} You dont have a Desktop directory${endColor}"
  sleep 1
  echo -e "${ByellowColor}[+]${endColor}${grayColor} Creating a Desktop directory${endColor}"
  mkdir /home/$user/Desktop
  sleep 0.5
  echo -e "${BgreenColor}[+]${endColor}${grayColor} Desktop directory has been created${endColor}"
  echo -e "\n${ByellowColor}[!]${endColor}${grayColor} Please execute${endColor}${BpurpleColor} ./setup.sh${endColor}${grayColor} again${endColor}"
else
  if [ $(which kitty) ];then
cp -r $route/Wallpapers /home/$user/Desktop/
echo -e "\n${BgreenColor}[+]${endColor}${grayColor} All wallpapers are in${endColor}${BpurpleColor} /home/$user/Desktop/Wallpapers${endColor}"
  else
    clear
    echo -e "\n${ByellowColor}[!]${endColor}${grayColor} You don't have kitty${endColor}\n"
    echo -ne "${BgreenColor}[+]${endColor}${grayColor} Please enter your root password to install it${endColor}${turquoiseColor} --> ${endColor}"
    read -s passwd
    echo -e ""
    echo -e "${ByellowColor}[!]${endColor}${grayColor} installing kitty${endColor}\n"
    echo "$passwd" | sudo -S apt install kitty -y >/dev/null 2>/dev/null
    echo -e "${BgreenColor}[+]${endColor}${grayColor} Kitty is already installed!!!${endColor}"
    sleep 2
    ./setup.sh
  fi
fi
