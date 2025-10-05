#! /usr/bin/env bash

# Listar el nombre de los usuarios y la hora de inicio de sesión, clasificados por tiempo: 
who | awk '{print $3,$1}' | sort
printf "\n"

# Listar los nombres de los usuarios y sus UID (User ID): 
awk -F: '{print $1, $3}' /etc/passwd | sort
printf "\n"

# Listar la línea 30 de un determinado archivo: 
awk 'NR==30' ./prueba.txt
printf "\n"

# Listar las líneas de la 10 a la 20 determinado archivo: 
awk 'NR >= 10 && NR <= 20' ./prueba.txt
printf "\n"

# Para agregar números de línea a un determinado archivo:
awk '{print NR, $0}' prueba.txt > numero_de_linea.txt 

# Para agregar números de línea pero dando formato a la salida: 
awk -F, '{printf "%d - %s \n", NR, $2}' prueba.txt > linea_formateada.txt

# Para tabular un texto (incorporar la sangría de un tabulador a cada una de las líneas): 
awk -F, '{printf "%d\t\t%s\n", NR, $2}' prueba.txt > linea_tabulada.txt

# Para listar los nombres de los usuarios que tienen password: 
awk -F: '$2!="" {printf "Tiene password %s\n", $1}' /etc/passwd
printf "\n"

# Para ver si hay líneas con más de 72 caracteres: 
printf "12345678912345678912345678912345678912345678912345678912345678912345678912" > mas_de_72_c.txt
printf "\n123456" >> mas_de_72_c.txt
printf "\n1234567891234567891234567891234567891234567891234567891234567891234567891245678" >> mas_de_72_c.txt
awk '72 < length($0) {printf "La linea %d tiene %d caracteres\n", NR, length($0)}' ./mas_de_72_c.txt
printf "\n"

# Para contar líneas, palabras y caracteres (similar al comando wc): 
wc -lwc ./prueba.txt
awk '{nc += length($0)+1 ; nw += NF} ; END {printf "  %d  %d %d %s\n", NR, nw, nc, FILENAME}' ./prueba.txt
printf "\n"

# Para listar un archivo de texto en orden inverso: 
awk '{linea[NR]=$0}
      END {for(i=NR; i>0; i--)
              print linea[i]}' ./prueba.txt

# Para contar todas las ocurrencias de cada palabra en un texto: 
awk '{for(i=1; i<=NF; i++)  
        num[$i]++ } 
      END {for(palabra in num) 
              print palabra, num[palabra] 
          }' ./prueba.txt 
