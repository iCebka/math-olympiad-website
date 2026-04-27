-- Insertar usuario --
DROP PROCEDURE IF EXISTS insert_usuario;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_usuario`(
    IN p_cod_usuario VARCHAR(45),
    IN p_username VARCHAR(60),
    IN p_password_hash VARCHAR(255),
    IN p_rol VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    INSERT INTO user (
        cod_usuario,
        username,
        password_hash,
        rol
    ) VALUES (
        p_cod_usuario,
        p_username,
        p_password_hash,
        p_rol
    );

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;

-- update usuario
DROP PROCEDURE IF EXISTS update_usuario;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `update_usuario`(
    IN p_cod_usuario VARCHAR(45),
    IN p_username VARCHAR(60),
    IN p_password_hash VARCHAR(255),
    IN p_rol VARCHAR(45),
    IN p_estado VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    UPDATE user
    SET username = p_username,
        password_hash = p_password_hash,
        rol = p_rol,
        estado = p_estado
    WHERE cod_usuario = p_cod_usuario;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;

-- Delete usuario (delete logico con estado)
DROP PROCEDURE IF EXISTS delete_usuario;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_usuario`(
    IN p_cod_usuario VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    UPDATE user
    SET estado = 'inactivo'
    WHERE cod_usuario = p_cod_usuario;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;

-- Insertar país
DROP PROCEDURE IF EXISTS insert_pais;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_pais`(
    IN p_cod_pais VARCHAR(45),
    IN p_nombre VARCHAR(60),
    IN p_idioma VARCHAR(60),
    IN p_continente VARCHAR(60),
    IN p_contacto VARCHAR(100),
    IN p_user VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    INSERT INTO pais (
        cod_pais,
        nombre_pais,
        idioma,
        continente,
        contacto_pais,
        user_cod_usuario,
        ultima_modificacion
    ) VALUES (
        p_cod_pais,
        p_nombre,
        p_idioma,
        p_continente,
        p_contacto,
        p_user,
        CURDATE()
    );

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;

-- Update país
DROP PROCEDURE IF EXISTS update_pais;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `update_pais`(
    IN p_cod_pais VARCHAR(45),
    IN p_nombre VARCHAR(60),
    IN p_idioma VARCHAR(60),
    IN p_continente VARCHAR(60),
    IN p_contacto VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    UPDATE pais
    SET nombre_pais = p_nombre,
        idioma = p_idioma,
        continente = p_continente,
        contacto_pais = p_contacto,
        ultima_modificacion = CURDATE()
    WHERE cod_pais = p_cod_pais;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;

-- Delete país
DROP PROCEDURE IF EXISTS delete_pais;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_pais`(
    IN p_cod_pais VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    DELETE FROM pais
    WHERE cod_pais = p_cod_pais;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;

-- Insertar ciudad --
DROP PROCEDURE IF EXISTS insert_ciudad;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_ciudad`(
    IN p_cod_ciudad VARCHAR(45),
    IN p_nombre VARCHAR(60),
    IN p_pais VARCHAR(45),
    IN p_user VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    INSERT INTO ciudad (
        cod_ciudad,
        nombre_ciudad,
        pais_cod_pais,
        user_cod_usuario,
        ultima_modificacion
    ) VALUES (
        p_cod_ciudad,
        p_nombre,
        p_pais,
        p_user,
        CURDATE()
    );

    COMMIT;

    SELECT 0 AS error;

END $$

DELIMITER ;
-- Update ciudad
DROP PROCEDURE IF EXISTS update_ciudad;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `update_ciudad`(
    IN p_cod_ciudad VARCHAR(45),
    IN p_nombre VARCHAR(60),
    IN p_pais VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    UPDATE ciudad
    SET nombre_ciudad = p_nombre,
        pais_cod_pais = p_pais,
        ultima_modificacion = CURDATE()
    WHERE cod_ciudad = p_cod_ciudad;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;

-- Delete ciudad
DROP PROCEDURE IF EXISTS delete_ciudad;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_ciudad`(
    IN p_cod_ciudad VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    DELETE FROM ciudad
    WHERE cod_ciudad = p_cod_ciudad;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;

-- Insertar escuela --
DROP PROCEDURE IF EXISTS insert_escuela;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_escuela`(
    IN p_cod_escuela VARCHAR(45),
    IN p_nombre VARCHAR(60),
    IN p_contacto VARCHAR(100),
    IN p_ciudad VARCHAR(45),
    IN p_user VARCHAR(45)
)
BEGIN
    /* Handler para error SQL */
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    /* Handler para warning SQL */
    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    INSERT INTO escuela (
        cod_escuela,
        nombre_escuela,
        contacto_escuela,
        ciudad_cod_ciudad,
        user_cod_usuario,
        ultima_modificacion
    ) VALUES (
        p_cod_escuela,
        p_nombre,
        p_contacto,
        p_ciudad,
        p_user,
        CURDATE()
    );

    COMMIT;

    SELECT 0 AS error;

END $$

DELIMITER ;

-- Actualizar escuela --
DROP PROCEDURE IF EXISTS update_escuela;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `update_escuela`(
    IN p_cod_escuela VARCHAR(45),
    IN p_nombre VARCHAR(60),
    IN p_contacto VARCHAR(100),
    IN p_ciudad VARCHAR(45),
    IN p_user VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    UPDATE escuela
    SET
        nombre_escuela = p_nombre,
        contacto_escuela = p_contacto,
        ciudad_cod_ciudad = p_ciudad,
        user_cod_usuario = p_user,
        ultima_modificacion = CURDATE()
    WHERE cod_escuela = p_cod_escuela;

    COMMIT;

    SELECT 0 AS error;

END $$

DELIMITER ;

-- Eliminar escuela --
DROP PROCEDURE IF EXISTS delete_escuela;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_escuela`(
    IN p_cod_escuela VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    DELETE FROM escuela
    WHERE cod_escuela = p_cod_escuela;

    COMMIT;

    SELECT 0 AS error;

END $$

DELIMITER ;

-- Insertar participante -- 
DROP PROCEDURE IF EXISTS insert_participante;
DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_participante`(
    IN p_cod_participante VARCHAR(60),
    IN p_nombre VARCHAR(60),
    IN p_apellido VARCHAR(60),
    IN p_pais VARCHAR(45),
    IN p_escuela VARCHAR(45),
    IN p_user VARCHAR(45)
)
BEGIN
    /* Handler para error SQL */
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 1 AS error;
        ROLLBACK;
    END;

    /* Handler para warning SQL */
    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        SELECT 1 AS error;
        ROLLBACK;
    END;

    /* Inicia transacción */
    START TRANSACTION;

    /* Insert participante */
    INSERT INTO participante (
        cod_participante,
        nombre_participante,
        apellido_participante,
        pais_cod_pais,
        escuela_cod_escuela,
        user_cod_usuario,
        ultima_modificacion
    ) VALUES (
        p_cod_participante,
        p_nombre,
        p_apellido,
        p_pais,
        p_escuela,
        p_user,
        CURDATE()
    );

    /* Fin de transacción */
    COMMIT;

    /* Todo OK */
    SELECT 0 AS error;

END $$

DELIMITER ;


-- Insertar premio --
DROP PROCEDURE IF EXISTS insert_premio;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_premio`(
    IN p_cod_premio INT,
    IN p_nombre VARCHAR(60),
    IN p_descripcion VARCHAR(60),
    IN p_user VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    INSERT INTO premio (
        cod_premio,
        nombre_premio,
        descripcion,
        user_cod_usuario,
        ultima_modificacion
    ) VALUES (
        p_cod_premio,
        p_nombre,
        p_descripcion,
        p_user,
        CURDATE()
    );

    COMMIT;

    SELECT 0 AS error;

END $$

DELIMITER ;

-- Actualizar premio --
DROP PROCEDURE IF EXISTS update_premio;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `update_premio`(
    IN p_cod_premio INT,
    IN p_nombre VARCHAR(60),
    IN p_descripcion VARCHAR(60),
    IN p_user VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    UPDATE premio
    SET
        nombre_premio = p_nombre,
        descripcion = p_descripcion,
        user_cod_usuario = p_user,
        ultima_modificacion = CURDATE()
    WHERE cod_premio = p_cod_premio;

    COMMIT;

    SELECT 0 AS error;

END $$

DELIMITER ;

-- Eliminar premio --
DROP PROCEDURE IF EXISTS delete_premio;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_premio`(
    IN p_cod_premio INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    DELETE FROM premio
    WHERE cod_premio = p_cod_premio;

    COMMIT;

    SELECT 0 AS error;

END $$

DELIMITER ;

-- Insertar tutor
DROP PROCEDURE IF EXISTS insert_tutor;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_tutor`(
    IN p_cod_tutor VARCHAR(45),
    IN p_nombre VARCHAR(60),
    IN p_apellido VARCHAR(60),
    IN p_pais VARCHAR(45),
    IN p_user VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    INSERT INTO tutor (
        cod_tutor,
        nombre_tutor,
        apellido_tutor,
        pais_cod_pais,
        user_cod_usuario,
        ultima_modificacion
    ) VALUES (
        p_cod_tutor,
        p_nombre,
        p_apellido,
        p_pais,
        p_user,
        CURDATE()
    );

    COMMIT;

    SELECT 0 AS error;

END $$

DELIMITER ;

-- Update tutor
DROP PROCEDURE IF EXISTS update_tutor;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `update_tutor`(
    IN p_cod_tutor VARCHAR(45),
    IN p_nombre VARCHAR(60),
    IN p_apellido VARCHAR(60),
    IN p_pais VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    UPDATE tutor
    SET nombre_tutor = p_nombre,
        apellido_tutor = p_apellido,
        pais_cod_pais = p_pais,
        ultima_modificacion = CURDATE()
    WHERE cod_tutor = p_cod_tutor;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Delete tutor
DROP PROCEDURE IF EXISTS delete_tutor;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_tutor`(
    IN p_cod_tutor VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    DELETE FROM tutor
    WHERE cod_tutor = p_cod_tutor;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;

-- Insertar tema
DROP PROCEDURE IF EXISTS insert_tema;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_tema`(
    IN p_id_tema VARCHAR(45),
    IN p_nombre VARCHAR(80),
    IN p_user VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    INSERT INTO tema (
        id_tema,
        nombre_tema,
        user_cod_usuario,
        ultima_modificacion
    ) VALUES (
        p_id_tema,
        p_nombre,
        p_user,
        CURDATE()
    );

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Update tema
DROP PROCEDURE IF EXISTS update_tema;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `update_tema`(
    IN p_id_tema VARCHAR(45),
    IN p_nombre VARCHAR(80)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    UPDATE tema
    SET nombre_tema = p_nombre,
        ultima_modificacion = CURDATE()
    WHERE id_tema = p_id_tema;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Delete tema
DROP PROCEDURE IF EXISTS delete_tema;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_tema`(
    IN p_id_tema VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    DELETE FROM tema
    WHERE id_tema = p_id_tema;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;

-- Insertar jefe de delegación
DROP PROCEDURE IF EXISTS insert_jefe_delegacion;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_jefe_delegacion`(
    IN p_cod_jefe VARCHAR(45),
    IN p_nombre VARCHAR(60),
    IN p_apellido VARCHAR(60),
    IN p_pais VARCHAR(45),
    IN p_user VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    INSERT INTO jefeDelegacion (
        cod_jefe,
        nombre_jefe,
        apellido_jefe,
        pais_cod_pais,
        user_cod_usuario,
        ultima_modificacion
    ) VALUES (
        p_cod_jefe,
        p_nombre,
        p_apellido,
        p_pais,
        p_user,
        CURDATE()
    );

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Update jefe de delegación
DROP PROCEDURE IF EXISTS update_jefe_delegacion;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `update_jefe_delegacion`(
    IN p_cod_jefe VARCHAR(45),
    IN p_nombre VARCHAR(60),
    IN p_apellido VARCHAR(60),
    IN p_pais VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    UPDATE jefeDelegacion
    SET nombre_jefe = p_nombre,
        apellido_jefe = p_apellido,
        pais_cod_pais = p_pais,
        ultima_modificacion = CURDATE()
    WHERE cod_jefe = p_cod_jefe;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Delete jefe de delegación
DROP PROCEDURE IF EXISTS delete_jefe_delegacion;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_jefe_delegacion`(
    IN p_cod_jefe VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    DELETE FROM jefeDelegacion
    WHERE cod_jefe = p_cod_jefe;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Insertar problema
DROP PROCEDURE IF EXISTS insert_problema;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_problema`(
    IN p_cod_problema VARCHAR(60),
    IN p_enunciado VARCHAR(200),
    IN p_num_problema INT,
    IN p_dia INT,
    IN p_tutor VARCHAR(45),
    IN p_edicion VARCHAR(45),
    IN p_tema VARCHAR(45),
    IN p_user VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    INSERT INTO problema (
        cod_problema,
        enunciado,
        num_problema,
        dia,
        tutor_cod_autor,
        edicion_cod_edicion,
        tema_id_tema,
        user_cod_usuario,
        ultima_modificacion
    ) VALUES (
        p_cod_problema,
        p_enunciado,
        p_num_problema,
        p_dia,
        p_tutor,
        p_edicion,
        p_tema,
        p_user,
        CURDATE()
    );

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Update problema
DROP PROCEDURE IF EXISTS update_problema;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `update_problema`(
    IN p_cod_problema VARCHAR(60),
    IN p_enunciado VARCHAR(200),
    IN p_num_problema INT,
    IN p_dia INT,
    IN p_tutor VARCHAR(45),
    IN p_edicion VARCHAR(45),
    IN p_tema VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    UPDATE problema
    SET enunciado = p_enunciado,
        num_problema = p_num_problema,
        dia = p_dia,
        tutor_cod_autor = p_tutor,
        edicion_cod_edicion = p_edicion,
        tema_id_tema = p_tema,
        ultima_modificacion = CURDATE()
    WHERE cod_problema = p_cod_problema;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Delete problema
DROP PROCEDURE IF EXISTS delete_problema;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_problema`(
    IN p_cod_problema VARCHAR(60)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    DELETE FROM problema
    WHERE cod_problema = p_cod_problema;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Insertar solución
DROP PROCEDURE IF EXISTS insert_solucion;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_solucion`(
    IN p_cod_solucion VARCHAR(60),
    IN p_solucion VARCHAR(200),
    IN p_tutor VARCHAR(45),
    IN p_problema VARCHAR(60),
    IN p_user VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    INSERT INTO solucion (
        cod_solucion,
        solucion,
        tutor_cod_tutor,
        problema_cod_problema,
        user_cod_usuario,
        ultima_modificacion
    ) VALUES (
        p_cod_solucion,
        p_solucion,
        p_tutor,
        p_problema,
        p_user,
        CURDATE()
    );

    COMMIT;

    SELECT 0 AS error;

END $$

DELIMITER ;

-- Update solución
DROP PROCEDURE IF EXISTS update_solucion;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `update_solucion`(
    IN p_cod_solucion VARCHAR(60),
    IN p_solucion VARCHAR(200),
    IN p_tutor VARCHAR(45),
    IN p_problema VARCHAR(60)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    UPDATE solucion
    SET solucion = p_solucion,
        tutor_cod_tutor = p_tutor,
        problema_cod_problema = p_problema,
        ultima_modificacion = CURDATE()
    WHERE cod_solucion = p_cod_solucion;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Delete solución
DROP PROCEDURE IF EXISTS delete_solucion;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_solucion`(
    IN p_cod_solucion VARCHAR(60)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    DELETE FROM solucion
    WHERE cod_solucion = p_cod_solucion;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Insertar participante
DROP PROCEDURE IF EXISTS insert_participante;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_participante`(
    IN p_cod_participante VARCHAR(60),
    IN p_nombre VARCHAR(60),
    IN p_apellido VARCHAR(60),
    IN p_pais VARCHAR(45),
    IN p_escuela VARCHAR(45),
    IN p_user VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    INSERT INTO participante (
        cod_participante,
        nombre_participante,
        apellido_participante,
        pais_cod_pais,
        escuela_cod_escuela,
        user_cod_usuario,
        ultima_modificacion
    ) VALUES (
        p_cod_participante,
        p_nombre,
        p_apellido,
        p_pais,
        p_escuela,
        p_user,
        CURDATE()
    );

    COMMIT;

    SELECT 0 AS error;

END $$

DELIMITER ;
-- Update participante
DROP PROCEDURE IF EXISTS update_participante;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `update_participante`(
    IN p_cod_participante VARCHAR(60),
    IN p_nombre VARCHAR(60),
    IN p_apellido VARCHAR(60),
    IN p_pais VARCHAR(45),
    IN p_escuela VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    UPDATE participante
    SET nombre_participante = p_nombre,
        apellido_participante = p_apellido,
        pais_cod_pais = p_pais,
        escuela_cod_escuela = p_escuela,
        ultima_modificacion = CURDATE()
    WHERE cod_participante = p_cod_participante;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Delete participante
DROP PROCEDURE IF EXISTS delete_participante;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_participante`(
    IN p_cod_participante VARCHAR(60)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    DELETE FROM participante
    WHERE cod_participante = p_cod_participante;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;



-- Insertar edición
DROP PROCEDURE IF EXISTS insert_edicion;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_edicion`(
    IN p_cod_edicion VARCHAR(45),
    IN p_anio INT,
    IN p_fecha_inicio DATE,
    IN p_fecha_fin DATE,
    IN p_contacto VARCHAR(100),
    IN p_pais_anfitrion VARCHAR(45),
    IN p_ciudad_anfitrion VARCHAR(45),
    IN p_user VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    INSERT INTO edicion (
        cod_edicion,
        anio,
        fecha_inicio,
        fecha_fin,
        contacto_edicion,
        pais_cod_anfitrion,
        ciudad_cod_anfitrion,
        user_cod_usuario,
        ultima_modificacion
    ) VALUES (
        p_cod_edicion,
        p_anio,
        p_fecha_inicio,
        p_fecha_fin,
        p_contacto,
        p_pais_anfitrion,
        p_ciudad_anfitrion,
        p_user,
        CURDATE()
    );

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Update edición
DROP PROCEDURE IF EXISTS update_edicion;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `update_edicion`(
    IN p_cod_edicion VARCHAR(45),
    IN p_anio INT,
    IN p_fecha_inicio DATE,
    IN p_fecha_fin DATE,
    IN p_contacto VARCHAR(100),
    IN p_pais_anfitrion VARCHAR(45),
    IN p_ciudad_anfitrion VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    UPDATE edicion
    SET anio = p_anio,
        fecha_inicio = p_fecha_inicio,
        fecha_fin = p_fecha_fin,
        contacto_edicion = p_contacto,
        pais_cod_anfitrion = p_pais_anfitrion,
        ciudad_cod_anfitrion = p_ciudad_anfitrion,
        ultima_modificacion = CURDATE()
    WHERE cod_edicion = p_cod_edicion;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Delete edición
DROP PROCEDURE IF EXISTS delete_edicion;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_edicion`(
    IN p_cod_edicion VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    DELETE FROM edicion
    WHERE cod_edicion = p_cod_edicion;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;



-- Insertar delegación
DROP PROCEDURE IF EXISTS insert_delegacion;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_delegacion`(
    IN p_pais VARCHAR(45),
    IN p_edicion VARCHAR(45),
    IN p_tutor VARCHAR(45),
    IN p_jefe VARCHAR(45),
    IN p_user VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    INSERT INTO delegacion (
        pais_cod_pais,
        edicion_cod_edicion,
        tutor_cod_tutor,
        jefeDelegacion_cod_jefe,
        user_cod_usuario,
        ultima_modificacion
    ) VALUES (
        p_pais,
        p_edicion,
        p_tutor,
        p_jefe,
        p_user,
        CURDATE()
    );

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Update delegación
DROP PROCEDURE IF EXISTS update_delegacion;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `update_delegacion`(
    IN p_pais VARCHAR(45),
    IN p_edicion VARCHAR(45),
    IN p_tutor VARCHAR(45),
    IN p_jefe VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    UPDATE delegacion
    SET tutor_cod_tutor = p_tutor,
        jefeDelegacion_cod_jefe = p_jefe,
        ultima_modificacion = CURDATE()
    WHERE pais_cod_pais = p_pais
      AND edicion_cod_edicion = p_edicion;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Delete delegación
DROP PROCEDURE IF EXISTS delete_delegacion;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_delegacion`(
    IN p_pais VARCHAR(45),
    IN p_edicion VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    DELETE FROM delegacion
    WHERE pais_cod_pais = p_pais
      AND edicion_cod_edicion = p_edicion;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;

-- Insertar participación
DROP PROCEDURE IF EXISTS insert_participacion;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_participacion`(
    IN p_participante VARCHAR(60),
    IN p_pais VARCHAR(45),
    IN p_edicion VARCHAR(45),
    IN p_fecha DATE,
    IN p_status VARCHAR(60),
    IN p_premio INT,
    IN p_user VARCHAR(45)
)
BEGIN
    DECLARE v_count INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    -- Validar que no exista ya la participación
    SELECT COUNT(*) INTO v_count
    FROM participacion
    WHERE participante_cod_participante = p_participante
      AND delegacion_pais_cod_pais = p_pais
      AND delegacion_edicion_cod_edicion = p_edicion;

    IF v_count > 0 THEN
        ROLLBACK;
        SELECT 1 AS error;
    ELSE

        INSERT INTO participacion (
            participante_cod_participante,
            delegacion_pais_cod_pais,
            delegacion_edicion_cod_edicion,
            fecha_registro,
            status_registro,
            premio_cod_premio,
            user_cod_usuario,
            ultima_modificacion
        ) VALUES (
            p_participante,
            p_pais,
            p_edicion,
            p_fecha,
            p_status,
            p_premio,
            p_user,
            CURDATE()
        );

        COMMIT;
        SELECT 0 AS error;

    END IF;

END $$

DELIMITER ;

-- Update participación
DROP PROCEDURE IF EXISTS update_participacion;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `update_participacion`(
    IN p_participante VARCHAR(60),
    IN p_pais VARCHAR(45),
    IN p_edicion VARCHAR(45),
    IN p_fecha DATE,
    IN p_status VARCHAR(60),
    IN p_premio INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    UPDATE participacion
    SET fecha_registro = p_fecha,
        status_registro = p_status,
        premio_cod_premio = p_premio,
        ultima_modificacion = CURDATE()
    WHERE participante_cod_participante = p_participante
      AND delegacion_pais_cod_pais = p_pais
      AND delegacion_edicion_cod_edicion = p_edicion;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Delete participación
DROP PROCEDURE IF EXISTS delete_participacion;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_participacion`(
    IN p_participante VARCHAR(60),
    IN p_pais VARCHAR(45),
    IN p_edicion VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    DELETE FROM participacion
    WHERE participante_cod_participante = p_participante
      AND delegacion_pais_cod_pais = p_pais
      AND delegacion_edicion_cod_edicion = p_edicion;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;

-- Insertar puntaje
DROP PROCEDURE IF EXISTS insert_puntaje;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_puntaje`(
    IN p_participante VARCHAR(60),
    IN p_pais VARCHAR(45),
    IN p_edicion VARCHAR(45),
    IN p_problema VARCHAR(60),
    IN p_puntaje DECIMAL,
    IN p_tutor_revisor VARCHAR(45),
    IN p_user VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    INSERT INTO puntaje (
        participacion_participante_cod_participante,
        participacion_delegacion_pais_cod_pais,
        participacion_delegacion_edicion_cod_edicion,
        problema_cod_problema,
        puntaje,
        tutor_cod_revisor,
        user_cod_usuario,
        ultima_modificacion
    ) VALUES (
        p_participante,
        p_pais,
        p_edicion,
        p_problema,
        p_puntaje,
        p_tutor_revisor,
        p_user,
        CURDATE()
    );

    COMMIT;

    SELECT 0 AS error;

END $$

DELIMITER ;

-- Update puntaje
DROP PROCEDURE IF EXISTS update_puntaje;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `update_puntaje`(
    IN p_participante VARCHAR(60),
    IN p_pais VARCHAR(45),
    IN p_edicion VARCHAR(45),
    IN p_problema VARCHAR(60),
    IN p_puntaje DECIMAL,
    IN p_tutor_revisor VARCHAR(45)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    UPDATE puntaje
    SET puntaje = p_puntaje,
        tutor_cod_revisor = p_tutor_revisor,
        ultima_modificacion = CURDATE()
    WHERE participacion_participante_cod_participante = p_participante
      AND participacion_delegacion_pais_cod_pais = p_pais
      AND participacion_delegacion_edicion_cod_edicion = p_edicion
      AND problema_cod_problema = p_problema;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;


-- Delete puntaje
DROP PROCEDURE IF EXISTS delete_puntaje;

DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_puntaje`(
    IN p_participante VARCHAR(60),
    IN p_pais VARCHAR(45),
    IN p_edicion VARCHAR(45),
    IN p_problema VARCHAR(60)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 1 AS error;
    END;

    START TRANSACTION;

    DELETE FROM puntaje
    WHERE participacion_participante_cod_participante = p_participante
      AND participacion_delegacion_pais_cod_pais = p_pais
      AND participacion_delegacion_edicion_cod_edicion = p_edicion
      AND problema_cod_problema = p_problema;

    COMMIT;

    SELECT 0 AS error;
END $$

DELIMITER ;
