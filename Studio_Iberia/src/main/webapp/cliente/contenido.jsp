
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Collections" %>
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

    private String js(String s) {
        if (s == null) {
            return "";
        }

        return s.replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\r", " ")
                .replace("\n", "\\n")
                .replace("<", "\\u003c");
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

    // La autorización se realiza por módulo: el estudiante no necesita
    // matricularse en todos los módulos del ciclo.
    MatriculaModuloDAO matriculaModuloDAO = new MatriculaModuloDAO();
    boolean matriculado = idCurso > 0
            && matriculaModuloDAO.estaMatriculado(usuario.getId(), idModulo, idCurso);

    // Recuperar contenidos y progreso únicamente de este módulo.
    List<Contenido> contenidos = Collections.emptyList();
    java.util.Set<Integer> contenidosCompletados = Collections.emptySet();

    if (matriculado) {
        try {
            ContenidoDAO contenidoDAO = new ContenidoDAO();
            ProgresoDAO progresoDAO = new ProgresoDAO();
            contenidos = contenidoDAO.listarPublicadosPorModuloYCurso(idModulo, idCurso);
            contenidosCompletados = progresoDAO.listarIdsCompletados(
                    usuario.getId(), idModulo, idCurso);
        } catch (SQLException | RuntimeException e) {
            application.log("No se pudo cargar el contenido o progreso del módulo", e);
        }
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

        <header>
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

                <% for (Contenido c : contenidos) { %>

                    <article
                        class="contenido-pagina"
                        style="padding: 1.5rem; margin: 1rem 0; border-radius: 12px; background: var(--color-superficie, #fff); box-shadow: 0 2px 12px rgba(0,0,0,.08);"
                    >

                        <div style="display:flex;justify-content:space-between;align-items:center;gap:1rem;flex-wrap:wrap;">
                            <h2><%= esc(c.getTitulo()) %></h2>
                            <% if (contenidosCompletados.contains(c.getIdContenido())) { %>
                                <span class="estado-completado" style="color:#16803c;font-weight:600;">✓ Completado</span>
                            <% } else { %>
                                <form action="<%= cp %>/contenidoEstudiante" method="post">
                                    <input type="hidden" name="idContenido" value="<%= c.getIdContenido() %>">
                                    <input type="hidden" name="idModulo" value="<%= idModulo %>">
                                    <input type="hidden" name="idCursoAcademico" value="<%= idCurso %>">
                                    <button type="submit">Marcar como completado</button>
                                </form>
                            <% } %>
                        </div>

                        <p><%= esc(c.getDescripcion()) %></p>

                        <div
                            class="cuerpo-contenido"
                            data-cuerpo="<%= esc(c.getCuerpo()) %>"
                        ></div>

                    </article>

                <% } %>

            </section>

            <script>
                document.querySelectorAll(".cuerpo-contenido")
                    .forEach(function(contenedor) {

                        let datos;

                        try {
                            datos = JSON.parse(
                                contenedor.dataset.cuerpo || "{}"
                            );

                        } catch (e) {

                            const texto = document.createElement("p");

                            texto.textContent =
                                contenedor.dataset.cuerpo || "";

                            contenedor.appendChild(texto);
                            return;
                        }

                        (datos.contenido || []).forEach(function(item) {

                            let nodo;

                            if (item.tipo === "Titulo") {

                                nodo = document.createElement("h2");
                                nodo.textContent = item.texto || "";

                            } else if (item.tipo === "subtitulo") {

                                nodo = document.createElement("h3");
                                nodo.textContent = item.texto || "";

                            } else if (item.tipo === "Descripcion") {

                                nodo = document.createElement("p");
                                nodo.textContent = item.texto || "";

                            } else if (item.tipo === "imagen") {

                                nodo = document.createElement("img");

                                nodo.src = "<%= cp %>/" +
                                    String(item.src || "").replace(/^\/+/, "");

                                nodo.alt = "Recurso del temario";
                                nodo.style.maxWidth = "100%";

                            } else if (item.tipo === "video") {

                                nodo = document.createElement("iframe");

                                nodo.src = item.src || "";
                                nodo.title = "Vídeo formativo";
                                nodo.loading = "lazy";
                                nodo.allowFullscreen = true;
                                nodo.style.width = "100%";
                                nodo.style.minHeight = "360px";

                            } else {
                                return;
                            }

                            contenedor.appendChild(nodo);
                        });
                    });
            </script>

        <% } %>

    </main>

</body>
</html>
