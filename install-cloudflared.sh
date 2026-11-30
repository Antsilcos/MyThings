#!/bin/bash
set -euo pipefail

UrlCloudflaredGPG="https://pkg.cloudflare.com/cloudflare-main.gpg"
UrlCloudflaredRepo="https://pkg.cloudflare.com/cloudflared"

Reset="\033[0m"
CBB="\033[1;94m" #0000ff Bright Blue
CBY="\033[1;93m" #ffff00 Bright Yellow

MsgCloudflaredGPG="$CBB[INFO]$CBY - Adicionando chave GPG do Cloudflare...$Reset\n"
MsgCloudflaredRepo="$CBB[INFO]$CBY - Adicionando repositório do Cloudflare...$Reset\n"
MsgCloudflaredInstall="$CBB[INFO]$CBY - Instalando Cloudflared...$Reset\n"

# Chave GPG
printf "$MsgCloudflaredGPG"
install -m 0755 -d /etc/apt/keyrings
wget -qO- "$UrlCloudflaredGPG" | gpg --dearmor -o /etc/apt/keyrings/cloudflare-main.gpg

# Repositório
printf "$MsgCloudflaredRepo"
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/cloudflare-main.gpg] $UrlCloudflaredRepo any main" \
	>/etc/apt/sources.list.d/cloudflare.list

# Instalação
printf "$MsgCloudflaredInstall"
apt-get update >/dev/null && apt-get install -y cloudflared
