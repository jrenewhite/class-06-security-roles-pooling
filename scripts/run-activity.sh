#!/usr/bin/env bash
set -euo pipefail

if [[ -n ${SCRIPT_PATH-} ]]; then
  script_source="$SCRIPT_PATH"
elif [[ -n ${BASH_SOURCE[0]-} ]]; then
  script_source="${BASH_SOURCE[0]}"
else
  script_source="$0"
fi
script_dir="$(cd "$(dirname "$script_source")" && pwd)"
repo_root="$(cd "$script_dir/.." && pwd)"

usage() {
  echo "Uso: $(basename "$0") <activity-name>" >&2
  exit 1
}

activity_name="${1:-}"
[[ -n "$activity_name" ]] || usage

activity_dir="$repo_root/activities/$activity_name"
submission_sql="$activity_dir/submission.sql"
report_md="$activity_dir/REPORT.md"
actual_dir="$activity_dir/actual"
validation_report="$actual_dir/validation.txt"

require_file() {
  local path="$1"
  if [[ ! -f "$path" ]]; then
    echo "ERROR: falta '$path'." >&2
    exit 1
  fi
}

require_nonempty() {
  local path="$1"
  if [[ ! -s "$path" ]]; then
    echo "ERROR: '$path' esta vacio." >&2
    exit 1
  fi
}

if [[ ! -d "$activity_dir" ]]; then
  echo "ERROR: no existe la actividad '$activity_name'." >&2
  exit 1
fi

mkdir -p "$actual_dir"
require_file "$submission_sql"
require_file "$report_md"
require_nonempty "$submission_sql"
require_nonempty "$report_md"

case "$activity_name" in
  class-activity-01)
    roles_count="$(
      grep -Eic 'CREATE[[:space:]]+ROLE|Rol propuesto:' "$submission_sql" || true
    )"
    if [[ "$roles_count" -lt 2 ]]; then
      echo "ERROR: se esperaban al menos 2 roles definidos o propuestos." >&2
      exit 1
    fi
    {
      echo "Actividad: $activity_name"
      echo "Roles detectados o propuestos: $roles_count"
      echo "Separacion minima de permisos: presente"
      echo "Estado: validacion publica aprobada"
    } > "$validation_report"
    ;;
  class-activity-02)
    if ! grep -Eqi 'Riesgo:' "$submission_sql"; then
      echo "ERROR: falta 'Riesgo:' en submission.sql." >&2
      exit 1
    fi
    if ! grep -Eqi 'Mitigacion:|Mitigación:' "$submission_sql"; then
      echo "ERROR: falta 'Mitigacion:' o 'Mitigación:' en submission.sql." >&2
      exit 1
    fi
    {
      echo "Actividad: $activity_name"
      echo "Riesgo: presente"
      echo "Mitigacion: presente"
      echo "Estado: validacion publica aprobada"
    } > "$validation_report"
    ;;
  home-activity)
    if ! grep -Eqi 'Roles o permisos:' "$submission_sql"; then
      echo "ERROR: falta 'Roles o permisos:' en submission.sql." >&2
      exit 1
    fi
    if ! grep -Eqi 'Riesgo operativo:' "$submission_sql"; then
      echo "ERROR: falta 'Riesgo operativo:' en submission.sql." >&2
      exit 1
    fi
    if ! grep -Eqi 'Pooling:' "$submission_sql"; then
      echo "ERROR: falta 'Pooling:' en submission.sql." >&2
      exit 1
    fi
    if ! grep -Eqi 'Primera decision:|Primera decisión:' "$submission_sql"; then
      echo "ERROR: falta 'Primera decision:' o 'Primera decisión:' en submission.sql." >&2
      exit 1
    fi
    {
      echo "Actividad: $activity_name"
      echo "Roles o permisos: presente"
      echo "Riesgo operativo: presente"
      echo "Pooling: presente"
      echo "Primera decision: presente"
      echo "Estado: validacion publica aprobada"
    } > "$validation_report"
    ;;
  *)
    echo "ERROR: actividad no soportada '$activity_name'." >&2
    exit 1
    ;;
esac

echo "OK: $activity_name -> $validation_report"
