# Studio Iberia — versión preliminar mejorada

Esta copia parte del proyecto `03_Proyecto_Prueba` facilitado para revisión. Se ha trabajado en una carpeta independiente; el proyecto original no se modifica.

## Requisitos

- JDK 17 o superior.
- Apache Tomcat 11.
- MySQL 8 o MariaDB compatible.
- Maven 3.9 o superior.
- NetBeans compatible con proyectos Maven WAR (opcional).

## Preparación de base de datos

Para una base nueva, ejecuta en este orden:

1. `database/01_esquema_funcional.sql`
2. `database/02_importar_temario_java.sql`

El primer script crea el esquema mínimo que utiliza la versión preliminar y registra Formación, DAW, curso académico, módulo Programación y tipos de contenido. El segundo importa las 37 páginas del JSON del temario Java a la tabla `contenido`.

**Si ya tienes una base `proyectotfc` con datos, haz una copia de seguridad antes de ejecutar scripts.** No ejecutes el esquema limpio sin comparar antes las tablas existentes. El importador de temario está preparado para evitar duplicados por título y página.

## Cuentas y matrículas

- El formulario `login/registrar.html` crea cuentas con rol `Estudiante`.
- Para entrar al panel de administración debe existir una cuenta con rol `Administrador` o `SuperAdministrador`.
- Para consultar el temario, el estudiante necesita una matrícula activa en el curso DAW.
- La matrícula se guarda en `matriculas` y debe tener `Estado = 1`.

Ejemplo de matrícula, sustituyendo los identificadores por los reales:

```sql
INSERT INTO matriculas (Id_Usuario, Id_CursoAcademico)
VALUES (ID_USUARIO_ESTUDIANTE, ID_CURSO_DAW);
```

## Configuración de conexión

Por defecto se conserva la conexión local usada durante el desarrollo: `localhost:3306/proyectotfc`, usuario `root` y contraseña vacía. Para otros equipos configura estas variables de entorno:

- `STUDIO_DB_URL`
- `STUDIO_DB_USER`
- `STUDIO_DB_PASSWORD`

Hay un ejemplo en `config/db.env.example`. No subas contraseñas reales al repositorio.

## Compilar y desplegar

Desde la carpeta del proyecto:

```bash
mvn clean package
```

Despliega `target/01_Proyecto_Prueba.war` en Tomcat 11. La aplicación conserva el contexto `/01_Proyecto_Prueba`.

## Cambios incorporados en esta versión

- Protección centralizada de `/admin/*` mediante filtro de sesión y rol.
- Login administrativo y de estudiante separados; cierre de sesión vuelve al acceso correspondiente.
- Contraseñas nuevas protegidas con PBKDF2-HMAC-SHA256. Las cuentas antiguas en texto plano se migran al primer inicio de sesión correcto.
- Registro público de estudiantes con validación de campos y contraseña de confirmación.
- Gestión de cursos con edición y eliminación condicionada por las claves foráneas.
- Eliminación de contenidos desde administración; la base de datos impide borrar contenidos con progreso asociado.
- Dashboard con recuentos reales de usuarios, cursos y contenidos publicados.
- Temario Java servido desde MySQL, con control de matrícula y publicación.
- Marcado de páginas completadas y actualización de `progreso`.
- Perfil con enlace al temario de la matrícula y sin contadores ficticios.
- Rutas de navegación principales adaptadas a la ruta relativa del proyecto.
- Limpieza de archivos de pruebas, SQL públicos, credenciales locales y `target/`; añadido `.gitignore`.

## Limitaciones conocidas de esta versión preliminar

- La gestión de usuarios en administración sigue siendo de consulta; el alta de estudiantes está disponible en el registro público.
- El módulo de visitas sigue fuera de alcance.
- Las imágenes originales referenciadas por el JSON no estaban incluidas en el archivo entregado. Se han añadido imágenes provisionales identificadas como material pendiente para evitar errores 404; sustitúyelas por los recursos originales cuando estén disponibles.
- Los enlaces de Cultura y Proyectos continúan como apartados pendientes, porque no hay páginas de destino en el proyecto entregado.
- No se ha podido ejecutar una prueba real contra tu MySQL ni arrancar Tomcat en este entorno. La compilación de fuentes Java se ha comprobado con stubs de la API Servlet; es necesario ejecutar `mvn clean package` y probar la aplicación en tu equipo antes de considerarla validada.

## Git

El repositorio debe incluir fuentes, recursos, scripts SQL y documentación. No debe incluir `target/`, archivos locales de HeidiSQL, contraseñas ni datos privados.
