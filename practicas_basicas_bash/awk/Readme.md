# AWK - Guía de Referencia

## Estructura Básica de AWK

```awk
BEGIN {
	acciones
}

/patron regexp/ {
	acciones
	acciones
}
/patron2/ {
	acciones
	if ( match( var, varPatron ) )

	if ( var ~ /patron3/ )
}
condicion booleana {
	FS=","
	acciones
}
{
	acciones
	acciones >> varNombreArchivo
}
END {
	acciones
}
```

## Ejemplos de Uso

### Ejemplo 1: Formateo con delimitador
```bash
awk -F";" 'BEGIN {
	OFS="|"
} 
{ 
	print NR,$1,$2,$3,$4
}' articulos.txt | more
```

### Ejemplo 2: Filtrado con expresión regular
```bash
awk -F";" '$2 ~ /cm/ { print $0 }' articulos.txt
```

### Ejemplo 3: Redirección a archivos
```bash
awk -F";" '{ print $0 >> $4".txt" }'
```

## Caracteres de Fin de Línea

- `\n` - UNIX
- `\r` - MAX
- `\r\n` - DOS

## Arrays Asociativos en AWK

Los arrays en AWK pueden usar índices numéricos o cadenas de texto (arrays asociativos).

### Sintaxis Básica
```awk
arr[n] = "valor"
```

### Ejemplo con índices numéricos
```
idx  valor
0    val1
1    val2
2    val3
```

### Ejemplo con índices asociativos
```
idx 	valor
rojo	red
verde	green
azul	blue
```

Acceso: `arr["azul"] == "blue"`

### Ejemplo Práctico: Contador de Palabras
```bash
PALABRAS=`awk '{
  for( i = 1; i <= NF; i++ )
    palabras[ $i ]++
}
END {
  for ( pal in palabras )
    print palabras[pal],pal
}' palabras.txt | sort -n`
```

Este script cuenta la frecuencia de cada palabra en el archivo y la ordena por número de apariciones.
