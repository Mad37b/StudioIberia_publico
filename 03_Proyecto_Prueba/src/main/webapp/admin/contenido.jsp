
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="dao.ContenidoDAO" %>
<%@ page import="model.Contenido" %>

<%
    if (session.getAttribute("usuario") == null
            || (!"SuperAdministrador".equals(session.getAttribute("rol"))
            && !"Administrador".equals(session.getAttribute("rol")))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // Listado de contenidos
    List<Contenido> contenidos = null;
    String error = null;

    try {
        ContenidoDAO contenidoDAO = new ContenidoDAO();
        contenidos = contenidoDAO.listarTodos();
    } catch (Exception e) {
        error = "No se pudieron cargar los contenidos.";
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <title>Contenido | Studio Iberia</title>

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/admin.css">

        <script src="${pageContext.request.contextPath}/js/admin.js"
        defer></script>
    </head>

    <body>
        <div class="admin-layout">

            <aside class="sidebar">
                <div class="logo">Studio Iberia</div>

                <nav>
                    <a href="index.jsp">🏠 Inicio</a>
                    <a href="usuarios.jsp">👥 Usuarios</a>
                    <a href="cursos.jsp">📚 Cursos</a>
                    <a class="active" href="contenido.jsp">📄 Contenido</a>
                    <a href="configuracion.jsp">⚙️ Configuración</a>
                </nav>

                <div class="bottom">
                    <button id="themeBtn">🌙 Modo oscuro</button>
                    <a href="${pageContext.request.contextPath}/logout">
                        🚪 Cerrar sesión
                    </a>
                </div>
            </aside>

            <main class="content">

                <header>
                    <div>
                        <small>ADMINISTRACIÓN</small>
                        <h1>Contenido</h1>
                        <p>Gestión de contenidos educativos de Studio Iberia</p>
                    </div>
                </header>

                <section class="panel table-panel">

                    <div class="panel-header">
                        <div>
                            <h2>Contenidos registrados</h2>
                            <p>Administra los materiales y recursos de formación.</p>
                        </div>

                        <a href="nuevoContenido.jsp" class="btn-primary">
                            + Nuevo contenido
                        </a>
                    </div>

                    <% if (error != null) {%>

                    <p class="mensaje-error"><%= error%></p>

                    <% } else { %>

                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Título</th>
                                <th>Tipo de contenido</th>
                                <th>Curso / Módulo</th>
                                <th>Estado</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>

                        <tbody>

                            <% if (contenidos == null || contenidos.isEmpty()) { %>

                            <tr>
                                <td colspan="6">
                                    Todavía no hay contenidos registrados.
                                </td>
                            </tr>

                            <% } else {
                        for (Contenido contenido : contenidos) {%>

                            <tr>
                                <td><%= contenido.getIdContenido()%></td>

                                <td><%= contenido.getTitulo()%></td>

                                <td><%= contenido.getTipoContenido()%></td>

                                <td><%= contenido.getNombreModulo()%></td>

                                <td>
                                    <%= contenido.isPublicado()
                                        ? "Publicado" : "Borrador"%>
                                </td>

                                <td>
                                    <a href="nuevoContenido.jsp?id=<%= contenido.getIdContenido()%>"
                                       class="btn-secondary">
                                        Editar
                                    </a>
                                </td>
                            </tr>

                            <%  }
                                }
                            %>

                        </tbody>
                    </table>

                    <% }%>

                </section>

            </main>
        </div>
    </body>
</html>
