-- Procedure central de auditoría
DROP PROCEDURE IF EXISTS registrar_auditoria;

DELIMITER $$

CREATE PROCEDURE registrar_auditoria(
    IN p_nombre_tabla VARCHAR(45),
    IN p_tipo_operacion VARCHAR(45),
    IN p_descripcion VARCHAR(255),
    IN p_user_cod_usuario VARCHAR(45)
)
BEGIN
    INSERT INTO auditLog (
        cod_log,
        nombre_tabla,
        tipo_operacion,
        fecha_hora,
        descripcion,
        user_cod_usuario
    ) VALUES (
        UUID(),
        p_nombre_tabla,
        p_tipo_operacion,
        NOW(),
        p_descripcion,
        p_user_cod_usuario
    );
END $$

DELIMITER ;

-- Trigger al insertar usuario
DROP TRIGGER IF EXISTS trg_user_insert_audit;

DELIMITER $$

CREATE TRIGGER trg_user_insert_audit
AFTER INSERT ON user
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'user',
        'INSERT',
        CONCAT('Usuario creado mediante insert_usuario: ', NEW.cod_usuario),
        NEW.cod_usuario
    );
END $$

DELIMITER ;

-- Trigger al actualizar usuario
DROP TRIGGER IF EXISTS trg_user_update_audit;

DELIMITER $$

CREATE TRIGGER trg_user_update_audit
AFTER UPDATE ON user
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'user',
        'UPDATE',
        CONCAT(
            'Usuario actualizado: ', NEW.cod_usuario
        ),
        NEW.cod_usuario
    );
END $$

DELIMITER ;

-- Trigger al insertar país
DROP TRIGGER IF EXISTS trg_pais_insert_audit;

DELIMITER $$

CREATE TRIGGER trg_pais_insert_audit
AFTER INSERT ON pais
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'pais',
        'INSERT',
        CONCAT('País creado: ', NEW.cod_pais),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;

-- Trigger al actualizar país
DROP TRIGGER IF EXISTS trg_pais_update_audit;

DELIMITER $$

CREATE TRIGGER trg_pais_update_audit
AFTER UPDATE ON pais
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'pais',
        'UPDATE',
        CONCAT('País actualizado: ', NEW.cod_pais),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;

-- Trigger al eliminar país
DROP TRIGGER IF EXISTS trg_pais_delete_audit;

DELIMITER $$

CREATE TRIGGER trg_pais_delete_audit
AFTER DELETE ON pais
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'pais',
        'DELETE',
        CONCAT('País eliminado: ', OLD.cod_pais),
        OLD.user_cod_usuario
    );
END $$

DELIMITER ;

-- Trigger al insertar ciudad
DROP TRIGGER IF EXISTS trg_ciudad_insert_audit;

DELIMITER $$

CREATE TRIGGER trg_ciudad_insert_audit
AFTER INSERT ON ciudad
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'ciudad',
        'INSERT',
        CONCAT('Ciudad creada: ', NEW.cod_ciudad),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;

-- Trigger al actualizar ciudad
DROP TRIGGER IF EXISTS trg_ciudad_update_audit;

DELIMITER $$

CREATE TRIGGER trg_ciudad_update_audit
AFTER UPDATE ON ciudad
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'ciudad',
        'UPDATE',
        CONCAT('Ciudad actualizada: ', NEW.cod_ciudad),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;

-- Trigger al eliminar ciudad
DROP TRIGGER IF EXISTS trg_ciudad_delete_audit;

DELIMITER $$

CREATE TRIGGER trg_ciudad_delete_audit
AFTER DELETE ON ciudad
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'ciudad',
        'DELETE',
        CONCAT('Ciudad eliminada: ', OLD.cod_ciudad),
        OLD.user_cod_usuario
    );
END $$

DELIMITER ;

-- Trigger al insertar escuela
DROP TRIGGER IF EXISTS trg_escuela_insert_audit;

DELIMITER $$

CREATE TRIGGER trg_escuela_insert_audit
AFTER INSERT ON escuela
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'escuela',
        'INSERT',
        CONCAT('Escuela creada: ', NEW.cod_escuela),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;

-- Trigger al actualizar escuela
DROP TRIGGER IF EXISTS trg_escuela_update_audit;

DELIMITER $$

CREATE TRIGGER trg_escuela_update_audit
AFTER UPDATE ON escuela
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'escuela',
        'UPDATE',
        CONCAT('Escuela actualizada: ', NEW.cod_escuela),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;

-- Trigger al eliminar escuela
DROP TRIGGER IF EXISTS trg_escuela_delete_audit;

DELIMITER $$

CREATE TRIGGER trg_escuela_delete_audit
AFTER DELETE ON escuela
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'escuela',
        'DELETE',
        CONCAT('Escuela eliminada: ', OLD.cod_escuela),
        OLD.user_cod_usuario
    );
END $$

DELIMITER ;

-- Trigger al insertar premio
DROP TRIGGER IF EXISTS trg_premio_insert_audit;

DELIMITER $$

CREATE TRIGGER trg_premio_insert_audit
AFTER INSERT ON premio
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'premio',
        'INSERT',
        CONCAT('Premio creado: ', NEW.cod_premio),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;

-- Trigger al actualizar premio
DROP TRIGGER IF EXISTS trg_premio_update_audit;

DELIMITER $$

CREATE TRIGGER trg_premio_update_audit
AFTER UPDATE ON premio
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'premio',
        'UPDATE',
        CONCAT('Premio actualizado: ', NEW.cod_premio),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;

-- Trigger al eliminar premio
DROP TRIGGER IF EXISTS trg_premio_delete_audit;

DELIMITER $$

CREATE TRIGGER trg_premio_delete_audit
AFTER DELETE ON premio
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'premio',
        'DELETE',
        CONCAT('Premio eliminado: ', OLD.cod_premio),
        OLD.user_cod_usuario
    );
END $$

DELIMITER ;



-- Trigger al insertar tema
DROP TRIGGER IF EXISTS trg_tema_insert_audit;

DELIMITER $$

CREATE TRIGGER trg_tema_insert_audit
AFTER INSERT ON tema
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'tema',
        'INSERT',
        CONCAT('Tema creado: ', NEW.id_tema),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al actualizar tema
DROP TRIGGER IF EXISTS trg_tema_update_audit;

DELIMITER $$

CREATE TRIGGER trg_tema_update_audit
AFTER UPDATE ON tema
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'tema',
        'UPDATE',
        CONCAT('Tema actualizado: ', NEW.id_tema),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al eliminar tema
DROP TRIGGER IF EXISTS trg_tema_delete_audit;

DELIMITER $$

CREATE TRIGGER trg_tema_delete_audit
AFTER DELETE ON tema
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'tema',
        'DELETE',
        CONCAT('Tema eliminado: ', OLD.id_tema),
        OLD.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al insertar jefe de delegación
DROP TRIGGER IF EXISTS trg_jefe_delegacion_insert_audit;

DELIMITER $$

CREATE TRIGGER trg_jefe_delegacion_insert_audit
AFTER INSERT ON jefeDelegacion
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'jefeDelegacion',
        'INSERT',
        CONCAT('Jefe de delegación creado: ', NEW.cod_jefe),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al actualizar jefe de delegación
DROP TRIGGER IF EXISTS trg_jefe_delegacion_update_audit;

DELIMITER $$

CREATE TRIGGER trg_jefe_delegacion_update_audit
AFTER UPDATE ON jefeDelegacion
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'jefeDelegacion',
        'UPDATE',
        CONCAT('Jefe de delegación actualizado: ', NEW.cod_jefe),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al eliminar jefe de delegación
DROP TRIGGER IF EXISTS trg_jefe_delegacion_delete_audit;

DELIMITER $$

CREATE TRIGGER trg_jefe_delegacion_delete_audit
AFTER DELETE ON jefeDelegacion
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'jefeDelegacion',
        'DELETE',
        CONCAT('Jefe de delegación eliminado: ', OLD.cod_jefe),
        OLD.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al insertar tutor
DROP TRIGGER IF EXISTS trg_tutor_insert_audit;

DELIMITER $$

CREATE TRIGGER trg_tutor_insert_audit
AFTER INSERT ON tutor
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'tutor',
        'INSERT',
        CONCAT('Tutor creado: ', NEW.cod_tutor),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al actualizar tutor
DROP TRIGGER IF EXISTS trg_tutor_update_audit;

DELIMITER $$

CREATE TRIGGER trg_tutor_update_audit
AFTER UPDATE ON tutor
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'tutor',
        'UPDATE',
        CONCAT('Tutor actualizado: ', NEW.cod_tutor),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al eliminar tutor
DROP TRIGGER IF EXISTS trg_tutor_delete_audit;

DELIMITER $$

CREATE TRIGGER trg_tutor_delete_audit
AFTER DELETE ON tutor
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'tutor',
        'DELETE',
        CONCAT('Tutor eliminado: ', OLD.cod_tutor),
        OLD.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al insertar problema
DROP TRIGGER IF EXISTS trg_problema_insert_audit;

DELIMITER $$

CREATE TRIGGER trg_problema_insert_audit
AFTER INSERT ON problema
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'problema',
        'INSERT',
        CONCAT('Problema creado: ', NEW.cod_problema),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al actualizar problema
DROP TRIGGER IF EXISTS trg_problema_update_audit;

DELIMITER $$

CREATE TRIGGER trg_problema_update_audit
AFTER UPDATE ON problema
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'problema',
        'UPDATE',
        CONCAT('Problema actualizado: ', NEW.cod_problema),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al eliminar problema
DROP TRIGGER IF EXISTS trg_problema_delete_audit;

DELIMITER $$

CREATE TRIGGER trg_problema_delete_audit
AFTER DELETE ON problema
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'problema',
        'DELETE',
        CONCAT('Problema eliminado: ', OLD.cod_problema),
        OLD.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al insertar solución
DROP TRIGGER IF EXISTS trg_solucion_insert_audit;

DELIMITER $$

CREATE TRIGGER trg_solucion_insert_audit
AFTER INSERT ON solucion
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'solucion',
        'INSERT',
        CONCAT('Solución creada: ', NEW.cod_solucion),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al actualizar solución
DROP TRIGGER IF EXISTS trg_solucion_update_audit;

DELIMITER $$

CREATE TRIGGER trg_solucion_update_audit
AFTER UPDATE ON solucion
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'solucion',
        'UPDATE',
        CONCAT('Solución actualizada: ', NEW.cod_solucion),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al eliminar solución
DROP TRIGGER IF EXISTS trg_solucion_delete_audit;

DELIMITER $$

CREATE TRIGGER trg_solucion_delete_audit
AFTER DELETE ON solucion
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'solucion',
        'DELETE',
        CONCAT('Solución eliminada: ', OLD.cod_solucion),
        OLD.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al insertar edición
DROP TRIGGER IF EXISTS trg_edicion_insert_audit;

DELIMITER $$

CREATE TRIGGER trg_edicion_insert_audit
AFTER INSERT ON edicion
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'edicion',
        'INSERT',
        CONCAT('Edición creada: ', NEW.cod_edicion),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al actualizar edición
DROP TRIGGER IF EXISTS trg_edicion_update_audit;

DELIMITER $$

CREATE TRIGGER trg_edicion_update_audit
AFTER UPDATE ON edicion
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'edicion',
        'UPDATE',
        CONCAT('Edición actualizada: ', NEW.cod_edicion),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al eliminar edición
DROP TRIGGER IF EXISTS trg_edicion_delete_audit;

DELIMITER $$

CREATE TRIGGER trg_edicion_delete_audit
AFTER DELETE ON edicion
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'edicion',
        'DELETE',
        CONCAT('Edición eliminada: ', OLD.cod_edicion),
        OLD.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al insertar participante
DROP TRIGGER IF EXISTS trg_participante_insert_audit;

DELIMITER $$

CREATE TRIGGER trg_participante_insert_audit
AFTER INSERT ON participante
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'participante',
        'INSERT',
        CONCAT('Participante creado: ', NEW.cod_participante),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al actualizar participante
DROP TRIGGER IF EXISTS trg_participante_update_audit;

DELIMITER $$

CREATE TRIGGER trg_participante_update_audit
AFTER UPDATE ON participante
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'participante',
        'UPDATE',
        CONCAT('Participante actualizado: ', NEW.cod_participante),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al eliminar participante
DROP TRIGGER IF EXISTS trg_participante_delete_audit;

DELIMITER $$

CREATE TRIGGER trg_participante_delete_audit
AFTER DELETE ON participante
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'participante',
        'DELETE',
        CONCAT('Participante eliminado: ', OLD.cod_participante),
        OLD.user_cod_usuario
    );
END $$

DELIMITER ;

-- Trigger al insertar participación
DROP TRIGGER IF EXISTS trg_participacion_insert_audit;

DELIMITER $$

CREATE TRIGGER trg_participacion_insert_audit
AFTER INSERT ON participacion
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'participacion',
        'INSERT',
        CONCAT(
            'Participación creada: ',
            NEW.participante_cod_participante,
            ' - ',
            NEW.delegacion_pais_cod_pais,
            ' - ',
            NEW.delegacion_edicion_cod_edicion
        ),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al actualizar participación
DROP TRIGGER IF EXISTS trg_participacion_update_audit;

DELIMITER $$

CREATE TRIGGER trg_participacion_update_audit
AFTER UPDATE ON participacion
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'participacion',
        'UPDATE',
        CONCAT(
            'Participación actualizada: ',
            NEW.participante_cod_participante,
            ' - ',
            NEW.delegacion_pais_cod_pais,
            ' - ',
            NEW.delegacion_edicion_cod_edicion
        ),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al eliminar participación
DROP TRIGGER IF EXISTS trg_participacion_delete_audit;

DELIMITER $$

CREATE TRIGGER trg_participacion_delete_audit
AFTER DELETE ON participacion
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'participacion',
        'DELETE',
        CONCAT(
            'Participación eliminada: ',
            OLD.participante_cod_participante,
            ' - ',
            OLD.delegacion_pais_cod_pais,
            ' - ',
            OLD.delegacion_edicion_cod_edicion
        ),
        OLD.user_cod_usuario
    );
END $$

DELIMITER ;

-- Trigger al insertar delegación
DROP TRIGGER IF EXISTS trg_delegacion_insert_audit;

DELIMITER $$

CREATE TRIGGER trg_delegacion_insert_audit
AFTER INSERT ON delegacion
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'delegacion',
        'INSERT',
        CONCAT('Delegación creada: ', NEW.pais_cod_pais, ' - ', NEW.edicion_cod_edicion),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al actualizar delegación
DROP TRIGGER IF EXISTS trg_delegacion_update_audit;

DELIMITER $$

CREATE TRIGGER trg_delegacion_update_audit
AFTER UPDATE ON delegacion
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'delegacion',
        'UPDATE',
        CONCAT('Delegación actualizada: ', NEW.pais_cod_pais, ' - ', NEW.edicion_cod_edicion),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al eliminar delegación
DROP TRIGGER IF EXISTS trg_delegacion_delete_audit;

DELIMITER $$

CREATE TRIGGER trg_delegacion_delete_audit
AFTER DELETE ON delegacion
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'delegacion',
        'DELETE',
        CONCAT('Delegación eliminada: ', OLD.pais_cod_pais, ' - ', OLD.edicion_cod_edicion),
        OLD.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al insertar puntaje
DROP TRIGGER IF EXISTS trg_puntaje_insert_audit;

DELIMITER $$

CREATE TRIGGER trg_puntaje_insert_audit
AFTER INSERT ON puntaje
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'puntaje',
        'INSERT',
        CONCAT(
            'Puntaje creado: ',
            NEW.participacion_participante_cod_participante,
            ' - ',
            NEW.participacion_delegacion_pais_cod_pais,
            ' - ',
            NEW.participacion_delegacion_edicion_cod_edicion,
            ' - ',
            NEW.problema_cod_problema
        ),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al actualizar puntaje
DROP TRIGGER IF EXISTS trg_puntaje_update_audit;

DELIMITER $$

CREATE TRIGGER trg_puntaje_update_audit
AFTER UPDATE ON puntaje
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'puntaje',
        'UPDATE',
        CONCAT(
            'Puntaje actualizado: ',
            NEW.participacion_participante_cod_participante,
            ' - ',
            NEW.participacion_delegacion_pais_cod_pais,
            ' - ',
            NEW.participacion_delegacion_edicion_cod_edicion,
            ' - ',
            NEW.problema_cod_problema
        ),
        NEW.user_cod_usuario
    );
END $$

DELIMITER ;


-- Trigger al eliminar puntaje
DROP TRIGGER IF EXISTS trg_puntaje_delete_audit;

DELIMITER $$

CREATE TRIGGER trg_puntaje_delete_audit
AFTER DELETE ON puntaje
FOR EACH ROW
BEGIN
    CALL registrar_auditoria(
        'puntaje',
        'DELETE',
        CONCAT(
            'Puntaje eliminado: ',
            OLD.participacion_participante_cod_participante,
            ' - ',
            OLD.participacion_delegacion_pais_cod_pais,
            ' - ',
            OLD.participacion_delegacion_edicion_cod_edicion,
            ' - ',
            OLD.problema_cod_problema
        ),
        OLD.user_cod_usuario
    );
END $$

DELIMITER ;