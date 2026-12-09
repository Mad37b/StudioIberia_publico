<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="dao.CursoDAO" %>
<%@ page import="dao.CicloDAO" %>
<%@ page import="model.Ciclo" %>
<%@ page import="model.Curso" %>
<%
    if (session.getAttribute("usuario") == null
            || (!"SuperAdministrador".equals(session.getAttribute("rol"))
            && !"Administrador".equals(session.getAttribute("rol")))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    CursoDAO cursoDAO = new CursoDAO();
    List<Ciclo> ciclos = new CicloDAO().listar();
    String idParam = request.getParameter("id");
    boolean edicion = idParam != null && !idParam.isBlank();
    Curso curso = edicion ? cursoDAO.obtenerPorId(Integer.parseInt(idParam)) : null;
    if (edicion && curso == null) { response.sendRedirect("cursos.jsp?error=noexiste"); return; }
%>
<!DOCTYPE html>
<html lang="es"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title><%= edicion ? "Editar curso" : "Nuevo curso" %> | Studio Iberia</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
<script src="${pageContext.request.contextPath}/js/admin.js" defer></script>
</head><body><div class="admin-layout">
<aside class="sidebar"><div class="logo">Studio Iberia</div><nav>
                    <a class="" href="index.jsp">🏠 Inicio</a>
                    <a class="" href="usuarios.jsp">👥 Usuarios</a>
                    <a class="" href="ramas.jsp">🎓 Educación</a>
                    <a class="" href="ciclos.jsp">🧩 Ciclos</a>
                    <a class="active" href="cursos.jsp">📅 Cursos académicos</a>
                    <a class="" href="ciclos.jsp">📚 Módulos</a>
                    <a class="" href="contenido.jsp">📄 Contenido</a>
                    <a class="" href="configuracion.jsp">⚙️ Configuración</a>
                </nav><div class="bottom"><button id="themeBtn">🌙 Modo oscuro</button><a href="${pageContext.request.contextPath}/logout">🚪 Cerrar sesión</a></div></aside>
<main class="content"><header><div><small>ADMINISTRACIÓN / CURSOS</small><h1><%= edicion ? "Editar curso" : "Nuevo curso" %></h1><p>Gestiona la edición académica.</p></div></header>
<section class="panel"><h2>Datos del curso</h2>
<% if (request.getParameter("error") != null) { %><p class="mensaje-error">No se pudo guardar el curso. Comprueba los datos o si ya existe esa edición para el ciclo.</p><% } %>
<% if (ciclos.isEmpty()) { %><p>No hay ciclos formativos disponibles.</p><% } else { %>
<form action="${pageContext.request.contextPath}/<%= edicion ? "gestionarCurso" : "crearCurso" %>" method="post">
<% if (edicion) { %><input type="hidden" name="accion" value="actualizar"><input type="hidden" name="idCurso" value="<%= curso.getIdCurso() %>"><% } %>
<div><label for="idCiclo">Ciclo formativo</label><select id="idCiclo" name="idCiclo" required>
<% for (Ciclo ciclo : ciclos) { %><option value="<%= ciclo.getId() %>" <%= edicion && curso.getIdCiclo() == ciclo.getId() ? "selected" : "" %>><%= ciclo.getNombre() %> (<%= ciclo.getSiglas() %>)</option><% } %>
</select></div>
<div><label for="nombre">Curso académico</label><input type="text" id="nombre" name="nombre" maxlength="20" placeholder="Ej. 2027-2028" value="<%= edicion ? curso.getCursoAcademico() : "" %>" required></div>
<div><label for="fechaInicio">Fecha de inicio</label><input type="date" id="fechaInicio" name="fechaInicio" value="<%= edicion && curso.getFechaInicio() != null ? curso.getFechaInicio() : "" %>"></div>
<div><label for="fechaFin">Fecha de finalización</label><input type="date" id="fechaFin" name="fechaFin" value="<%= edicion && curso.getFechaFin() != null ? curso.getFechaFin() : "" %>"></div>
<div><label><input type="checkbox" name="activo" value="1" <%= !edicion || curso.isActivo() ? "checked" : "" %>> Curso activo</label></div>
<button type="submit" class="btn-primary"><%= edicion ? "Guardar cambios" : "Guardar curso" %></button> <a href="cursos.jsp">Cancelar</a>
</form><% } %></section></main></div></body></html>
