#!/bin/bash
set -euo pipefail

UrlCloudflaredGPG="https://pkg.cloudflare.com/cloudflare-main.gpg"
UrlCloudflaredRepo="https://pkg.cloudflare.com/cloudflared"

Underline="\033[4m"
Reset="\033[0m"
CBK="\033[1;30m"  #010101 Black
CBBK="\033[1;90m" #808080 Bright Black
CW="\033[1;37m"   #cccccc White
CBW="\033[1;97m"  #ffffff Bright White
CR="\033[1;31m"   #de382b Red
CG="\033[1;32m"   #39b54a Green
CB="\033[1;34m"   #006fb8 Blue
CY="\033[1;33m"   #ffc706 Yellow
CM="\033[1;35m"   #762671 Magenta
CC="\033[1;36m"   #2cb5e9 Cyan
CBR="\033[1;91m"  #ff0000 Bright Red
CBG="\033[1;92m"  #00ff00 Bright Green
CBB="\033[1;94m"  #0000ff Bright Blue
CBY="\033[1;93m"  #ffff00 Bright Yellow
CBM="\033[1;95m"  #ff00ff Bright Magenta
CBC="\033[1;96m"  #00ffff Bright Cyan

MsgCloudflareGPG="$CBB[INFO]$CBY - Adicionando chave GPG do Cloudflare...$Reset\n"
MsgCloudflareRepo="$CBB[INFO]$CBY - Adicionando repositório do Cloudflare...$Reset\n"
MsgCloudflareInstall="$CBB[INFO]$CBY - Instalando Cloudflared...$Reset\n"

# Chave GPG
printf "$MsgCloudflareGPG"
install -m 0755 -d /etc/apt/keyrings
wget -qO- "$UrlCloudflaredGPG" | gpg --dearmor -o /etc/apt/keyrings/cloudflare-main.gpg

# Repositório
printf "$MsgCloudflareRepo"
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/cloudflare-main.gpg] $UrlCloudflaredRepo any main" \
	>/etc/apt/sources.list.d/cloudflare.list

# Instalação
printf "$MsgCloudflareInstall"
apt-get update >/dev/null && apt-get install -y cloudflared
