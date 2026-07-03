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
BredColor="\e[1;31m"
BblueColor="\e[1;34m"
ByellowColor="\e[1;33m"
BpurpleColor="\e[1;35m"
BturquoiseColor="\e[1;36m"
BgrayColor="\e[1;37m"

# ---- Colors ----

current_dir=$(pwd)
desktop="$HOME/Desktop"

function BANNER(){
  echo -e "${BgreenColor}"
  cat << "EOF"
  ______              __                         
 /      \            |  \                        
|  $$$$$$\  ______  _| $$_    __    __   ______  
| $$__\$$ /      \|   $$ \  |  \  |  \ /      \ 
 \$$    \ |  $$$$$$\\$$$$$$  | $$  | $$|  $$$$$$\
 _\$$$$$$\| $$    $$ | $$ __ | $$  | $$| $$  | $$
|  \__| $$| $$$$$$$$ | $$|  \| $$__/ $$| $$__/ $$
 \$$    $$ \$$     \  \$$  $$ \$$    $$| $$    $$
  \$$$$$$   \$$$$$$$   \$$$$   \$$$$$$ | $$$$$$$ 
                                       | $$      
                                       | $$      
                                        \$$      
EOF
echo -e "${endColor}"
}
  

function ctrl_c(){
  echo -e "\n\n${BredColor}[!] Exit...${endColor}"
  exit 1
}

trap ctrl_c SIGINT

install_kitty(){
  echo -e "\n${ByellowColor}[!]${endColor}${grayColor} Detecting OS...${endColor}"

  if command -v apt &>/dev/null;then
    echo -e "${BblueColor}[i]${endColor}${BpurpleColor} Debian/Ubuntu-based${endColor} system detected${endColor}"
    sudo apt update && sudo apt install kitty -y
  elif command -v pacman &>/dev/null;then
    echo -e "${BblueColor}[i]${endColor}${BpurpleColor} Arch Linux-based${endColor} system detected${endColor}"
    sudo pacman -S --noconfirm kitty
  elif command -v dnf &>/dev/null;then
    echo -e "${BblueColor}[i]${endColor}${BpurpleColor} Fedora/RHEL-based${endColor} system detected${endColor}"
    sudo dnf install kitty -y
  else
    echo -e "\n${BredColor}[x]${endColor}${grayColor} No compatible package manager found${endColor}"
    echo -e "${BblueColor}[i]${endColor}${BgrayColor} Please install${endColor}${BpurpleColor} kitty${endColor}${grayColor} manually${endColor}"
    exit 1
  fi
}

clear
BANNER

if  [ ! -d "$desktop" ];then
  echo -e "\n${ByellowColor}[!]${endColor}${grayColor} Desktop directory not found${endColor}"
  mkdir -p "$desktop"
  echo -e "${BgreenColor}[+]${endColor}${grayColor} Desktop directory created successfully${endColor}"
fi

if command -v kitty &>/dev/null;then
  if [ -d "$current_dir/Wallpapers" ];then
    cp -r "$current_dir/Wallpapers" "$desktop/" || { echo -e "\n${BredColor}[x]${endColor}${grayColor} Failed to copy wallpapers${endColor}"; exit 1; }
    echo -e "\n${BgreenColor}[+]${endColor}${grayColor} Wallpapers copied to${endColor}${BturquoiseColor} ==>${endColor}${BpurpleColor} $desktop/Wallpapers${endColor}"
  else
    echo -e "\n${BredColor}[!]${endColor}${grayColor} Wallpapers directory not found in current directory${endColor}"
  fi

else
  echo -e "\n${ByellowColor}[x]${endColor}${grayColor} Kitty is not installed${endColor}"
  install_kitty

  if [ $? -eq 0 ];then
    echo -e "\n${BgreenColor}[+]${endColor}${grayColor} kitty installed successfully${endColor}"
    sleep 1
    exec bash "$0"
  else
    echo -e "\n${BredColor}[x]${endColor}${grayColor} Installation failed${endColor}"
    exit 1
  fi
fi
