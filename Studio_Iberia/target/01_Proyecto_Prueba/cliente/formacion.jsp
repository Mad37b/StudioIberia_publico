
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,dao.RamaDAO,model.Rama" %>
<%@ page import="model.Usuario" %>

<%!
    private String esc(String s) {
        if (s == null) {
            return "";
        }

        return s.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>

<%
    String cp = request.getContextPath();
    Usuario usuarioSesion = (Usuario) session.getAttribute("usuario");
    List<Rama> ramas = new RamaDAO().listar(true);
%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <title>Formación Profesional | Studio Iberia</title>

        <link rel="stylesheet" href="<%=cp%>/css/formacion.css">
        <link rel="stylesheet" href="<%=cp%>/css/css-modal-nav.css">
        <link rel="stylesheet" href="<%=cp%>/css/css-fuentes.css">
        <link rel="stylesheet" href="<%=cp%>/css/css-general.css">

        <script src="https://kit.fontawesome.com/5515023d9c.js"
                crossorigin="anonymous"></script>
    </head>

    <body>
        <nav name="navegador-principal" class="navegador-principal">
            <a href="<%=cp%>/principal.html">
                <img src="<%=cp%>/img/StudioIberia2.png" alt="Studio Iberia">
            </a>

            <ul>
                <li><a href="">Proyectos</a></li>
                <li><a href="formacion.jsp">Formación Profesional</a></li>
                <li>Cultura</li>
                <li><a href="<%=cp%>/chipi/chipi.html">Chipi IA</a></li>
            </ul>

            <div class="sesionPadre">
                <% if (usuarioSesion != null) { %>
                    <span>
                        <a href="<%=cp%>/cliente/perfil.jsp">Mi perfil</a>
                    </span>
                    <i class="fa-regular fa-circle-user fa-3x icono-blanco"
                       style="margin:0 20px;width:40px"></i>
                <% } else { %>
                    <span>
                        <a href="<%=cp%>/login/login.html">Iniciar Sesión</a>
                    </span>
                    <i class="fa-regular fa-circle-user fa-3x icono-blanco"
                       style="margin:0 20px;width:40px"></i>
                    <span>
                        <a href="<%=cp%>/login/registrar.html">Registrarse</a>
                    </span>
                <% } %>
            </div>

            <button class="menu-modal" id="abrirMenu" aria-label="Abrir menú">
                <i class="fa-solid fa-bars"></i>
            </button>

            <div class="modal-nav" id="modalNav">
                <div class="modal-contenido">
                    <button class="cerrar-modal" id="cerrarMenu"
                            aria-label="Cerrar menú">
                        <i class="fa-solid fa-xmark"></i>
                    </button>

                    <a href="<%=cp%>/principal.html">
                        <img src="<%=cp%>/img/StudioIberia2.png"
                             alt="Studio Iberia" class="logo-modal">
                    </a>

                    <ul class="menu-lista-modal">
                        <li><a href="">Linx Engine</a></li>

                        <li class="grupo-submenu">
                            <span class="titulo-submenu">Formación Profesional</span>

                            <ul class="submenu-modal">
                                <% for (Rama r : ramas) { %>
                                    <li>
                                        <a href="rama.jsp?id=<%=r.getId()%>">
                                            <%=esc(r.getNombre())%>
                                        </a>
                                    </li>
                                <% } %>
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

                    <div class="sesion-modal">
                        <i class="fa-regular fa-circle-user fa-2x icono-blanco"></i>

                        <% if (usuarioSesion != null) { %>
                            <a href="<%=cp%>/cliente/perfil.jsp">Mi perfil</a>
                        <% } else { %>
                            <a href="<%=cp%>/login/login.html">Iniciar Sesión</a>
                            <a href="<%=cp%>/login/registrar.html">Registrarse</a>
                        <% } %>
                    </div>
                </div>
            </div>
        </nav>

        <main class="formacion">
            <header class="formacion-header">
                <span class="formacion-etiqueta">FORMACIÓN PROFESIONAL</span>
                <h1>Educación y Formación</h1>
                <p>Explora las distintas ramas formativas y sus ciclos profesionales.</p>
            </header>

            <section class="ramas-formacion">
                <% for (Rama r : ramas) { %>
                    <a class="rama-card"
                       href="rama.jsp?id=<%=r.getId()%>"
                       style="text-decoration:none;color:inherit">

                        <div class="rama-icono">
                            <%=esc(r.getIcono())%>
                        </div>

                        <span class="rama-nivel">FORMACIÓN PROFESIONAL</span>

                        <h2><%=esc(r.getNombre())%></h2>

                        <p><%=esc(r.getDescripcion())%></p>

                        <span class="rama-flecha">&rarr;</span>
                    </a>
                <% } %>

                <% if (ramas.isEmpty()) { %>
                    <p>Próximamente publicaremos nuestra oferta formativa.</p>
                <% } %>
            </section>
        </main>

        <footer>
            <div class="piePagina">
                <div class="piePaginaHijo">
                    <h1>STUDIO IBERIA</h1>
                    <span class="separador">|</span>
                    <p>Educación, Ocio y Divulgación Cultural · Proyecto TFC</p>
                </div>

                <div class="piePaginaDatos">
                    <p>@Todos los derechos reservados</p>
                    <a href="#"><p>Contacta</p></a>
                    <p>2026</p>
                </div>

                <div class="piePaginaIndice">
                    <p><a href="<%=cp%>/principal.html">Inicio</a></p>
                    <p><a href="formacion.jsp">Formación</a></p>
                    <p><a href="#">Cultura</a></p>
                    <p><a href="#">Proyectos</a></p>
                    <p><a href="<%=cp%>/chipi/chipi.html">Chipi IA</a></p>
                </div>
            </div>
        </footer>

        <script src="<%=cp%>/js/modal-nav.js"></script>
    </body>
</html>
