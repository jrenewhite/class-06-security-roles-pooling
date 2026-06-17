Param(
  [Parameter(Position = 0)]
  [string]$ActivityName
)

function Show-Usage {
  Write-Host "Uso: .\scripts\run-activity.ps1 <activity-name>" -ForegroundColor Red
  throw "Falta el nombre de la actividad."
}

if (-not $ActivityName) {
  Show-Usage
}

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Resolve-Path (Join-Path $ScriptDir '..')
$ActivityDir = Join-Path $RepoRoot "activities/$ActivityName"
$SubmissionSql = Join-Path $ActivityDir 'submission.sql'
$ReportMd = Join-Path $ActivityDir 'REPORT.md'
$ActualDir = Join-Path $ActivityDir 'actual'
$ValidationReport = Join-Path $ActualDir 'validation.txt'

function Require-File {
  param([string]$Path)
  if (-not (Test-Path $Path -PathType Leaf)) {
    throw "ERROR: falta '$Path'."
  }
}

function Require-NonEmpty {
  param([string]$Path)
  if (-not ((Get-Item $Path).Length -gt 0)) {
    throw "ERROR: '$Path' esta vacio."
  }
}

if (-not (Test-Path $ActivityDir -PathType Container)) {
  throw "ERROR: no existe la actividad '$ActivityName'."
}

try {
  New-Item -ItemType Directory -Force -Path $ActualDir | Out-Null
  Require-File $SubmissionSql
  Require-File $ReportMd
  Require-NonEmpty $SubmissionSql
  Require-NonEmpty $ReportMd

  switch ($ActivityName) {
    'class-activity-01' {
      $roles = (Select-String -Path $SubmissionSql -Pattern 'CREATE\s+ROLE|Rol propuesto:' -AllMatches).Count
      if ($roles -lt 2) {
        throw "ERROR: se esperaban al menos 2 roles definidos o propuestos."
      }
      @(
        "Actividad: $ActivityName"
        "Roles detectados o propuestos: $roles"
        "Separacion minima de permisos: presente"
        "Estado: validacion publica aprobada"
      ) | Set-Content -Encoding UTF8 $ValidationReport
    }
    'class-activity-02' {
      if (-not (Select-String -Path $SubmissionSql -Pattern 'Riesgo:' -Quiet)) {
        throw "ERROR: falta 'Riesgo:' en submission.sql."
      }
      if (-not (Select-String -Path $SubmissionSql -Pattern 'Mitigacion:|Mitigación:' -Quiet)) {
        throw "ERROR: falta 'Mitigacion:' o 'Mitigación:' en submission.sql."
      }
      @(
        "Actividad: $ActivityName"
        "Riesgo: presente"
        "Mitigacion: presente"
        "Estado: validacion publica aprobada"
      ) | Set-Content -Encoding UTF8 $ValidationReport
    }
    'home-activity' {
      if (-not (Select-String -Path $SubmissionSql -Pattern 'Roles o permisos:' -Quiet)) {
        throw "ERROR: falta 'Roles o permisos:' en submission.sql."
      }
      if (-not (Select-String -Path $SubmissionSql -Pattern 'Riesgo operativo:' -Quiet)) {
        throw "ERROR: falta 'Riesgo operativo:' en submission.sql."
      }
      if (-not (Select-String -Path $SubmissionSql -Pattern 'Pooling:' -Quiet)) {
        throw "ERROR: falta 'Pooling:' en submission.sql."
      }
      if (-not (Select-String -Path $SubmissionSql -Pattern 'Primera decision:|Primera decisión:' -Quiet)) {
        throw "ERROR: falta 'Primera decision:' o 'Primera decisión:' en submission.sql."
      }
      @(
        "Actividad: $ActivityName"
        "Roles o permisos: presente"
        "Riesgo operativo: presente"
        "Pooling: presente"
        "Primera decision: presente"
        "Estado: validacion publica aprobada"
      ) | Set-Content -Encoding UTF8 $ValidationReport
    }
    default {
      throw "ERROR: actividad no soportada '$ActivityName'."
    }
  }
  Write-Host "OK: $ActivityName -> $ValidationReport"
}
catch {
  Write-Host $_.Exception.Message -ForegroundColor Red
  throw
}
