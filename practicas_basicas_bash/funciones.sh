#!/usr/bin/env bash

soy_una_funcion_con_rertorno() {
  local soy_una_variable_local=$0

  echo "La variable local tiene el valor $soy_una_variable_local"

  return 0
}

soy_una_funcion_con_rertorno
if [ "$?" -eq 0 ]; then
  echo "Probando \$?, return es 0"
fi

dormir() {
  local opciones_cortas="t:p:vk"
  local opciones_largas="tipo:,periodo:,verbose,kill"

  local salida_getopt_parseada

  if ! salida_getopt_parseada=$(getopt -o "$opciones_cortas" -l "$opciones_largas" -n dormir -- "$@"); then
    echo "Quise usar dormir [-v|--verbose] [-k|--kill] -t|--tipo siesta -p|--periodo 10"
    echo "Parece que tengo insomnio"

    return 1
  fi

  eval set -- "$salida_getopt_parseada"

  local periodo
  local tipo
  local verbose=false
  local mensaje='Sueño: '

  while true; do
    case "$1" in 
      -t|--tipo) mensaje+="$2"; tipo="$2"; shift 2;;
      -p|--periodo) mensaje+="$2 segundos, "; periodo="$2"; shift 2;;
      -v|--verbose) verbose=true; shift;;
      -k|--kill) kill -1 2>/dev/null || true;; 
      --) shift;  break;;
      *) echo "error interno"; return 3 ;;
    esac 
  done

  local pos=("$@")
  $verbose && echo "periodo=$periodo tipo=$tipo pos=${pos[*]}"

  echo "$mensaje" 
  sleep "${periodo}"
}

dormir -p 10 -t "una re siesta" -v

mi_funcion() {                          # Define una función llamada "mi_funcion"
  local short="u:n:vh"                  # Opciones CORTAS para getopt:
                                        #   u:  -> -u requiere argumento (user)
                                        #   n:  -> -n requiere argumento (number)
                                        #   v   -> -v es flag (verbose)
                                        #   h   -> -h es flag (help)

  local long="user:,number:,verbose,help" # Opciones LARGAS:
                                          #   --user    requiere argumento
                                          #   --number  requiere argumento
                                          #   --verbose flag
                                          #   --help    flag

  local parsed                           # Variable para guardar la salida de getopt
  if ! parsed=$(getopt -o "$short" -l "$long" -n mi_funcion -- "$@"); then
    # ^^^^^^^^ Ejecuta GNU getopt:
    # -o "$short"   = define short options
    # -l "$long"    = define long options
    # -n mi_funcion = nombre que saldrá en mensajes de error
    # --            = separa opciones de los argumentos reales
    # "$@"          = argumentos que recibió la función
    #
    # Si getopt encuentra un error de sintaxis, sale con código ≠ 0.
    # El "!" invierte (negación): entra al if si hubo error.
    echo "Uso: mi_funcion [-v|--verbose] -u|--user USR -n|--number N [pos...]"
    return 2                             # Código de salida 2 = uso incorrecto
  fi

  # Reinyecto los args parseados (solo dentro de la función)
  eval set -- "$parsed"
  # ^^^^  Muy importante:
  # getopt devuelve una línea con los argumentos normalizados y un "--" separador.
  # "eval set -- ..." reemplaza los posicionales $1 $2 ... DE LA FUNCIÓN
  # por esa versión ordenada y con quoting correcto.

  local user="" number="" verbose=false  # Variables donde guardaremos los valores
  while true; do                         # Bucle para ir consumiendo $1, $2, ...
    case "$1" in
      -u|--user)   user=$2; shift 2 ;;   # -u/--user <valor> -> guarda en user y
                                         # hace shift 2 (salta opción + argumento)
      -n|--number) number=$2; shift 2 ;; # -n/--number <valor> -> idem
      -v|--verbose) verbose=true; shift ;; # -v/--verbose -> flag; solo shift 1
      -h|--help)   echo "ayuda"; return 0 ;; # help: imprime y sale con OK (0)
      --) shift; break ;;                 # "--" marca fin de opciones; salir del while
      *) echo "error interno"; return 3 ;;# No debería pasar: patrón desconocido
    esac
  done
  local pos=("$@")                       # Lo que queda en "$@" son POSICIONALES
                                         # Los guardamos como array: pos=(...)

  $verbose && echo "user=$user number=$number pos=${pos[*]}"
  # ^^^^^^^^^ Ejecuta el comando que está a la derecha del && SOLO si $verbose
  # es "true". Acá $verbose se usa como comando: "true" devuelve 0 (éxito),
  # "false" devuelve 1 (falso). Si es true, imprime los valores.
}

hasta_aca_llegue() {
  echo "hasta aca llegue"
}

trap hasta_aca_llegue EXIT INT TERM

echo "Antes de morir duermo 10 segundos"
sleep 10
