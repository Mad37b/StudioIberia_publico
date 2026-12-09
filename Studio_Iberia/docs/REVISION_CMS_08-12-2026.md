# Revisión del CMS — 08/12/2026

## Cambios realizados

- Se ha unificado el CRUD de Educación con la estructura real de la base de datos: las ramas se almacenan en `formacion` (`Id_Formacion`, `Nombre`, `Descripcion`, `Icono`, `Estado`). El código anterior consultaba una tabla `rama` y columnas que no existen en el esquema de este proyecto.
- Se ha retirado el campo `Clave` del formulario de ramas porque no existe en la tabla `formacion`.
- Se ha corregido el CRUD de ciclos para utilizar el identificador de formación, mostrar mensajes de éxito/error y conservar la rama seleccionada al editar o gestionar.
- Se ha normalizado la navegación lateral del CMS en las páginas de administración, incluyendo las pantallas de alta/edición. El enlace de Módulos conduce al selector de ciclos y, desde el listado de módulos, conserva el ciclo seleccionado.
- Se han corregido los destinos de error de los CRUD de módulos y añadido la codificación UTF-8 en sus peticiones.
- Se han añadido mensajes de resultado para el CRUD de cursos y contenidos.
- Se ha añadido una validación para impedir que un contenido asocie un módulo y un curso académico pertenecientes a ciclos distintos. El selector de curso académico filtra las ediciones según el ciclo del módulo.

## Base de datos

El DAO de Educación utiliza `formacion` y el campo `Icono`. En una instalación nueva debe ejecutarse también `database/migrations/03_ampliar_ramas_fp.sql`, tal como indica `database/LEEME.txt`.

No se han modificado tablas ni datos de matrículas, usuarios, progreso o contenidos.

## Comprobaciones realizadas

- Compilación Java de modelos, utilidades y DAOs con `javac`: correcta.
- Compilación de los servlets modificados con stubs locales de la API Jakarta Servlet: correcta.
- No se ha podido ejecutar `mvn package` porque Maven no está instalado en el entorno de revisión.
- No se ha podido probar la aplicación contra la base de datos ni desplegarla en Tomcat desde este entorno. Es necesario verificar las operaciones CRUD en el entorno local del proyecto.
