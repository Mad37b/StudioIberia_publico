
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, dao.RamaDAO, model.Rama" %>

<%!
    private String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>

<%
    Object rol = session.getAttribute("rol");

    if (session.getAttribute("usuario") == null
            || (!"Administrador".equals(rol) && !"SuperAdministrador".equals(rol))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    RamaDAO dao = new RamaDAO();
    List<Rama> ramas = dao.listar(false);

    String idEdit = request.getParameter("editar");
    Rama edit = null;

    if (idEdit != null) {
        try {
            edit = dao.obtener(Integer.parseInt(idEdit));
        } catch (NumberFormatException ignored) {
            edit = null;
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Educación · Ramas FP</title>
    <script src="https://kit.fontawesome.com/5515023d9c.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <script src="<%=request.getContextPath()%>/js/admin.js" defer></script>
</head>

<body>
<div class="admin-layout">

    <aside class="sidebar">
        <div class="logo">Studio Iberia</div>

        <nav>
                    <a class="" href="index.jsp">🏠 Inicio</a>
                    <a class="" href="usuarios.jsp">👥 Usuarios</a>
                    <a class="active" href="ramas.jsp">🎓 Educación</a>
                    <a class="" href="ciclos.jsp">🧩 Ciclos</a>
                    <a class="" href="cursos.jsp">📅 Cursos académicos</a>
                    <a class="" href="ciclos.jsp">📚 Módulos</a>
                    <a class="" href="contenido.jsp">📄 Contenido</a>
                    <a class="" href="configuracion.jsp">⚙️ Configuración</a>
                </nav>

        <div class="bottom">
            <button id="themeBtn">🌙 Modo oscuro</button>
            <a href="<%=request.getContextPath()%>/logout">🚪 Cerrar sesión</a>
        </div>
    </aside>

    <main class="content">
        <header>
            <div>
                <small>ADMINISTRACIÓN / EDUCACIÓN</small>
                <h1>Ramas de Formación Profesional</h1>
                <p>Gestiona las ramas profesionales que se muestran en la oferta formativa de Studio Iberia.</p>
            </div>
        </header>

        <% if (request.getParameter("ok") != null) { %>
            <section class="panel"><p class="ok">Operación realizada correctamente.</p></section>
        <% } %>

        <% if (request.getParameter("error") != null) { %>
            <section class="panel"><p class="mensaje-error">No se pudo completar la operación. Comprueba los datos y que no existan ciclos asociados.</p></section>
        <% } %>

        <!-- FORMULARIO DE RAMAS -->
        <section class="panel">
            <h2><%=edit == null ? "Crear rama" : "Editar rama"%></h2>

            <form action="<%=request.getContextPath()%>/gestionarRama" method="post">
                <input type="hidden" name="accion" value="guardar">

                <% if (edit != null) { %>
                    <input type="hidden" name="id" value="<%=edit.getId()%>">
                <% } %>

                <div>
                    <label for="nombre">Nombre de la rama</label>
                    <input type="text" id="nombre" name="nombre" required maxlength="120"
                           value="<%=edit == null ? "" : esc(edit.getNombre())%>"
                           placeholder="Ej. Informática y Comunicaciones">
                </div>

                <div>
                    <label for="descripcion">Descripción</label>
                    <textarea id="descripcion" name="descripcion" rows="3"
                              placeholder="Describe brevemente esta rama profesional"><%=edit == null ? "" : esc(edit.getDescripcion())%></textarea>
                </div>

                <div>
                    <label for="icono">Icono representativo (emoji o clase de icono)</label>
                    <input type="text" id="icono" name="icono" maxlength="120"
                           value="<%=edit == null ? "" : esc(edit.getIcono())%>"
                           placeholder="fa-solid fa-laptop-code o 💻">
                    <small>Puedes utilizar un emoji o una clase de Font Awesome para identificar cada formación.</small>
                </div>

                <label>
                    <input type="checkbox" name="estado" value="1"
                           <%=edit == null || edit.isEstado() ? "checked" : ""%>>
                    Visible en la página pública
                </label>

                <p>
                    <button class="btn-primary" type="submit">
                        <%=edit == null ? "Crear rama" : "Guardar cambios"%>
                    </button>

                    <% if (edit != null) { %>
                        <a href="ramas.jsp">Cancelar</a>
                    <% } %>
                </p>
            </form>
        </section>

        <!-- LISTADO DE RAMAS -->
        <section class="panel table-panel">
            <div class="panel-header">
                <div>
                    <h2>Ramas registradas</h2>
                    <p>Las ramas activas estarán disponibles en la oferta formativa.</p>
                </div>
            </div>

            <table>
                <thead>
                    <tr>
                        <th>Icono</th>
                        <th>Rama</th>
                        <th>Estado</th>
                        <th>Gestión</th>
                    </tr>
                </thead>

                <tbody>
                    <% for (Rama r : ramas) { %>
                        <tr>
                            <td><%=esc(r.getIcono())%></td>
                            <td>
                                <strong><%=esc(r.getNombre())%></strong><br>
                                <small><%=esc(r.getDescripcion())%></small>
                            </td>
                            <td><%=r.isEstado() ? "Visible" : "Bloqueada"%></td>
                            <td>
                                <a href="ramas.jsp?editar=<%=r.getId()%>">Editar</a> ·
                                <a href="ciclos.jsp?idRama=<%=r.getId()%>">Ciclos</a>

                                <form action="<%=request.getContextPath()%>/gestionarRama"
                                      method="post" style="display:inline">
                                    <input type="hidden" name="accion" value="estado">
                                    <input type="hidden" name="id" value="<%=r.getId()%>">
                                    <input type="hidden" name="estado" value="<%=r.isEstado() ? "0" : "1"%>">
                                    <button type="submit"><%=r.isEstado() ? "Bloquear" : "Desbloquear"%></button>
                                </form>

                                <form action="<%=request.getContextPath()%>/gestionarRama"
                                      method="post" style="display:inline"
                                      onsubmit="return confirm('¿Eliminar esta rama? Solo se podrá si no tiene ciclos asociados.');">
                                    <input type="hidden" name="accion" value="eliminar">
                                    <input type="hidden" name="id" value="<%=r.getId()%>">
                                    <button type="submit">Borrar</button>
                                </form>
                            </td>
                        </tr>
                    <% } %>

                    <% if (ramas.isEmpty()) { %>
                        <tr>
                            <td colspan="4">No hay formaciones todavía.</td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </section>
    </main>
</div>
</body>
</html>
