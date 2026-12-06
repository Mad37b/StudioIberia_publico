<%@ page import="java.util.List" %>
<%@ page import="dao.UsuarioDAO" %>
<%@ page import="model.Usuario" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%

    if (session.getAttribute("usuario") == null ||
    (!"SuperAdministrador".equals(session.getAttribute("rol")) &&
     !"Administrador".equals(session.getAttribute("rol")))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    return;
}

List<Usuario> usuarios = new UsuarioDAO().listar();
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Usuarios | Studio Iberia</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
<script src="${pageContext.request.contextPath}/js/admin.js" defer></script>
</head>
<body>
<div class="admin-layout">

<aside class="sidebar">
    <div class="logo">Studio Iberia</div>
    <nav>
        <a href="index.jsp">🏠 Inicio</a>
        <a class="active" href="usuarios.jsp">👥 Usuarios</a>
        <a href="cursos.jsp">📚 Cursos</a>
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
        <h1>Usuarios</h1>
        <p>Usuarios registrados en Studio Iberia</p>
    </div>
</header>

<section class="panel table-panel">
<table>
<thead>
<tr>
    <th>ID</th>
    <th>Nombre</th>
    <th>Email</th>
    <th>Rol</th>
    <th>Estado</th>
    <th>Registro</th>
</tr>
</thead>
<tbody>
<% for (Usuario u : usuarios) { %>
<tr>
    <td><%= u.getId() %></td>
    <td><%= u.getNombre() %></td>
    <td><%= u.getEmail() %></td>
    <td><span class="badge"><%= u.getRol() %></span></td>
    <td>
        <% if (u.isActivo()) { %>
            <span class="ok">Activo</span>
        <% } else { %>
            <span class="bad">Inactivo</span>
        <% } %>
    </td>
    <td><%= u.getFechaRegistro() %></td>
</tr>
<% } %>
</tbody>
</table>
</section>
</main>
</div>
</body>
</html>