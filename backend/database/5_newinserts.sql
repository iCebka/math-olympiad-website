-- =====================================================
-- DATOS INICIALES DE PRUEBA - OLIMPIADAS_DB
-- =====================================================

-- 1. Usuarios
CALL insert_usuario(
    'USR_ADMIN',
    'admin',
    '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9',
    'admin'
);

CALL insert_usuario(
    'USR_COORD',
    'coordinador',
    '8c63a2fc2b14d8ae6f9d0bf2e2c4227ac2dc4bd84768e1259226b0c3d84f1c65',
    'coordinador'
);

CALL insert_usuario(
    'USR_STUD',
    'estudiante',
    '19b9dd3e24fad97f47400340f81e118ca3f88be2ee3503b34b9bde0ad5ad7ebd',
    'estudiante'
);

-- 2. Países
CALL insert_pais('EC', 'Ecuador', 'Español', 'América', 'contacto@ecuador.gob.ec', 'USR_ADMIN');
CALL insert_pais('CO', 'Colombia', 'Español', 'América', 'contacto@colombia.gov.co', 'USR_ADMIN');
CALL insert_pais('PE', 'Perú', 'Español', 'América', 'contacto@peru.gob.pe', 'USR_ADMIN');

-- 3. Ciudades
CALL insert_ciudad('UIO', 'Quito', 'EC', 'USR_ADMIN');
CALL insert_ciudad('BOG', 'Bogotá', 'CO', 'USR_ADMIN');
CALL insert_ciudad('LIM', 'Lima', 'PE', 'USR_ADMIN');

-- 4. Escuelas
-- El estudiante solo inserta su propia escuela.
CALL insert_escuela('ESC001', 'Colegio Nacional Quito', 'contacto@cnq.edu.ec', 'UIO', 'USR_STUD');

-- Las demás escuelas las registra coordinación.
CALL insert_escuela('ESC002', 'Colegio Andino Bogotá', 'contacto@andino.edu.co', 'BOG', 'USR_COORD');
CALL insert_escuela('ESC003', 'Colegio Mayor Lima', 'contacto@mayor.edu.pe', 'LIM', 'USR_COORD');

-- 5. Premios
CALL insert_premio(0, 'Certificado de participacion', 'Sin medalla', 'USR_ADMIN');
CALL insert_premio(1, 'Medalla de Oro', 'Primer lugar', 'USR_ADMIN');
CALL insert_premio(2, 'Medalla de Plata', 'Segundo lugar', 'USR_ADMIN');
CALL insert_premio(3, 'Medalla de Bronce', 'Tercer lugar', 'USR_ADMIN');
CALL insert_premio(4, 'Mencion honorifica', 'Mencion especial', 'USR_ADMIN');

-- 6. Tutores
CALL insert_tutor('T001', 'Carlos', 'Andrade', 'EC', 'USR_COORD');
CALL insert_tutor('T002', 'Laura', 'Gomez', 'CO', 'USR_COORD');
CALL insert_tutor('T003', 'Miguel', 'Ramirez', 'PE', 'USR_COORD');

-- 7. Jefes de delegación
CALL insert_jefe_delegacion('J001', 'Maria', 'Paredes', 'EC', 'USR_COORD');
CALL insert_jefe_delegacion('J002', 'Andres', 'Lopez', 'CO', 'USR_COORD');
CALL insert_jefe_delegacion('J003', 'Sofia', 'Vargas', 'PE', 'USR_COORD');

-- 8. Temas
CALL insert_tema('ALG', 'Algebra', 'USR_ADMIN');
CALL insert_tema('GEO', 'Geometria', 'USR_ADMIN');
CALL insert_tema('COMB', 'Combinatoria', 'USR_ADMIN');
CALL insert_tema('NT', 'Teoria de Numeros', 'USR_ADMIN');

-- 9. Participantes
-- El estudiante solo se registra a sí mismo.
CALL insert_participante('P001', 'Mateo', 'Cevallos', 'EC', 'ESC001', 'USR_STUD');

-- Los demás participantes los registra coordinación.
CALL insert_participante('P002', 'Ana', 'Torres', 'EC', 'ESC001', 'USR_COORD');
CALL insert_participante('P003', 'Juan', 'Martinez', 'CO', 'ESC002', 'USR_COORD');
CALL insert_participante('P004', 'Valeria', 'Rojas', 'PE', 'ESC003', 'USR_COORD');

-- 10. Edición
CALL insert_edicion(
    'ED2026',
    2026,
    '2026-07-10',
    '2026-07-20',
    'contacto@olimpiada2026.org',
    'EC',
    'UIO',
    'USR_ADMIN'
);

-- 11. Delegaciones
CALL insert_delegacion('EC', 'ED2026', 'T001', 'J001', 'USR_COORD');
CALL insert_delegacion('CO', 'ED2026', 'T002', 'J002', 'USR_COORD');
CALL insert_delegacion('PE', 'ED2026', 'T003', 'J003', 'USR_COORD');

-- 12. Problemas
CALL insert_problema(
    'PRB001',
    'Demostrar que todo numero primo mayor que 2 es impar',
    1,
    1,
    'T001',
    'ED2026',
    'NT',
    'USR_COORD'
);

CALL insert_problema(
    'PRB002',
    'Calcular el area de un triangulo dadas sus alturas y bases correspondientes',
    2,
    1,
    'T002',
    'ED2026',
    'GEO',
    'USR_COORD'
);

CALL insert_problema(
    'PRB003',
    'Contar el numero de formas de ordenar cinco objetos distintos',
    3,
    2,
    'T003',
    'ED2026',
    'COMB',
    'USR_COORD'
);

-- 13. Soluciones
CALL insert_solucion(
    'SOL001',
    'Como p es primo mayor que 2, no puede ser divisible por 2; por tanto es impar.',
    'T001',
    'PRB001',
    'USR_COORD'
);

CALL insert_solucion(
    'SOL002',
    'El area se obtiene usando la formula base por altura dividido para dos.',
    'T002',
    'PRB002',
    'USR_COORD'
);

CALL insert_solucion(
    'SOL003',
    'El numero de ordenamientos de cinco objetos distintos es 5 factorial, es decir 120.',
    'T003',
    'PRB003',
    'USR_COORD'
);

-- 14. Participaciones
-- Las participaciones ya pertenecen a gestión académica, no al estudiante.
CALL insert_participacion('P001', 'EC', 'ED2026', CURDATE(), 'registrado', 1, 'USR_COORD');
CALL insert_participacion('P002', 'EC', 'ED2026', CURDATE(), 'registrado', 2, 'USR_COORD');
CALL insert_participacion('P003', 'CO', 'ED2026', CURDATE(), 'registrado', 3, 'USR_COORD');
CALL insert_participacion('P004', 'PE', 'ED2026', CURDATE(), 'registrado', 0, 'USR_COORD');

-- 15. Puntajes
CALL insert_puntaje('P001', 'EC', 'ED2026', 'PRB001', 7.00, 'T001', 'USR_COORD');
CALL insert_puntaje('P001', 'EC', 'ED2026', 'PRB002', 5.50, 'T002', 'USR_COORD');

CALL insert_puntaje('P002', 'EC', 'ED2026', 'PRB001', 6.00, 'T001', 'USR_COORD');
CALL insert_puntaje('P002', 'EC', 'ED2026', 'PRB003', 4.50, 'T003', 'USR_COORD');

CALL insert_puntaje('P003', 'CO', 'ED2026', 'PRB001', 5.00, 'T001', 'USR_COORD');
CALL insert_puntaje('P003', 'CO', 'ED2026', 'PRB002', 6.50, 'T002', 'USR_COORD');

CALL insert_puntaje('P004', 'PE', 'ED2026', 'PRB002', 4.00, 'T002', 'USR_COORD');
CALL insert_puntaje('P004', 'PE', 'ED2026', 'PRB003', 6.00, 'T003', 'USR_COORD');