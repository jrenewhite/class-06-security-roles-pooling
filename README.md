# Clase 06 - Seguridad, roles, pooling y operación

Repositorio student-facing de la sexta sesión de **Sistemas Avanzados de Bases de Datos**.

## Objetivo de la clase

En esta sesión vamos a trabajar una idea muy práctica:

**operar una base no es solo correr queries.**

También implica pensar en:

- quién accede
- qué permisos tiene
- por qué no todo usuario debe poder todo
- cómo evitar sobrecarga innecesaria de conexiones
- cómo reducir riesgo operativo desde temprano

## Qué incluye este repo

- `slides/session.pdf`: material publicado para alumnos
- `demo/`: escenario guiado para roles, permisos y pooling
- `activities/`: dos actividades de clase y una actividad de casa
- `scripts/`: validación pública y utilidades del entorno
- `docs/evaluation-check.md`: conexión entre resultados, procedimiento y pregunta oral
- `diagrams/`: espacio para apoyo visual publicable si hiciera falta

## Quick Start para Windows

La forma recomendada es usar **VS Code + Dev Containers + Docker Desktop**.

### Prerrequisitos

- Docker Desktop abierto
- VS Code
- extensión `Dev Containers`
- Git

### Flujo recomendado

1. Clona el repositorio.
2. Ábrelo en VS Code.
3. Ejecuta `Dev Containers: Reopen in Container`.
4. Espera a que arranquen `postgres`, `workspace` y `adminer`.
5. Abre una terminal dentro del devcontainer.
6. Si limpiaste la pantalla, corre `connection-info`.
7. Lee `demo/walkthrough.md`.
8. Completa en este orden:
   - `class-activity-01`
   - `class-activity-02`
   - `home-activity`
9. Valida con `check class-activity-01`, `check class-activity-02`, `check home-activity` o `check all`.

## Extensiones útiles dentro del devcontainer

El devcontainer instala:

- PostgreSQL Client
- Rainbow CSV
- PowerShell
- Markdown All in One
- Docker

## Comandos recomendados dentro del devcontainer

```bash
connection-info
check class-activity-01
check class-activity-02
check home-activity
check all
```

Dentro del devcontainer normalmente no necesitas `up`.

## Comandos útiles fuera del devcontainer

Bash:

```bash
./scripts/session.sh up
./scripts/session.sh reset
./scripts/session.sh seed
./scripts/session.sh psql
./scripts/session.sh test
./scripts/run-activity.sh class-activity-01
./scripts/run-activity.sh class-activity-02
./scripts/run-activity.sh home-activity
./scripts/run-all.sh
```

PowerShell:

```powershell
.\scripts\session.ps1 up
.\scripts\session.ps1 reset
.\scripts\session.ps1 seed
.\scripts\session.ps1 psql
.\scripts\session.ps1 test
.\scripts\run-activity.ps1 class-activity-01
.\scripts\run-activity.ps1 class-activity-02
.\scripts\run-activity.ps1 home-activity
.\scripts\run-all.ps1
```

## Datos de conexión

PostgreSQL corre con:

- usuario: `developer`
- password: `developer`
- base de datos: `advanced_databases`

Dentro del devcontainer:

- host: `postgres`
- port: `5432`

Desde Windows o desde cualquier cliente fuera del contenedor:

- host: `localhost`
- port: `5432`

## Cliente web opcional

Si la extensión de PostgreSQL no conecta, usa Adminer:

- URL: `http://localhost:8080`
- sistema: `PostgreSQL`
- servidor: `postgres`
- usuario: `developer`
- password: `developer`
- base de datos: `advanced_databases`

## Qué archivos debes editar

- `activities/class-activity-01/submission.sql`
- `activities/class-activity-01/REPORT.md`
- `activities/class-activity-02/submission.sql`
- `activities/class-activity-02/REPORT.md`
- `activities/home-activity/submission.sql`
- `activities/home-activity/REPORT.md`

## Qué entregar

Para cada actividad:

- `submission.sql`
- `REPORT.md`

La validación pública también genera evidencia en:

- `activities/<activity>/actual/validation.txt`

## Cómo funciona la evaluación de actividades

Cada actividad evaluada usa:

- Resultados: 4 puntos
- Procedimiento: 2 puntos
- Pregunta oral: 2 puntos
- Total: 8 puntos

En Clase 06, **resultados** significa que tu entrega:

- existe
- tiene la estructura mínima
- separa roles, permisos o riesgos con claridad suficiente
- pasa la validación pública

## Qué valida el script

El script revisa cosas formales, por ejemplo:

- que exista `submission.sql`
- que exista `REPORT.md`
- que no estén vacíos
- que aparezcan roles, riesgo, mitigación o secciones obligatorias
- que la estructura mínima coincida con la intención de la actividad

## Qué no valida el script

El script no decide si tu diseño es la mejor política posible.

No valida automáticamente:

- si tus permisos son los más elegantes
- si tu separación de roles es la mejor posible
- si de verdad el pooling sería o no la mejor prioridad

Eso lo revisa el instructor.

## Proyecto final en esta clase

Clase 06 **no** hace checkpoint formal.

Solo deja un recordatorio breve: para **Clase 08** deberás llegar con:

- problema resumido
- alcance elegido
- entidades principales
- relaciones principales
- 5 reglas de negocio
- diagrama o esquema lógico inicial
- 2 consultas relevantes
- 1 decisión técnica importante
- 1 riesgo o duda

## Troubleshooting

### No veo datos de conexión en la terminal

Corre:

```bash
connection-info
```

### La extensión de PostgreSQL no conecta

Usa Adminer en `http://localhost:8080`.

### El script marca error

Revisa que tu `submission.sql` y tu `REPORT.md` incluyan las secciones mínimas pedidas por la actividad.

### El stack no arranca

- confirma que Docker Desktop esté abierto
- revisa si el puerto `5432` ya está ocupado por otro stack
- prueba `./scripts/session.sh reset`

## IA responsable

La IA puede ayudarte a ordenar ideas o revisar redacción.

Pero sigue siendo tu responsabilidad:

- decidir qué roles separar
- justificar permisos
- explicar un riesgo operativo
- responder preguntas orales
