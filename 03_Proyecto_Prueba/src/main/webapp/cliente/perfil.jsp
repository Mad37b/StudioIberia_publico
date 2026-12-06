
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.Usuario" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="dao.MatriculaDAO" %>
<%@ page import="model.Matricula" %>
<%@ page import="java.util.List" %>
<%@ page import="dao.ProgresoDAO" %>

<%
    // Recuperar el usuario autenticado
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    // Comprobar sesión y permisos
    if (usuario == null
            || !"Estudiante".equalsIgnoreCase(usuario.getRol())) {

        response.sendRedirect(
                request.getContextPath() + "/login/login.html"
        );
        return;
    }

    // Datos del estudiante
    String nombre = usuario.getNombre() != null
            ? usuario.getNombre() : "Estudiante";

    String correo = usuario.getEmail() != null
            ? usuario.getEmail() : "No disponible";

    String fechaRegistro = "Pendiente de recuperar";

    if (usuario.getFechaRegistro() != null) {
        fechaRegistro = new SimpleDateFormat("dd/MM/yyyy")
                .format(usuario.getFechaRegistro());
    }

    // Evitar insertar caracteres HTML procedentes de la BBDD
    String nombreSeguro = nombre
            .replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;")
            .replace("\"", "&quot;")
            .replace("'", "&#39;");

    String correoSeguro = correo
            .replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;")
            .replace("\"", "&quot;")
            .replace("'", "&#39;");
    // Recuperar matrículas del estudiante autenticado
    MatriculaDAO matriculaDAO = new MatriculaDAO();

    List<Matricula> matriculas = matriculaDAO.listarPorUsuario(usuario.getId());

    // DAO para consultar el progreso académico
    ProgresoDAO progresoDAO = new ProgresoDAO();

%>

<!DOCTYPE html>
<html lang="es">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link rel="stylesheet" href="../css/css-general.css">
        <link rel="stylesheet" href="../css/perfil-copy.css">
        <link rel="stylesheet" href="../css/css-fuentes.css">

        <title>Perfil - Studio Iberia</title>
    </head>

    <body>

        <script src="https://kit.fontawesome.com/5515023d9c.js"
        crossorigin="anonymous"></script>

        <header>

            <nav id="nave-principal" class="navegador-principal">

                <a href="../principal.html">
                    <img src="../img/StudioIberia2.png" alt="StudioIberia">
                </a>

                <!-- Nav PC -->
                <ul>
                    <li><a href="">Proyectos</a></li>
                    <li><a href="../Formacion/formacion.html">Educación</a></li>
                    <li><a href="">Cultura</a></li>
                    <li><a href="">Chipi IA</a></li>
                </ul>

                <div class="sesionPadre">
                    <span>
                        <a href="../login/login.html">Iniciar Sesión</a>
                    </span>

                    <i class="fa-regular fa-circle-user fa-3x icono-blanco"
                       style="margin: 0 20px; width: 40px"></i>

                    <span>
                        <a href="../login/registrar.html">Registrarse</a>
                    </span>
                </div>

                <!-- Modal nav -->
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

                        <a href="../principal.html">
                            <img src="../img/StudioIberia2.png"
                                 alt="StudioIberia"
                                 class="logo-modal">
                        </a>

                        <ul class="menu-lista-modal">

                            <li><a href="">Linx Engine</a></li>

                            <li class="grupo-submenu">
                                <span class="titulo-submenu">
                                    Formación Profesional
                                </span>

                                <ul class="submenu-modal">
                                    <li><a href="">DAW</a></li>
                                    <li><a href="">DAM</a></li>
                                    <li><a href="">Electricidad</a></li>
                                    <li><a href="">Inteligencia Artificial</a></li>
                                </ul>
                            </li>

                            <li class="grupo-submenu">
                                <span class="titulo-submenu">Manga</span>

                                <ul class="submenu-modal">
                                    <li><a href="">Aprende a ser Mangaka</a></li>
                                    <li><a href="">Mar de Fuego</a></li>
                                    <li><a href="">Materiales</a></li>
                                </ul>
                            </li>

                        </ul>

                        <!-- Zona de sesión -->
                        <div class="sesion-modal">
                            <i class="fa-regular fa-circle-user fa-2x icono-blanco"></i>
                            <a href="../login/login.html">Iniciar Sesión</a>
                            <a href="../login/registrar.html">Registrarse</a>
                        </div>

                    </div>
                </div>
                <!-- FIN MODAL NAV -->

            </nav>

        </header>

        <main>

            <div class="principal">

                <p id="tituloPerfil">ÁREA DE ESTUDIANTE | MI PERFIL</p>

                <div class="principal-hijo">

                    <!-- Navegación secundaria del perfil -->
                    <nav class="panel-nav nav-segundario-perfil">

                        <button type="button"
                                class="btn-comenzar tab-btn activo"
                                data-panel="panel-progreso">
                            Progreso
                        </button>

                        <button type="button"
                                class="btn-comenzar tab-btn"
                                data-panel="panel-cursos">
                            Cursos
                        </button>

                        <button type="button"
                                class="btn-comenzar tab-btn"
                                data-panel="panel-perfil">
                            Perfil
                        </button>

                        <button type="button"
                                class="btn-comenzar tab-btn"
                                data-panel="panel-suscripciones">
                            Suscripciones
                        </button>

                    </nav>

                    <!-- PANEL PROGRESO -->
                    <div id="panel-progreso"
                         class="panel-progreso panel-seccion activo">

                        <div class="btn-izquierdo-perfil"></div>

                        <div class="header-perfil">

                            <img class="foto-perfil"
                                 src="../img/icon-user.png"
                                 alt="Foto de perfil">

                            <div class="header-titulo">

                                <h1>BIENVENIDO, <%= nombreSeguro%></h1>

                                <p>Progreso de estudios de formación</p>

                            </div>

                        </div>


                        <div class="body-perfil">

                            <h1>Mi progreso académico</h1>

                            <% if (matriculas.isEmpty()) { %>

                            <p>No tienes matrículas registradas.</p>

                            <% } else { %>

                            <% for (Matricula matricula : matriculas) {

                                    int totalContenidos
                                            = progresoDAO.contarContenidosPublicados(
                                                    matricula.getIdCursoAcademico());

                                    int contenidosCompletados
                                            = progresoDAO.contarContenidosCompletados(
                                                    usuario.getId(),
                                                    matricula.getIdCursoAcademico());

                                    int contenidosPendientes
                                            = totalContenidos - contenidosCompletados;

                                    int porcentaje = totalContenidos > 0
                                            ? (contenidosCompletados * 100) / totalContenidos
                                            : 0;
                            %>

                            <div class="nodos">

                                <h2>
                                    <%= matricula.getNombreCiclo()%>
                                </h2>

                                <p>
                                    Curso académico:
                                    <%= matricula.getNombreCurso()%>
                                </p>

                                <p>
                                    Estado de matrícula:
                                    <%= matricula.isActivo()? "Activa" : "Inactiva"%>
                                </p>

                                <hr>

                                <h3>Contenidos de formación</h3>

                                <p>
                                    Contenidos publicados:
                                    <strong><%= totalContenidos%></strong>
                                </p>

                                <p>
                                    Contenidos completados:
                                    <strong><%= contenidosCompletados%></strong>
                                </p>

                                <p>
                                    Contenidos pendientes:
                                    <strong><%= contenidosPendientes%></strong>
                                </p>

                                <p>
                                    Progreso:
                                    <strong><%= porcentaje%>%</strong>
                                </p>

                                <div style="width: 100%;height: 12px;background: #ddd;border-radius: 10px;overflow: hidden;">
                                    <div style="width: <%= porcentaje%>%;height: 12px;background: #28a745;border-radius: 10px;"></div>
                                </div>
                            </div>
                            <% } %>
                            <% } %>

                        </div>


                        <div class="footer-perfil">

                            <div class="nodosSuperados">

                                <h3>Nodos superados</h3>

                                <p>1/13<span id="nodoSuperados">(0%)</span></p>

                            </div>

                            <div class="consultasChipi">

                                <h3>Consultas Chipi IA</h3>

                                <p>
                                    <span id="consultas">0</span>
                                    <span>Sesiones</span>
                                </p>

                            </div>

                            <div class="apuntesDescargados">

                                <h3>Apuntes descargados</h3>

                                <p>
                                    <span id="apuntes">0</span>
                                    PDF'S
                                </p>

                            </div>

                        </div>

                        <div class="btn-derecho-perfil"></div>

                    </div>
                    <!-- FIN PANEL PROGRESO -->


                    <!-- PANEL CURSOS -->
                    <div id="panel-cursos"
                         class="panel panel-cursos panel-seccion oculto">

                        <div class="btn-izquierdo-perfil"></div>

                        <div class="header-perfil">

                            <img class="foto-perfil"
                                 src="../img/icon-user.png"
                                 alt="Foto de perfil">

                            <div class="header-titulo">

                                <h1>Mis Cursos Matriculados</h1>

                            </div>

                        </div>


                        <div class="body-perfil">

                            <h1>Mis cursos matriculados</h1>

                            <% if (matriculas.isEmpty()) { %>

                            <p>No tienes cursos matriculados actualmente.</p>

                            <% } else { %>

                            <% for (Matricula matricula : matriculas) {%>

                            <div class="nodos">

                                <h2><%= matricula.getNombreCiclo()%></h2>

                                <p>
                                    Siglas:
                                    <%= matricula.getSiglasCiclo()%>
                                </p>

                                <p>
                                    Curso académico:
                                    <%= matricula.getNombreCurso()%>
                                </p>

                                <p>
                                    Fecha de matrícula:
                                    <%= new SimpleDateFormat("dd/MM/yyyy").format(matricula.getFechaMatricula())%>
                                </p>

                                <p>
                                    Estado:
                                    <%= matricula.isActivo()? "Matriculado": "Inactivo"%>
                                </p>

                            </div>

                            <% } %>

                            <% }%>

                        </div>


                        <div class="footer-perfil"></div>

                        <div class="btn-derecho-perfil"></div>

                    </div>
                    <!-- FIN PANEL CURSOS -->


                    <!-- PANEL PERFIL -->
                    <div id="panel-perfil"
                         class="panel panel-perfil panel-seccion oculto">

                        <div class="btn-izquierdo-perfil"></div>

                        <div class="header-perfil">

                            <img class="foto-perfil"
                                 src="../img/icon-user.png"
                                 alt="Foto de perfil">

                            <div class="header-titulo">

                                <h1>PERFIL</h1>

                                <p>Perfil del usuario</p>

                            </div>

                            <button class="btn-perfil-borrar">
                                Borrar cuenta
                            </button>

                        </div>

                        <div class="body-perfil">

                            <label>Nombre</label>

                            <span id="nombre"><%= nombreSeguro%></span>

                            <label>Correo electrónico</label>

                            <span id="correo"><%= correoSeguro%></span>

                            <label>Fecha de inscripción</label>

                            <span id="fechaRegistro"><%= fechaRegistro%></span>

                        </div>

                        <div class="footer-perfil"></div>

                    </div>
                    <!-- FIN PANEL PERFIL -->


                    <!-- PANEL SUSCRIPCIONES -->
                    <div id="panel-suscripciones"
                         class="panel panel-suscripcion panel-seccion oculto">

                        <div class="btn-izquierdo-perfil"></div>

                        <div class="header-perfil">

                            <div class="header-titulo">

                                <h1>Suscripciones</h1>

                                <p>Servicios disponibles</p>

                            </div>

                        </div>

                        <div class="body-perfil">

                            <div class="nodos servicios">
                                Servicio IA Chipi
                            </div>

                        </div>

                        <div class="footer-perfil"></div>

                        <div class="btn-derecho-perfil"></div>

                    </div>
                    <!-- FIN PANEL SUSCRIPCIONES -->

                </div>

            </div>

        </main>

        <footer>

            <div class="piePagina">

                <div class="piePaginaHijo">

                    <h1>STUDIO IBERIA</h1>

                    <span class="separador">|</span>

                    <p>
                        Educación, Ocio y Divulgación Cultural • Proyecto TFC
                    </p>

                </div>

                <div class="piePaginaDatos">

                    <p>@Todos los derechos reservados</p>

                    <a href="/otrapágina">
                        <p>Contacta</p>
                    </a>

                    <p>2026</p>

                </div>

                <div class="piePaginaIndice">

                    <p><a href="../principal.html">Inicio</a></p>

                    <p><a href="../Formacion/formacion.html">Formación</a></p>

                    <p><a href="../Cultura/??">Cultura</a></p>

                    <p><a href="../Proyectos/??">Proyectos</a></p>

                    <p><a href="../Chipi/chipi.html">Chipi IA</a></p>

                </div>

            </div>

        </footer>

        <script src="../js/perfil.js"></script>
        <script src="../js/modal-nav.js"></script>

    </body>
</html>
