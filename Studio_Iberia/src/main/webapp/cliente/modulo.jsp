
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Usuario" %>
<%@ page import="model.Ciclo" %>
<%@ page import="model.Modulo" %>
<%@ page import="model.Curso" %>
<%@ page import="dao.ModuloDAO" %>
<%@ page import="dao.CursoDAO" %>

<%!
    private String escaparHtml(String valor) {
        if (valor == null) return "";

        return valor.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }

    private String js(String valor) {
        if (valor == null) return "";

        return valor.replace("\\", "\\\\")
                    .replace("\"", "\\\"")
                    .replace("\r", " ")
                    .replace("\n", " ")
                    .replace("<", "\\u003c");
    }
%>

<%
    String contextPath = request.getContextPath();

    Usuario usuarioSesion = (Usuario) session.getAttribute("usuario");

    boolean sesionActiva = usuarioSesion != null
            && "Estudiante".equalsIgnoreCase(usuarioSesion.getRol());

    ModuloDAO moduloDAO = new ModuloDAO();

    int idCiclo = 0;

    try {
        idCiclo = Integer.parseInt(request.getParameter("idCiclo"));
    } catch (Exception ignored) {
        // Si no se recibe un ID válido, se buscará el ciclo DAW.
    }

    Ciclo cicloActual = idCiclo > 0
            ? moduloDAO.obtenerCiclo(idCiclo)
            : moduloDAO.obtenerCicloPorSiglas("DAW");

    if (cicloActual == null) {
        response.sendRedirect(contextPath + "/cliente/formacion.jsp");
        return;
    }

    idCiclo = cicloActual.getId();

    Curso cursoActivo = new CursoDAO().obtenerActivoPorCiclo(idCiclo);

    List<Modulo> modulosPrimero = moduloDAO.listarPorCicloYCurso(idCiclo, 1);
    List<Modulo> modulosSegundo = moduloDAO.listarPorCicloYCurso(idCiclo, 2);
    List<Modulo> modulosTercero = moduloDAO.listarPorCicloYCurso(idCiclo, 3);
%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link rel="stylesheet" href="<%= contextPath %>/css/css-modal-nav.css">
    <link rel="stylesheet" href="<%= contextPath %>/css/css-fuentes.css">
    <link rel="stylesheet" href="<%= contextPath %>/css/DAW.css">
    <link rel="stylesheet" href="<%= contextPath %>/css/DAW-copy.css">
    <link rel="stylesheet" href="<%= contextPath %>/css/css-general.css">

    <title><%= escaparHtml(cicloActual.getNombre()) %> | Studio Iberia</title>
</head>

<body>

    <!-- API ICONOS -->
    <script src="https://kit.fontawesome.com/5515023d9c.js" crossorigin="anonymous"></script>

    <!-- CABECERA -->
    <header name="cabecera-principal">
        <nav name="navegador-principal" class="navegador-principal">

            <a href="<%= contextPath %>/principal.jsp">
                <img src="<%= contextPath %>/img/StudioIberia2.png" alt="StudioIberia">
            </a>

            <ul>
                <li><a href="">Proyectos</a></li>

                <li>Formación Profesional
                    <ul class="activar-nav">
                        <li><a href="<%= contextPath %>/cliente/formacion.jsp">Formación</a></li>
                        <li><a href="">DAM</a></li>
                        <li><a href="">Electricidad</a></li>
                        <li><a href="">Inteligencia Artificial</a></li>
                    </ul>
                </li>

                <li>Cultura
                    <ul class="activar-nav">
                        <li><a href="">Aprende a ser Mangaka</a></li>
                        <li><a href="">Mar de Fuego</a></li>
                        <li><a href="">Materiales</a></li>
                    </ul>
                </li>

                <li><a href="<%= contextPath %>/chipi/chipi.html">Chipi IA</a></li>
            </ul>

            <!-- ZONA DE SESIÓN -->
            <div class="sesionPadre">
                <% if (sesionActiva) { %>
                    <span><a href="<%= contextPath %>/cliente/perfil.jsp">Mi perfil</a></span>
                    <a href="<%= contextPath %>/cliente/perfil.jsp">
                        <i class="fa-regular fa-circle-user fa-3x icono-blanco" style="margin: 0 20px; width: 40px"></i>
                    </a>
                <% } else { %>
                    <span><a href="<%= contextPath %>/login/login.html">Iniciar Sesión</a></span>
                    <a href="<%= contextPath %>/login/login.html">
                        <i class="fa-regular fa-circle-user fa-3x icono-blanco" style="margin: 0 20px; width: 40px"></i>
                    </a>
                    <span><a href="<%= contextPath %>/login/registrar.html">Registrarse</a></span>
                <% } %>
            </div>

            <!-- MENÚ MÓVIL -->
            <button class="menu-modal" id="abrirMenu" aria-label="Abrir menú">
                <i class="fa-solid fa-bars"></i>
            </button>

            <!-- MODAL NAV -->
            <div class="modal-nav" id="modalNav">
                <div class="modal-contenido">

                    <button class="cerrar-modal" id="cerrarMenu" aria-label="Cerrar menú">
                        <i class="fa-solid fa-xmark"></i>
                    </button>

                    <a href="<%= contextPath %>/principal.jsp">
                        <img src="<%= contextPath %>/img/StudioIberia2.png" alt="StudioIberia" class="logo-modal">
                    </a>

                    <ul class="menu-lista-modal">
                        <li><a href="">Linx Engine</a></li>

                        <li class="grupo-submenu">
                            <span class="titulo-submenu">Formación Profesional</span>
                            <ul class="submenu-modal">
                                <li><a href="<%= contextPath %>/cliente/formacion.jsp">Formación</a></li>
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

                    <!-- SESIÓN MENÚ MÓVIL -->
                    <div class="sesion-modal">
                        <i class="fa-regular fa-circle-user fa-2x icono-blanco"></i>

                        <% if (sesionActiva) { %>
                            <a href="<%= contextPath %>/cliente/perfil.jsp">Mi perfil</a>
                        <% } else { %>
                            <a href="<%= contextPath %>/login/login.html">Iniciar Sesión</a>
                            <a href="<%= contextPath %>/login/registrar.html">Registrarse</a>
                        <% } %>
                    </div>

                </div>
            </div>
            <!-- FIN MODAL NAV -->

        </nav>
    </header>

    <!-- CONTENIDO PRINCIPAL -->
    <main class="formacion">

        <!-- CABECERA -->
        <header class="formacion-header">
            <div>
                <span class="formacion-etiqueta">FORMACIÓN PROFESIONAL</span>
                <h1><%= escaparHtml(cicloActual.getNombre()) %></h1>
                <p><%= escaparHtml(cicloActual.getSiglas()) %> · Formación Profesional</p>
            </div>

            <div class="formacion-decoracion">
                <span></span>
                <span></span>
                <span></span>
            </div>
        </header>

        <!-- SELECTOR DE CURSO -->
        <section class="curriculum">
            <div class="curso-tabs">
                <button class="curso-tab activo" data-curso="1">1.º Curso</button>
                <button class="curso-tab" data-curso="2">2.º Curso</button>

                <% if (!modulosTercero.isEmpty()) { %>
                    <button class="curso-tab" data-curso="3">3.º Curso</button>
                <% } %>
            </div>

            <!-- CONTENIDO DEL CURRÍCULUM -->
            <div class="curriculum-contenido">

                <!-- TARJETAS DE MÓDULOS -->
                <div class="modulos-container">
                    <div id="modulos-grid" class="modulos-grid"></div>
                    <div id="paginacion" class="paginacion"></div>
                </div>

                <!-- INFORMACIÓN DEL MÓDULO -->
                <aside id="info-modulo" class="info-modulo">
                    <div class="info-cabecera">
                        <span class="info-etiqueta">MÓDULO FORMATIVO</span>
                        <h2 id="info-titulo">Bases de Datos</h2>
                    </div>

                    <p id="info-descripcion">Selecciona un módulo para consultar su información.</p>

                    <div class="info-subtitulo">Subtemas</div>
                    <ul id="info-subtemas"></ul>

                    <a id="btn-temario" class="boton-temario" href="#">Temario completo</a>
                </aside>

            </div>
        </section>

        <!-- NORMATIVA Y RECURSOS -->
        <section class="recursos">

            <div class="recursos-bloque normativa">
                <h2>Normativa Oficial</h2>

                <a href="https://todofp.es/que-estudiar/familias-profesionales/informatica-comunicaciones/des-aplicaciones-web.html" target="_blank" rel="noopener noreferrer">
                    <span>▣</span> Ficha oficial del título de DAW
                </a>

                <a href="https://www.boe.es/buscar/act.php?id=BOE-A-2022-5139" target="_blank" rel="noopener noreferrer">
                    <span>▣</span> Ley Orgánica 3/2022
                </a>

                <a href="https://www.boe.es/buscar/doc.php?id=BOE-A-2023-16889" target="_blank" rel="noopener noreferrer">
                    <span>▣</span> Real Decreto 659/2023
                </a>

                <a href="https://www.boe.es/buscar/doc.php?id=BOE-A-2024-10685" target="_blank" rel="noopener noreferrer">
                    <span>▣</span> Real Decreto 500/2024
                </a>
            </div>

            <div class="recursos-bloque adicionales">
                <h2>Recursos Adicionales</h2>

                <a href="#">
                    <span>↗</span> Proyecto DAW
                </a>

                <a href="#">
                    <span>ⓘ</span> Recursos de aprendizaje
                </a>
            </div>

        </section>
    </main>

    <!-- FOOTER -->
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
                <p><a href="<%= contextPath %>/principal.jsp">Inicio</a></p>
                <p><a href="<%= contextPath %>/cliente/formacion.jsp">Formación</a></p>
                <p><a href="#">Cultura</a></p>
                <p><a href="#">Proyectos</a></p>
                <p><a href="<%= contextPath %>/chipi/chipi.html">Chipi IA</a></p>
            </div>

        </div>
    </footer>

<!-- DATOS DINÁMICOS PROCEDENTES DEL CMS -->
<script>
    window.CONTEXT_PATH = "<%= contextPath %>";

    window.modulosDesdeBD = {
        1: [
            <% for (int i = 0; i < modulosPrimero.size(); i++) {
                Modulo m = modulosPrimero.get(i);
                if (i > 0) out.print(",");
            %>
            {
                idModulo: <%= m.getId() %>,
                nombre: "<%= js(m.getNombre()) %>",
                descripcion: "<%= js(m.getDescripcion()) %>",
                icono: "<%= js(m.getIcono()) %>",
                textoEnlace: "Ver módulo",
                subtemas: []
            }
            <% } %>
        ],

        2: [
            <% for (int i = 0; i < modulosSegundo.size(); i++) {
                Modulo m = modulosSegundo.get(i);
                if (i > 0) out.print(",");
            %>
            {
                idModulo: <%= m.getId() %>,
                nombre: "<%= js(m.getNombre()) %>",
                descripcion: "<%= js(m.getDescripcion()) %>",
                icono: "<%= js(m.getIcono()) %>",
                textoEnlace: "Ver módulo",
                subtemas: []
            }
            <% } %>
        ],

        3: [
            <% for (int i = 0; i < modulosTercero.size(); i++) {
                Modulo m = modulosTercero.get(i);
                if (i > 0) out.print(",");
            %>
            {
                idModulo: <%= m.getId() %>,
                nombre: "<%= js(m.getNombre()) %>",
                descripcion: "<%= js(m.getDescripcion()) %>",
                icono: "<%= js(m.getIcono()) %>",
                textoEnlace: "Ver módulo",
                subtemas: []
            }
            <% } %>
        ]
    };
</script>


    <!-- JAVASCRIPT -->
    <script src="<%= contextPath %>/js/daw.js"></script>
    <script src="<%= contextPath %>/js/modal-nav.js"></script>

</body>
</html>
