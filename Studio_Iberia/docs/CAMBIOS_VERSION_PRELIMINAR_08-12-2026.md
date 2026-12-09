# Studio Iberia — cambios de conexión CMS / cliente

## Qué se ha conectado

- El apartado «Cursos» del menú de administración pasa a «Educación».
- `admin/ramas.jsp` permite crear, editar, bloquear/desbloquear y borrar ramas FP.
- `admin/ciclos.jsp` permite crear, editar, bloquear/desbloquear y borrar ciclos asociados a una rama.
- Se reutiliza `formacion` como tabla de ramas y `ciclo` como tabla de ciclos: no se duplican entidades.
- `cliente/formacion.jsp` deja de cargar las tarjetas de ramas desde HTML/JavaScript estático y las recupera desde MySQL.
- `cliente/rama.jsp` presenta la rama, sus indicadores de digitalización/IA y sus ciclos publicados.
- `admin/modulos.jsp` admite primero, segundo y tercer curso, además de icono, texto del botón y enlace configurable.
- `cliente/modulo.jsp` recupera los módulos activos del ciclo seleccionado desde MySQL; el array estático de `daw.js` queda como fallback, pero los datos de JSP lo sustituyen.
- Si un módulo no tiene enlace propio y existe un curso académico activo, el botón lleva a `cliente/contenido.jsp`.
- `cliente/contenido.jsp` muestra los contenidos publicados asociados al módulo y curso académico, respetando la matrícula del estudiante.
- Se han actualizado los enlaces de navegación para dirigir a la nueva Formación dinámica.
- La conexión JDBC por defecto queda en `proyectotfc`, en concordancia con el esquema SQL del proyecto. Se mantienen las variables de entorno para cambiarla.

## Migración necesaria

Antes de probar las páginas nuevas, haz una copia de seguridad de la base de datos y ejecuta UNA SOLA VEZ:

`database/migrations/03_ampliar_ramas_fp.sql`

La migración añade a `formacion` los campos de icono, digitalización y necesidad de IA; crea las ramas iniciales de Informática y Comunicaciones, Electricidad y Electrónica y Medicina; y añade a `modulo` los campos de icono y enlace configurable. También comprueba si existe el campo `Curso` en `modulo` antes de crearlo.

No vuelvas a ejecutar esta migración después de aplicarla correctamente: los `ALTER TABLE` de columnas nuevas no están diseñados para repetirse.

## Orden de prueba recomendado

1. Iniciar sesión como administrador.
2. Abrir Educación → Ramas FP y comprobar las ramas.
3. Abrir Ciclos y comprobar que DAW cuelga de Informática y Comunicaciones.
4. Crear o editar un ciclo y probar bloquear/desbloquear.
5. Abrir Módulos del ciclo y crear/editar un módulo de primero o segundo; probar icono, texto y enlace.
6. Abrir la web pública → Formación → rama → ciclo y comprobar que aparecen los datos de MySQL.
7. Comprobar que los módulos publicados aparecen desde la base de datos.
8. Si hay curso académico activo, matrícula del estudiante y contenidos publicados, probar el botón de contenido.

## Comprobaciones realizadas en este entorno

- Compilación Java de modelos y DAO: correcta.
- Compilación de los servlets modificados: correcta.
- Sintaxis de `js/daw.js`: correcta.
- No se ha podido generar el WAR ni ejecutar Tomcat/MySQL aquí porque Maven no está instalado en este entorno. La comprobación final de JSP, conexión JDBC y migración debe hacerse en NetBeans/Tomcat contra la base de datos local.

## Alcance visual

No se han modificado las hojas CSS existentes. Se reutilizan las clases actuales de tarjetas y navegación.
