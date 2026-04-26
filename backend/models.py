from pydantic import BaseModel

# user
class UsuarioCreate(BaseModel):
    cod_usuario: str
    username: str
    password_hash: str
    rol: str


class UsuarioUpdate(BaseModel):
    username: str
    password_hash: str
    rol: str
    estado: str

# pais
class PaisCreate(BaseModel):
    cod_pais: str
    nombre_pais: str
    idioma: str
    continente: str
    contacto_pais: str
    user_cod_usuario: str


class PaisUpdate(BaseModel):
    nombre_pais: str
    idioma: str
    continente: str
    contacto_pais: str

# ciudad
class CiudadCreate(BaseModel):
    cod_ciudad: str
    nombre_ciudad: str
    pais_cod_pais: str
    user_cod_usuario: str


class CiudadUpdate(BaseModel):
    nombre_ciudad: str
    pais_cod_pais: str

# escuela
class EscuelaCreate(BaseModel):
    cod_escuela: str
    nombre_escuela: str
    contacto_escuela: str
    ciudad_cod_ciudad: str
    user_cod_usuario: str


class EscuelaUpdate(BaseModel):
    nombre_escuela: str
    contacto_escuela: str
    ciudad_cod_ciudad: str
    user_cod_usuario: str

# premio
class PremioCreate(BaseModel):
    cod_premio: int
    nombre_premio: str
    descripcion: str
    user_cod_usuario: str


class PremioUpdate(BaseModel):
    nombre_premio: str
    descripcion: str
    user_cod_usuario: str

# tema
class TemaCreate(BaseModel):
    id_tema: str
    nombre_tema: str
    user_cod_usuario: str


class TemaUpdate(BaseModel):
    nombre_tema: str

# jefes delegacion
class JefeDelegacionCreate(BaseModel):
    cod_jefe: str
    nombre_jefe: str
    apellido_jefe: str
    pais_cod_pais: str
    user_cod_usuario: str


class JefeDelegacionUpdate(BaseModel):
    nombre_jefe: str
    apellido_jefe: str
    pais_cod_pais: str

# tutor
class TutorCreate(BaseModel):
    cod_tutor: str
    nombre_tutor: str
    apellido_tutor: str
    pais_cod_pais: str
    user_cod_usuario: str


class TutorUpdate(BaseModel):
    nombre_tutor: str
    apellido_tutor: str
    pais_cod_pais: str

# problema
class ProblemaCreate(BaseModel):
    cod_problema: str
    enunciado: str
    num_problema: int
    dia: int
    tutor_cod_autor: str
    edicion_cod_edicion: str
    tema_id_tema: str
    user_cod_usuario: str


class ProblemaUpdate(BaseModel):
    enunciado: str
    num_problema: int
    dia: int
    tutor_cod_autor: str
    edicion_cod_edicion: str
    tema_id_tema: str

# Solucion
class SolucionCreate(BaseModel):
    cod_solucion: str
    solucion: str
    tutor_cod_tutor: str
    problema_cod_problema: str
    user_cod_usuario: str


class SolucionUpdate(BaseModel):
    solucion: str
    tutor_cod_tutor: str
    problema_cod_problema: str

# Edicion
class EdicionCreate(BaseModel):
    cod_edicion: str
    anio: int
    fecha_inicio: str
    fecha_fin: str
    contacto_edicion: str
    pais_cod_anfitrion: str
    ciudad_cod_anfitrion: str
    user_cod_usuario: str


class EdicionUpdate(BaseModel):
    anio: int
    fecha_inicio: str
    fecha_fin: str
    contacto_edicion: str
    pais_cod_anfitrion: str
    ciudad_cod_anfitrion: str

# participante
class ParticipanteCreate(BaseModel):
    cod_participante: str
    nombre_participante: str
    apellido_participante: str
    pais_cod_pais: str
    escuela_cod_escuela: str
    user_cod_usuario: str


class ParticipanteUpdate(BaseModel):
    nombre_participante: str
    apellido_participante: str
    pais_cod_pais: str
    escuela_cod_escuela: str

# participacion
class ParticipacionCreate(BaseModel):
    participante_cod_participante: str
    delegacion_pais_cod_pais: str
    delegacion_edicion_cod_edicion: str
    fecha_registro: str
    status_registro: str
    premio_cod_premio: int
    user_cod_usuario: str


class ParticipacionUpdate(BaseModel):
    fecha_registro: str
    status_registro: str
    premio_cod_premio: int

# Delegacion
class DelegacionCreate(BaseModel):
    pais_cod_pais: str
    edicion_cod_edicion: str
    tutor_cod_tutor: str
    jefeDelegacion_cod_jefe: str
    user_cod_usuario: str


class DelegacionUpdate(BaseModel):
    tutor_cod_tutor: str
    jefeDelegacion_cod_jefe: str

# puntaje
class PuntajeCreate(BaseModel):
    participacion_participante_cod_participante: str
    participacion_delegacion_pais_cod_pais: str
    participacion_delegacion_edicion_cod_edicion: str
    problema_cod_problema: str
    puntaje: float
    tutor_cod_revisor: str
    user_cod_usuario: str


class PuntajeUpdate(BaseModel):
    puntaje: float
    tutor_cod_revisor: str

## Login class
class LoginRequest(BaseModel):
    username: str
    password: str