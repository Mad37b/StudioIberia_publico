<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*,dao.RamaDAO,dao.CicloDAO,model.Rama,model.Ciclo" %>
<%!
private String esc(String s) {
    if (s == null) return "";
    return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
            .replace("\"", "&quot;").replace("'", "&#39;");
}
%>
<%
Object rol = session.getAttribute("rol");
if (session.getAttribute("usuario") == null || (!"Administrador".equals(rol) && !"SuperAdministrador".equals(rol))) {
    response.sendRedirect(request.getContextPath() + "/login/login.html");
    return;
}
RamaDAO ramaDAO = new RamaDAO();
CicloDAO cicloDAO = new CicloDAO();
List<Rama> ramas = ramaDAO.listar(false);
int idRama = 0;
try { idRama = Integer.parseInt(request.getParameter("idRama")); } catch (Exception ignored) {}
if (idRama == 0 && !ramas.isEmpty()) idRama = ramas.get(0).getId();
Ciclo edit = null;
try { if (request.getParameter("editar") != null) edit = cicloDAO.obtener(Integer.parseInt(request.getParameter("editar"))); } catch (Exception ignored) {}
if (edit != null) idRama = edit.getIdFormacion();
List<Ciclo> ciclos = idRama > 0 ? cicloDAO.listarPorRama(idRama, false) : new ArrayList<>();
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Ciclos formativos | Studio Iberia</title>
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
                    <a class="" href="ramas.jsp">🎓 Educación</a>
                    <a class="active" href="ciclos.jsp">🧩 Ciclos</a>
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
<header><div><small>ADMINISTRACIÓN / EDUCACIÓN / CICLOS</small><h1>Ciclos formativos</h1><p>Administra los ciclos pertenecientes a cada rama.</p></div></header>
<% if ("1".equals(request.getParameter("ok"))) { %><section class="panel"><p class="ok">Operación realizada correctamente.</p></section><% } %>
<% if (request.getParameter("error") != null) { %><section class="panel"><p class="mensaje-error">No se pudo guardar el ciclo. Comprueba los datos, la rama seleccionada y que el ciclo no tenga cursos o módulos asociados si intentas eliminarlo.</p></section><% } %>
<section class="panel">
    <p><a href="ramas.jsp">← Volver a Educación</a></p>
    <h2><%= edit == null ? "Crear ciclo" : "Editar ciclo" %></h2>
    <% if (ramas.isEmpty()) { %>
        <p>No hay ramas formativas disponibles. Primero crea una en Educación.</p>
        <a class="btn-primary" href="ramas.jsp">Ir a Educación</a>
    <% } else { %>
    <form action="<%=request.getContextPath()%>/gestionarCiclo" method="post">
        <input type="hidden" name="accion" value="guardar">
        <% if (edit != null) { %><input type="hidden" name="id" value="<%=edit.getId()%>"><% } %>
        <div><label for="idRama">Rama FP</label>
            <select id="idRama" name="idRama" required>
            <% for (Rama rama : ramas) { %><option value="<%=rama.getId()%>" <%=((edit != null ? edit.getIdFormacion() : idRama) == rama.getId()) ? "selected" : ""%>><%=esc(rama.getNombre())%></option><% } %>
            </select>
        </div>
        <div><label for="nombre">Nombre del ciclo</label><input id="nombre" name="nombre" required maxlength="150" value="<%=edit == null ? "" : esc(edit.getNombre())%>" placeholder="Desarrollo de Aplicaciones Web"></div>
        <div><label for="siglas">Siglas</label><input id="siglas" name="siglas" required maxlength="20" value="<%=edit == null ? "" : esc(edit.getSiglas())%>" placeholder="DAW"></div>
        <div><label for="descripcion">Descripción</label><textarea id="descripcion" name="descripcion" rows="3"><%=edit == null ? "" : esc(edit.getDescripcion())%></textarea></div>
        <label><input type="checkbox" name="estado" value="1" <%=edit == null || edit.isEstado() ? "checked" : ""%>> Visible / desbloqueado en la web</label>
        <p><button class="btn-primary" type="submit"><%=edit == null ? "Crear ciclo" : "Guardar cambios"%></button>
        <% if (edit != null) { %><a href="ciclos.jsp?idRama=<%=idRama%>">Cancelar</a><% } %></p>
    </form>
    <% } %>
</section>
<section class="panel table-panel">
    <h2>Ciclos de la rama</h2>
    <% if (!ramas.isEmpty()) { %>
    <form method="get"><label for="filtroRama">Seleccionar rama</label>
        <select id="filtroRama" name="idRama" onchange="this.form.submit()">
        <% for (Rama rama : ramas) { %><option value="<%=rama.getId()%>" <%=rama.getId() == idRama ? "selected" : ""%>><%=esc(rama.getNombre())%></option><% } %>
        </select>
    </form>
    <% } %>
    <table><thead><tr><th>Nombre</th><th>Siglas</th><th>Estado</th><th>Acciones</th></tr></thead><tbody>
    <% for (Ciclo ciclo : ciclos) { %>
    <tr>
        <td><strong><%=esc(ciclo.getNombre())%></strong><br><small><%=esc(ciclo.getDescripcion())%></small></td>
        <td><%=esc(ciclo.getSiglas())%></td><td><%=ciclo.isEstado() ? "Visible" : "Bloqueado"%></td>
        <td>
            <a href="ciclos.jsp?idRama=<%=idRama%>&editar=<%=ciclo.getId()%>">Editar</a> ·
            <a href="modulos.jsp?idCiclo=<%=ciclo.getId()%>">Módulos</a>
            <form action="<%=request.getContextPath()%>/gestionarCiclo" method="post" style="display:inline">
                <input type="hidden" name="accion" value="estado"><input type="hidden" name="id" value="<%=ciclo.getId()%>">
                <input type="hidden" name="idRama" value="<%=idRama%>"><input type="hidden" name="estado" value="<%=ciclo.isEstado() ? "0" : "1"%>">
                <button type="submit"><%=ciclo.isEstado() ? "Bloquear" : "Desbloquear"%></button>
            </form>
            <form action="<%=request.getContextPath()%>/gestionarCiclo" method="post" style="display:inline" onsubmit="return confirm('¿Eliminar el ciclo? Solo si no tiene cursos ni módulos asociados.');">
                <input type="hidden" name="accion" value="eliminar"><input type="hidden" name="id" value="<%=ciclo.getId()%>"><input type="hidden" name="idRama" value="<%=idRama%>">
                <button type="submit">Borrar</button>
            </form>
        </td>
    </tr>
    <% } %>
    <% if (ciclos.isEmpty()) { %><tr><td colspan="4">No hay ciclos para esta rama.</td></tr><% } %>
    </tbody></table>
</section>
</main></div>
</body></html>
