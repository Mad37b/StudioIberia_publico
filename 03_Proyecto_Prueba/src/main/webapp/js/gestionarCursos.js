
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="model.Curso" %>
<%@ page import="model.Ciclo" %>

<%
    // ==========================================
    // COMPROBACIÓN DE SESIÓN Y PERMISOS
    // ==========================================

    if (session.getAttribute("usuario") == null
            || (!"SuperAdministrador".equals(session.getAttribute("rol"))
            && !"Administrador".equals(session.getAttribute("rol")))) {

        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // ==========================================
    // DATOS
    // ==========================================

    List<Curso> cursos =
        (List<Curso>) request.getAttribute("cursos");

    List<Ciclo> ciclos =
        (List<Ciclo>) request.getAttribute("ciclos");

    String mensaje = (String) request.getAttribute("mensaje");
    String error = (String) request.getAttribute("error");

    String contexto = request.getContextPath();

    if (cursos == null) {
        cursos = new ArrayList<>();
    }

    if (ciclos == null) {
        ciclos = new ArrayList<>();
    }
%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Gestión de cursos | Studio Iberia</title>

    <link rel="stylesheet"
          href="<%= contexto %>/admin/css/admin.css">

    <link rel="stylesheet"
          href="<%= contexto %>/admin/css/gestionarCursos.css">

</head>

<body>

<main class="gestion-container">

    <!-- ======================================
         CABECERA
    ======================================= -->

    <header class="gestion-header">

        <div>
            <h1>Gestión de cursos</h1>
            <p>Administra los cursos académicos de los ciclos formativos.</p>
        </div>

        <button type="button"
                class="btn-primary"
                data-accion="crear">

            Nuevo curso

        </button>

    </header>


    <!-- ======================================
         MENSAJES
    ======================================= -->

    <% if (mensaje != null && !mensaje.isEmpty()) { %>

        <div class="alerta alerta-exito">
            <%= mensaje %>
        </div>

    <% } %>

    <% if (error != null && !error.isEmpty()) { %>

        <div class="alerta alerta-error">
            <%= error %>
        </div>

    <% } %>


    <!-- ======================================
         FILTROS
    ======================================= -->

    <section class="filtros">

        <div class="form-group">

            <label for="buscador">Buscar curso</label>

            <input type="search"
                   id="buscador"
                   placeholder="Buscar curso académico...">

        </div>

        <div class="form-group">

            <label for="filtroCiclo">Filtrar por ciclo</label>

            <select id="filtroCiclo">

                <option value="">Todos los ciclos</option>

                <% for (Ciclo ciclo : ciclos) { %>

                    <option value="<%= ciclo.getId() %>">
                        <%= ciclo.getNombre() %>
                    </option>

                <% } %>

            </select>

        </div>

    </section>


    <!-- ======================================
         TABLA DE CURSOS
    ======================================= -->

    <section class="tabla-container">

        <table id="tablaCursos">

            <thead>

                <tr>
                    <th>ID</th>
                    <th>Curso académico</th>
                    <th>Formación</th>
                    <th>Ciclo formativo</th>
                    <th>Módulos</th>
                    <th>Estado</th>
                    <th>Acciones</th>
                </tr>

            </thead>

            <tbody>

                <% if (cursos.isEmpty()) { %>

                    <tr>
                        <td colspan="7" class="sin-resultados">
                            No hay cursos académicos registrados.
                        </td>
                    </tr>

                <% } else { %>

                    <% for (Curso curso : cursos) {

                        String nombreCiclo = "Sin ciclo";

                        for (Ciclo ciclo : ciclos) {

                            if (ciclo.getId() == curso.getIdCiclo()) {
                                nombreCiclo = ciclo.getNombre();
                                break;
                            }

                        }

                    %>

                        <tr data-ciclo="<%= curso.getIdCiclo() %>">

                            <td>
                                <%= curso.getIdCurso() %>
                            </td>

                            <td>
                                <%= curso.getNombre() %>
                            </td>

                            <td>
                                <%= curso.getFormacion() %>
                            </td>

                            <td>
                                <%= nombreCiclo %>
                            </td>

                            <td>
                                <%= curso.getModulos() %>
                            </td>

                            <td>

                                <% if (curso.isActivo()) { %>

                                    <span class="estado activo">
                                        Activo
                                    </span>

                                <% } else { %>

                                    <span class="estado inactivo">
                                        Inactivo
                                    </span>

                                <% } %>

                            </td>

                            <td class="acciones">

                                <!-- EDITAR -->

                                <button type="button"
                                        class="btn-editar"
                                        data-accion="editar"
                                        data-id="<%= curso.getIdCurso() %>"
                                        data-nombre="<%= curso.getNombre() %>"
                                        data-ciclo="<%= curso.getIdCiclo() %>">

                                    Editar

                                </button>


                                <!-- ELIMINAR -->

                                <form method="POST"
                                      action="<%= contexto %>/CursoServlet"
                                      class="form-eliminar">

                                    <input type="hidden"
                                           name="accion"
                                           value="eliminar">

                                    <input type="hidden"
                                           name="idCurso"
                                           value="<%= curso.getIdCurso() %>">

                                    <button type="submit"
                                            class="btn-eliminar">

                                        Eliminar

                                    </button>

                                </form>

                            </td>

                        </tr>

                    <% } %>

                <% } %>

            </tbody>

        </table>

    </section>

</main>


<!-- ==========================================
     MODAL CREAR / EDITAR CURSO
=========================================== -->

<div id="modalCurso" class="modal">

    <div class="modal-contenido">

        <h2 class="modal-titulo">Nuevo curso</h2>

        <form id="formCurso"
              method="POST"
              action="<%= contexto %>/CursoServlet">

            <input type="hidden"
                   id="accion"
                   name="accion"
                   value="crear">

            <input type="hidden"
                   id="idCurso"
                   name="idCurso"
                   value="">


            <!-- NOMBRE DEL CURSO -->

            <div class="form-group">

                <label for="nombre">Curso académico</label>

                <input type="text"
                       id="nombre"
                       name="nombre"
                       maxlength="150"
                       placeholder="Ej. 2026-2027"
                       required>

            </div>


            <!-- CICLO FORMATIVO -->

            <div class="form-group">

                <label for="idCiclo">Ciclo formativo</label>

                <select id="idCiclo"
                        name="idCiclo"
                        required>

                    <option value="">
                        Selecciona un ciclo
                    </option>

                    <% for (Ciclo ciclo : ciclos) { %>

                        <option value="<%= ciclo.getId() %>">
                            <%= ciclo.getNombre() %>
                        </option>

                    <% } %>

                </select>

            </div>


            <!-- FECHA INICIO -->

            <div class="form-group">

                <label for="fechaInicio">Fecha de inicio</label>

                <input type="date"
                       id="fechaInicio"
                       name="fechaInicio">

            </div>


            <!-- FECHA FIN -->

            <div class="form-group">

                <label for="fechaFin">Fecha de finalización</label>

                <input type="date"
                       id="fechaFin"
                       name="fechaFin">

            </div>


            <!-- ESTADO -->

            <div class="form-group">

                <label for="activo">Estado</label>

                <select id="activo" name="activo">

                    <option value="true" selected>Activo</option>
                    <option value="false">Inactivo</option>

                </select>

            </div>


            <!-- BOTONES -->

            <div class="modal-acciones">

                <button type="button"
                        class="btn-cancelar"
                        data-accion="cerrar">

                    Cancelar

                </button>

                <button type="submit"
                        class="btn-primary">

                    Guardar curso

                </button>

            </div>

        </form>

    </div>

</div>


<!-- ==========================================
     JAVASCRIPT
=========================================== -->

<script src="<%= contexto %>/admin/js/gestionarCursos.js"></script>

</body>
</html>
