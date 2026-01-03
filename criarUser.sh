#!/bin/bash

echo "Criando Usuarios"

for i in {10..15}
do
  useradd -m -c "Convidado Random" -s /bin/bash guest$i
  echo "guest$i:senha123" | chpasswd
  passwd -e guest$i
  echo "Usuario guest$i criado"
done

echo "Finalizado"
