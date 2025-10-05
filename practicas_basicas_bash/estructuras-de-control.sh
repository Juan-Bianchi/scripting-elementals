#!/usr/bin/env bash

var="soy una variable"
VAR="yo soy otra variable"
estoyVacio=""
soyVerdadero=7
soyFalso=0
soyUnaLista=(1 2 3 4)

if [[ $var != "$VAR" ]]; then     # mas seguro, puedo no usar ""
  echo "$var y $VAR no son iguales"
fi

if [ -z "$estoyVacio" ]; then     # con [ ] siempre ""
  echo "La cadena esta vacia"
fi

if ((soyVerdadero)) ; then
  echo "Me encontre una variable en true"
fi

if ((soyFalso)); then
  echo "Nunca voy a entrar aca"
elif ((soyFalso)) ; then
  echo "Aca tampoco voy a entrar"
else echo "Me encontre con un false"
fi

for elemento in "${soyUnaLista[@]}"; do
  echo "Imprimo elemento $elemento"
done

soyElUno=${soyUnaLista[0]}
while [[ "$soyElUno" != 5 ]]; do
  echo "Todavia no soy el 5, soy el $soyElUno"
  ((soyElUno++))
done
echo "Ya soy el $soyElUno"

until [[ "$soyElUno" == 1 ]]; do
  echo "Todavia no vuelvo a ser el uno, soy el $soyElUno"
  ((--soyElUno))
done
  echo "Volvi a ser el $soyElUno"

read -rp "Ingrese un número para probar el case: " x
case "$x" in
  [0-9])        echo "1 dígito" ;;
  [1-9][0-9])   echo "2 dígitos" ;;
  *)            echo "Otra cosa" ;;
esac
