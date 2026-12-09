
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,dao.RamaDAO,dao.CicloDAO,model.Rama,model.Ciclo,model.Usuario" %>

<%!
    private String esc(String s) {
        if (s == null) return "";

        return s.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>

<%
    String cp = request.getContextPath();

    int id = 0;

    try {
        id = Integer.parseInt(request.getParameter("id"));
    } catch (Exception ignored) {
    }

    Rama rama = id > 0 ? new RamaDAO().obtener(id) : null;

    if (rama == null || !rama.isEstado()) {
        response.sendRedirect(cp + "/cliente/formacion.jsp");
        return;
    }

    List<Ciclo> ciclos = new CicloDAO().listarPorRama(id, true);
    Usuario u = (Usuario) session.getAttribute("usuario");
%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title><%= esc(rama.getNombre()) %> | Studio Iberia</title>

    <link rel="stylesheet" href="<%= cp %>/css/formacion.css">
    <link rel="stylesheet" href="<%= cp %>/css/css-modal-nav.css">
    <link rel="stylesheet" href="<%= cp %>/css/css-fuentes.css">
    <link rel="stylesheet" href="<%= cp %>/css/css-general.css">

    <script src="https://kit.fontawesome.com/5515023d9c.js" crossorigin="anonymous"></script>
</head>

<body>

    <nav class="navegador-principal">

        <a href="<%= cp %>/principal.html">
            <img src="<%= cp %>/img/StudioIberia2.png" alt="Studio Iberia">
        </a>

        <ul>
            <li>
                <a href="<%= cp %>/cliente/formacion.jsp">Formación Profesional</a>
            </li>
            <li>Cultura</li>
            <li>
                <a href="<%= cp %>/chipi/chipi.html">Chipi IA</a>
            </li>
        </ul>

        <div class="sesionPadre">
            <% if (u != null) { %>
                <a href="<%= cp %>/cliente/perfil.jsp">Mi perfil</a>
            <% } else { %>
                <a href="<%= cp %>/login/login.html">Iniciar Sesión</a>
            <% } %>
        </div>

        <button class="menu-modal" id="abrirMenu" aria-label="Abrir menú">
            <i class="fa-solid fa-bars"></i>
        </button>

        <div class="modal-nav" id="modalNav">

            <div class="modal-contenido">

                <button class="cerrar-modal" id="cerrarMenu" aria-label="Cerrar menú">
                    <i class="fa-solid fa-xmark"></i>
                </button>

                <a href="<%= cp %>/principal.html">
                    <img src="<%= cp %>/img/StudioIberia2.png" alt="Studio Iberia" class="logo-modal">
                </a>

                <ul class="menu-lista-modal">
                    <li>
                        <a href="<%= cp %>/cliente/formacion.jsp">Formación Profesional</a>
                    </li>
                </ul>

            </div>
        </div>

    </nav>

    <main class="formacion">

        <header class="formacion-header">

            <span class="formacion-etiqueta">RAMA FORMATIVA</span>

            <h1><%= esc(rama.getNombre()) %></h1>

            <p><%= esc(rama.getDescripcion()) %></p>

        </header>

        <section class="ramas-formacion">

            <% for (Ciclo c : ciclos) { %>

                <a class="rama-card"
                   href="modulo.jsp?idCiclo=<%= c.getId() %>"
                   style="text-decoration:none;color:inherit">

                    <div class="rama-icono">
                        <i class="fa-solid fa-graduation-cap"></i>
                    </div>

                    <span class="rama-nivel">
                        <%= esc(c.getSiglas()) %>
                    </span>

                    <h2><%= esc(c.getNombre()) %></h2>

                    <p><%= esc(c.getDescripcion()) %></p>

                    <span class="rama-flecha">&rarr;</span>

                </a>

            <% } %>

            <% if (ciclos.isEmpty()) { %>
                <p>Esta rama todavía no tiene ciclos publicados.</p>
            <% } %>

        </section>

        <p>
            <a href="formacion.jsp">← Volver a Formación</a>
        </p>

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
                <p>2026</p>
            </div>

            <div class="piePaginaIndice">
                <p>
                    <a href="<%= cp %>/principal.html">Inicio</a>
                </p>
                <p>
                    <a href="formacion.jsp">Formación</a>
                </p>
            </div>

        </div>

    </footer>

    <script src="<%= cp %>/js/modal-nav.js"></script>

</body>
</html>
