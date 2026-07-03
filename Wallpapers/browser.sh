#!/bin/bash
shopt -s nullglob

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

route="$(pwd)"
folder="$route/WP"
jpg_count=0

function ctrl_c(){
  echo -e "\n\n${BredColor}[!] Exit...${endColor}"
  tput cnorm && exit 1
}

trap ctrl_c SIGINT


function jpgCount(){
  for file in "$folder"/*.jpg;do
    if  [ -f "$file" ];then
      let jpg_count+=1
    fi
  done

  echo -e "$jpg_count"
}

function banner(){
  echo -e "${purpleColor}"
  echo -e " ░▒▓███████▓▒░▒▓███████▓▒░░▒▓████████▓▒░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓██████▓▒░░▒▓█▓▒░      ░▒▓█▓▒░   "     
  echo -e "░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░      ░▒▓█▓▒░   "      
  echo -e "░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░      ░▒▓█▓▒░  ${endColor}${BredColor}[ By Sn0wBaall ]${endColor}"
  echo -e "${purpleColor} ░▒▓██████▓▒░░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░▒▓████████▓▒░▒▓█▓▒░      ░▒▓█▓▒░   "     
  echo -e "       ░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░      ░▒▓█▓▒░        "
  echo -e "       ░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░      ░▒▓█▓▒░        "
  echo -e "░▒▓███████▓▒░░▒▓█▓▒░░▒▓█▓▒░▒▓████████▓▒░░▒▓█████████████▓▒░ ░▒▓█████████████▓▒░░▒▓█▓▒░░▒▓█▓▒░▒▓████████▓▒░▒▓████████▓▒░ "
  echo -e "${endColor}\n"
                                                                                                                        
}

function menu(){
  while true;do
    clear
    banner
    echo -e "${BgreenColor}[+]${endColor}${grayColor} You have ${endColor}${BpurpleColor}$(jpgCount)${endColor}${grayColor} wallpapers${endColor}\n"
    echo -e "${BgreenColor}[~]${endColor}${grayColor} What do you want to see?${endColor}"
    echo -e "\t${BpurpleColor}[A]${endColor}${purpleColor}ll${endColor}${grayColor} wallpapers${endColor}"
    echo -e "\t${BblueColor}[S]${endColor}${blueColor}pecific${endColor}${grayColor} wallpaper${endColor}"
    echo -e "\t${BgreenColor}[R]${endColor}${greenColor}ange${endColor}${grayColor} of wallpapers${endColor}"
    echo -e "\t${BredColor}[e]${endColor}${redColor}xit${endColor}\n" 
    echo -ne "${BgrayColor}[${endColor}${yellowColor} SN0WWALL${endColor}${BgrayColor} ]${endColor}${grayColor}:${endColor}${BgrayColor}\$${endColor} "
    read -r option
    case "$option" in
      [A]) all;;
      [S]) specific;;
      [R]) range;;
      [e]) exit 1;;
    esac
  done
}

function all(){
  echo -e "${BgreenColor}[+]${endColor}${grayColor} Showing all wallpapers${endColor}"
  sleep 1
  tput civis
  for file in "$folder"/wall-*.jpg;do
    wallpaper=$(basename "$file")
    echo -e "${BgrayColor}[${endColor}${yellowColor} Showing${endColor}${BpurpleColor} $wallpaper${endColor}${BgrayColor} ]${endColor}"
    sleep 0.5
    kitten icat "$file"
  done
  tput cnorm
}

function specific(){
  while true;do
    echo -e "${greenColor}┌${endColor}${BgrayColor}[${endColor}${yellowColor} type${endColor}${ByellowColor} \"M\"${endColor}${yellowColor} to return to the menu${endColor}${BgrayColor} ]${endColor}"
    echo -ne "${greenColor}└${endColor}${BgrayColor}[${endColor}${BpurpleColor} 01-$(jpgCount)${endColor}${BgrayColor} ]${endColor}${grayColor}:${endColor}${BgrayColor}\$${endColor} " && read -r num
    if [ "$num" == "M" ];then
      menu
    fi
    if ! [[ "$num" =~ ^[0-9]+$ ]]; then
      echo -e "${BredColor}[x]${endColor}${grayColor} Invalid input${endColor}"
      sleep 1
      continue
    fi
    num=$(printf "%02d" "$num")
    kitten icat "$folder/wall-$num.jpg" 2>/dev/null
  done
}

function range(){
  while true;do
    echo -e "${greenColor}┌${endColor}${BgrayColor}[${endColor}${yellowColor} type${endColor}${ByellowColor} \"M\"${endColor}${yellowColor} to return to the menu${endColor}${BgrayColor} ]${endColor}"
    echo -ne "${greenColor}└${endColor}${BgrayColor}[${endColor}${yellowColor} Specify a range${endColor}${BpurpleColor} 01-$(jpgCount)${endColor}${BgrayColor} ]${endColor}${grayColor}:${endColor}${BgrayColor}\$${endColor} " && read num1 num2
    if [ "$num1" == "M" ];then
      menu
    fi
    if ! [[ "$num1" =~ ^[0-9]+$ ]] || ! [[ "$num2" =~ ^[0-9]+$ ]]; then
      echo -e "${BredColor}[x]${endColor}${grayColor} Invalid input${endColor}"
      sleep 1
      continue
    fi
    if [ "$num1" -gt "$num2" ]; then
      echo -e "${BredColor}[x]${endColor}${grayColor} Start must be less than or equal to end${endColor}"
      sleep 1
      continue
    fi
    tput civis
    for ((i = num1; i <= num2; i++));do
      num=$(printf "%02d" "$i")
      file="$folder/wall-$num.jpg"
      wallpaper=$(basename "$file")
      echo -e "${BgrayColor}[${endColor}${yellowColor} Showing${endColor}${BpurpleColor} $wallpaper${endColor}${BgrayColor} ]${endColor}"
      sleep 0.5
      kitty icat "$file"
    done
    tput cnorm
  done
}

menu
