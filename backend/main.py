from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from database import fetch_all, fetch_one, execute_query, call_procedure
from models import *
import hashlib

app = FastAPI(
    title="Olimpiadas API",
    description="Backend FastAPI conectado a MySQL para gestión de olimpiadas",
    version="1.0.0"
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

TABLES = {
    "paises": ("pais", "cod_pais"),
    "ciudades": ("ciudad", "cod_ciudad"),
    "temas": ("tema", "id_tema"),
    "premios": ("premio", "cod_premio"),

    "ediciones": ("edicion", "cod_edicion"),
    "escuelas": ("escuela", "cod_escuela"),
    "participantes": ("participante", "cod_participante"),
    "tutores": ("tutor", "cod_tutor"),
    "jefesDelegacion": ("jefeDelegacion", "cod_jefe"),

    "problemas": ("problema", "cod_problema"),
    "soluciones": ("solucion", "cod_solucion"),

    "user": ("user", "cod_usuario"),
    "auditLog": ("auditLog", "cod_log"),

    # OJO: estas tienen clave primaria compuesta
    "delegaciones": (
        "delegacion",
        ("pais_cod_pais", "edicion_cod_edicion")
    ),
    "participaciones": (
        "participacion",
        (
            "participante_cod_participante",
            "delegacion_pais_cod_pais",
            "delegacion_edicion_cod_edicion"
        )
    ),
    "puntajes": (
        "puntaje",
        (
            "participacion_participante_cod_participante",
            "participacion_delegacion_pais_cod_pais",
            "participacion_delegacion_edicion_cod_edicion",
            "problema_cod_problema"
        )
    ),
    "vista_participantes_edicion": ("vista_participantes_edicion", "cod_participante"),
}


ROLE_ADMIN = "admin"
ROLE_COORD = "coordinador"
ROLE_STUDENT = "estudiante"

"""
GET     → TODOS (no validas rol)
POST    → admin, coordinador
PUT     → admin, coordinador
DELETE  → admin, coordinador
          EXCEPTO:
              paises, ciudades, ediciones → SOLO admin
"""


def validate_user(user_cod_usuario: str):
    user = fetch_one(
        """
        SELECT cod_usuario, username, rol, estado
        FROM user
        WHERE cod_usuario = %s;
        """,
        (user_cod_usuario,)
    )

    if not user:
        raise HTTPException(status_code=401, detail="Usuario inválido")

    if user["estado"] != "activo":
        raise HTTPException(status_code=403, detail="Usuario inactivo")

    return user


def require_role(user_cod_usuario: str, allowed_roles: list[str]):
    user = validate_user(user_cod_usuario)

    if user["rol"] not in allowed_roles:
        raise HTTPException(
            status_code=403,
            detail="No tienes permisos para esta acción"
        )

    return user

def require_admin(user_cod_usuario: str):
    return require_role(user_cod_usuario, ["admin"])

def procedure_has_error(result):
    """
    Espera resultados tipo:
    [{'error': 0}]
    [{'error': 1}]
    """
    if not result:
        return False

    first_row = result[0]

    if isinstance(first_row, dict):
        return first_row.get("error") == 1

    return False

def handle_procedure(result, procedure_name, success_message):
    if procedure_has_error(result):
        raise HTTPException(
            status_code=400,
            detail={
                "message": f"Error en {procedure_name}",
                "result": result
            }
        )
    return {
        "message": success_message,
        "result": result
    }

@app.get("/")
def root():
    return {"message": "API de Olimpiadas funcionando"}

@app.get("/health")
def health_check():
    try:
        result = fetch_one("SELECT DATABASE() AS database_name;")
        return {
            "status": "ok",
            "database": result["database_name"]
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
    

def get_table_config(resource: str):
    if resource not in TABLES:
        raise HTTPException(status_code=404, detail="Recurso no encontrado")
    return TABLES[resource]

def get_all(resource: str):
    table, _ = get_table_config(resource)
    try:
        return fetch_all(f"SELECT * FROM {table};")
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


# Catálogos

# PAISES
@app.get("/paises")
def obtener_paises():
    return get_all("paises")

@app.post("/paises")
def crear_pais(pais: PaisCreate):
    try:
        require_admin(pais.user_cod_usuario)

        result = call_procedure(
            "insert_pais",
            (
                pais.cod_pais,
                pais.nombre_pais,
                pais.idioma,
                pais.continente,
                pais.contacto_pais,
                pais.user_cod_usuario
            )
        )

        return handle_procedure(result, "insert_pais", "País creado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.put("/paises/{cod_pais}")
def actualizar_pais(cod_pais: str, pais: PaisUpdate, user_cod_usuario: str):
    try:
        require_admin(user_cod_usuario)

        result = call_procedure(
            "update_pais",
            (
                cod_pais,
                pais.nombre_pais,
                pais.idioma,
                pais.continente,
                pais.contacto_pais
            )
        )

        return handle_procedure(result, "update_pais", "País actualizado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.delete("/paises/{cod_pais}")
def eliminar_pais(cod_pais: str, user_cod_usuario: str):
    try:
        require_admin(user_cod_usuario)

        result = call_procedure(
            "delete_pais",
            (cod_pais,)
        )

        return handle_procedure(result, "delete_pais", "País eliminado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


# CIUDADES
@app.get("/ciudades")
def obtener_ciudades():
    return get_all("ciudades")


@app.post("/ciudades")
def crear_ciudad(ciudad: CiudadCreate):
    try:
        require_admin(ciudad.user_cod_usuario)

        result = call_procedure(
            "insert_ciudad",
            (
                ciudad.cod_ciudad,
                ciudad.nombre_ciudad,
                ciudad.pais_cod_pais,
                ciudad.user_cod_usuario
            )
        )

        return handle_procedure(result, "insert_ciudad", "Ciudad creada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.put("/ciudades/{cod_ciudad}")
def actualizar_ciudad(cod_ciudad: str, ciudad: CiudadUpdate, user_cod_usuario: str):
    try:
        require_admin(user_cod_usuario)

        result = call_procedure(
            "update_ciudad",
            (
                cod_ciudad,
                ciudad.nombre_ciudad,
                ciudad.pais_cod_pais
            )
        )

        return handle_procedure(result, "update_ciudad", "Ciudad actualizada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.delete("/ciudades/{cod_ciudad}")
def eliminar_ciudad(cod_ciudad: str, user_cod_usuario: str):
    try:
        require_admin(user_cod_usuario)

        result = call_procedure(
            "delete_ciudad",
            (cod_ciudad,)
        )

        return handle_procedure(result, "delete_ciudad", "Ciudad eliminada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# TEMAS

@app.get("/temas")
def obtener_temas():
    return get_all("temas")


@app.post("/temas")
def crear_tema(tema: TemaCreate):
    try:
        require_role(tema.user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "insert_tema",
            (
                tema.id_tema,
                tema.nombre_tema,
                tema.user_cod_usuario
            )
        )

        return handle_procedure(result, "insert_tema", "Tema creado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.put("/temas/{id_tema}")
def actualizar_tema(id_tema: str, tema: TemaUpdate, user_cod_usuario: str):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "update_tema",
            (
                id_tema,
                tema.nombre_tema
            )
        )

        return handle_procedure(result, "update_tema", "Tema actualizado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.delete("/temas/{id_tema}")
def eliminar_tema(id_tema: str, user_cod_usuario: str):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "delete_tema",
            (id_tema,)
        )

        return handle_procedure(result, "delete_tema", "Tema eliminado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# PREMIOS
@app.get("/premios")
def obtener_premios():
    return get_all("premios")


@app.post("/premios")
def crear_premio(premio: PremioCreate):
    try:
        require_role(premio.user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "insert_premio",
            (
                premio.cod_premio,
                premio.nombre_premio,
                premio.descripcion,
                premio.user_cod_usuario
            )
        )

        return handle_procedure(result, "insert_premio", "Premio creado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.put("/premios/{cod_premio}")
def actualizar_premio(cod_premio: int, premio: PremioUpdate):
    try:
        require_role(premio.user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "update_premio",
            (
                cod_premio,
                premio.nombre_premio,
                premio.descripcion,
                premio.user_cod_usuario
            )
        )

        return handle_procedure(result, "update_premio", "Premio actualizado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.delete("/premios/{cod_premio}")
def eliminar_premio(cod_premio: int, user_cod_usuario: str):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "delete_premio",
            (cod_premio,)
        )

        return handle_procedure(result, "delete_premio", "Premio eliminado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# EDICIONES

@app.get("/ediciones")
def obtener_ediciones():
    return get_all("ediciones")


@app.post("/ediciones")
def crear_edicion(edicion: EdicionCreate):
    try:
        require_admin(edicion.user_cod_usuario)

        result = call_procedure(
            "insert_edicion",
            (
                edicion.cod_edicion,
                edicion.anio,
                edicion.fecha_inicio,
                edicion.fecha_fin,
                edicion.contacto_edicion,
                edicion.pais_cod_anfitrion,
                edicion.ciudad_cod_anfitrion,
                edicion.user_cod_usuario
            )
        )

        return handle_procedure(result, "insert_edicion", "Edición creada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.put("/ediciones/{cod_edicion}")
def actualizar_edicion(cod_edicion: str, edicion: EdicionUpdate, user_cod_usuario: str):
    try:
        require_admin(user_cod_usuario)

        result = call_procedure(
            "update_edicion",
            (
                cod_edicion,
                edicion.anio,
                edicion.fecha_inicio,
                edicion.fecha_fin,
                edicion.contacto_edicion,
                edicion.pais_cod_anfitrion,
                edicion.ciudad_cod_anfitrion
            )
        )

        return handle_procedure(result, "update_edicion", "Edición actualizada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.delete("/ediciones/{cod_edicion}")
def eliminar_edicion(cod_edicion: str, user_cod_usuario: str):
    try:
        require_admin(user_cod_usuario)

        result = call_procedure(
            "delete_edicion",
            (cod_edicion,)
        )

        return handle_procedure(result, "delete_edicion", "Edición eliminada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# ESCUELAS

@app.get("/escuelas")
def obtener_escuelas():
    return get_all("escuelas")


@app.post("/escuelas")
def crear_escuela(escuela: EscuelaCreate):
    try:
        require_role(escuela.user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "insert_escuela",
            (
                escuela.cod_escuela,
                escuela.nombre_escuela,
                escuela.contacto_escuela,
                escuela.ciudad_cod_ciudad,
                escuela.user_cod_usuario
            )
        )

        return handle_procedure(result, "insert_escuela", "Escuela creada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.put("/escuelas/{cod_escuela}")
def actualizar_escuela(cod_escuela: str, escuela: EscuelaUpdate):
    try:
        require_role(escuela.user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "update_escuela",
            (
                cod_escuela,
                escuela.nombre_escuela,
                escuela.contacto_escuela,
                escuela.ciudad_cod_ciudad,
                escuela.user_cod_usuario
            )
        )

        return handle_procedure(result, "update_escuela", "Escuela actualizada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.delete("/escuelas/{cod_escuela}")
def eliminar_escuela(cod_escuela: str, user_cod_usuario: str):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "delete_escuela",
            (cod_escuela,)
        )

        return handle_procedure(result, "delete_escuela", "Escuela eliminada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# PARTICIPANTES
@app.get("/participantes")
def obtener_participantes():
    return get_all("participantes")


@app.post("/participantes")
def crear_participante(participante: ParticipanteCreate):
    try:
        require_role(participante.user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "insert_participante",
            (
                participante.cod_participante,
                participante.nombre_participante,
                participante.apellido_participante,
                participante.pais_cod_pais,
                participante.escuela_cod_escuela,
                participante.user_cod_usuario
            )
        )

        return handle_procedure(result, "insert_participante", "Participante creado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.put("/participantes/{cod_participante}")
def actualizar_participante(cod_participante: str, participante: ParticipanteUpdate, user_cod_usuario: str):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "update_participante",
            (
                cod_participante,
                participante.nombre_participante,
                participante.apellido_participante,
                participante.pais_cod_pais,
                participante.escuela_cod_escuela
            )
        )

        return handle_procedure(result, "update_participante", "Participante actualizado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.delete("/participantes/{cod_participante}")
def eliminar_participante(cod_participante: str, user_cod_usuario: str):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "delete_participante",
            (cod_participante,)
        )

        return handle_procedure(result, "delete_participante", "Participante eliminado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# TUTORES
@app.get("/tutores")
def obtener_tutores():
    return get_all("tutores")


@app.post("/tutores")
def crear_tutor(tutor: TutorCreate):
    try:
        require_role(tutor.user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "insert_tutor",
            (
                tutor.cod_tutor,
                tutor.nombre_tutor,
                tutor.apellido_tutor,
                tutor.pais_cod_pais,
                tutor.user_cod_usuario
            )
        )

        return handle_procedure(result, "insert_tutor", "Tutor creado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.put("/tutores/{cod_tutor}")
def actualizar_tutor(cod_tutor: str, tutor: TutorUpdate, user_cod_usuario: str):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "update_tutor",
            (
                cod_tutor,
                tutor.nombre_tutor,
                tutor.apellido_tutor,
                tutor.pais_cod_pais
            )
        )

        return handle_procedure(result, "update_tutor", "Tutor actualizado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.delete("/tutores/{cod_tutor}")
def eliminar_tutor(cod_tutor: str, user_cod_usuario: str):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "delete_tutor",
            (cod_tutor,)
        )

        return handle_procedure(result, "delete_tutor", "Tutor eliminado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# JEFES DE DELEGACIÓN

@app.get("/jefes-delegacion")
def obtener_jefes_delegacion():
    return get_all("jefesDelegacion")


@app.post("/jefes-delegacion")
def crear_jefe_delegacion(jefe: JefeDelegacionCreate):
    try:
        require_role(jefe.user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "insert_jefe_delegacion",
            (
                jefe.cod_jefe,
                jefe.nombre_jefe,
                jefe.apellido_jefe,
                jefe.pais_cod_pais,
                jefe.user_cod_usuario
            )
        )

        return handle_procedure(result, "insert_jefe_delegacion", "Jefe de delegación creado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.put("/jefes-delegacion/{cod_jefe}")
def actualizar_jefe_delegacion(cod_jefe: str, jefe: JefeDelegacionUpdate, user_cod_usuario: str):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "update_jefe_delegacion",
            (
                cod_jefe,
                jefe.nombre_jefe,
                jefe.apellido_jefe,
                jefe.pais_cod_pais
            )
        )

        return handle_procedure(result, "update_jefe_delegacion", "Jefe de delegación actualizado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.delete("/jefes-delegacion/{cod_jefe}")
def eliminar_jefe_delegacion(cod_jefe: str, user_cod_usuario: str):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "delete_jefe_delegacion",
            (cod_jefe,)
        )

        return handle_procedure(result, "delete_jefe_delegacion", "Jefe de delegación eliminado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# DELEGACIONES

@app.get("/delegaciones")
def obtener_delegaciones():
    return get_all("delegaciones")


@app.post("/delegaciones")
def crear_delegacion(delegacion: DelegacionCreate):
    try:
        require_role(delegacion.user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "insert_delegacion",
            (
                delegacion.pais_cod_pais,
                delegacion.edicion_cod_edicion,
                delegacion.tutor_cod_tutor,
                delegacion.jefeDelegacion_cod_jefe,
                delegacion.user_cod_usuario
            )
        )

        return handle_procedure(result, "insert_delegacion", "Delegación creada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.put("/delegaciones/{pais_cod_pais}/{edicion_cod_edicion}")
def actualizar_delegacion(
    pais_cod_pais: str,
    edicion_cod_edicion: str,
    delegacion: DelegacionUpdate,
    user_cod_usuario: str
):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "update_delegacion",
            (
                pais_cod_pais,
                edicion_cod_edicion,
                delegacion.tutor_cod_tutor,
                delegacion.jefeDelegacion_cod_jefe
            )
        )

        return handle_procedure(result, "update_delegacion", "Delegación actualizada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.delete("/delegaciones/{pais_cod_pais}/{edicion_cod_edicion}")
def eliminar_delegacion(pais_cod_pais: str, edicion_cod_edicion: str, user_cod_usuario: str):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "delete_delegacion",
            (
                pais_cod_pais,
                edicion_cod_edicion
            )
        )

        return handle_procedure(result, "delete_delegacion", "Delegación eliminada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


# PARTICIPACIONES

@app.get("/participaciones")
def obtener_participaciones():
    return get_all("participaciones")


@app.post("/participaciones")
def crear_participacion(participacion: ParticipacionCreate):
    try:
        require_role(participacion.user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "insert_participacion",
            (
                participacion.participante_cod_participante,
                participacion.delegacion_pais_cod_pais,
                participacion.delegacion_edicion_cod_edicion,
                participacion.fecha_registro,
                participacion.status_registro,
                participacion.premio_cod_premio,
                participacion.user_cod_usuario
            )
        )

        return handle_procedure(result, "insert_participacion", "Participación creada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.put("/participaciones/{cod_participante}/{cod_pais}/{cod_edicion}")
def actualizar_participacion(
    cod_participante: str,
    cod_pais: str,
    cod_edicion: str,
    participacion: ParticipacionUpdate,
    user_cod_usuario: str
):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "update_participacion",
            (
                cod_participante,
                cod_pais,
                cod_edicion,
                participacion.fecha_registro,
                participacion.status_registro,
                participacion.premio_cod_premio
            )
        )

        return handle_procedure(result, "update_participacion", "Participación actualizada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.delete("/participaciones/{cod_participante}/{cod_pais}/{cod_edicion}")
def eliminar_participacion(
    cod_participante: str,
    cod_pais: str,
    cod_edicion: str,
    user_cod_usuario: str
):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "delete_participacion",
            (
                cod_participante,
                cod_pais,
                cod_edicion
            )
        )

        return handle_procedure(result, "delete_participacion", "Participación eliminada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


# PROBLEMAS

@app.get("/problemas")
def obtener_problemas():
    return get_all("problemas")


@app.post("/problemas")
def crear_problema(problema: ProblemaCreate):
    try:
        require_role(problema.user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "insert_problema",
            (
                problema.cod_problema,
                problema.enunciado,
                problema.num_problema,
                problema.dia,
                problema.tutor_cod_autor,
                problema.edicion_cod_edicion,
                problema.tema_id_tema,
                problema.user_cod_usuario
            )
        )

        return handle_procedure(result, "insert_problema", "Problema creado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.put("/problemas/{cod_problema}")
def actualizar_problema(cod_problema: str, problema: ProblemaUpdate, user_cod_usuario: str):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "update_problema",
            (
                cod_problema,
                problema.enunciado,
                problema.num_problema,
                problema.dia,
                problema.tutor_cod_autor,
                problema.edicion_cod_edicion,
                problema.tema_id_tema
            )
        )

        return handle_procedure(result, "update_problema", "Problema actualizado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.delete("/problemas/{cod_problema}")
def eliminar_problema(cod_problema: str, user_cod_usuario: str):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "delete_problema",
            (cod_problema,)
        )

        return handle_procedure(result, "delete_problema", "Problema eliminado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# SOLUCIONES

@app.get("/soluciones")
def obtener_soluciones():
    return get_all("soluciones")


@app.post("/soluciones")
def crear_solucion(solucion: SolucionCreate):
    try:
        require_role(solucion.user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "insert_solucion",
            (
                solucion.cod_solucion,
                solucion.solucion,
                solucion.tutor_cod_tutor,
                solucion.problema_cod_problema,
                solucion.user_cod_usuario
            )
        )

        return handle_procedure(result, "insert_solucion", "Solución creada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.put("/soluciones/{cod_solucion}")
def actualizar_solucion(cod_solucion: str, solucion: SolucionUpdate, user_cod_usuario: str):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "update_solucion",
            (
                cod_solucion,
                solucion.solucion,
                solucion.tutor_cod_tutor,
                solucion.problema_cod_problema
            )
        )

        return handle_procedure(result, "update_solucion", "Solución actualizada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.delete("/soluciones/{cod_solucion}")
def eliminar_solucion(cod_solucion: str, user_cod_usuario: str):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "delete_solucion",
            (cod_solucion,)
        )

        return handle_procedure(result, "delete_solucion", "Solución eliminada correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# PUNTAJES

@app.get("/puntajes")
def obtener_puntajes():
    return get_all("puntajes")


@app.post("/puntajes")
def crear_puntaje(puntaje: PuntajeCreate):
    try:
        require_role(puntaje.user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "insert_puntaje",
            (
                puntaje.participacion_participante_cod_participante,
                puntaje.participacion_delegacion_pais_cod_pais,
                puntaje.participacion_delegacion_edicion_cod_edicion,
                puntaje.problema_cod_problema,
                puntaje.puntaje,
                puntaje.tutor_cod_revisor,
                puntaje.user_cod_usuario
            )
        )

        return handle_procedure(result, "insert_puntaje", "Puntaje creado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.put("/puntajes/{cod_participante}/{cod_pais}/{cod_edicion}/{cod_problema}")
def actualizar_puntaje(
    cod_participante: str,
    cod_pais: str,
    cod_edicion: str,
    cod_problema: str,
    puntaje: PuntajeUpdate,
    user_cod_usuario: str
):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "update_puntaje",
            (
                cod_participante,
                cod_pais,
                cod_edicion,
                cod_problema,
                puntaje.puntaje,
                puntaje.tutor_cod_revisor
            )
        )

        return handle_procedure(result, "update_puntaje", "Puntaje actualizado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.delete("/puntajes/{cod_participante}/{cod_pais}/{cod_edicion}/{cod_problema}")
def eliminar_puntaje(
    cod_participante: str,
    cod_pais: str,
    cod_edicion: str,
    cod_problema: str,
    user_cod_usuario: str
):
    try:
        require_role(user_cod_usuario, ["admin", "coordinador"])

        result = call_procedure(
            "delete_puntaje",
            (
                cod_participante,
                cod_pais,
                cod_edicion,
                cod_problema
            )
        )

        return handle_procedure(result, "delete_puntaje", "Puntaje eliminado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# USUARIOS
@app.get("/usuarios")
def obtener_usuarios(user_cod_usuario: str):
    try:
        require_admin(user_cod_usuario)
        return get_all("user")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.post("/usuarios")
def crear_usuario(usuario: UsuarioCreate, user_cod_usuario: str):
    try:
        require_admin(user_cod_usuario)

        password_hash = hash_password(usuario.password_hash)

        result = call_procedure(
            "insert_usuario",
            (
                usuario.cod_usuario,
                usuario.username,
                password_hash,
                usuario.rol
            )
        )

        return handle_procedure(result, "insert_usuario", "Usuario creado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.put("/usuarios/{cod_usuario}")
def actualizar_usuario(cod_usuario: str, usuario: UsuarioUpdate, user_cod_usuario: str):
    try:
        require_admin(user_cod_usuario)

        password_hash = hash_password(usuario.password_hash)

        result = call_procedure(
            "update_usuario",
            (
                cod_usuario,
                usuario.username,
                password_hash,
                usuario.rol,
                usuario.estado
            )
        )

        return handle_procedure(result, "update_usuario", "Usuario actualizado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.delete("/usuarios/{cod_usuario}")
def eliminar_usuario(cod_usuario: str, user_cod_usuario: str):
    try:
        require_admin(user_cod_usuario)

        result = call_procedure(
            "delete_usuario",
            (cod_usuario,)
        )

        return handle_procedure(result, "delete_usuario", "Usuario desactivado correctamente")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# AuditLogs
@app.get("/auditlogs")
def obtener_auditlogs(user_cod_usuario: str):
    try:
        require_admin(user_cod_usuario)

        return get_all("auditLog")

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
    

### LOGIN


def hash_password(password: str) -> str:
    return hashlib.sha256(password.encode("utf-8")).hexdigest()

@app.post("/login")
def login(data: LoginRequest):
    try:
        password_hash = hash_password(data.password)

        user = fetch_one(
            """
            SELECT cod_usuario, username, password_hash, rol, estado
            FROM user
            WHERE username = %s AND password_hash = %s;
            """,
            (data.username, password_hash)
        )

        if not user:
            raise HTTPException(
                status_code=401,
                detail="Usuario o contraseña incorrectos"
            )

        if user["estado"] != "activo":
            raise HTTPException(
                status_code=403,
                detail="Usuario inactivo"
            )

        return {
            "message": "Login correcto",
            "cod_usuario": user["cod_usuario"],
            "username": user["username"],
            "rol": user["rol"]
        }

    except HTTPException:
        raise

    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
    


# =================
# Reportes - Vistas
# =================

# Partcipantes edicion

@app.get("/reportes/participantes-edicion")
def get_participantes_edicion():
    return fetch_all("SELECT * FROM vista_participantes_edicion;")

@app.get("/reportes/participantes-edicion/{cod_edicion}")
def get_participantes_por_edicion(cod_edicion: str):
    return fetch_all(
        "SELECT * FROM vista_participantes_edicion WHERE cod_edicion = %s",
        (cod_edicion,)
    )


# Puntajes participantes

@app.get("/reportes/puntajes-participantes")
def get_puntajes_participantes():
    return fetch_all("SELECT * FROM vista_puntajes_participantes;")

@app.get("/reportes/puntajes-participantes/edicion/{cod_edicion}")
def get_puntajes_por_edicion(cod_edicion: str):
    return fetch_all(
        "SELECT * FROM vista_puntajes_participantes WHERE cod_edicion = %s",
        (cod_edicion,)
    )

@app.get("/reportes/puntajes-participantes/participante/{cod_participante}")
def get_puntajes_por_participante(cod_participante: str):
    return fetch_all(
        "SELECT * FROM vista_puntajes_participantes WHERE cod_participante = %s",
        (cod_participante,)
    )

@app.get("/reportes/puntajes-participantes/problema/{cod_problema}")
def get_puntajes_por_problema(cod_problema: str):
    return fetch_all(
        "SELECT * FROM vista_puntajes_participantes WHERE cod_problema = %s",
        (cod_problema,)
    )

# Ranking edicion
@app.get("/reportes/ranking-edicion")
def get_ranking():
    return fetch_all("SELECT * FROM vista_ranking_edicion;")

@app.get("/reportes/ranking-edicion/{cod_edicion}")
def get_ranking_edicion(cod_edicion: str):
    return fetch_all(
        "SELECT * FROM vista_ranking_edicion WHERE cod_edicion = %s ORDER BY posicion ASC",
        (cod_edicion,)
    )

@app.get("/reportes/ranking-edicion/{cod_edicion}/top/{n}")
def get_top_n(cod_edicion: str, n: int):
    return fetch_all(
        """
        SELECT * 
        FROM vista_ranking_edicion 
        WHERE cod_edicion = %s 
        ORDER BY posicion ASC 
        LIMIT %s
        """,
        (cod_edicion, n)
    )

@app.get("/reportes/ranking-edicion/pais/{nombre_pais}")
def get_ranking_por_pais(nombre_pais: str):
    return fetch_all(
        """
        SELECT *
        FROM vista_ranking_edicion
        WHERE nombre_pais = %s
        ORDER BY posicion ASC
        """,
        (nombre_pais,)
    )

# Problemas por tema

@app.get("/reportes/problemas")
def get_problemas():
    return fetch_all("SELECT * FROM vista_problemas_tema_edicion;")

@app.get("/reportes/problemas/{cod_edicion}")
def get_problemas_edicion(cod_edicion: str):
    return fetch_all(
        "SELECT * FROM vista_problemas_tema_edicion WHERE cod_edicion = %s",
        (cod_edicion,)
    )

@app.get("/reportes/problemas/tema/{tema}")
def get_problemas_por_tema(tema: str):
    return fetch_all(
        "SELECT * FROM vista_problemas_tema_edicion WHERE nombre_tema = %s",
        (tema,)
    )

# Delegaciones por pais
@app.get("/reportes/delegaciones-pais")
def get_delegaciones_pais():
    return fetch_all("SELECT * FROM vista_delegaciones_pais;")

@app.get("/reportes/delegaciones-pais/{cod_edicion}")
def get_delegaciones_por_edicion(cod_edicion: str):
    return fetch_all(
        "SELECT * FROM vista_delegaciones_pais WHERE cod_edicion = %s",
        (cod_edicion,)
    )

@app.get("/reportes/delegaciones-pais/pais/{cod_pais}")
def get_delegacion_por_pais(cod_pais: str):
    return fetch_all(
        "SELECT * FROM vista_delegaciones_pais WHERE cod_pais = %s",
        (cod_pais,)
    )

# Soluciones por problema
@app.get("/reportes/soluciones")
def get_soluciones():
    return fetch_all("SELECT * FROM vista_soluciones_problema;")

@app.get("/reportes/soluciones/{cod_problema}")
def get_soluciones_problema(cod_problema: str):
    return fetch_all(
        "SELECT * FROM vista_soluciones_problema WHERE cod_problema = %s",
        (cod_problema,)
    )
@app.get("/reportes/soluciones/edicion/{cod_edicion}")
def get_soluciones_edicion(cod_edicion: str):
    return fetch_all(
        "SELECT * FROM vista_soluciones_problema WHERE cod_edicion = %s",
        (cod_edicion,)
    )

# Premios edicion
@app.get("/reportes/premios-edicion")
def get_premios_edicion():
    return fetch_all("SELECT * FROM vista_premios_edicion;")

@app.get("/reportes/premios-edicion/{cod_edicion}")
def get_premios_por_edicion(cod_edicion: str):
    return fetch_all(
        "SELECT * FROM vista_premios_edicion WHERE cod_edicion = %s",
        (cod_edicion,)
    )

@app.get("/reportes/premios-edicion/premio/{nombre_premio}")
def get_premios_por_tipo(nombre_premio: str):
    return fetch_all(
        "SELECT * FROM vista_premios_edicion WHERE nombre_premio = %s",
        (nombre_premio,)
    )