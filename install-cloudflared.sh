#!/bin/bash
set -euo pipefail

UrlCloudflaredGPG="https://pkg.cloudflare.com/cloudflare-main.gpg"
UrlCloudflaredRepo="https://pkg.cloudflare.com/cloudflared"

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
