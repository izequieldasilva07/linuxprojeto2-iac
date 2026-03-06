#!/bin/bash

echo "Atualizando sistema..."

apt-get update -y
apt-get upgrade -y

echo "Sistema atualizado com sucesso!!!"

echo "Instalando pacotes..."

apt-get install apache2 -y
apt-get install unzip -y

echo "Pacotes instalados com sucesso!!!"

echo "Baixando e copiando os arquivos da aplicação"

cd /tmp
wget https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip
unzip main.zip
cd linux-site-dio-main
cp -R * /var/www/html/

echo "Finalizado!!!"



