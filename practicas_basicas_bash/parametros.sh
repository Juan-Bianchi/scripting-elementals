#!/usr/bin/env bash 

echo "Empieza script para probar parametros"
echo "P #0 (nombre del ejecutable): $0"
echo "P #1: $1"
echo "P #2: $2"
echo "P #3: $3"
echo "P #4: $4"
echo "P #5: $5"
echo "P #6: $6"
echo "P #7: $7"
echo "P #8: $8"
echo "P #9: $9"
echo "P #10: ${10}"
echo "Toda la llamada de parametros (\$*): $*"
echo "Lista de parametros, sin nombre del ejecutable (\$@):" "$@"
echo "Cantidad de parametros (\$#): $#"
echo "Process ID del interprete del shell \$\$: $$"
# Captura el valor de retorno del último comando ejecutado (echo anterior)
result=$?
echo "Valor de retorno del ultimo comando ejecutado (\$?): $result"

#script de prueba: ./parametros.sh 55 hola aca vamos a poner muchos parametros si si
# cat ./parametros
