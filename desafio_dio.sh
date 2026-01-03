#!/bin/bash

echo "Criando diretorios"
mkdir publico adm ven sec

echo "Criando grupos"
groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "Criando usuarios"
useradd carlos -m -c "Carlos_ADM" -s /bin/bash  -G GRP_ADM
echo "carlos:123" | chpasswd
passwd carlos -e

useradd maria -m -c "Maria-ADM" -s /bin/bash -G GRP_ADM
echo "maria:123" | chpasswd 
passwd maria -e

useradd joao  -m -c "Joao-ADM"  -s /bin/bash -G GRP_ADM 
echo "joao:123" | chpasswd
passwd joao -e

echo "Alterando grupo do diretorio e ajustando permissoes"
chown root:GRP_ADM adm
chmod 770 adm

echo "Criando usuarios"
useradd debora  -m -c "Debora_VEN" -s /bin/bash  -G GRP_VEN
echo "debora:123" | chpasswd
passwd debora -e

useradd sebastiana  -m -c "Sebastiana_VEN" -s /bin/bash  -G GRP_VEN
echo "sebastiana:123" | chpasswd
passwd sebastiana -e

useradd roberto  -m -c "Roberto_VEN" -s /bin/bash  -G GRP_VEN
echo "roberto:123" | chpasswd
passwd roberto -e

echo "Alterando grupo do diretorio e ajustando permissoes"
chown root:GRP_VEN ven
chmod 770 ven

echo "Criando usuarios"
useradd josefina  -m -c "Josefina_SEC" -s /bin/bash  -G GRP_SEC
echo "josefina:123" | chpasswd
passwd josefina -e

useradd amanda  -m -c "Amanda_SEC" -s /bin/bash  -G GRP_SEC
echo "amanda:123" | chpasswd
passwd amanda -e

useradd rogerio  -m -c "Rogerio_SEC" -s /bin/bash  -G GRP_SEC
echo "rogerio:123" | chpasswd
passwd rogerio -e

echo "Alterando grupo do diretorio e ajustando permissoes"
chown root:GRP_SEC sec
chmod 770 sec

chmod 777 publico

echo "Fim ..."
