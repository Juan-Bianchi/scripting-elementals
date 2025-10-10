[CmdletBinding()]
Param(
  [Parameter(Mandatory=$true)]
  [ValidateRange(1,10)]
  [int] $nota,

  [Parameter(Mandatory=$true)]
  [ValidateSet("Bien", "Regular", "Mal")]
  [string] $detalle
)
  
Write-host "Tu nota es un $nota, $detalle"
#tiene scope ggobal
function  global:Get-Multiplicacion() {
  [CmdletBinding()]
  param(
    [Parameter(Mandatory=$true, ValueFromPipeline)]
    [ValidateScript({ $_ -gt 0})]
    [int] $nota,

    [Parameter(Mandatory=$true)]
    [int] $mult
  )
  #tiene sope local
  begin {
    $local:resultado=0
  }
  process {
    if ($resultado -eq 0) {
      $resultado = $nota * $mult
    } else {
      $resultado = $resultado * $mult
    }
  }
  end {
    write-host "El resultado de la multiplicacion es $resultado"
    return $resultado
  }
}

$nota | Get-Multiplicacion -mult 6
