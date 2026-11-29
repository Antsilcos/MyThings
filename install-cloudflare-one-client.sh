#!/bin/bash
set -euo pipefail

UrlCloudflareOCGPG="https://pkg.cloudflareclient.com/pubkey.gpg"
UrlCloudflareOCRepo="https://pkg.cloudflareclient.com/"

Reset="\033[0m"
CBB="\033[1;94m" #0000ff Bright Blue
CBY="\033[1;93m" #ffff00 Bright Yellow

MsgCloudflareOCGPG="$CBB[INFO]$CBY - Adicionando chave GPG do Cloudflare...$Reset\n"
MsgCloudflareOCRepo="$CBB[INFO]$CBY - Adicionando repositório do Cloudflare...$Reset\n"
MsgCloudflareOCInstall="$CBB[INFO]$CBY - Instalando Cloudflared...$Reset\n"

# Chave GPG
printf "$MsgCloudflareOCGPG"
install -m 0755 -d /etc/apt/keyrings
wget -qO- "$UrlCloudflareOCGPG" | gpg --dearmor -o /etc/apt/keyrings/cloudflare-one-client.gpg

# Repositório
printf "$MsgCloudflareOCRepo"
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/cloudflare-one-client.gpg] $UrlCloudflareOCRepo $(lsb_release -cs) main" \
	>/etc/apt/sources.list.d/cloudflare-one-client.list

# Instalação
printf "$MsgCloudflareOCInstall"
apt-get update >/dev/null && apt-get install -y cloudflare-warp
