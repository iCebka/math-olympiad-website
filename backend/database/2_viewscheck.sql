-- ===========================================
-- View: vista_participantes_edicion
-- ===========================================
-- Usamos INNER JOIN porque todas las relaciones involucradas son obligatorias en el modelo

CREATE OR REPLACE VIEW vista_participantes_edicion AS
SELECT
    edicion.cod_edicion,
    edicion.anio,

    pais.cod_pais,
    pais.nombre_pais,

    participante.cod_participante,
    participante.nombre_participante,
    participante.apellido_participante,
    participante.pais_cod_pais AS pais_origen_participante,

    escuela.cod_escuela,
    escuela.nombre_escuela,

    premio.nombre_premio,

    participacion.status_registro,
    participacion.user_cod_usuario,
    participacion.ultima_modificacion

FROM participacion

JOIN participante
    ON participacion.participante_cod_participante = participante.cod_participante

JOIN delegacion
    ON participacion.delegacion_pais_cod_pais = delegacion.pais_cod_pais
    AND participacion.delegacion_edicion_cod_edicion = delegacion.edicion_cod_edicion

JOIN edicion
    ON delegacion.edicion_cod_edicion = edicion.cod_edicion

JOIN pais
    ON delegacion.pais_cod_pais = pais.cod_pais

JOIN escuela
    ON participante.escuela_cod_escuela = escuela.cod_escuela

JOIN premio
    ON participacion.premio_cod_premio = premio.cod_premio;
    

-- ===========================================
-- View: vista_puntajes_participantes
-- ===========================================
CREATE OR REPLACE VIEW vista_puntajes_participantes AS
SELECT
    edicion.cod_edicion,
    edicion.anio,

    pais.cod_pais,
    pais.nombre_pais,

    participante.cod_participante,
    participante.nombre_participante,
    participante.apellido_participante,

    problema.cod_problema,
    problema.num_problema,
    problema.dia,

    tema.nombre_tema,

    puntaje.puntaje,

    tutor.cod_tutor AS cod_tutor_revisor,
    tutor.nombre_tutor AS nombre_tutor_revisor,
    tutor.apellido_tutor AS apellido_tutor_revisor,

    puntaje.user_cod_usuario,
    puntaje.ultima_modificacion

FROM puntaje

JOIN participacion
    ON puntaje.participacion_participante_cod_participante = participacion.participante_cod_participante
    AND puntaje.participacion_delegacion_pais_cod_pais = participacion.delegacion_pais_cod_pais
    AND puntaje.participacion_delegacion_edicion_cod_edicion = participacion.delegacion_edicion_cod_edicion

JOIN participante
    ON participacion.participante_cod_participante = participante.cod_participante

JOIN delegacion
    ON participacion.delegacion_pais_cod_pais = delegacion.pais_cod_pais
    AND participacion.delegacion_edicion_cod_edicion = delegacion.edicion_cod_edicion

JOIN pais
    ON delegacion.pais_cod_pais = pais.cod_pais

JOIN edicion
    ON delegacion.edicion_cod_edicion = edicion.cod_edicion

JOIN problema
    ON puntaje.problema_cod_problema = problema.cod_problema

JOIN tema
    ON problema.tema_id_tema = tema.id_tema

JOIN tutor
    ON puntaje.tutor_cod_revisor = tutor.cod_tutor;
    
-- ===========================================
-- View: vista_ranking_edicion
-- ===========================================

CREATE OR REPLACE VIEW vista_ranking_edicion AS
SELECT
    edicion.cod_edicion,
    edicion.anio,

    participante.cod_participante,
    participante.nombre_participante,
    participante.apellido_participante,

    pais.nombre_pais,

    SUM(puntaje.puntaje) AS puntaje_total,

    RANK() OVER (
        PARTITION BY edicion.cod_edicion
        ORDER BY SUM(puntaje.puntaje) DESC
    ) AS posicion,

    premio.nombre_premio,

    MAX(puntaje.user_cod_usuario) AS user_cod_usuario,
    MAX(puntaje.ultima_modificacion) AS ultima_modificacion

FROM puntaje

JOIN participacion
    ON puntaje.participacion_participante_cod_participante = participacion.participante_cod_participante
    AND puntaje.participacion_delegacion_pais_cod_pais = participacion.delegacion_pais_cod_pais
    AND puntaje.participacion_delegacion_edicion_cod_edicion = participacion.delegacion_edicion_cod_edicion

JOIN participante
    ON participacion.participante_cod_participante = participante.cod_participante

JOIN delegacion
    ON participacion.delegacion_pais_cod_pais = delegacion.pais_cod_pais
    AND participacion.delegacion_edicion_cod_edicion = delegacion.edicion_cod_edicion

JOIN edicion
    ON delegacion.edicion_cod_edicion = edicion.cod_edicion

JOIN pais
    ON delegacion.pais_cod_pais = pais.cod_pais

JOIN premio
    ON participacion.premio_cod_premio = premio.cod_premio

GROUP BY
    edicion.cod_edicion,
    edicion.anio,
    participante.cod_participante,
    participante.nombre_participante,
    participante.apellido_participante,
    pais.nombre_pais,
    premio.nombre_premio;

-- ===========================================
-- View: vista_problemas_tema_edicion
-- ===========================================
CREATE OR REPLACE VIEW vista_problemas_tema_edicion AS
SELECT
    edicion.cod_edicion,
    edicion.anio,

    problema.dia,
    problema.num_problema,
    problema.cod_problema,
    problema.enunciado,

    tema.id_tema,
    tema.nombre_tema,

    tutor.cod_tutor AS cod_autor,
    tutor.nombre_tutor AS nombre_autor,
    tutor.apellido_tutor AS apellido_autor,

    problema.user_cod_usuario,
    problema.ultima_modificacion

FROM problema

JOIN edicion
    ON problema.edicion_cod_edicion = edicion.cod_edicion

JOIN tema
    ON problema.tema_id_tema = tema.id_tema

JOIN tutor
    ON problema.tutor_cod_autor = tutor.cod_tutor;
    

-- ===========================================
-- View: vista_delegaciones_pais
-- ===========================================
CREATE OR REPLACE VIEW vista_delegaciones_pais AS
SELECT
    pais.cod_pais,
    pais.nombre_pais,
    edicion.cod_edicion,
    edicion.anio,

    jefeDelegacion.cod_jefe,
    jefeDelegacion.nombre_jefe,
    jefeDelegacion.apellido_jefe,

    tutor.cod_tutor,
    tutor.nombre_tutor,
    tutor.apellido_tutor,

    COUNT(participacion.participante_cod_participante) AS numero_participantes,

    delegacion.user_cod_usuario,
    delegacion.ultima_modificacion

FROM delegacion

JOIN pais
    ON delegacion.pais_cod_pais = pais.cod_pais

JOIN edicion
    ON delegacion.edicion_cod_edicion = edicion.cod_edicion

JOIN jefeDelegacion
    ON delegacion.jefeDelegacion_cod_jefe = jefeDelegacion.cod_jefe

JOIN tutor
    ON delegacion.tutor_cod_tutor = tutor.cod_tutor

-- Aunque una delegacion aun no tenga participantes, debe salir --
LEFT JOIN participacion
    ON delegacion.pais_cod_pais = participacion.delegacion_pais_cod_pais
    AND delegacion.edicion_cod_edicion = participacion.delegacion_edicion_cod_edicion

GROUP BY
    pais.cod_pais,
    pais.nombre_pais,
    edicion.cod_edicion,
    edicion.anio,
    jefeDelegacion.cod_jefe,
    jefeDelegacion.nombre_jefe,
    jefeDelegacion.apellido_jefe,
    tutor.cod_tutor,
    tutor.nombre_tutor,
    tutor.apellido_tutor,
    delegacion.user_cod_usuario,
    delegacion.ultima_modificacion;
    

-- ===========================================
-- View: vista_soluciones_problema
-- ===========================================
CREATE OR REPLACE VIEW vista_soluciones_problema AS
SELECT
    edicion.cod_edicion,
    edicion.anio,

    problema.cod_problema,
    problema.num_problema,
    problema.dia,
    problema.enunciado,

    solucion.cod_solucion,
    solucion.solucion,

    tutor.cod_tutor AS cod_autor_solucion,
    tutor.nombre_tutor AS nombre_autor_solucion,
    tutor.apellido_tutor AS apellido_autor_solucion,

    solucion.user_cod_usuario,
    solucion.ultima_modificacion

FROM solucion

JOIN problema
    ON solucion.problema_cod_problema = problema.cod_problema

JOIN edicion
    ON problema.edicion_cod_edicion = edicion.cod_edicion

JOIN tutor
    ON solucion.tutor_cod_tutor = tutor.cod_tutor;


-- ===========================================
-- View: vista_premios_edicion
-- ===========================================

CREATE OR REPLACE VIEW vista_premios_edicion AS
SELECT
    edicion.cod_edicion,
    edicion.anio,

    pais.cod_pais,
    pais.nombre_pais,

    participante.cod_participante,
    participante.nombre_participante,
    participante.apellido_participante,

    premio.cod_premio,
    premio.nombre_premio,

    participacion.status_registro,

    SUM(puntaje.puntaje) AS puntaje_total,

    MAX(puntaje.user_cod_usuario) AS user_cod_usuario,
    MAX(puntaje.ultima_modificacion) AS ultima_modificacion

FROM participacion

JOIN participante
    ON participacion.participante_cod_participante = participante.cod_participante

JOIN delegacion
    ON participacion.delegacion_pais_cod_pais = delegacion.pais_cod_pais
    AND participacion.delegacion_edicion_cod_edicion = delegacion.edicion_cod_edicion

JOIN edicion
    ON delegacion.edicion_cod_edicion = edicion.cod_edicion

JOIN pais
    ON delegacion.pais_cod_pais = pais.cod_pais

JOIN premio
    ON participacion.premio_cod_premio = premio.cod_premio

JOIN puntaje
    ON participacion.participante_cod_participante = puntaje.participacion_participante_cod_participante
    AND participacion.delegacion_pais_cod_pais = puntaje.participacion_delegacion_pais_cod_pais
    AND participacion.delegacion_edicion_cod_edicion = puntaje.participacion_delegacion_edicion_cod_edicion

GROUP BY
    edicion.cod_edicion,
    edicion.anio,
    pais.cod_pais,
    pais.nombre_pais,
    participante.cod_participante,
    participante.nombre_participante,
    participante.apellido_participante,
    premio.cod_premio,
    premio.nombre_premio,
    participacion.status_registro;