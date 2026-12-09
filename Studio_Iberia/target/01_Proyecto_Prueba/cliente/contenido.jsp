<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Collections" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.LinkedHashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.SQLException" %>

<%@ page import="dao.ModuloDAO" %>
<%@ page import="dao.ContenidoDAO" %>
<%@ page import="dao.MatriculaModuloDAO" %>
<%@ page import="dao.ProgresoDAO" %>
<%@ page import="dao.CursoDAO" %>

<%@ page import="model.Modulo" %>
<%@ page import="model.Contenido" %>
<%@ page import="model.Usuario" %>
<%@ page import="model.Curso" %>

<%@ page import="util.ConexionBD" %>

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

    int idModulo = 0;
    int idCurso = 0;

    try {
        idModulo = Integer.parseInt(request.getParameter("idModulo"));
    } catch (Exception ignored) {
    }

    try {
        idCurso = Integer.parseInt(request.getParameter("idCursoAcademico"));
    } catch (Exception ignored) {
    }

    // Obtener el módulo seleccionado.
    Modulo modulo = idModulo > 0
            ? new ModuloDAO().obtenerModulo(idModulo)
            : null;

    if (modulo == null || !modulo.isEstado()) {
        response.sendRedirect(cp + "/cliente/formacion.jsp");
        return;
    }

    // Comprobar la sesión del estudiante.
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    Object rol = session.getAttribute("rol");

    if (usuario == null
            || !"Estudiante".equalsIgnoreCase(String.valueOf(rol))) {

        response.sendRedirect(cp + "/login/login.html");
        return;
    }

    // Resolver el ciclo al que pertenece el módulo.
    int idCiclo = 0;

    String sqlCiclo =
            "SELECT Id_Ciclo FROM modulo WHERE Id_Modulo = ?";

    try (Connection cn = ConexionBD.conectar();
         PreparedStatement ps = cn.prepareStatement(sqlCiclo)) {

        ps.setInt(1, idModulo);

        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                idCiclo = rs.getInt(1);
            }
        }

    } catch (Exception e) {
        application.log("No se pudo resolver el ciclo del módulo", e);
    }

    // Obtener el curso académico activo si no se ha recibido uno.
    if (idCurso <= 0 && idCiclo > 0) {

        Curso activo = new CursoDAO().obtenerActivoPorCiclo(idCiclo);

        if (activo != null) {
            idCurso = activo.getIdCurso();
        }
    }

    // La autorización se realiza por módulo.
    MatriculaModuloDAO matriculaModuloDAO = new MatriculaModuloDAO();
    boolean matriculado = idCurso > 0
            && matriculaModuloDAO.estaMatriculado(
                    usuario.getId(), idModulo, idCurso
            );

    // Recuperar contenidos y progreso únicamente de este módulo.
    List<Contenido> contenidos = Collections.emptyList();
    java.util.Set<Integer> contenidosCompletados = Collections.emptySet();

    if (matriculado) {
        try {
            ContenidoDAO contenidoDAO = new ContenidoDAO();
            ProgresoDAO progresoDAO = new ProgresoDAO();

            contenidos = contenidoDAO.listarPublicadosPorModuloYCurso(
                    idModulo, idCurso
            );

            contenidosCompletados = progresoDAO.listarIdsCompletados(
                    usuario.getId(), idModulo, idCurso
            );

        } catch (SQLException | RuntimeException e) {
            application.log(
                    "No se pudo cargar el contenido o progreso del módulo",
                    e
            );
        }
    }

    /*
     * Agrupar páginas por título de tema.
     * LinkedHashMap conserva el orden de primera aparición de los temas.
     * El DAO debe entregar los contenidos ordenados por ID ascendente.
     */
    Map<String, List<Contenido>> temas = new LinkedHashMap<>();

    for (Contenido contenido : contenidos) {

        String tituloTema = contenido.getTitulo();

        if (tituloTema == null || tituloTema.trim().isEmpty()) {
            tituloTema = "Tema sin título";
        }

        tituloTema = tituloTema.trim();

        if (!temas.containsKey(tituloTema)) {
            temas.put(tituloTema, new ArrayList<Contenido>());
        }

        temas.get(tituloTema).add(contenido);
    }
%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title><%= esc(modulo.getNombre()) %> | Studio Iberia</title>

    <link rel="stylesheet" href="<%= cp %>/css/css-fuentes.css">
    <link rel="stylesheet" href="<%= cp %>/css/css-general.css">
    <link rel="stylesheet" href="<%= cp %>/css/contenido.css">
</head>

<body>

    <header>
        <nav class="navegador-principal">

            <a href="<%= cp %>/principal.jsp">
                <img
                    src="<%= cp %>/img/StudioIberia2.png"
                    alt="Studio Iberia"
                >
            </a>

            <ul>
                <li>
                    <a href="<%= cp %>/cliente/formacion.jsp">
                        Formación Profesional
                    </a>
                </li>

                <li>
                    <a href="<%= cp %>/cliente/perfil.jsp">
                        Mi perfil
                    </a>
                </li>
            </ul>

        </nav>
    </header>

    <main
        class="contenido-principal"
        style="max-width: 1100px; margin: 3rem auto; padding: 0 1.5rem;"
    >

        <p>
            <a href="modulo.jsp?idCiclo=<%= idCiclo %>">
                ← Volver a módulos
            </a>
        </p>

        <header class="cabecera-modulo">
            <span>CONTENIDO FORMATIVO</span>

            <h1><%= esc(modulo.getNombre()) %></h1>

            <p><%= esc(modulo.getDescripcion()) %></p>
        </header>

        <% if (!matriculado) { %>

            <section class="panel">

                <h2>Acceso al contenido</h2>

                <p>
                    Para consultar este temario necesitas matricularte
                    específicamente en este módulo.
                </p>

                <% if (idCurso == 0) { %>

                    <p>
                        Este ciclo todavía no tiene un curso académico activo.
                    </p>

                <% } %>

            </section>

        <% } else if (contenidos.isEmpty()) { %>

            <section class="panel">

                <p>
                    Este módulo todavía no tiene contenidos publicados.
                </p>

            </section>

        <% } else { %>

            <section id="lista-temario" class="lista-temario">

                <!-- Navegación secundaria: un botón por tema. -->
                <nav class="navegacion-temario" aria-label="Temas del módulo">

                    <span class="titulo-navegacion">Temario</span>

                    <div class="temas-botones">
                        <% int indiceTema = 0; %>

                        <% for (String tituloTema : temas.keySet()) { %>

                            <button
                                type="button"
                                class="tema-nav <%= indiceTema == 0 ? "activo" : "" %>"
                                data-tema-index="<%= indiceTema %>"
                                aria-current="<%= indiceTema == 0 ? "true" : "false" %>"
                            >
                                <%= esc(tituloTema) %>
                            </button>

                            <% indiceTema++; %>

                        <% } %>
                    </div>

                </nav>

                <!-- Cada panel contiene todas las páginas de un tema. -->
                <% int indicePanel = 0; %>

                <% for (Map.Entry<String, List<Contenido>> tema : temas.entrySet()) { %>

                    <section
                        class="tema-panel"
                        data-tema="<%= indicePanel %>"
                        <%= indicePanel != 0 ? "hidden" : "" %>
                    >

                        <header class="cabecera-tema">
                            <h2><%= esc(tema.getKey()) %></h2>

                            <span class="numero-paginas">
                                <%= tema.getValue().size() %> páginas
                            </span>
                        </header>

                        <% int indicePagina = 0; %>

                        <% for (Contenido c : tema.getValue()) { %>

                            <article
                                class="contenido-pagina"
                                data-pagina="<%= indicePagina %>"
                                data-titulo-tema="<%= esc(tema.getKey()) %>"
                                <%= indicePagina != 0 ? "hidden" : "" %>
                            >

                                <div class="estado-contenido">

                                    <% if (contenidosCompletados.contains(c.getIdContenido())) { %>

                                        <span class="estado-completado">
                                            ✓ Completado
                                        </span>

                                    <% } else { %>

                                        <form
                                            action="<%= cp %>/contenidoEstudiante"
                                            method="post"
                                        >
                                            <input
                                                type="hidden"
                                                name="idContenido"
                                                value="<%= c.getIdContenido() %>"
                                            >

                                            <input
                                                type="hidden"
                                                name="idModulo"
                                                value="<%= idModulo %>"
                                            >

                                            <input
                                                type="hidden"
                                                name="idCursoAcademico"
                                                value="<%= idCurso %>"
                                            >

                                            <button type="submit">
                                                Marcar como completado
                                            </button>
                                        </form>

                                    <% } %>

                                </div>

                                <% if (c.getDescripcion() != null
                                        && !c.getDescripcion().trim().isEmpty()) { %>

                                    <p class="descripcion-pagina">
                                        <%= esc(c.getDescripcion()) %>
                                    </p>

                                <% } %>

                                <div
                                    class="cuerpo-contenido"
                                    data-cuerpo="<%= esc(c.getCuerpo()) %>"
                                ></div>

                            </article>

                            <% indicePagina++; %>

                        <% } %>

                        <% if (tema.getValue().size() > 1) { %>

                            <div class="paginacion-tema">

                                <button
                                    type="button"
                                    class="pagina-anterior"
                                    disabled
                                >
                                    ← Anterior
                                </button>

                                <span class="contador-paginas">
                                    Página 1 de <%= tema.getValue().size() %>
                                </span>

                                <button
                                    type="button"
                                    class="pagina-siguiente"
                                >
                                    Siguiente →
                                </button>

                            </div>

                        <% } %>

                    </section>

                    <% indicePanel++; %>

                <% } %>

            </section>

            <script>
                // Renderizar los bloques guardados en el campo Cuerpo.
                document.querySelectorAll(".cuerpo-contenido")
                    .forEach(function(contenedor) {

                        let datos;

                        try {
                            datos = JSON.parse(
                                contenedor.dataset.cuerpo || "{}"
                            );
                        } catch (e) {
                            const texto = document.createElement("p");
                            texto.textContent = contenedor.dataset.cuerpo || "";
                            contenedor.appendChild(texto);
                            return;
                        }

                        const articulo = contenedor.closest(".contenido-pagina");
                        const tituloTema = (articulo.dataset.tituloTema || "").trim();

                        (datos.contenido || []).forEach(function(item) {

                            let nodo;
                            const tipo = String(item.tipo || "").toLowerCase();

                            if (tipo === "titulo") {
                                // Evitar repetir el título del tema dentro de la página.
                                if (String(item.texto || "").trim() === tituloTema) {
                                    return;
                                }

                                nodo = document.createElement("h2");
                                nodo.textContent = item.texto || "";

                            } else if (tipo === "subtitulo") {

                                nodo = document.createElement("h3");
                                nodo.textContent = item.texto || "";

                            } else if (tipo === "descripcion") {

                                nodo = document.createElement("p");
                                nodo.textContent = item.texto || "";

                            } else if (tipo === "imagen") {

                                nodo = document.createElement("img");
                                nodo.src = "<%= cp %>/" +
                                    String(item.src || "").replace(/^\/+/, "");
                                nodo.alt = item.alt || "Recurso del temario";
                                nodo.loading = "lazy";

                            } else if (tipo === "video") {

                                nodo = document.createElement("iframe");
                                nodo.src = item.src || "";
                                nodo.title = "Vídeo formativo";
                                nodo.loading = "lazy";
                                nodo.allowFullscreen = true;
                                nodo.allow = "accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share";

                            } else if (tipo === "codigo") {

                                nodo = document.createElement("pre");
                                const codigo = document.createElement("code");
                                codigo.textContent = item.codigo || item.texto || "";
                                nodo.appendChild(codigo);

                            } else {
                                // Tipo todavía no soportado: no se interpreta como HTML.
                                return;
                            }

                            contenedor.appendChild(nodo);
                        });
                    });

                // Navegación entre temas y paginación independiente por tema.
                (function() {
                    const botonesTema = document.querySelectorAll(".tema-nav");
                    const panelesTema = document.querySelectorAll(".tema-panel");

                    function actualizarPagina(panel, indice) {
                        const paginas = panel.querySelectorAll(".contenido-pagina");
                        if (!paginas.length) return;

                        indice = Math.max(0, Math.min(indice, paginas.length - 1));

                        paginas.forEach(function(pagina, i) {
                            pagina.hidden = i !== indice;
                        });

                        const anterior = panel.querySelector(".pagina-anterior");
                        const siguiente = panel.querySelector(".pagina-siguiente");
                        const contador = panel.querySelector(".contador-paginas");

                        if (anterior) anterior.disabled = indice === 0;
                        if (siguiente) siguiente.disabled = indice === paginas.length - 1;

                        if (contador) {
                            contador.textContent =
                                "Página " + (indice + 1) + " de " + paginas.length;
                        }
                    }

                    function activarTema(indice) {
                        panelesTema.forEach(function(panel, i) {
                            panel.hidden = i !== indice;
                            if (i === indice) actualizarPagina(panel, 0);
                        });

                        botonesTema.forEach(function(boton, i) {
                            const activo = i === indice;
                            boton.classList.toggle("activo", activo);
                            boton.setAttribute("aria-current", activo ? "true" : "false");
                        });
                    }

                    botonesTema.forEach(function(boton) {
                        boton.addEventListener("click", function() {
                            activarTema(Number(boton.dataset.temaIndex));
                        });
                    });

                    panelesTema.forEach(function(panel) {
                        const anterior = panel.querySelector(".pagina-anterior");
                        const siguiente = panel.querySelector(".pagina-siguiente");

                        function paginaActual() {
                            const paginas = Array.from(
                                panel.querySelectorAll(".contenido-pagina")
                            );
                            return paginas.findIndex(function(pagina) {
                                return !pagina.hidden;
                            });
                        }

                        if (anterior) {
                            anterior.addEventListener("click", function() {
                                actualizarPagina(panel, paginaActual() - 1);
                            });
                        }

                        if (siguiente) {
                            siguiente.addEventListener("click", function() {
                                actualizarPagina(panel, paginaActual() + 1);
                            });
                        }
                    });

                    if (panelesTema.length) activarTema(0);
                })();
            </script>

        <% } %>

    </main>

</body>
</html>
