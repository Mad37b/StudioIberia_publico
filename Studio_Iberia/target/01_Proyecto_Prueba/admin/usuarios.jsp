<%@ page import="java.util.List" %>
<%@ page import="dao.UsuarioDAO" %>
<%@ page import="model.Usuario" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%
    if (session.getAttribute("usuario") == null ||
        (!"SuperAdministrador".equals(session.getAttribute("rol")) &&
         !"Administrador".equals(session.getAttribute("rol")))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    List<Usuario> usuarios = new UsuarioDAO().listar();
    String cp = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Usuarios | Studio Iberia</title>
<link rel="stylesheet" href="<%= cp %>/css/admin.css">
<script src="<%= cp %>/js/admin.js" defer></script>
<style>
    .acciones-usuario{display:flex;gap:.45rem;align-items:center;flex-wrap:wrap}
    .form-editar-usuario{display:flex;gap:.4rem;align-items:center;flex-wrap:wrap}
    .form-editar-usuario input,.form-editar-usuario select{max-width:170px;min-width:110px;padding:.5rem;border:1px solid #cbd5e1;border-radius:7px}
    .aviso-protegido{color:#64748b;font-size:.85rem}
    .mensaje-ok{padding:.8rem 1rem;border-radius:8px;background:#dcfce7;color:#166534}
    .mensaje-error{padding:.8rem 1rem;border-radius:8px;background:#fee2e2;color:#991b1b}
    @media(max-width:850px){.table-panel{overflow-x:auto}}
</style>
</head>
<body>
<div class="admin-layout">
<aside class="sidebar">
    <div class="logo">Studio Iberia</div>
    <nav>
        <a href="index.jsp">🏠 Inicio</a>
        <a class="active" href="usuarios.jsp">👥 Usuarios</a>
        <a href="ramas.jsp">🎓 Educación</a>
        <a href="ciclos.jsp">🧩 Ciclos</a>
        <a href="cursos.jsp">📅 Cursos académicos</a>
        <a href="modulos.jsp">📚 Módulos</a>
        <a href="contenido.jsp">📄 Contenido</a>
        <a href="configuracion.jsp">⚙️ Configuración</a>
    </nav>
    <div class="bottom">
        <button id="themeBtn">🌙 Modo oscuro</button>
        <a href="<%= cp %>/logout">🚪 Cerrar sesión</a>
    </div>
</aside>
<main class="content">
<header>
    <div><small>ADMINISTRACIÓN</small><h1>Usuarios</h1>
    <p>Gestiona estudiantes, moderadores y administradores. La cuenta SuperAdministrador está protegida.</p></div>
</header>
<section class="panel table-panel">
    <% String resultado = request.getParameter("resultado"); %>
    <% if ("actualizado".equals(resultado)) { %><p class="mensaje-ok">Usuario actualizado correctamente.</p><% } %>
    <% if ("eliminado".equals(resultado)) { %><p class="mensaje-ok">Usuario eliminado correctamente.</p><% } %>
    <% if ("errorEliminar".equals(resultado)) { %><p class="mensaje-error">No se pudo eliminar. La cuenta puede ser SuperAdministrador o tener matrículas/progreso asociados que deben conservarse.</p><% } %>
    <% if ("error".equals(resultado)) { %><p class="mensaje-error">No se pudo guardar. Comprueba los datos y que el correo no esté utilizado por otra cuenta.</p><% } %>
    <table>
        <thead><tr><th>ID</th><th>Nombre</th><th>Email</th><th>Rol</th><th>Registro</th><th>Gestión</th></tr></thead>
        <tbody>
        <% if (usuarios == null || usuarios.isEmpty()) { %>
            <tr><td colspan="6">No hay usuarios registrados.</td></tr>
        <% } else { for (Usuario u : usuarios) { boolean protegido = "SuperAdministrador".equalsIgnoreCase(u.getRol()); %>
            <tr>
                <td><%= u.getId() %></td>
                <td><%= u.getNombre() == null ? "" : u.getNombre().replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;") %></td>
                <td><%= u.getEmail() == null ? "" : u.getEmail().replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;") %></td>
                <td><span class="badge"><%= u.getRol() %></span></td>
                <td><%= u.getFechaRegistro() == null ? "—" : u.getFechaRegistro() %></td>
                <td>
                    <% if (protegido) { %>
                        <span class="aviso-protegido">Cuenta protegida · sin edición ni eliminación</span>
                    <% } else { %>
                        <div class="acciones-usuario">
                            <form class="form-editar-usuario" action="<%= cp %>/admin/usuarios" method="post">
                                <input type="hidden" name="accion" value="actualizar">
                                <input type="hidden" name="idUsuario" value="<%= u.getId() %>">
                                <input type="text" name="nombre" value="<%= u.getNombre() == null ? "" : u.getNombre().replace("&", "&amp;").replace("\"", "&quot;").replace("<", "&lt;").replace(">", "&gt;") %>" aria-label="Nombre" required>
                                <input type="email" name="correo" value="<%= u.getEmail() == null ? "" : u.getEmail().replace("&", "&amp;").replace("\"", "&quot;").replace("<", "&lt;").replace(">", "&gt;") %>" aria-label="Correo" required>
                                <select name="rol" aria-label="Rol">
                                    <option value="Estudiante" <%= "Estudiante".equalsIgnoreCase(u.getRol()) ? "selected" : "" %>>Estudiante</option>
                                    <option value="Moderador" <%= "Moderador".equalsIgnoreCase(u.getRol()) ? "selected" : "" %>>Moderador</option>
                                    <option value="Administrador" <%= "Administrador".equalsIgnoreCase(u.getRol()) ? "selected" : "" %>>Administrador</option>
                                </select>
                                <button type="submit" class="btn-secondary">Guardar</button>
                            </form>
                            <form action="<%= cp %>/admin/usuarios" method="post" onsubmit="return confirm('¿Seguro que quieres eliminar esta cuenta?');">
                                <input type="hidden" name="accion" value="eliminar">
                                <input type="hidden" name="idUsuario" value="<%= u.getId() %>">
                                <button type="submit" class="btn-secondary">Eliminar</button>
                            </form>
                        </div>
                    <% } %>
                </td>
            </tr>
        <% } } %>
        </tbody>
    </table>
</section>
</main>
</div>
</body>
</html>
