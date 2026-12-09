# Prueba rápida de la versión preliminar

## Antes de empezar

1. Conserva intacto tu proyecto original.
2. Haz una copia de seguridad de `proyectotfc` en HeidiSQL.
3. Abre esta copia mejorada en NetBeans.
4. Comprueba que NetBeans utiliza JDK 17 o superior y Tomcat 11.

## Si vas a utilizar tu base de datos actual

No ejecutes `01_esquema_funcional.sql` sobre una base de datos con datos sin revisar antes su contenido. Tu base actual ya tiene las tablas principales.

Comprueba que existen:

- `formacion`, `ciclo`, `curso_academico`, `modulo`
- `tipocontenido`, `contenido`
- `matriculas`, `progreso`
- `usuario.fecha_registro`

Asegúrate de que existe un ciclo con siglas `DAW`, un curso académico activo para DAW, un módulo activo llamado `Programación` y el tipo de contenido `Teoría`.

Después ejecuta únicamente `database/02_importar_temario_java.sql`. El script debe localizar los identificadores por nombre y cargar 37 páginas sin duplicarlas si se ejecuta otra vez.

## Prueba de estudiante

1. Abre `/01_Proyecto_Prueba/login/registrar.html`.
2. Crea una cuenta de prueba con un correo que no exista.
3. En HeidiSQL, localiza el nuevo `Id_Usuario`.
4. Comprueba que existe el curso académico activo de DAW y localiza su `Id_CursoAcademico`.
5. Matricula al estudiante:

```sql
INSERT INTO matriculas (Id_Usuario, Id_CursoAcademico, Estado)
VALUES (ID_USUARIO, ID_CURSO_ACADEMICO, 1);
```

6. Inicia sesión en `/01_Proyecto_Prueba/login/login.html`.
7. Entra en «Mis cursos» y pulsa «Acceder al temario de Java».
8. Avanza por distintas páginas y pulsa «Marcar página como completada».
9. Vuelve al perfil y comprueba que aumentan los contenidos completados y el porcentaje.

## Prueba de administración

1. Entra por `/01_Proyecto_Prueba/login.jsp` con una cuenta de rol `Administrador` o `SuperAdministrador`.
2. Comprueba el panel y sus contadores.
3. Crea un curso académico de prueba, edítalo y comprueba que se actualiza.
4. Intenta eliminar un curso que tenga matrículas o contenidos: la base de datos debe impedirlo.
5. Crea un contenido, edítalo y elimínalo si no tiene progreso asociado.
6. Comprueba que un estudiante no puede abrir `/admin/` ni el endpoint del temario sin matrícula activa.

## Compilación y despliegue

Desde la carpeta del proyecto ejecuta:

```bash
mvn clean package
```

Despliega `target/01_Proyecto_Prueba.war` en Tomcat 11. Comprueba el inicio público, login administrativo, registro y login de estudiante.

## Limitación de validación

La sintaxis Java, JavaScript, JSON y XML se ha comprobado en el entorno de preparación. No se ha podido probar aquí el despliegue real en Tomcat ni la conexión con tu instancia MySQL. La primera ejecución en tu equipo es la prueba de integración definitiva.
