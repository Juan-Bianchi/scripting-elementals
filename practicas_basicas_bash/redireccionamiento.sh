#! /usr/bin/env bash

read -rp "Escribe un numero y yo logueo esa cantidad de veces: " x 

inicio=1
fin="$x"

while ((inicio!=fin)); do
  printf "Imprimo %s veces, contando... %d \n" "$fin" $((inicio++)) >> prueba.txt
done
