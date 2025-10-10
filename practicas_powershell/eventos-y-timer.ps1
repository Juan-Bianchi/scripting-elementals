New-Object Timers.Timer | Get-Member -Type Event | Select Name

# Name 
# -----
# Disposed
# Elapsed

#Ejemplo de uso:
$timer = New-Object Timers.Timer
$timer2 = New-Object Timers.Timer
$timer3 = New-Object Timers.Timer

# Tener en cuenta que es posible que sea necesario utilizar el scope globlar si se controlara por fuera
$global:repeticiones = 1

$action = {
  write-host "$repeticiones, Timer Elapse Event: $(get-date -Format 'HH:mm:ss')"
  $repeticiones++
}

$timer.Interval = 1000   # un segundo
$timer2.Interval = 2000
$timer3.Interval = 3000

Register-ObjectEvent -InputObject $timer -EventName elapsed -SourceIdentifier timer1seg -Action $action
Register-ObjectEvent -InputObject $timer2 -EventName elapsed -SourceIdentifier timer2seg -Action $action
Register-ObjectEvent -InputObject $timer3 -EventName elapsed -SourceIdentifier timer3seg -Action $action

$timer.start()
$timer2.start()
$timer3.start()

Start-Sleep 9

# detener timers
$timer.Stop(); $timer2.Stop(); $timer3.Stop()

# desregistrar por nombre, sin romper si ya no existe
Unregister-Event -SourceIdentifier 'timer1seg' -ErrorAction SilentlyContinue
Unregister-Event -SourceIdentifier 'timer2seg' -ErrorAction SilentlyContinue
Unregister-Event -SourceIdentifier 'timer3seg' -ErrorAction SilentlyContinue

# limpiar eventos encolados
Get-Event -SourceIdentifier 'timer1seg' -ErrorAction SilentlyContinue | Remove-Event
Get-Event -SourceIdentifier 'timer2seg' -ErrorAction SilentlyContinue | Remove-Event
Get-Event -SourceIdentifier 'timer3seg' -ErrorAction SilentlyContinue | Remove-Event

# liberar recursos
$timer.Dispose(); $timer2.Dispose(); $timer3.Dispose()
