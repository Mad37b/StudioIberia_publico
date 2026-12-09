
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="dao.ModuloDAO" %>
<%@ page import="model.Modulo" %>
<%@ page import="model.Ciclo" %>

<%!
    private String escaparHtml(String valor) {
        if (valor == null) {
            return "";
        }

        return valor.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>

<%
    if (session.getAttribute("usuario") == null
            || (!"SuperAdministrador".equals(session.getAttribute("rol"))
            && !"Administrador".equals(session.getAttribute("rol")))) {

        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    int idCiclo;

    try {
        idCiclo = Integer.parseInt(request.getParameter("idCiclo"));

        if (idCiclo <= 0) {
            response.sendRedirect("cursos.jsp");
            return;
        }

    } catch (NumberFormatException e) {
        response.sendRedirect("cursos.jsp");
        return;
    }

    ModuloDAO dao = new ModuloDAO();

    Ciclo ciclo = dao.obtenerCiclo(idCiclo);

    if (ciclo == null) {
        response.sendRedirect("cursos.jsp");
        return;
    }

    List<Modulo> modulos = dao.listarPorCiclo(idCiclo);

    String creado = request.getParameter("creado");
    String modificado = request.getParameter("modificado");
    String eliminado = request.getParameter("eliminado");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Módulos | Studio Iberia</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
    <script src="${pageContext.request.contextPath}/js/admin.js" defer></script>
</head>

<body>

    <div class="admin-layout">

        <aside class="sidebar">

            <div class="logo">Studio Iberia</div>

            <nav>
                    <a class="" href="index.jsp">🏠 Inicio</a>
                    <a class="" href="usuarios.jsp">👥 Usuarios</a>
                    <a class="" href="ramas.jsp">🎓 Educación</a>
                    <a class="" href="ciclos.jsp">🧩 Ciclos</a>
                    <a class="" href="cursos.jsp">📅 Cursos académicos</a>
                    <a class="active" href="modulos.jsp?idCiclo=<%=idCiclo%>">📚 Módulos</a>
                    <a class="" href="contenido.jsp">📄 Contenido</a>
                    <a class="" href="configuracion.jsp">⚙️ Configuración</a>
                </nav>

            <div class="bottom">
                <button id="themeBtn">🌙 Modo oscuro</button>

                <a href="${pageContext.request.contextPath}/logout">
                    🚪 Cerrar sesión
                </a>
            </div>

        </aside>

        <main class="content">

            <header>
                <div>
                    <small>ADMINISTRACIÓN / EDUCACIÓN / CICLOS / MÓDULOS</small>

                    <h1><%= escaparHtml(ciclo.getNombre()) %></h1>

                    <p>
                        Gestión de módulos del ciclo
                        <%= escaparHtml(ciclo.getSiglas()) %>.
                    </p>
                </div>
            </header>

            <!-- MENSAJES -->

            <% if ("1".equals(creado)) { %>
            <section class="panel">
                Módulo creado correctamente.
            </section>
            <% } %>

            <% if ("1".equals(modificado)) { %>
            <section class="panel">
                Módulo actualizado correctamente.
            </section>
            <% } %>

            <% if ("1".equals(eliminado)) { %>
            <section class="panel">
                Módulo eliminado correctamente.
            </section>
            <% } %>

            <% if ("datos".equals(error)) { %>
            <section class="panel">
                Comprueba los datos introducidos.
            </section>
            <% } else if ("guardar".equals(error)) { %>
            <section class="panel">
                No se ha podido guardar o actualizar el módulo.
            </section>
            <% } else if ("eliminar".equals(error)) { %>
            <section class="panel">
                No se ha podido eliminar el módulo. Puede que tenga contenidos asociados.
            </section>
            <% } %>

            <!-- TABLA DE MÓDULOS -->

            <section class="panel table-panel">

                <div class="panel-header">

                    <div>
                        <h2>Módulos registrados</h2>
                        <p>Administra los módulos formativos de este ciclo.</p>
                    </div>

                    <a href="#nuevoModulo" class="btn-primary" id="btnNuevoModulo">
                        + Nuevo módulo
                    </a>

                </div>

                <table>

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nombre</th>
                            <th>Curso</th>
                            <th>Descripción</th>
                            <th>Orden</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>

                    <tbody>

                        <% if (modulos.isEmpty()) { %>

                        <tr>
                            <td colspan="7">
                                Todavía no hay módulos registrados.
                            </td>
                        </tr>

                        <% } else {

                            for (Modulo modulo : modulos) { %>

                        <tr>

                            <td><%= modulo.getId() %></td>

                            <td>
                                <strong>
                                    <%= escaparHtml(modulo.getNombre()) %>
                                </strong>
                            </td>

                            <td>
                                <%= modulo.getCurso() == 1 ? "1.º curso" : modulo.getCurso() == 2 ? "2.º curso" : "3.º curso" %>
                            </td>

                            <td>
                                <%= escaparHtml(modulo.getDescripcion()) %>
                            </td>

                            <td><%= modulo.getOrden() %></td>

                            <td>
                                <%= modulo.isEstado() ? "Activo" : "Inactivo" %>
                            </td>

                            <td>

                                <button
                                    type="button"
                                    class="btn-primary btn-editar"
                                    data-id="<%= modulo.getId() %>"
                                    data-nombre="<%= escaparHtml(modulo.getNombre()) %>"
                                    data-descripcion="<%= escaparHtml(modulo.getDescripcion()) %>"
                                    data-orden="<%= modulo.getOrden() %>"
                                    data-curso="<%= modulo.getCurso() %>"
                                    data-estado="<%= modulo.isEstado() %>"
                                    data-icono="<%= escaparHtml(modulo.getIcono()) %>"
                                    data-textoenlace="<%= escaparHtml(modulo.getTextoEnlace()) %>"
                                    data-enlace="<%= escaparHtml(modulo.getEnlace()) %>">

                                    Editar

                                </button>

                                <form
                                    action="${pageContext.request.contextPath}/eliminarModulo"
                                    method="post"
                                    style="display:inline;"
                                    class="form-eliminar">

                                    <input type="hidden"
                                           name="idModulo"
                                           value="<%= modulo.getId() %>">

                                    <input type="hidden"
                                           name="idCiclo"
                                           value="<%= idCiclo %>">

                                    <button type="submit">
                                        Eliminar
                                    </button>

                                </form>

                            </td>

                        </tr>

                        <%  }
                            }
                        %>

                    </tbody>

                </table>

            </section>

            <!-- FORMULARIO CREAR / EDITAR -->

            <section class="panel" id="nuevoModulo">

                <h2 id="tituloFormulario">Nuevo módulo</h2>

                <form
                    id="formModulo"
                    action="${pageContext.request.contextPath}/crearModulo"
                    method="post">

                    <input type="hidden"
                           name="idCiclo"
                           value="<%= idCiclo %>">

                    <input type="hidden"
                           name="idModulo"
                           id="idModulo"
                           value="">

                    <div>
                        <label for="nombre">Nombre del módulo</label>

                        <input
                            type="text"
                            id="nombre"
                            name="nombre"
                            maxlength="150"
                            required>
                    </div>

                    <div>
                        <label for="curso">Curso del ciclo</label>

                        <select id="curso" name="curso" required>
                            <option value="1" selected>1.º curso</option>
                            <option value="2">2.º curso</option>
                            <option value="3">3.º curso</option>
                        </select>
                    </div>

                    <div>
                        <label for="descripcion">Descripción</label>

                        <textarea
                            id="descripcion"
                            name="descripcion"></textarea>
                    </div>

                    <div>
                        <label for="icono">Icono (emoji o clase de icono)</label>
                        <input type="text" id="icono" name="icono" maxlength="120" placeholder="fa-solid fa-code o 💻">
                    </div>

                    <div>
                        <label for="textoEnlace">Texto del botón</label>
                        <input type="text" id="textoEnlace" name="textoEnlace" maxlength="80" value="Ver contenido">
                    </div>

                    <div>
                        <label for="enlace">Enlace del botón</label>
                        <input type="text" id="enlace" name="enlace" maxlength="500" placeholder="https://... o ruta relativa">
                    </div>

                    <div>
                        <label for="orden">Orden</label>

                        <input
                            type="number"
                            id="orden"
                            name="orden"
                            value="0"
                            min="0"
                            required>
                    </div>

                    <div id="campoEstado" style="display:none;">
                        <label>
                            <input
                                type="checkbox"
                                id="estado"
                                name="estado"
                                checked>
                            Módulo activo
                        </label>
                    </div>

                    <button type="submit" class="btn-primary" id="btnGuardarModulo">
                        Guardar módulo
                    </button>

                    <button type="button" id="btnCancelarEdicion" style="display:none;">
                        Cancelar
                    </button>

                </form>

            </section>

        </main>

    </div>

    <!-- JAVASCRIPT -->

    <script>
        document.addEventListener("DOMContentLoaded", function () {

            const contexto = "${pageContext.request.contextPath}";

            const formulario = document.getElementById("formModulo");

            const idModulo = document.getElementById("idModulo");
            const nombre = document.getElementById("nombre");
            const descripcion = document.getElementById("descripcion");
            const orden = document.getElementById("orden");
            const curso = document.getElementById("curso");
            const estado = document.getElementById("estado");
            const icono = document.getElementById("icono");
            const textoEnlace = document.getElementById("textoEnlace");
            const enlace = document.getElementById("enlace");

            const titulo = document.getElementById("tituloFormulario");
            const botonGuardar = document.getElementById("btnGuardarModulo");
            const botonCancelar = document.getElementById("btnCancelarEdicion");
            const campoEstado = document.getElementById("campoEstado");

            const seccionFormulario = document.getElementById("nuevoModulo");

            // Preparar formulario para crear
            function nuevoModulo() {

                formulario.reset();

                formulario.action = contexto + "/crearModulo";

                idModulo.value = "";
                orden.value = "0";
                curso.value = "1";
                icono.value = "";
                textoEnlace.value = "Ver contenido";
                enlace.value = "";

                titulo.textContent = "Nuevo módulo";
                botonGuardar.textContent = "Guardar módulo";

                campoEstado.style.display = "none";
                botonCancelar.style.display = "none";
            }

            // Preparar formulario para editar
            function editarModulo(datos) {

                formulario.action = contexto + "/actualizarModulo";

                idModulo.value = datos.id;
                nombre.value = datos.nombre;
                descripcion.value = datos.descripcion;
                orden.value = datos.orden;
                curso.value = datos.curso;
                estado.checked = datos.estado === "true";
                icono.value = datos.icono || "";
                textoEnlace.value = datos.textoenlace || "Ver contenido";
                enlace.value = datos.enlace || "";

                titulo.textContent = "Editar módulo";
                botonGuardar.textContent = "Guardar cambios";

                campoEstado.style.display = "block";
                botonCancelar.style.display = "inline-block";

                seccionFormulario.scrollIntoView({
                    behavior: "smooth",
                    block: "start"
                });
            }

            // Botón nuevo módulo
            document.getElementById("btnNuevoModulo")
                    .addEventListener("click", nuevoModulo);

            // Botones editar
            document.querySelectorAll(".btn-editar").forEach(function (boton) {

                boton.addEventListener("click", function () {

                    editarModulo({
                        id: this.dataset.id,
                        nombre: this.dataset.nombre,
                        descripcion: this.dataset.descripcion,
                        orden: this.dataset.orden,
                        curso: this.dataset.curso,
                        estado: this.dataset.estado,
                        icono: this.dataset.icono,
                        textoenlace: this.dataset.textoenlace,
                        enlace: this.dataset.enlace
                    });

                });

            });

            // Cancelar edición
            botonCancelar.addEventListener("click", function () {
                nuevoModulo();
            });

            // Confirmar eliminación
            document.querySelectorAll(".form-eliminar").forEach(function (form) {

                form.addEventListener("submit", function (event) {

                    if (!confirm("¿Seguro que deseas eliminar este módulo?")) {
                        event.preventDefault();
                    }

                });

            });

        });
    </script>

</body>
</html>
