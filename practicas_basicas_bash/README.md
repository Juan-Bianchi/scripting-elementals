# 🐧 Guía de Práctica: Comandos Shell GNU/Linux

[![Shell](https://img.shields.io/badge/Shell-GNU%2FLinux-brightgreen)](https://www.gnu.org/software/bash/)
[![License](https://img.shields.io/badge/License-Educational-blue)](https://unlam.edu.ar)

Esta guía completa te ayudará a dominar los comandos fundamentales de **GNU/Linux** y los conceptos esenciales del sistema operativo. Cada sección incluye ejercicios prácticos diseñados para reforzar tu aprendizaje.

## 📋 Índice
- [Usuarios](#usuarios)
- [Ayuda](#ayuda)
- [Teclado / Terminales](#teclado--terminales)
- [Directorios](#directorios)
- [Archivos](#archivos)
- [Permisos](#permisos)
- [Filtros](#filtros)
- [Variables de entorno](#variables-de-entorno)

---

## Usuarios
1. ¿Qué es la cuenta de **súper usuario** (`root`) y para qué se utiliza?
2. Ingresar al sistema como **root** y realizar:
   - `adduser <apellido>`
   - `passwd <apellido>`
   - `logout`
3. Explicar qué hacen estos comandos y qué archivos modifican en `/etc`.
4. Ejecutar `cat /etc/passwd | more` y analizar los archivos modificados.
5. ¿Dónde se encuentran los comandos usados en los puntos anteriores?

## Ayuda
- ¿Cómo ver la información de un comando?
- ¿Cómo buscar una palabra clave en el manual?
- ¿Cómo salir del manual?
- ¿Cómo buscar una palabra clave en todas las páginas del manual?
- ¿Qué sucede al ejecutar:
  - `man`
  - `man cp`
  - `man printf`
  - `man 3 printf`
- ¿Qué muestra `whereis cd`? ¿Y `whatis cd`?
- Diferencias entre `whereis` y `find`.
- ¿Qué hace `/usr/sbin/makewhatis`?

## Teclado / Terminales
- ¿Qué sucede al usar el tabulador (`<tab>`) para autocompletar?
- Diferencias entre `who` y `who am i`.

## Directorios
- ¿Para qué sirve `cd`? Probar:
  - `cd /`, `cd`, `cd -`, `cd /etc`, `cd..`, `cd ..`, `cd ~/`
- Diferencia entre **path absoluto** y **relativo**.
- ¿Qué hacen `cd ~` y `cd -`? Diferencia con `cd ..`.
- Comandos para crear y borrar directorios. ¿Qué pasa si el directorio no está vacío?
- ¿Qué significa `./`?
- ¿Cómo moverse entre directorios sin el path completo?
- Contenido de directorios importantes: `/boot`, `/dev`, `/bin`, `/etc`, `/usr`, `/sbin`, `/root`, `/etc/rc.d`, `/proc`, `/mnt`, `/usr/bin`, `/usr/sbin`, `/var`, `/tmp`.

## Archivos
- ¿Qué hacen los comandos `cp`, `mv`, `rm`, `rcp`, `rsh`, `scp`, `ssh`?
- ¿Cómo concatenar archivos?
- Analizar la salida de `ls -l /tmp`.
- ¿Para qué sirve `touch`?

## Permisos
- ¿Qué significan los caracteres de permisos en `ls -l`?
- ¿Cómo se asignan y cambian los permisos? ¿Qué son owner y group?
- ¿Cómo cambiar permisos con valores octales?
- Significado de permisos en directorios.

## Filtros
- Diferencias entre `more`, `less` y `cat`. Ejemplos.
- Diferencia entre `tail` y `head`.
- Uso de `wc` y sus parámetros `-c`, `-l`, `-w`.
- ¿Qué hacen `uniq` y `grep`? Ejemplos de uso de `grep`.

## Variables de entorno
- ¿Qué son y para qué sirven?
- Explicar variables: `HOME`, `LOGNAME`, `PATH`, `HOSTNAME`, `IFS`.
- Comando para ver variables.
- Crear una variable de entorno `HOLA` con el mensaje "Hola mundo".
- ¿Para qué sirve `PATH`? ¿Qué pasa si un comando no está en el `PATH`?

---

> **Sugerencia:** Responde cada pregunta con ejemplos y explicaciones claras. Utiliza bloques de código para comandos y salidas.
