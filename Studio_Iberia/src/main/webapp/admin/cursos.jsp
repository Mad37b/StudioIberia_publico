<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="dao.CursoDAO" %>
<%@ page import="model.Curso" %>
<%
    if (session.getAttribute("usuario") == null || (!"SuperAdministrador".equals(session.getAttribute("rol")) && !"Administrador".equals(session.getAttribute("rol")))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
    List<Curso> cursos = new CursoDAO().listar();
%>
<!DOCTYPE html><html lang="es"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Cursos | Studio Iberia</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css"><script src="${pageContext.request.contextPath}/js/admin.js" defer></script></head>
<body><div class="admin-layout"><aside class="sidebar"><div class="logo">Studio Iberia</div><nav>
                    <a class="" href="index.jsp">🏠 Inicio</a>
                    <a class="" href="usuarios.jsp">👥 Usuarios</a>
                    <a class="" href="ramas.jsp">🎓 Educación</a>
                    <a class="" href="ciclos.jsp">🧩 Ciclos</a>
                    <a class="active" href="cursos.jsp">📅 Cursos académicos</a>
                    <a class="" href="ciclos.jsp">📚 Módulos</a>
                    <a class="" href="contenido.jsp">📄 Contenido</a>
                    <a class="" href="configuracion.jsp">⚙️ Configuración</a>
                </nav><div class="bottom"><button id="themeBtn">🌙 Modo oscuro</button><a href="${pageContext.request.contextPath}/logout">🚪 Cerrar sesión</a></div></aside>
<main class="content"><header><div><small>ADMINISTRACIÓN</small><h1>Cursos académicos</h1><p>Gestión de ediciones académicas de cada ciclo</p></div></header>
<section class="panel table-panel"><div class="panel-header"><div><h2>Ediciones académicas registradas</h2><p>Administra las ediciones académicas.</p></div><a href="nuevo-curso.jsp" class="btn-primary">+ Nuevo curso</a></div>
<% if (request.getParameter("creado") != null) { %><p class="ok">Curso académico creado correctamente.</p><% } %>
<% if (request.getParameter("actualizado") != null) { %><p class="ok">Curso académico actualizado correctamente.</p><% } %>
<% if (request.getParameter("eliminado") != null) { %><p class="ok">Curso académico eliminado correctamente.</p><% } %>
<% if (request.getParameter("error") != null) { %><p class="mensaje-error">No se pudo completar la operación. Comprueba los datos y que el curso no tenga contenidos o matrículas asociadas.</p><% } %>
<table><thead><tr><th>ID</th><th>Ciclo</th><th>Formación</th><th>Curso académico</th><th>Módulos</th><th>Estado</th><th>Acciones</th></tr></thead><tbody>
<% if (cursos.isEmpty()) { %><tr><td colspan="7">Todavía no hay cursos registrados.</td></tr><% } else { for (Curso curso : cursos) { %>
<tr><td><%= curso.getIdCurso() %></td><td><strong><%= curso.getNombre() %></strong></td><td><%= curso.getFormacion() %></td><td><%= curso.getCursoAcademico() %></td><td><%= curso.getModulos() %></td><td><%= curso.isActivo() ? "Activo" : "Inactivo" %></td><td><a href="modulos.jsp?idCiclo=<%= curso.getIdCiclo() %>">Módulos</a> | <a href="nuevo-curso.jsp?id=<%= curso.getIdCurso() %>">Editar</a>
<form action="${pageContext.request.contextPath}/gestionarCurso" method="post" style="display:inline" onsubmit="return confirm('¿Eliminar esta edición académica? Solo será posible si no tiene contenidos ni matrículas.');"><input type="hidden" name="accion" value="eliminar"><input type="hidden" name="idCurso" value="<%= curso.getIdCurso() %>"><button type="submit" class="btn-secondary">Eliminar</button></form></td></tr>
<% } } %></tbody></table></section></main></div></body></html>
