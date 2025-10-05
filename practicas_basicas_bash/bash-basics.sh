#! /usr/bin/env bash

cat /etc/passwd | grep Daemon | cut -d: -f1

find /proc -name sys 2>errores.txt
find /proc -name sys 2>/dev/null
find /proc -name "error*" > errores.txt 2>&1 # termino mandando las entradas normales tambien al archivo

nslookup google.com

echo google.com > buscar.txt
echo clarin.com >> buscar.txt
echo noexistoman.com >> buscar.txt

nslookup < buscar.txt