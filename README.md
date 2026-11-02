# IMO System · Math Olympiad Portal

A math olympiad management and reporting application built with **Flutter, FastAPI, and MySQL**. It brings competition editions, national delegations, participants, problems, solutions, scores, and awards into a relational database with a web interface for administration and results.

The application interface and domain field names are primarily in Spanish. This repository is a development prototype; see the [current limitations](#current-limitations) before using it beyond local development.

## Features

- **Competition management:** API operations for countries, cities, schools, editions, participants, tutors, delegation leaders, delegations, registrations, topics, problems, solutions, scores, awards, and users.
- **Flutter administration:** create, list, and delete countries and editions; browse participants by edition; enter and update scores with a 0–7 check in the UI.
- **Reports:** participants by edition, scores by participant, edition rankings, problems by topic and edition, delegations by country, problem solutions, and awards by edition.
- **Visualizations:** results tables, country score bar charts, topic distribution charts, and expandable solutions.
- **Database logic:** transactional CRUD procedures, seven reporting views, and triggers that record changes in an audit log. Rankings use SQL window functions to preserve ties within each edition.
- **User roles:** `admin`, `coordinador`, and `estudiante`, with account-state and role checks on protected API operations.

## Architecture and stack

```mermaid
flowchart TD
    A["Flutter UI"]
    B["Provider / Services"]
    C["Dio HTTP Client"]
    D["FastAPI / Pydantic"]
    E["MySQL Connector/Python"]
    F[("MySQL 8 / InnoDB")]

    subgraph DB["Database Layer"]
        G["Tables"]
        H["Stored Procedures"]
        I["Views"]
        J["Audit Triggers"]
    end

    A --> B
    B --> C
    C -->|"HTTP / JSON"| D
    D --> E
    E --> F
    F --- G
    F --- H
    F --- I
    F --- J
```

The Flutter client uses Material 3, Provider for state, GoRouter for navigation, SharedPreferences for local session data, and fl_chart for charts. The backend uses python-dotenv for database configuration. Writes call stored procedures; reads query tables or reporting views.

## Repository layout

```text
math-olympiad-website/
├── backend/                         # Backend used by this guide
│   ├── main.py                      # FastAPI routes, login, roles, reports
│   ├── models.py                    # Pydantic request models
│   ├── database.py                  # Connection and query helpers
│   ├── hasher.py                    # Demo password hash utility
│   ├── last_curls.txt               # Manual API request examples
│   └── database/
│       ├── 0_setup.sql              # Application database account and grants
│       ├── 1_testprimero.sql        # Schema and tables (destructive reset)
│       ├── 2_viewscheck.sql         # Reporting views
│       ├── 3_transaction.sql        # CRUD stored procedures
│       ├── 4_audits.sql             # Audit procedure and triggers
│       ├── 5_newinserts.sql         # Demo data
│       ├── der.mwb                  # MySQL Workbench model
│       └── der.png                  # Entity–relationship diagram
└── finalBdd/imo_system/
    ├── lib/
    │   ├── main.dart                # Flutter entry point
    │   ├── core/                    # HTTP client, configuration, theme, router
    │   ├── models/                  # Client data models
    │   ├── services/                # Authentication, catalogs, and reports
    │   ├── providers/               # Application state
    │   └── ui/                      # Shared layout and screens
    ├── backend/                     # Additional backend copy; see note below
    ├── src/                         # Separate React/TypeScript scaffold
    ├── test/                        # Legacy Flutter template test
    ├── web/                         # Flutter Web entry point
    ├── android/, ios/, linux/, macos/, windows/
    ├── pubspec.yaml                 # Flutter dependencies
    └── pubspec.lock                 # Resolved dependency versions
```

Use the root **`backend/`** and **`finalBdd/imo_system/`** Flutter client for the steps below. The backend copies differ: the nested copy has a commented-out declaration for the delegation reporting view. The `src/` React scaffold has no Node package manifest and is separate from the Flutter application.

## Local setup

### Prerequisites

- Python **3.10+**, with `pip` and `venv` available.
- **MySQL 8**, its command-line client, and an account allowed to create schemas, routines, triggers, and users.
- **Flutter 3.29+ with Dart 3.7+** to satisfy the checked-in lockfile. The broader SDK constraint in `pubspec.yaml` alone does not describe the resolved dependency requirements.
- Chrome for the Flutter Web command below.

Commands assume a Bash-compatible terminal and an existing clone of this repository. Start from the repository root unless a step says otherwise.

### 1. Initialize MySQL

**`1_testprimero.sql` drops and recreates `olimpiadas_db`, deleting its existing data. Run it only against a disposable development database.**

Review [the account setup script](backend/database/0_setup.sql) first and replace its development password with your local password. Procedures in `3_transaction.sql` declare `root`@`localhost` as their definer; that account must exist and your importing account must have appropriate privileges, or you must adapt the definers to your environment.

Open a privileged MySQL session from the repository root:

```bash
mysql --default-character-set=utf8mb4 -u root -p
```

Run these commands **inside that same MySQL session**, in this order (the filenames are not the execution order):

```sql
SOURCE backend/database/1_testprimero.sql;
USE olimpiadas_db;
SOURCE backend/database/3_transaction.sql;
SOURCE backend/database/4_audits.sql;
SOURCE backend/database/2_viewscheck.sql;
SOURCE backend/database/0_setup.sql;

-- Optional: populate the demo competition and login accounts.
SOURCE backend/database/5_newinserts.sql;
```

The demo script uses stored procedures that return `error = 0` for success or `error = 1` for failure. Check these results when importing; a completed script does not guarantee every row was inserted. Load demo data once into a fresh schema.

### 2. Configure and start the API

From the repository root:

```bash
cd backend
python3 -m venv .venv
source .venv/bin/activate
python -m pip install fastapi uvicorn mysql-connector-python python-dotenv pydantic
```

There is currently no Python dependency manifest or lockfile. The command above installs the packages imported by the backend without pinning their versions.

Configure `backend/.env` with your database connection details. Match the password to the account configured in `0_setup.sql`:

```dotenv
DB_HOST=localhost
DB_PORT=3306
DB_NAME=olimpiadas_db
DB_USER=olimpiadas_app
DB_PASSWORD=replace_with_your_local_password
```

Environment files are already tracked in this repository. Keep personal credentials out of commits.

With the virtual environment active and your terminal still in `backend/`, run:

```bash
python -m uvicorn main:app --host 127.0.0.1 --port 8000 --reload
```

| URL | Purpose |
| --- | --- |
| <http://localhost:8000/> | Static API status message |
| <http://localhost:8000/health> | Checks database connectivity and returns the database name |
| <http://localhost:8000/docs> | Interactive Swagger API documentation |
| <http://localhost:8000/redoc> | API reference |

### 3. Start the Flutter client

In a second terminal, from the repository root:

```bash
cd finalBdd/imo_system
flutter pub get
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```

`API_BASE_URL` is read at build time in [constants.dart](finalBdd/imo_system/lib/core/constants.dart) and defaults to `http://localhost:8000`. Restart or rebuild the client after changing it. CORS is already enabled in the API for local browser development.

For other devices, set the URL to an address that device can reach:

| Client | API base URL |
| --- | --- |
| Browser on the backend machine | `http://localhost:8000` |
| Android emulator | `http://10.0.2.2:8000` |
| Physical device on the same network | `http://<backend-machine-LAN-IP>:8000` |

For LAN access, start Uvicorn with `--host 0.0.0.0` and allow the development port through your local firewall. Native platform folders are included, but release builds and platform networking settings need separate validation.

### 4. Sign in with demo data

After successfully loading `5_newinserts.sql`, use one of these local demo accounts:

| Username | Password | Role |
| --- | --- | --- |
| `admin` | `admin123` | `admin` |
| `coordinador` | `coord123` | `coordinador` |
| `estudiante` | `stud123` | `estudiante` |

These are application logins, separate from the MySQL account in `.env`. The demo competition uses edition code `ED2026`.

## API examples and verification

With the API running, check the database connection and seeded ranking:

```bash
curl http://localhost:8000/health
curl http://localhost:8000/paises
curl http://localhost:8000/reportes/ranking-edicion/ED2026
curl -X POST http://localhost:8000/login \
  -H 'Content-Type: application/json' \
  -d '{"username":"admin","password":"admin123"}'
```

A healthy database connection returns `{"status":"ok","database":"olimpiadas_db"}`. The health endpoint checks connectivity only; use a report request to check that the views and demo data are available.

Use `/docs` for complete request schemas and parameters. Example report routes include:

```http
GET /reportes/participantes-edicion/{cod_edicion}
GET /reportes/puntajes-participantes/participante/{cod_participante}
GET /reportes/ranking-edicion/{cod_edicion}/top/{n}
GET /reportes/problemas/tema/{tema}
GET /reportes/delegaciones-pais/{cod_edicion}
GET /reportes/soluciones/{cod_problema}
GET /reportes/premios-edicion/{cod_edicion}
```

[last_curls.txt](backend/last_curls.txt) contains additional manual request examples. Adapt its host addresses before use; some requests modify or delete data, so run them selectively against a disposable database.

## Current limitations

- **Authentication:** `POST /login` returns a user ID, username, and role. The client stores these in SharedPreferences and sends `user_cod_usuario` for protected operations. The API checks the account and role associated with that client-supplied ID, without issuing a signed token or server session. Passwords use unsalted SHA-256. This mechanism needs replacement before deployment with real users.
- **Local development configuration:** CORS permits all origins, environment files are tracked, and database routines assume a local definer account. Review these settings for any deployment.
- **Tests:** there is no backend automated test suite. The Flutter widget test is the original counter template: it references `MyApp`, while the app defines `ImoApp`, and `flutter_test` is missing from dev dependencies. It must be updated before `flutter test` can serve as a meaningful check.
- **Reproducibility:** Python dependencies are unpinned, the backend is duplicated, and there is no deployment or CI configuration. The setup steps above describe the source configuration; they do not establish an end-to-end tested release.

## Database resources

- [Entity–relationship diagram](backend/database/der.png)
- [Editable MySQL Workbench model](backend/database/der.mwb)
- [Reporting views](backend/database/2_viewscheck.sql)
- [Transactional CRUD procedures](backend/database/3_transaction.sql)
- [Audit procedure and triggers](backend/database/4_audits.sql)

