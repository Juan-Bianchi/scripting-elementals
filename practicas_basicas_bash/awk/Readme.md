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
