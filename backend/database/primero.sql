-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`user`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`user` (
  `cod_usuario` VARCHAR(45) NOT NULL,
  `username` VARCHAR(60) NULL,
  `password_hash` VARCHAR(60) NULL,
  `rol` VARCHAR(45) NULL,
  `estado` VARCHAR(45) NULL,
  `fecha_creacion` DATE NULL,
  PRIMARY KEY (`cod_usuario`))
ENGINE = CSV;


-- -----------------------------------------------------
-- Table `mydb`.`pais`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`pais` (
  `cod_pais` VARCHAR(45) NOT NULL,
  `nombre_pais` VARCHAR(60) NULL,
  `idioma` VARCHAR(60) NULL,
  `continente` VARCHAR(60) NULL,
  `contacto_pais` VARCHAR(100) NULL,
  `user_cod_usuario` VARCHAR(45) NOT NULL,
  `ultima_modificacion` DATE NULL,
  PRIMARY KEY (`cod_pais`),
  INDEX `fk_pais_user1_idx` (`user_cod_usuario` ASC) VISIBLE,
  CONSTRAINT `fk_pais_user1`
    FOREIGN KEY (`user_cod_usuario`)
    REFERENCES `mydb`.`user` (`cod_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`ciudad`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`ciudad` (
  `cod_ciudad` VARCHAR(45) NOT NULL,
  `nombre_ciudad` VARCHAR(60) NULL,
  `pais_cod_pais` VARCHAR(45) NOT NULL,
  `user_cod_usuario` VARCHAR(45) NOT NULL,
  `ultima_modificacion` DATE NULL,
  PRIMARY KEY (`cod_ciudad`),
  INDEX `fk_ciudad_pais_idx` (`pais_cod_pais` ASC) VISIBLE,
  INDEX `fk_ciudad_user1_idx` (`user_cod_usuario` ASC) VISIBLE,
  CONSTRAINT `fk_ciudad_pais`
    FOREIGN KEY (`pais_cod_pais`)
    REFERENCES `mydb`.`pais` (`cod_pais`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_ciudad_user1`
    FOREIGN KEY (`user_cod_usuario`)
    REFERENCES `mydb`.`user` (`cod_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`escuela`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`escuela` (
  `cod_escuela` VARCHAR(45) NOT NULL,
  `nombre_escuela` VARCHAR(60) NULL,
  `contacto_escuela` VARCHAR(100) NULL,
  `ciudad_cod_ciudad` VARCHAR(45) NOT NULL,
  `user_cod_usuario` VARCHAR(45) NOT NULL,
  `ultima_modificacion` DATE NULL,
  PRIMARY KEY (`cod_escuela`),
  INDEX `fk_escuela_ciudad1_idx` (`ciudad_cod_ciudad` ASC) VISIBLE,
  INDEX `fk_escuela_user1_idx` (`user_cod_usuario` ASC) VISIBLE,
  CONSTRAINT `fk_escuela_ciudad1`
    FOREIGN KEY (`ciudad_cod_ciudad`)
    REFERENCES `mydb`.`ciudad` (`cod_ciudad`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_escuela_user1`
    FOREIGN KEY (`user_cod_usuario`)
    REFERENCES `mydb`.`user` (`cod_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`participante`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`participante` (
  `cod_participante` VARCHAR(60) NOT NULL,
  `nombre_participante` VARCHAR(60) NULL,
  `apellido_participante` VARCHAR(60) NULL,
  `pais_cod_pais` VARCHAR(45) NOT NULL,
  `user_cod_usuario` VARCHAR(45) NOT NULL,
  `ultima_modificacion` DATE NULL,
  `escuela_cod_escuela` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`cod_participante`),
  INDEX `fk_participante_pais1_idx` (`pais_cod_pais` ASC) VISIBLE,
  INDEX `fk_participante_user1_idx` (`user_cod_usuario` ASC) VISIBLE,
  INDEX `fk_participante_escuela1_idx` (`escuela_cod_escuela` ASC) VISIBLE,
  CONSTRAINT `fk_participante_pais1`
    FOREIGN KEY (`pais_cod_pais`)
    REFERENCES `mydb`.`pais` (`cod_pais`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_participante_user1`
    FOREIGN KEY (`user_cod_usuario`)
    REFERENCES `mydb`.`user` (`cod_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_participante_escuela1`
    FOREIGN KEY (`escuela_cod_escuela`)
    REFERENCES `mydb`.`escuela` (`cod_escuela`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`tutor`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`tutor` (
  `cod_tutor` VARCHAR(45) NOT NULL,
  `nombre_tutor` VARCHAR(60) NULL,
  `apellido_tutor` VARCHAR(60) NULL,
  `pais_cod_pais` VARCHAR(45) NOT NULL,
  `user_cod_usuario` VARCHAR(45) NOT NULL,
  `ultima_modificacion` DATE NULL,
  PRIMARY KEY (`cod_tutor`),
  INDEX `fk_tutor_pais1_idx` (`pais_cod_pais` ASC) VISIBLE,
  INDEX `fk_tutor_user1_idx` (`user_cod_usuario` ASC) VISIBLE,
  CONSTRAINT `fk_tutor_pais1`
    FOREIGN KEY (`pais_cod_pais`)
    REFERENCES `mydb`.`pais` (`cod_pais`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_tutor_user1`
    FOREIGN KEY (`user_cod_usuario`)
    REFERENCES `mydb`.`user` (`cod_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`edicion`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`edicion` (
  `cod_edicion` VARCHAR(45) NOT NULL,
  `anio` INT NULL,
  `fecha_inicio` DATE NULL,
  `fecha_fin` DATE NULL,
  `contacto_edicion` VARCHAR(100) NULL,
  `pais_cod_anfitrion` VARCHAR(45) NOT NULL,
  `ciudad_cod_anfitrion` VARCHAR(45) NOT NULL,
  `user_cod_usuario` VARCHAR(45) NOT NULL,
  `ultima_modificacion` DATE NULL,
  PRIMARY KEY (`cod_edicion`),
  INDEX `fk_edicion_pais1_idx` (`pais_cod_anfitrion` ASC) VISIBLE,
  INDEX `fk_edicion_ciudad1_idx` (`ciudad_cod_anfitrion` ASC) VISIBLE,
  INDEX `fk_edicion_user1_idx` (`user_cod_usuario` ASC) VISIBLE,
  CONSTRAINT `fk_edicion_pais1`
    FOREIGN KEY (`pais_cod_anfitrion`)
    REFERENCES `mydb`.`pais` (`cod_pais`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_edicion_ciudad1`
    FOREIGN KEY (`ciudad_cod_anfitrion`)
    REFERENCES `mydb`.`ciudad` (`cod_ciudad`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_edicion_user1`
    FOREIGN KEY (`user_cod_usuario`)
    REFERENCES `mydb`.`user` (`cod_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`tema`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`tema` (
  `id_tema` VARCHAR(45) NOT NULL,
  `nombre_tema` VARCHAR(80) NULL,
  `user_cod_usuario` VARCHAR(45) NOT NULL,
  `ultima_modificacion` DATE NULL,
  PRIMARY KEY (`id_tema`),
  INDEX `fk_tema_user1_idx` (`user_cod_usuario` ASC) VISIBLE,
  CONSTRAINT `fk_tema_user1`
    FOREIGN KEY (`user_cod_usuario`)
    REFERENCES `mydb`.`user` (`cod_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`problema`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`problema` (
  `cod_problema` VARCHAR(60) NOT NULL,
  `enunciado` VARCHAR(200) NULL,
  `num_problema` INT NULL,
  `dia` INT NULL,
  `tutor_cod_autor` VARCHAR(45) NOT NULL,
  `edicion_cod_edicion` VARCHAR(45) NOT NULL,
  `tema_id_tema` VARCHAR(45) NOT NULL,
  `user_cod_usuario` VARCHAR(45) NOT NULL,
  `ultima_modificacion` DATE NULL,
  PRIMARY KEY (`cod_problema`),
  INDEX `fk_problema_tutor1_idx` (`tutor_cod_autor` ASC) VISIBLE,
  INDEX `fk_problema_edicion1_idx` (`edicion_cod_edicion` ASC) VISIBLE,
  INDEX `fk_problema_tema1_idx` (`tema_id_tema` ASC) VISIBLE,
  INDEX `fk_problema_user1_idx` (`user_cod_usuario` ASC) VISIBLE,
  CONSTRAINT `fk_problema_tutor1`
    FOREIGN KEY (`tutor_cod_autor`)
    REFERENCES `mydb`.`tutor` (`cod_tutor`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_problema_edicion1`
    FOREIGN KEY (`edicion_cod_edicion`)
    REFERENCES `mydb`.`edicion` (`cod_edicion`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_problema_tema1`
    FOREIGN KEY (`tema_id_tema`)
    REFERENCES `mydb`.`tema` (`id_tema`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_problema_user1`
    FOREIGN KEY (`user_cod_usuario`)
    REFERENCES `mydb`.`user` (`cod_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`solucion`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`solucion` (
  `cod_solucion` VARCHAR(60) NOT NULL,
  `solucion` VARCHAR(200) NULL,
  `tutor_cod_tutor` VARCHAR(45) NOT NULL,
  `problema_cod_problema` VARCHAR(60) NOT NULL,
  `user_cod_usuario` VARCHAR(45) NOT NULL,
  `ultima_modificacion` DATE NULL,
  PRIMARY KEY (`cod_solucion`),
  INDEX `fk_solucion_tutor1_idx` (`tutor_cod_tutor` ASC) VISIBLE,
  INDEX `fk_solucion_problema1_idx` (`problema_cod_problema` ASC) VISIBLE,
  INDEX `fk_solucion_user1_idx` (`user_cod_usuario` ASC) VISIBLE,
  CONSTRAINT `fk_solucion_tutor1`
    FOREIGN KEY (`tutor_cod_tutor`)
    REFERENCES `mydb`.`tutor` (`cod_tutor`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_solucion_problema1`
    FOREIGN KEY (`problema_cod_problema`)
    REFERENCES `mydb`.`problema` (`cod_problema`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_solucion_user1`
    FOREIGN KEY (`user_cod_usuario`)
    REFERENCES `mydb`.`user` (`cod_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`jefeDelegacion`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`jefeDelegacion` (
  `cod_jefe` VARCHAR(45) NOT NULL,
  `nombre_jefe` VARCHAR(60) NULL,
  `apellido_jefe` VARCHAR(60) NULL,
  `pais_cod_pais` VARCHAR(45) NOT NULL,
  `user_cod_usuario` VARCHAR(45) NOT NULL,
  `ultima_modificacion` DATE NULL,
  PRIMARY KEY (`cod_jefe`),
  INDEX `fk_jefeDelegacion_pais1_idx` (`pais_cod_pais` ASC) VISIBLE,
  INDEX `fk_jefeDelegacion_user1_idx` (`user_cod_usuario` ASC) VISIBLE,
  CONSTRAINT `fk_jefeDelegacion_pais1`
    FOREIGN KEY (`pais_cod_pais`)
    REFERENCES `mydb`.`pais` (`cod_pais`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_jefeDelegacion_user1`
    FOREIGN KEY (`user_cod_usuario`)
    REFERENCES `mydb`.`user` (`cod_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`premio`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`premio` (
  `cod_premio` INT NOT NULL,
  `nombre_premio` VARCHAR(60) NULL,
  `descripcion` VARCHAR(60) NULL,
  `user_cod_usuario` VARCHAR(45) NOT NULL,
  `ultima_modificacion` DATE NULL,
  PRIMARY KEY (`cod_premio`),
  INDEX `fk_premio_user1_idx` (`user_cod_usuario` ASC) VISIBLE,
  CONSTRAINT `fk_premio_user1`
    FOREIGN KEY (`user_cod_usuario`)
    REFERENCES `mydb`.`user` (`cod_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`delegacion`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`delegacion` (
  `pais_cod_pais` VARCHAR(45) NOT NULL,
  `edicion_cod_edicion` VARCHAR(45) NOT NULL,
  `tutor_cod_tutor` VARCHAR(45) NOT NULL,
  `jefeDelegacion_cod_jefe` VARCHAR(45) NOT NULL,
  `user_cod_usuario` VARCHAR(45) NOT NULL,
  `ultima_modificacion` DATE NULL,
  PRIMARY KEY (`pais_cod_pais`, `edicion_cod_edicion`),
  INDEX `fk_pais_has_edicion_edicion1_idx` (`edicion_cod_edicion` ASC) VISIBLE,
  INDEX `fk_pais_has_edicion_pais1_idx` (`pais_cod_pais` ASC) VISIBLE,
  INDEX `fk_delegacion_tutor1_idx` (`tutor_cod_tutor` ASC) VISIBLE,
  INDEX `fk_delegacion_jefeDelegacion1_idx` (`jefeDelegacion_cod_jefe` ASC) VISIBLE,
  INDEX `fk_delegacion_user1_idx` (`user_cod_usuario` ASC) VISIBLE,
  CONSTRAINT `fk_pais_has_edicion_pais1`
    FOREIGN KEY (`pais_cod_pais`)
    REFERENCES `mydb`.`pais` (`cod_pais`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_pais_has_edicion_edicion1`
    FOREIGN KEY (`edicion_cod_edicion`)
    REFERENCES `mydb`.`edicion` (`cod_edicion`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_delegacion_tutor1`
    FOREIGN KEY (`tutor_cod_tutor`)
    REFERENCES `mydb`.`tutor` (`cod_tutor`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_delegacion_jefeDelegacion1`
    FOREIGN KEY (`jefeDelegacion_cod_jefe`)
    REFERENCES `mydb`.`jefeDelegacion` (`cod_jefe`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_delegacion_user1`
    FOREIGN KEY (`user_cod_usuario`)
    REFERENCES `mydb`.`user` (`cod_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`participacion`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`participacion` (
  `participante_cod_participante` VARCHAR(60) NOT NULL,
  `delegacion_pais_cod_pais` VARCHAR(45) NOT NULL,
  `delegacion_edicion_cod_edicion` VARCHAR(45) NOT NULL,
  `fecha_registro` DATE NULL,
  `status_registro` VARCHAR(60) NULL,
  `premio_cod_premio` INT NOT NULL,
  `user_cod_usuario` VARCHAR(45) NOT NULL,
  `ultima_modificacion` DATE NULL,
  PRIMARY KEY (`participante_cod_participante`, `delegacion_pais_cod_pais`, `delegacion_edicion_cod_edicion`),
  INDEX `fk_participante_has_delegacion_delegacion1_idx` (`delegacion_pais_cod_pais` ASC, `delegacion_edicion_cod_edicion` ASC) VISIBLE,
  INDEX `fk_participante_has_delegacion_participante1_idx` (`participante_cod_participante` ASC) VISIBLE,
  INDEX `fk_participacion_premio1_idx` (`premio_cod_premio` ASC) VISIBLE,
  INDEX `fk_participacion_user1_idx` (`user_cod_usuario` ASC) VISIBLE,
  CONSTRAINT `fk_participante_has_delegacion_participante1`
    FOREIGN KEY (`participante_cod_participante`)
    REFERENCES `mydb`.`participante` (`cod_participante`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_participante_has_delegacion_delegacion1`
    FOREIGN KEY (`delegacion_pais_cod_pais` , `delegacion_edicion_cod_edicion`)
    REFERENCES `mydb`.`delegacion` (`pais_cod_pais` , `edicion_cod_edicion`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_participacion_premio1`
    FOREIGN KEY (`premio_cod_premio`)
    REFERENCES `mydb`.`premio` (`cod_premio`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_participacion_user1`
    FOREIGN KEY (`user_cod_usuario`)
    REFERENCES `mydb`.`user` (`cod_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`puntaje`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`puntaje` (
  `participacion_participante_cod_participante` VARCHAR(60) NOT NULL,
  `participacion_delegacion_pais_cod_pais` VARCHAR(45) NOT NULL,
  `participacion_delegacion_edicion_cod_edicion` VARCHAR(45) NOT NULL,
  `problema_cod_problema` VARCHAR(60) NOT NULL,
  `puntaje` DECIMAL NULL,
  `tutor_cod_revisor` VARCHAR(45) NOT NULL,
  `user_cod_usuario` VARCHAR(45) NOT NULL,
  `ultima_modificacion` DATE NULL,
  PRIMARY KEY (`participacion_participante_cod_participante`, `participacion_delegacion_pais_cod_pais`, `participacion_delegacion_edicion_cod_edicion`, `problema_cod_problema`),
  INDEX `fk_participacion_has_problema_problema1_idx` (`problema_cod_problema` ASC) VISIBLE,
  INDEX `fk_participacion_has_problema_participacion1_idx` (`participacion_participante_cod_participante` ASC, `participacion_delegacion_pais_cod_pais` ASC, `participacion_delegacion_edicion_cod_edicion` ASC) VISIBLE,
  INDEX `fk_puntaje_tutor1_idx` (`tutor_cod_revisor` ASC) VISIBLE,
  INDEX `fk_puntaje_user1_idx` (`user_cod_usuario` ASC) VISIBLE,
  CONSTRAINT `fk_participacion_has_problema_participacion1`
    FOREIGN KEY (`participacion_participante_cod_participante` , `participacion_delegacion_pais_cod_pais` , `participacion_delegacion_edicion_cod_edicion`)
    REFERENCES `mydb`.`participacion` (`participante_cod_participante` , `delegacion_pais_cod_pais` , `delegacion_edicion_cod_edicion`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_participacion_has_problema_problema1`
    FOREIGN KEY (`problema_cod_problema`)
    REFERENCES `mydb`.`problema` (`cod_problema`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_puntaje_tutor1`
    FOREIGN KEY (`tutor_cod_revisor`)
    REFERENCES `mydb`.`tutor` (`cod_tutor`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_puntaje_user1`
    FOREIGN KEY (`user_cod_usuario`)
    REFERENCES `mydb`.`user` (`cod_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`auditLog`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`auditLog` (
  `cod_log` VARCHAR(45) NOT NULL,
  `nombre_tabla` VARCHAR(45) NULL,
  `tipo_operacion` VARCHAR(45) NULL,
  `fecha_hora` DATE NULL,
  `descripcion` VARCHAR(45) NULL,
  `user_cod_usuario` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`cod_log`),
  INDEX `fk_auditLog_user1_idx` (`user_cod_usuario` ASC) VISIBLE,
  CONSTRAINT `fk_auditLog_user1`
    FOREIGN KEY (`user_cod_usuario`)
    REFERENCES `mydb`.`user` (`cod_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
