
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="dao.CursoDAO" %>
<%@ page import="model.Ciclo" %>
<%
    if (session.getAttribute("usuario") == null
            || (!"SuperAdministrador".equals(session.getAttribute("rol"))
            && !"Administrador".equals(session.getAttribute("rol")))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Ciclo> ciclos = new CursoDAO().listarCiclos();
%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Nuevo curso | Studio Iberia</title>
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
                        <small>ADMINISTRACIÓN / CURSOS</small>
                        <h1>Nuevo curso</h1>
                        <p>Registra una nueva edición académica.</p>
                    </div>
                </header>

                <section class="panel">
                    <h2>Datos del curso</h2>

                    <% if (ciclos.isEmpty()) { %>
                        <p>No hay ciclos formativos disponibles.</p>
                    <% } else { %>
                        <form action="${pageContext.request.contextPath}/crearCurso" method="post">
                            <div>
                                <label for="idCiclo">Ciclo formativo</label>
                                <select id="idCiclo" name="idCiclo" required>
                                    <% for (Ciclo ciclo : ciclos) { %>
                                        <option value="<%= ciclo.getId() %>">
                                            <%= ciclo.getNombre() %> (<%= ciclo.getSiglas() %>)
                                        </option>
                                    <% } %>
                                </select>
                            </div>

                            <div>
                                <label for="nombre">Curso académico</label>
                                <input type="text" id="nombre" name="nombre"
                                       placeholder="Ej. 2027-2028" maxlength="20" required>
                            </div>

                            <div>
                                <label for="fechaInicio">Fecha de inicio</label>
                                <input type="date" id="fechaInicio" name="fechaInicio">
                            </div>

                            <div>
                                <label for="fechaFin">Fecha de finalización</label>
                                <input type="date" id="fechaFin" name="fechaFin">
                            </div>

                            <div>
                                <label>
                                    <input type="checkbox" name="activo" value="1">
                                    Curso activo
                                </label>
                            </div>

                            <button type="submit" class="btn-primary">Guardar curso</button>
                            <a href="cursos.jsp">Cancelar</a>
                        </form>
                    <% } %>
                </section>
            </main>
        </div>
    </body>
</html>
