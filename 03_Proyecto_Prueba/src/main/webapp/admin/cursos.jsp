
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="dao.CursoDAO" %>
<%@ page import="model.Curso" %>
<%
    if (session.getAttribute("usuario") == null
            || (!"SuperAdministrador".equals(session.getAttribute("rol"))
            && !"Administrador".equals(session.getAttribute("rol")))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Curso> cursos = new CursoDAO().listar();
%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Cursos | Studio Iberia</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
        <script src="${pageContext.request.contextPath}/js/admin.js" defer></script>
    </head>
    <body>
        <div class="admin-layout">

            <aside class="sidebar">
                <div class="logo">Studio Iberia</div>
                <nav>
                    <a href="index.jsp">🏠 Inicio</a>
                    <a href="usuarios.jsp">👥 Usuarios</a>
                    <a class="active" href="cursos.jsp">📚 Cursos</a>
                    <a href="contenido.jsp">📄 Contenido</a>
                    <a href="configuracion.jsp">⚙️ Configuración</a>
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
                        <h1>Cursos</h1>
                        <p>Gestión de cursos y formación de Studio Iberia</p>
                    </div>
                </header>

                <section class="panel table-panel">
                    <div class="panel-header">
                        <div>
                            <h2>Cursos registrados</h2>
                            <p>Administra los cursos disponibles en la plataforma.</p>
                        </div>
                        <a href="${pageContext.request.contextPath}/admin/nuevo-curso.jsp" class="btn-primary">+ Nuevo curso</a>
                    </div>
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Nombre del curso</th>
                                <th>Formación</th>
                                <th>Módulos</th>
                                <th>Estado</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (cursos.isEmpty()) { %>
                                <tr>
                                    <td colspan="6">Todavía no hay cursos registrados.</td>
                                </tr>
                            <% } else {
                                for (Curso curso : cursos) { %>
                                    <tr>
                                        <<td><%= curso.getIdCurso() %></td>
                                        <td>
                                            <strong><%= curso.getNombre() %></strong>
                                            <br>
                                            <small><%= curso.getCursoAcademico() %></small>
                                        </td>
                                        <td><%= curso.getFormacion() %></td>
                                        <td><%= curso.getModulos() %></td>
                                        <td><%= curso.isActivo() ? "Activo" : "Inactivo" %></td>
                                        <td>
                                            <a href="modulos.jsp?idCiclo=<%= curso.getIdCiclo() %>">
                                                Gestionar módulos
                                            </a>
                                        </td>
                                    </tr>
                            <%  }
                               }
                            %>
                        </tbody>
                    </table>
                </section>
            </main>
        </div>
    </body>
</html>
