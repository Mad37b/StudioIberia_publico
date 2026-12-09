
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="dao.ContenidoDAO" %>
<%@ page import="model.Contenido" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.ConexionBD" %>

<%
    // Comprobar permisos
    if (session.getAttribute("usuario") == null
            || (!"SuperAdministrador".equals(session.getAttribute("rol"))
            && !"Administrador".equals(session.getAttribute("rol")))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    Contenido contenido = new Contenido();
    boolean edicion = false;
    String error = null;

    String idParam = request.getParameter("id");
    if (idParam == null || idParam.isEmpty()) {
        try {
            int idModuloInicial = Integer.parseInt(request.getParameter("idModulo"));
            if (idModuloInicial > 0) contenido.setIdModulo(idModuloInicial);
        } catch (Exception ignored) { }
    }

    // Cargar contenido para edición
    if (idParam != null && !idParam.isEmpty()) {
        try {
            int id = Integer.parseInt(idParam);

            ContenidoDAO dao = new ContenidoDAO();
            contenido = dao.obtenerPorId(id);

            if (contenido == null) {
                response.sendRedirect("contenido.jsp");
                return;
            }

            edicion = true;

        } catch (NumberFormatException e) {
            response.sendRedirect("contenido.jsp");
            return;
        } catch (Exception e) {
            error = "No se pudo cargar el contenido.";
            e.printStackTrace();
        }
    }

    // Listados para los selectores
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title><%= edicion ? "Modificar contenido" : "Nuevo contenido" %> | Studio Iberia</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin.css">

    <script src="${pageContext.request.contextPath}/js/admin.js" defer></script>
</head>

<body>
<div class="admin-layout">

    <aside class="sidebar">
        <div class="logo">Studio Iberia</div>

        <nav>
                    <a class="" href="index.jsp">🏠 Inicio</a>
                    <a class="" href="usuarios.jsp">👥 Usuarios</a>
                    <a class="" href="ramas.jsp">🎓 Educación</a>
                    <a class="" href="ciclos.jsp">🧩 Ciclos</a>
                    <a class="" href="cursos.jsp">📅 Cursos académicos</a>
                    <a class="" href="ciclos.jsp">📚 Módulos</a>
                    <a class="active" href="contenido.jsp">📄 Contenido</a>
                    <a class="" href="configuracion.jsp">⚙️ Configuración</a>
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
                <small>ADMINISTRACIÓN / CONTENIDO</small>

                <h1>
                    <%= edicion ? "Modificar contenido" : "Nuevo contenido" %>
                </h1>

                <p>
                    <%= edicion
                            ? "Actualiza los datos del material educativo."
                            : "Añade un nuevo material educativo a Studio Iberia." %>
                </p>
            </div>
        </header>

        <section class="panel">

            <% if (error != null) { %>
                <p class="mensaje-error"><%= error %></p>
            <% } %>
            <% if ("relacion".equals(request.getParameter("error"))) { %>
                <p class="mensaje-error">El módulo y el curso académico deben pertenecer al mismo ciclo formativo. Revisa las dos selecciones.</p>
            <% } else if ("datos".equals(request.getParameter("error"))) { %>
                <p class="mensaje-error">Faltan datos obligatorios o hay algún valor no válido.</p>
            <% } %>

            <form action="${pageContext.request.contextPath}/contenido"
                  method="post">

                <input type="hidden" name="accion"
                       value="<%= edicion ? "modificar" : "crear" %>">

                <% if (edicion) { %>
                    <input type="hidden" name="idContenido"
                           value="<%= contenido.getIdContenido() %>">
                <% } %>

                <div class="form-group">
                    <label for="titulo">Título</label>

                    <input type="text"
                           id="titulo"
                           name="titulo"
                           maxlength="200"
                           value="<%= contenido.getTitulo() != null
                                   ? contenido.getTitulo() : "" %>"
                           required>
                </div>

                <div class="form-group">
                    <label for="descripcion">Descripción</label>

                    <textarea id="descripcion"
                              name="descripcion"
                              rows="3"><%= contenido.getDescripcion() != null
                                      ? contenido.getDescripcion() : "" %></textarea>
                </div>

                <div class="form-group">
                    <label for="cuerpo">Contenido</label>

                    <textarea id="cuerpo"
                              name="cuerpo"
                              rows="12"
                              required><%= contenido.getCuerpo() != null
                                      ? contenido.getCuerpo() : "" %></textarea>
                </div>

                <div class="form-group">
                    <label for="idModulo">Módulo</label>

                    <select id="idModulo" name="idModulo" required>
                        <option value="">Selecciona un módulo</option>

                        <%
                            try {
                                con = ConexionBD.getConexion();

                                ps = con.prepareStatement(
                                    "SELECT Id_Modulo, Nombre, Id_Ciclo FROM modulo ORDER BY Nombre"
                                );

                                rs = ps.executeQuery();

                                while (rs.next()) {
                                    int id = rs.getInt("Id_Modulo");
                        %>

                        <option value="<%= id %>" data-ciclo="<%= rs.getInt("Id_Ciclo") %>"
                            <%= contenido.getIdModulo() == id ? "selected" : "" %>>
                            <%= rs.getString("Nombre") %>
                        </option>

                        <%
                                }
                            } catch (Exception e) {
                                out.println("<option value=''>Error cargando módulos</option>");
                                e.printStackTrace();
                            } finally {
                                if (rs != null) try { rs.close(); } catch (SQLException e) {}
                                if (ps != null) try { ps.close(); } catch (SQLException e) {}
                            }
                        %>
                    </select>
                </div>

                <div class="form-group">
                    <label for="idCursoAcademico">Curso académico</label>

                    <select id="idCursoAcademico"
                            name="idCursoAcademico" required>

                        <option value="">Selecciona un curso</option>

                        <%
                            try {
                                ps = con.prepareStatement(
                                    "SELECT Id_CursoAcademico, Nombre, Id_Ciclo FROM curso_academico ORDER BY Nombre DESC"
                                );

                                rs = ps.executeQuery();

                                while (rs.next()) {
                                    int id = rs.getInt("Id_CursoAcademico");
                        %>

                        <option value="<%= id %>" data-ciclo="<%= rs.getInt("Id_Ciclo") %>"
                            <%= contenido.getIdCursoAcademico() == id ? "selected" : "" %>>
                            <%= rs.getString("Nombre") %>
                        </option>

                        <%
                                }
                            } catch (Exception e) {
                                out.println("<option value=''>Error cargando cursos</option>");
                                e.printStackTrace();
                            } finally {
                                if (rs != null) try { rs.close(); } catch (SQLException e) {}
                                if (ps != null) try { ps.close(); } catch (SQLException e) {}
                            }
                        %>
                    </select>
                </div>

                <div class="form-group">
                    <label for="idTipoContenido">Tipo de contenido</label>

                    <select id="idTipoContenido"
                            name="idTipoContenido" required>

                        <option value="">Selecciona un tipo</option>

                        <%
                            try {
                                ps = con.prepareStatement(
                                    "SELECT Id_TipoContenido, Nombre FROM tipocontenido ORDER BY Nombre"
                                );

                                rs = ps.executeQuery();

                                while (rs.next()) {
                                    int id = rs.getInt("Id_TipoContenido");
                        %>

                        <option value="<%= id %>"
                            <%= contenido.getIdTipoContenido() == id ? "selected" : "" %>>
                            <%= rs.getString("Nombre") %>
                        </option>

                        <%
                                }
                            } catch (Exception e) {
                                out.println("<option value=''>Error cargando tipos</option>");
                                e.printStackTrace();
                            } finally {
                                if (rs != null) try { rs.close(); } catch (SQLException e) {}
                                if (ps != null) try { ps.close(); } catch (SQLException e) {}
                                if (con != null) try { con.close(); } catch (SQLException e) {}
                            }
                        %>
                    </select>
                </div>

                <div class="form-group">
                    <label for="orden">Orden</label>

                    <input type="number"
                           id="orden"
                           name="orden"
                           min="0"
                           value="<%= contenido.getOrden() %>"
                           required>
                </div>

                <div class="form-group">
                    <label for="publicado">Estado</label>

                    <select id="publicado" name="publicado">
                        <option value="false"
                            <%= !contenido.isPublicado() ? "selected" : "" %>>
                            Borrador
                        </option>

                        <option value="true"
                            <%= contenido.isPublicado() ? "selected" : "" %>>
                            Publicado
                        </option>
                    </select>
                </div>

                <div class="form-actions">

                    <button type="submit" class="btn-primary">
                        <%= edicion ? "Guardar cambios" : "Crear contenido" %>
                    </button>

                    <a href="contenido.jsp" class="btn-secondary">
                        Cancelar
                    </a>

                </div>

            </form>

        </section>

    </main>
</div>
<script>
document.addEventListener("DOMContentLoaded", function () {
    const selectorModulo = document.getElementById("idModulo");
    const selectorCurso = document.getElementById("idCursoAcademico");
    if (!selectorModulo || !selectorCurso) return;

    function filtrarCursos() {
        const opcionModulo = selectorModulo.options[selectorModulo.selectedIndex];
        const idCiclo = opcionModulo ? opcionModulo.dataset.ciclo : "";
        let cursoValido = false;

        Array.from(selectorCurso.options).forEach(function (opcion, indice) {
            if (!opcion.value) {
                opcion.hidden = false;
                opcion.disabled = false;
                return;
            }
            const coincide = !idCiclo || opcion.dataset.ciclo === idCiclo;
            opcion.hidden = !coincide;
            opcion.disabled = !coincide;
            if (coincide && opcion.selected) cursoValido = true;
        });

        if (!cursoValido) {
            const primeraValida = Array.from(selectorCurso.options).find(function (opcion) {
                return opcion.value && !opcion.disabled;
            });
            selectorCurso.value = primeraValida ? primeraValida.value : "";
        }
    }

    selectorModulo.addEventListener("change", filtrarCursos);
    filtrarCursos();
});
</script>
</body>
</html>
