
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.Connection,java.sql.PreparedStatement,java.sql.ResultSet" %>
<%@ page import="dao.ModuloDAO,dao.CursoDAO,dao.MatriculaModuloDAO" %>
<%@ page import="model.Modulo,model.Curso,model.Usuario" %>
<%@ page import="util.ConexionBD" %>

<%!
    private String esc(String texto) {
        if (texto == null) return "";
        return texto.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    String cp = request.getContextPath();

    // Identificadores recibidos por URL
    int idModulo = 0;
    int idCursoAcademico = 0;

    try {
        idModulo = Integer.parseInt(request.getParameter("idModulo"));
    } catch (Exception e) {
        idModulo = 0;
    }

    try {
        idCursoAcademico = Integer.parseInt(request.getParameter("idCursoAcademico"));
    } catch (Exception e) {
        idCursoAcademico = 0;
    }

    // Obtener módulo
    ModuloDAO moduloDAO = new ModuloDAO();
    Modulo modulo = idModulo > 0
            ? moduloDAO.obtenerModulo(idModulo)
            : null;

    if (modulo == null || !modulo.isEstado()) {
        response.sendRedirect(cp + "/cliente/formacion.jsp");
        return;
    }

    // Obtener el ciclo al que pertenece el módulo
    int idCiclo = 0;

    try (Connection con = ConexionBD.getConexion();
         PreparedStatement ps = con.prepareStatement(
             "SELECT Id_Ciclo FROM modulo WHERE Id_Modulo = ?")) {

        ps.setInt(1, idModulo);

        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                idCiclo = rs.getInt("Id_Ciclo");
            }
        }
    }

    // Obtener curso académico
    CursoDAO cursoDAO = new CursoDAO();
    Curso curso = null;

    if (idCursoAcademico > 0) {
        curso = cursoDAO.obtenerPorId(idCursoAcademico);

        // Comprobar que pertenece al mismo ciclo y está activo
        if (curso == null
                || curso.getIdCiclo() != idCiclo
                || !curso.isActivo()) {
            curso = null;
        }
    }

    // Si no se ha recibido un curso válido, buscar el activo del ciclo
    if (curso == null && idCiclo > 0) {
        curso = cursoDAO.obtenerActivoPorCiclo(idCiclo);
    }

    if (curso != null) {
        idCursoAcademico = curso.getIdCurso();
    }

    // Sesión del usuario
    Usuario usuario = null;
    Object objetoUsuario = session.getAttribute("usuario");
    Object rol = session.getAttribute("rol");

    if (objetoUsuario instanceof Usuario) {
        usuario = (Usuario) objetoUsuario;
    }

    boolean esEstudiante = usuario != null
            && "Estudiante".equalsIgnoreCase(String.valueOf(rol));

    // Comprobar matrícula específica en este módulo
    MatriculaModuloDAO matriculaDAO = new MatriculaModuloDAO();

    boolean matriculado = esEstudiante
            && idCursoAcademico > 0
            && matriculaDAO.estaMatriculado(
                    usuario.getId(),
                    idModulo,
                    idCursoAcademico
               );

    // Número de alumnos que han elegido este refuerzo
    int totalMatriculados = idCursoAcademico > 0
            ? matriculaDAO.contarMatriculados(idModulo, idCursoAcademico)
            : 0;

    String mensajeInscripcion = request.getParameter("inscripcion");
%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link rel="stylesheet" href="<%= cp %>/css/java-copy.css">
    <link rel="stylesheet" href="<%= cp %>/css/css-fuentes.css">
    <link rel="stylesheet" href="<%= cp %>/css/css-general.css">

    <title><%= esc(modulo.getNombre()) %> | Studio Iberia</title>
</head>

<body>

    <script src="https://kit.fontawesome.com/5515023d9c.js"
            crossorigin="anonymous"></script>

    <nav name="navegador-principal" class="navegador-principal">

        <a href="<%= cp %>/principal.html">
            <img src="<%= cp %>/img/StudioIberia2.png"
                 alt="Studio Iberia">
        </a>

        <ul>
            <li><a href="#">Proyectos</a></li>
            <li><a href="<%= cp %>/cliente/formacion.jsp">Educación</a></li>
            <li><a href="#">Cultura</a></li>
            <li><a href="<%= cp %>/chipi/chipi.html">Chipi IA</a></li>
        </ul>

        <div class="sesionPadre">
            <% if (usuario != null) { %>
                <span>
                    <a href="<%= cp %>/cliente/perfil.jsp">Mi perfil</a>
                </span>
                <i class="fa-regular fa-circle-user fa-3x icono-blanco"
                   style="margin: 0 20px; width: 40px"></i>
            <% } else { %>
                <span>
                    <a href="<%= cp %>/login/login.html">Iniciar sesión</a>
                </span>
                <i class="fa-regular fa-circle-user fa-3x icono-blanco"
                   style="margin: 0 20px; width: 40px"></i>
                <span>
                    <a href="<%= cp %>/login/registrar.html">Registrarse</a>
                </span>
            <% } %>
        </div>

        <button class="menu-modal" id="abrirMenu"
                aria-label="Abrir menú">
            <i class="fa-solid fa-bars"></i>
        </button>

        <div class="modal-nav" id="modalNav">

            <div class="modal-contenido">

                <button class="cerrar-modal" id="cerrarMenu"
                        aria-label="Cerrar menú">
                    <i class="fa-solid fa-xmark"></i>
                </button>

                <a href="<%= cp %>/principal.html">
                    <img src="<%= cp %>/img/StudioIberia2.png"
                         alt="Studio Iberia"
                         class="logo-modal">
                </a>

                <ul class="menu-lista-modal">
                    <li><a href="#">Linx Engine</a></li>

                    <li class="grupo-submenu">
                        <span class="titulo-submenu">
                            Formación Profesional
                        </span>
                        <ul class="submenu-modal">
                            <li><a href="<%= cp %>/cliente/formacion.jsp">Formación</a></li>
                        </ul>
                    </li>

                    <li class="grupo-submenu">
                        <span class="titulo-submenu">Manga</span>
                        <ul class="submenu-modal">
                            <li><a href="#">Aprende a ser Mangaka</a></li>
                            <li><a href="#">Mar de Fuego</a></li>
                            <li><a href="#">Materiales</a></li>
                        </ul>
                    </li>
                </ul>

                <div class="sesion-modal">
                    <% if (usuario != null) { %>
                        <i class="fa-regular fa-circle-user fa-2x icono-blanco"></i>
                        <a href="<%= cp %>/cliente/perfil.jsp">Mi perfil</a>
                    <% } else { %>
                        <i class="fa-regular fa-circle-user fa-2x icono-blanco"></i>
                        <a href="<%= cp %>/login/login.html">Iniciar sesión</a>
                        <a href="<%= cp %>/login/registrar.html">Registrarse</a>
                    <% } %>
                </div>

            </div>
        </div>
    </nav>

    <main>

        <div class="principal-daw">

            <div class="principal-daw-hijo">

                <div class="bloque-presentacion">

                    <h1><%= esc(modulo.getNombre()) %></h1>

                    <p id="texto-info">
                        <%= esc(modulo.getDescripcion()) %>
                    </p>

                    <p>
                        <strong>Alumnos inscritos en este refuerzo:</strong>
                        <%= totalMatriculados %>
                    </p>

                    <% if (curso == null) { %>

                        <p>
                            Actualmente no hay un curso académico activo
                            para este módulo.
                        </p>

                    <% } else if (matriculado) { %>

                        <p>
                            Ya has elegido este módulo como refuerzo.
                            ¡Cuando quieras, puedes comenzar!
                        </p>

                        <a href="<%= cp %>/cliente/contenido.jsp?idModulo=<%= idModulo %>&idCursoAcademico=<%= idCursoAcademico %>">
                            <button class="btn-comenzar" type="button">
                                <i class="fa-solid fa-play"></i>
                                Comenzar
                            </button>
                        </a>

                    <% } else if (esEstudiante) { %>

                        <p>
                            Elige este módulo si quieres recibir refuerzo
                            y acceder a sus contenidos.
                        </p>

                        <form action="<%= cp %>/matriculaModulo"
                              method="post">

                            <input type="hidden"
                                   name="idModulo"
                                   value="<%= idModulo %>">

                            <input type="hidden"
                                   name="idCursoAcademico"
                                   value="<%= idCursoAcademico %>">

                            <button class="btn-comenzar" type="submit">
                                <i class="fa-solid fa-plus"></i>
                                Matricularme en este refuerzo
                            </button>

                        </form>

                    <% } else { %>

                        <p>
                            Inicia sesión como estudiante para elegir
                            este módulo como refuerzo.
                        </p>

                        <a href="<%= cp %>/login/login.html">
                            <button class="btn-comenzar" type="button">
                                <i class="fa-solid fa-user"></i>
                                Iniciar sesión
                            </button>
                        </a>

                    <% } %>

                    <% if ("ok".equals(mensajeInscripcion)) { %>
                        <p>Te has matriculado correctamente en este refuerzo.</p>
                    <% } else if ("error".equals(mensajeInscripcion)) { %>
                        <p>No se ha podido completar la matrícula. Inténtalo de nuevo.</p>
                    <% } %>

                    <button class="btn-aprender-chipi" type="button">
                        <img class="icono-chipi-btn"
                             src="<%= cp %>/img/chipi-dev.png"
                             alt="Chipi">
                        <span>Aprende con Chipi</span>
                    </button>

                </div>

            </div>

        </div>

    </main>

    <footer>

        <div class="piePagina">

            <div class="piePaginaHijo">
                <h1>STUDIO IBERIA</h1>
                <span class="separador">|</span>
                <p>Educación, Ocio y Divulgación Cultural • Proyecto TFC</p>
            </div>

            <div class="piePaginaDatos">
                <p>@Todos los derechos reservados</p>
                <a href="#"><p>Contacta</p></a>
                <p>2026</p>
            </div>

            <div class="piePaginaIndice">
                <p><a href="<%= cp %>/principal.html">Inicio</a></p>
                <p><a href="<%= cp %>/cliente/formacion.jsp">Formación</a></p>
                <p><a href="#">Cultura</a></p>
                <p><a href="#">Proyectos</a></p>
                <p><a href="<%= cp %>/chipi/chipi.html">Chipi IA</a></p>
            </div>

        </div>

    </footer>

    <script src="<%= cp %>/js/modal-nav.js"></script>

</body>
</html>
