# Para obtener todos los cdmlets registrados en el shell de comandos 
# Get-Command 

# Muestra la ayuda de un cmdlet. Ejemplo: 
# Get-Help 

# Muestra la ayuda de Get-Command 
# Get-Help Get-Command 

# Muestra la ayuda detallada de Get-ChildItem 
# Get-Help Get-ChildItem -detailed 

# Muestra la ayuda de Select-String en Internet 
# Get-Help Select-String -online 

# Actualiza la ayuda. 
# Update-Help 

# Muestra las propiedades, métodos y eventos de un tipo de objeto. Ejemplo de uso: 
# Get-Member 
 
# En este caso mostrará información acerca de las clases System.IO.DirectoryInfo y System.IO.FileInfo, que son los tipos de objetos que devuelve Get-ChildItem. 
# Get-ChildItem | Get-Member 

# Muestra el contenido de un directorio. 
# Get-ChildItem 

# Muestra los procesos que están corriendo actualmente en el sistema. 
# Get-Process 

# Muestra contadores de performance (uso de la red, uso del procesador, uso de memoria, etc.) del equipo local o de un equipo remoto. 
# Get-Counter 

# Hace una pausa de 10 segundos. 
# Start-Sleep -Seconds 10 

# Muestra un mensaje por pantalla. 
# Write-Output 

# Lee una línea de entrada de la consola. 
# Read-Host 

# Termina el script actual o la sesión de PowerShell. 
# Exit 

# Obtiene un objeto con la información del host. Con este objeto se puede verificar la versión de PowerShell. 
# Get-host  

# Obtiene una lista con el comando equivalente en bash
# Get-Alias

#Invocacion de metodos via pipe (mato al proceso notepad)
Get-Process | Where-Object Name -Match notep* | ForEach-Object {$_.Kill()}

# simil find 
Get-ChildItem -Path "./" -Recurse -Filter "hello*"


