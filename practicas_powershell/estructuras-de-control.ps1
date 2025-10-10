$soy_una_variable = "soy una variable"
$soy_otra_variable = "soy otra variable"
$estoy_vacio = ""
$soy_una_lista = (1, 2, 3, 4)

if ($soy_una_variable -eq $soy_otra_variable) {
  write-host "${soy_una_variable} y $soy_otra_variable son iguales"
} else {
  write-host "$soy_una_variable y $soy_otra_variable no son iguales"
}

if ($estoy_vacio.Lenght -lt 1) {
  write-host "Estoy vacio"
}

if ($true) {
  write-host "soy verdadero"
}

if ($false) {
  write-host "Aca no voy a entrar"
} elseif ($false) {
  write-host "Aca tampoco voy a entrar"
} else {
  write-host "Soy falso"
}

ForEach ($numero in $soy_una_lista) {
  write-host "Imprimo elemento $numero"
}

for ($i=0; $i -lt 4; $i++) {
    write-host "Imprimo elemento $($soy_una_lista[$i])"
}

$soy_el_uno = $soy_una_lista[0]

while ($soy_el_uno -ne 5) {
  write-host "Todavia no soy el 5, soy el ${soy_el_uno}"
  $soy_el_uno++
}
write-host "Ahora si soy $soy_el_uno"


do {
  write-host "Todavia no soy el 1, soy el ${soy_el_uno}"
  $soy_el_uno--
} while ($soy_el_uno -gt 1)
write-host "Ahora si soy $soy_el_uno"

# En esta switch evalua todas las opciones
$day = 3
switch ($day) {
  0 {write-host "Sunday"}
  1 {write-host "Monday"}
  2 {write-host "Tuesday"}
  3 {write-host "Wednesday"}
  4 {write-host "Thursday"}
  5 {write-host "Friday"}
  6 {write-host "Saturday"}
}

$message = "Warning - we are using a wildcard!!"
switch -wildcard ($message) {
  "Error*" {write-Error -message $message
  break }
  "Warning*" {write-warning -message $message
  break }
  default {write-información -message $message}
}

