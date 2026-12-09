<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.LinkedHashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="dao.ContenidoDAO" %>
<%@ page import="dao.ModuloDAO" %>
<%@ page import="model.Contenido" %>
<%@ page import="model.Modulo" %>
<%!
    private String html(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;").replace("<", "&lt;")
                .replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;");
    }
%>
<%
    if (session.getAttribute("usuario") == null
            || (!"SuperAdministrador".equals(session.getAttribute("rol"))
            && !"Administrador".equals(session.getAttribute("rol")))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    String cp = request.getContextPath();
    List<Modulo> modulos = java.util.Collections.emptyList();
    List<Contenido> todosContenidos = java.util.Collections.emptyList();
    String errorCarga = null;
    try {
        modulos = new ModuloDAO().listarTodos();
        todosContenidos = new ContenidoDAO().listarTodos();
    } catch (Exception e) {
        errorCarga = "No se pudieron cargar los módulos o contenidos. Revisa la conexión y las tablas de la base de datos.";
        application.log("Error al cargar la gestión de contenidos.", e);
    }
    int idModuloSeleccionado = 0;
    try { idModuloSeleccionado = Integer.parseInt(request.getParameter("idModulo")); }
    catch (Exception ignored) { }
    if (idModuloSeleccionado <= 0 && !modulos.isEmpty()) idModuloSeleccionado = modulos.get(0).getId();

    // LinkedHashMap conserva el orden de primera aparición (ID ascendente).
    // Los contenidos con el mismo título se agrupan como páginas de un mismo tema.
    Map<String, List<Contenido>> temas = new LinkedHashMap<>();
    for (Contenido c : todosContenidos) {
        if (c.getIdModulo() != idModuloSeleccionado) continue;
        String tituloTema = c.getTitulo() == null || c.getTitulo().isBlank()
                ? "Tema sin título" : c.getTitulo().trim();
        String clave = tituloTema.toLowerCase(java.util.Locale.ROOT);
        temas.computeIfAbsent(clave, k -> new ArrayList<>()).add(c);
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Contenido | Studio Iberia</title>
<link rel="stylesheet" href="<%= cp %>/css/admin.css">
<script src="<%= cp %>/js/admin.js" defer></script>
<style>
    .modulos-filtro{display:flex;gap:.75rem;overflow-x:auto;padding:.35rem .1rem 1rem;margin-bottom:1.2rem}
    .tarjeta-modulo{flex:0 0 auto;min-width:155px;padding:.9rem 1.1rem;border:1px solid var(--border-color,#d7dce4);border-radius:12px;background:var(--card-bg,#fff);color:inherit;text-decoration:none;box-shadow:0 2px 8px rgba(0,0,0,.05)}
    .tarjeta-modulo strong{display:block}.tarjeta-modulo small{display:block;margin-top:.35rem;opacity:.7}
    .tarjeta-modulo.activo{border:2px solid #3978c5;background:rgba(57,120,197,.1)}
    .tema-contenido{margin:1rem 0;padding:1rem 1.2rem;border:1px solid var(--border-color,#e1e5eb);border-radius:12px}
    .tema-contenido h3{margin:.1rem 0 .8rem}.pagina-contenido{padding:.8rem 0;border-top:1px solid rgba(120,130,145,.2)}
    .pagina-contenido:first-of-type{border-top:0}.meta-contenido{font-size:.88rem;opacity:.75}
</style>
</head>
<body>
<div class="admin-layout">
<aside class="sidebar">
    <div class="logo">Studio Iberia</div>
    <nav>
        <a href="index.jsp">🏠 Inicio</a>
        <a href="usuarios.jsp">👥 Usuarios</a>
        <a href="ramas.jsp">🎓 Educación</a>
        <a href="ciclos.jsp">🧩 Ciclos</a>
        <a href="cursos.jsp">📅 Cursos académicos</a>
        <a href="modulos.jsp">📚 Módulos</a>
        <a class="active" href="contenido.jsp">📄 Contenido</a>
        <a href="configuracion.jsp">⚙️ Configuración</a>
    </nav>
    <div class="bottom"><button id="themeBtn">🌙 Modo oscuro</button><a href="<%= cp %>/logout">🚪 Cerrar sesión</a></div>
</aside>
<main class="content">
<header><div><small>ADMINISTRACIÓN</small><h1>Contenido</h1><p>Organiza los temas y páginas formativas por módulo.</p></div></header>
<section class="panel table-panel">
    <div class="panel-header">
        <div><h2>Módulos</h2><p>Selecciona un módulo creado desde la gestión de módulos.</p></div>
        <a href="nuevoContenido.jsp<%= idModuloSeleccionado > 0 ? "?idModulo=" + idModuloSeleccionado : "" %>" class="btn-primary">+ Nuevo contenido</a>
    </div>
    <% if (errorCarga != null) { %><p class="mensaje-error"><%= html(errorCarga) %></p><% } %>
    <div class="modulos-filtro">
        <% if (modulos.isEmpty()) { %>
            <p>Aún no hay módulos registrados.</p>
        <% } else { for (Modulo modulo : modulos) { %>
            <a class="tarjeta-modulo <%= modulo.getId() == idModuloSeleccionado ? "activo" : "" %>"
               href="contenido.jsp?idModulo=<%= modulo.getId() %>">
                <strong><%= html(modulo.getNombre()) %></strong>
                <small><%= modulo.getCurso() == 2 ? "Segundo curso" : "Primer curso" %> · ID <%= modulo.getId() %></small>
            </a>
        <% } } %>
    </div>
    <div class="panel-header">
        <div><h2>Temas del módulo seleccionado</h2>
            <p>Los temas se ordenan por su primer ID y sus páginas por ID ascendente. Los títulos iguales se muestran una sola vez por tema.</p></div>
    </div>
    <% if ("ok".equals(request.getParameter("resultado"))) { %><p class="ok">Contenido guardado correctamente.</p><% } %>
    <% if ("referencias".equals(request.getParameter("error"))) { %><p class="mensaje-error">No se puede eliminar este contenido porque tiene progreso de estudiantes asociado. Puedes editarlo y dejarlo como borrador.</p><% } else if ("eliminar".equals(request.getParameter("error"))) { %><p class="mensaje-error">No se pudo eliminar el contenido.</p><% } else if ("1".equals(request.getParameter("eliminado"))) { %><p class="ok">Contenido eliminado correctamente.</p><% } %>
    <% if (temas.isEmpty()) { %>
        <p>Este módulo todavía no tiene contenidos registrados.</p>
    <% } else { %>
        <% for (Map.Entry<String, List<Contenido>> entrada : temas.entrySet()) {
            List<Contenido> paginas = entrada.getValue();
            Contenido primero = paginas.get(0);
        %>
            <article class="tema-contenido">
                <h3><%= html(primero.getTitulo()) %></h3>
                <small class="meta-contenido"><%= paginas.size() %> página(s) · IDs ordenados de menor a mayor</small>
                <% for (Contenido contenido : paginas) { %>
                    <div class="pagina-contenido">
                        <div style="display:flex;justify-content:space-between;gap:1rem;align-items:flex-start;flex-wrap:wrap;">
                            <div>
                                <strong>Página #<%= contenido.getIdContenido() %></strong>
                                <span class="meta-contenido"> · <%= html(contenido.getTipoContenido()) %> · <%= contenido.isPublicado() ? "Publicado" : "Borrador" %></span>
                                <% if (contenido.getDescripcion() != null && !contenido.getDescripcion().isBlank()) { %>
                                    <p><%= html(contenido.getDescripcion()) %></p>
                                <% } %>
                            </div>
                            <div style="display:flex;gap:.5rem;align-items:center;">
                                <a href="nuevoContenido.jsp?id=<%= contenido.getIdContenido() %>" class="btn-secondary">Editar</a>
                                <form action="<%= cp %>/contenido" method="post" style="display:inline" onsubmit="return confirm('¿Eliminar esta página? Si tiene progreso asociado, no podrá borrarse.');">
                                    <input type="hidden" name="accion" value="eliminar">
                                    <input type="hidden" name="idContenido" value="<%= contenido.getIdContenido() %>">
                                    <button type="submit" class="btn-secondary">Eliminar</button>
                                </form>
                            </div>
                        </div>
                    </div>
                <% } %>
            </article>
        <% } %>
    <% } %>
</section>
</main>
</div>
</body>
</html>
