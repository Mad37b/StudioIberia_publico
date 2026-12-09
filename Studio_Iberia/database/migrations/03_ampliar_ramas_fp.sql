-- Studio Iberia: ampliar la entidad formacion para gestionarla como Ramas FP.
-- Ejecutar UNA SOLA VEZ sobre la base de datos proyectotfc.
USE proyectotfc;

-- Compatibilidad con el campo de curso (1.º/2.º/3.º) usado por el CRUD actual.
-- La migración se ejecuta una sola vez; los campos siguientes no deben existir previamente.
SET @existe_curso := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='modulo' AND COLUMN_NAME='Curso');
SET @sql_curso := IF(@existe_curso=0, 'ALTER TABLE modulo ADD COLUMN Curso TINYINT UNSIGNED NOT NULL DEFAULT 1 AFTER Id_Ciclo', 'SELECT 1');
PREPARE stmt_curso FROM @sql_curso; EXECUTE stmt_curso; DEALLOCATE PREPARE stmt_curso;

ALTER TABLE formacion
    ADD COLUMN Icono VARCHAR(120) NULL AFTER Descripcion,
    ADD COLUMN Digitalizacion TINYINT UNSIGNED NOT NULL DEFAULT 0 AFTER Icono,
    ADD COLUMN DescripcionDigital VARCHAR(500) NULL AFTER Digitalizacion,
    ADD COLUMN NecesidadIA TINYINT UNSIGNED NOT NULL DEFAULT 0 AFTER DescripcionDigital,
    ADD COLUMN DescripcionIA VARCHAR(500) NULL AFTER NecesidadIA;

UPDATE formacion
SET Nombre = 'Informática y Comunicaciones',
    Descripcion = 'Formación orientada al desarrollo de aplicaciones, sistemas, redes y tecnologías digitales.',
    Icono = 'fa-solid fa-laptop-code',
    Digitalizacion = 95,
    DescripcionDigital = 'La actividad se apoya ampliamente en herramientas, plataformas y procesos digitales.',
    NecesidadIA = 75,
    DescripcionIA = 'La inteligencia artificial puede apoyar el desarrollo, la automatización y el análisis.'
WHERE Nombre = 'Formación';

INSERT INTO formacion (Nombre, Descripcion, Icono, Digitalizacion, DescripcionDigital, NecesidadIA, DescripcionIA, Estado)
SELECT 'Electricidad y Electrónica', 'Formación relacionada con instalaciones, automatización, mantenimiento y sistemas eléctricos.', 'fa-solid fa-bolt', 75, 'Uso de instrumentación, diseño y supervisión digital de instalaciones.', 45, 'La IA puede ayudar en diagnóstico, mantenimiento predictivo y optimización.', 1
WHERE NOT EXISTS (SELECT 1 FROM formacion WHERE Nombre='Electricidad y Electrónica');

INSERT INTO formacion (Nombre, Descripcion, Icono, Digitalizacion, DescripcionDigital, NecesidadIA, DescripcionIA, Estado)
SELECT 'Medicina', 'Formación orientada a los cuidados, la asistencia sanitaria y los procesos clínicos.', 'fa-solid fa-heart-pulse', 70, 'Uso de sistemas de información clínica, equipos y registros digitales.', 55, 'La IA puede apoyar análisis, clasificación y procesos asistenciales bajo supervisión profesional.', 1
WHERE NOT EXISTS (SELECT 1 FROM formacion WHERE Nombre='Medicina');

ALTER TABLE modulo
    ADD COLUMN Icono VARCHAR(120) NULL,
    ADD COLUMN TextoEnlace VARCHAR(80) NOT NULL DEFAULT 'Ver contenido',
    ADD COLUMN Enlace VARCHAR(500) NULL;
