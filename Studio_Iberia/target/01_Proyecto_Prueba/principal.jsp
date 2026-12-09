
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Usuario" %>
<%
    String contextPath = request.getContextPath();

    Object usuarioSesion = session.getAttribute("usuario");
    boolean sesionActiva = usuarioSesion != null;

    String nombreUsuario = "";

    if (sesionActiva) {
        try {
            nombreUsuario = ((model.Usuario) usuarioSesion).getNombre();
        } catch (Exception e) {
            nombreUsuario = "Mi perfil";
        }
    }
%>

<!DOCTYPE html>
<html lang="es">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link href="<%= contextPath%>/css/css-general.css" rel="stylesheet">
        <link href="<%= contextPath%>/css/css-contenido.css" rel="stylesheet">
        <link href="<%= contextPath%>/css/css-principal-copy.css" rel="stylesheet">

        <script src="<%= contextPath%>/js/principal.js"></script>

        <title>Principal | Studio Iberia</title>
    </head>

    <body>

        <!-- API ICONOS -->
        <script src="https://kit.fontawesome.com/5515023d9c.js" crossorigin="anonymous"></script>

        <header>
            <nav class="navegador-principal">

                <a href="<%= contextPath%>/principal.jsp">
                    <img src="<%= contextPath%>/img/StudioIberia2.png" alt="StudioIberia">
                </a>

                <ul>
                    <li><a href="">Proyectos</a></li>
                    <li><a href="<%= contextPath%>/cliente/formacion.jsp">Formación Profesional</a></li>
                    <li>Cultura</li>
                    <li><a href="<%= contextPath%>/chipi/chipi.jsp">Chipi IA</a></li>
                </ul>

                <div class="sesionPadre">

                    <% if (sesionActiva) {%>

                    <span>


                        <a href="<%= contextPath%>/cliente/perfil.jsp">
                            <%= nombreUsuario%>
                        </a>
                    </span>

                    <a href="<%= contextPath%>/cliente/perfil.jsp">
                        <i class="fa-regular fa-circle-user fa-3x icono-blanco"
                           style="margin: 0 20px; width: 40px">
                        </i>
                    </a>

                    <span>
                        <a href="<%= contextPath%>/cerrarSesionUsuario">
                            Cerrar sesión
                        </a>
                    </span>

                    <% } else {%>

                    <span>
                        <a href="<%= contextPath%>/login/login.html">Iniciar Sesión</a>
                    </span>

                    <a href="<%= contextPath%>/login/login.html">
                        <i class="fa-regular fa-circle-user fa-3x icono-blanco"
                           style="margin: 0 20px; width: 40px">
                        </i>
                    </a>

                    <span>
                        <a href="<%= contextPath%>/login/registrar.html">Registrarse</a>
                    </span>

                    <% }%>

                </div>

                <button class="menu-modal" id="abrirMenu" aria-label="Abrir menú" aria-expanded="false">
                    <i class="fa-solid fa-bars" aria-hidden="true"></i>
                </button>

                <div class="modal-nav" id="modalNav" aria-hidden="true">

                    <div class="modal-contenido">

                        <button class="cerrar-modal" id="cerrarMenu" aria-label="Cerrar menú">
                            <i class="fa-solid fa-xmark" aria-hidden="true"></i>
                        </button>

                        <a href="<%= contextPath%>/principal.jsp">
                            <img src="<%= contextPath%>/img/StudioIberia2.png" alt="Studio Iberia" class="logo-modal">
                        </a>

                        <ul class="menu-lista-modal">

                            <li><a href="">Linx Engine</a></li>

                            <li class="grupo-submenu">
                                <span class="titulo-submenu">Formación Profesional</span>

                                <ul class="submenu-modal">
                                    <li><a href="<%= contextPath%>/Formacion/DAW/DAW.html">DAW</a></li>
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

                            <li>
                                <a href="<%= contextPath%>/chipi/chipi.html" aria-current="page">Chipi IA</a>
                            </li>

                        </ul>

                        <div class="sesion-modal">

                            <i class="fa-regular fa-circle-user fa-2x icono-blanco"aria-hidden="true"></i>

                            <% if (sesionActiva) {%>

                            <a href="<%= contextPath%>/cliente/perfil.jsp">Mi perfil</a>
                            <a href="<%= contextPath%>/cerrarSesionUsuario">Cerrar sesión</a>

                            <% } else {%>

                            <a href="<%= contextPath%>/login/login.html">Iniciar sesión</a>
                            <a href="<%= contextPath%>/login/registrar.html">Registrarse</a>

                            <% }%>

                        </div>

                    </div>
                </div>

            </nav>
        </header>

        <main>

            <!-- IMAGEN FLOTANTE -->
            <a>
                <img class="chipi"
                     src="<%= contextPath%>/img/Chipi_normal.png"
                     alt="Chipi_normal"
                     id="boton-modal">
            </a>

            <dialog class="modal-desactivada" id="mi-modal">

                <div class="modal-padre">

                    <div class="modal-hijo">
                        <img class="avatar-chipi"
                             src="<%= contextPath%>/img/Chipi_contento.png"
                             alt="">
                    </div>

                    <div class="modal-hijo">
                        <h3>Chipi:</h3>
                        <p>
                            Hola soy chipi y soy tu asistente Virtual,
                            <br>
                            bienvenido a studio ibera donde crearás,
                            aprenderás y disfrutaras de nuestros productos,
                            yo sere tu guia
                        </p>
                    </div>

                    <div class="modal-hijo">
                        <a>
                            <h1 id="quitar-modal">X</h1>
                        </a>
                    </div>

                </div>

            </dialog>

            <div class="principal-padre">

                <div class="principal-hijo">

                    <div class="btn-padre">
                        <button class="btn-personalizado" id="Anterior">
                            <i class="fa-solid fa-angle-left fa-3x btn-flecha"></i>
                        </button>
                    </div>

                    <div class="contenedorImagenes">
                        <img class="active" src="<%= contextPath%>/img/elefante.jpg" alt="1">
                        <img src="<%= contextPath%>/img/zorro.jpg" alt="2">
                        <img src="<%= contextPath%>/img/ballena.jpg" alt="3">
                        <img src="<%= contextPath%>/img/Logo borrador Motor Grafico.png" alt="4">
                    </div>

                    <div class="contenedor1" id="contenido">

                        <div class="caja1" id="cajaEnlace">
                            <h1 id="encabezado">Link Engine</h1>

                            <p id="texto">
                                Aqui conocerás como es un motor gráfico desde sus orígenes
                                por generaciones
                                <br>
                                un proyecto ambicioso ¿no crées?
                            </p>
                        </div>

                    </div>

                    <div class="btn-padre">
                        <button class="btn-personalizado" id="Siguiente">
                            <i class="fa-solid fa-angle-right fa-3x btn-flecha"></i>
                        </button>
                    </div>

                </div>
            </div>

            <section id="section01">

                <div class="contenedor1">

                    <div class="caja1">
                        <h1>¿Que es Studio Iberia?</h1>

                        <p>
                            Studio Iberia es una marca dirigida a la educación,
                            al ocio, y a la divulgación cultural con el objetivo
                            de hacer de estas tres más accesible, facil y motivadora
                            para los futuros estudiantes y empleados, aportando
                            documentación y información y entretenimiento.
                        </p>
                    </div>

                </div>

            </section>

            <section id="section02">

                <div class="contenedor1">

                    <div class="caja2">
                        <h1>Educación</h1>

                        <p>
                            Queremos aportar nuestro granito de arena con apuntes
                            gratis y documentación en español, clases y orientación
                            para los futuros profesionales y estudiantes para que
                            el transito tecnológico sea más fácil
                        </p>

                        <br><br>

                        <span>
                            <a href="<%= contextPath%>/cliente/formacion.jsp">
                                Ver formación profesional
                                <i class="fa-solid fa-arrow-right-long sin-salto"></i>
                            </a>
                        </span>
                    </div>

                    <div class="caja2">
                        <h1>Cultura</h1>

                        <p>
                            Queremos ser una empresa que genere cultura y que los
                            usuarios la crean con el gracias a nuestros cursos,
                            documentación y apuntes para ayudar a los estudiantes,
                            profesionales y interesado en dichas temáticas
                        </p>

                        <br><br>

                        <span>Explora el mundo de la Cultura
                            <i class="fa-solid fa-arrow-right-long sin-salto"></i>
                        </span>
                    </div>

                    <div class="caja2">
                        <h1>Proyectos</h1>

                        <p>
                            Nuestros proyectos son la razón de esta idea, crear
                            cosas digitales que luego son usadas por las personas
                            <br>
                            para aportar herramientas digitales y material y su
                            formación a los usuarios y crear productos que
                            proporcione nuevo desafios
                        </p>

                        <br><br>

                        <span>
                            Conoce tu lado creativo y los proyectos
                            <i class="fa-solid fa-arrow-right-long sin-salto"></i>
                        </span>
                    </div>

                </div>

            </section>

            <section id="section03">
                <div class="contenedor1"></div>
            </section>

            <section>
                <div class="contenedor1"></div>
            </section>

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

                    <a href="#">
                        <p>Contacta</p>
                    </a>
                    <p>2026</p>
                </div>

                <div class="piePaginaIndice">
                    <p><a href="<%= contextPath%>/principal.jsp">Inicio</a></p>

                    <p>
                        <a href="<%= contextPath%>/Formacion/DAW/DAW.html">Formación</a>
                    </p>

                    <p><a href="/Cultura/??">Cultura</a></p>
                    <p><a href="/Proyectos/??">Proyectos</a></p>

                    <p>
                        <a href="<%= contextPath%>/chipi/chipi.html">Chipi IA</a>
                    </p>
                </div>

            </div>

        </footer>

        <script src="<%= contextPath%>/js/modal-nav.js"></script>

    </body>
</html>
