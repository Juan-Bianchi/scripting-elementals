# Listas

$soy_un_tipo_de_lista = @()
$soy_un_tipo_de_lista += 1
$soy_un_tipo_de_lista += 2
$soy_un_tipo_de_lista += (3..10)


ForEach ($valor in $soy_un_tipo_de_lista) {
  write-host "Elemento: $valor"
}


$soy_otro_tipo_de_lista = New-Object System.Collections.ArrayList
[void] $soy_otro_tipo_de_lista.add('Argentina')
[void] $soy_otro_tipo_de_lista.add('Brasil')
[void] $soy_otro_tipo_de_lista.add(22)
[void] $soy_otro_tipo_de_lista.add($true)

write-host "Hay $soy_otro_tipo_de_lista.Count elementos"
foreach($elemento in $soy_otro_tipo_de_lista) {
  write-host $elemento
}

# Hash table
$soy_una_hash_table_vacia=@{}
$soy_una_hash_table_con_elem=@{SO="sistemas operativos"; CP="compiladores"; BD="base de datos"}

$soy_una_hash_table_con_elem.add("PR1", "progamacion 1")
write-host $soy_una_hash_table_con_elem["PR1"]
$soy_una_hash_table_con_elem.remove("PR1")
foreach($elemento in $soy_una_hash_table_con_elem) {
  write-host $elemento
}
