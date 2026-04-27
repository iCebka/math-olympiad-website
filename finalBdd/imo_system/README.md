# IMO System – Flutter Front-end

Front-end Flutter para la API **FastAPI + MySQL** de Olimpiadas Matemáticas.

## 1. Requisitos previos

- Flutter SDK ≥ 3.3
- Python 3.10+ con backend FastAPI corriendo
- MySQL 8 con la base `olimpiadas_db` creada:
  1. `1_testprimero.sql` (schema)
  2. `3_transaction.sql` (procedures)
  3. `4_audits.sql` (triggers)
  4. `2_viewscheck.sql` (vistas para reportes)
  5. `0_setup.sql` (usuario `olimpiadas_app`)
  6. `5_newinserts.sql` (datos de prueba)

## 2. Levantar el backend

En la carpeta donde está `main.py`:

```bash
pip install fastapi uvicorn mysql-connector-python python-dotenv pydantic
```

Crea un archivo `.env` junto a `database.py`:

```
DB_HOST=localhost
DB_PORT=3306
DB_NAME=olimpiadas_db
DB_USER=olimpiadas_app
DB_PASSWORD=olimpiadas_dev
```

Habilita CORS en `main.py` (¡importante para Flutter Web!):

```python
from fastapi.middleware.cors import CORSMiddleware

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)
```

Luego ejecutar:

```bash
python -m uvicorn main:app --host 0.0.0.0 --port 8000 --reload
```

Verifica en el navegador: <http://localhost:8000/health> → `{"status":"ok",...}`

## 3. Levantar el front Flutter

```bash
cd flutter_app
flutter pub get
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```

### Para móvil (Android emulator)
El emulador NO ve `localhost` del host, usa la IP especial `10.0.2.2`:

```bash
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000
```

### Para móvil físico en la misma red Wi-Fi
Averigua tu IP local (ej. `192.168.1.20`) y arranca uvicorn con `--host 0.0.0.0`:

```bash
flutter run --dart-define=API_BASE_URL=http://192.168.1.20:8000
```

## 4. Credenciales de prueba

Vienen con `5_newinserts.sql`:

| Usuario       | Password    | Rol           |
|---------------|-------------|---------------|
| `admin`       | `admin123`  | admin         |
| `coordinador` | `coord123`  | coordinador   |
| `estudiante`  | `stud123`   | estudiante    |

(El backend hashea la contraseña con SHA-256 al validarla.)

## 5. Estructura

```
lib/
├── core/         → constants, ApiService (Dio singleton), router, tema
├── models/       → entities.dart (1:1 con la API)
├── services/     → auth_service, catalog_service, reportes_service
├── providers/    → AuthProvider (sesión persistente con SharedPreferences)
└── ui/
    ├── common/   → MainLayout (drawer + appbar)
    └── screens/
        ├── login_screen.dart
        ├── dashboard_screen.dart
        ├── gestion/  → paises, ediciones, participantes, puntajes
        └── reportes/ → ranking, puntajes, delegaciones, problemas, premios
```

## 6. Cómo se autentica

La API **no usa JWT**: tras `POST /login` recibimos `cod_usuario` y rol, y los
guardamos con `SharedPreferences`. En cada `POST/PUT/DELETE` el front envía
`user_cod_usuario` (en body o query string) según el endpoint, tal como espera
FastAPI.

## 7. Reportes

Las pantallas de reportes consumen las vistas SQL expuestas en `/reportes/*`
(`vista_ranking_edicion`, `vista_puntajes_participantes`, etc.). Si una vista no
está creada en MySQL todavía, la pantalla mostrará el error que devuelva la API.
