
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Usuario" %>
<%@ page import="model.Curso" %>
<%@ page import="dao.CursoDAO" %>
<%@ page import="dao.UsuarioDAO" %>
<%@ page import="dao.ContenidoDAO" %>

<%
    // Comprobar sesión y permisos
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    String rol = (String) session.getAttribute("rol");

    if (usuario == null ||
        (!"SuperAdministrador".equals(rol) &&
         !"Administrador".equals(rol))) {

        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // Obtener indicadores reales de la base de datos
    int totalCursos = 0;
    int totalUsuarios = 0;
    int totalContenidos = 0;

    try {
        CursoDAO cursoDAO = new CursoDAO();
        List<Curso> cursos = cursoDAO.listar();

        if (cursos != null) {
            totalCursos = cursos.size();
        }
        totalUsuarios = new UsuarioDAO().contarTodos();
        totalContenidos = new ContenidoDAO().contarPublicados();

    } catch (Exception e) {
        application.log("Error al cargar los cursos del panel", e);
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin | Studio Iberia</title>

<!-- Se conservan las rutas originales -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
<script src="${pageContext.request.contextPath}/js/admin.js" defer></script>

</head>
<body>

<div class="admin-layout">

    <aside class="sidebar">

        <div class="logo">Studio Iberia</div>

        <nav>
                    <a class="active" href="index.jsp">🏠 Inicio</a>
                    <a class="" href="usuarios.jsp">👥 Usuarios</a>
                    <a class="" href="ramas.jsp">🎓 Educación</a>
                    <a class="" href="ciclos.jsp">🧩 Ciclos</a>
                    <a class="" href="cursos.jsp">📅 Cursos académicos</a>
                    <a class="" href="ciclos.jsp">📚 Módulos</a>
                    <a class="" href="contenido.jsp">📄 Contenido</a>
                    <a class="" href="configuracion.jsp">⚙️ Configuración</a>
                </nav>

        <div class="bottom">
            <button id="themeBtn">🌙 Modo oscuro</button>
            <a href="${pageContext.request.contextPath}/logout">🚪 Cerrar sesión</a>
        </div>

    </aside>

    <main class="content">

        <header>
            <div>
                <small>ADMINISTRACIÓN</small>
                <h1>Panel de administración</h1>
                <p>Gestión de Studio Iberia</p>
            </div>

            <div class="user">
                <%= usuario.getNombre() %>
            </div>
        </header>

        <section class="stats">

            <article>
                <span>USUARIOS</span>
                <strong><%= totalUsuarios %></strong>
                <p>Registrados</p>
            </article>

            <article>
                <span>CURSOS ACADÉMICOS</span>
                <strong><%= totalCursos %></strong>
                <p>Disponibles</p>
            </article>

            <article>
                <span>CONTENIDOS</span>
                <strong><%= totalContenidos %></strong>
                <p>Publicados</p>
            </article>

        </section>

        <section class="panel">
            <h2>Bienvenido al panel</h2>
            <p>
                Desde aquí podrás gestionar usuarios, ramas FP, ciclos, cursos, módulos y contenidos
                de Studio Iberia.
            </p>
        </section>

    </main>

</div>

</body>
</html>
