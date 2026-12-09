
package controller;

import dao.ContenidoDAO;
import model.Contenido;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/contenido")
public class ContenidoServlet extends HttpServlet {

    private ContenidoDAO contenidoDAO;

    @Override
    public void init() throws ServletException {
        contenidoDAO = new ContenidoDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        HttpSession session = request.getSession(false);

        // Comprobar sesión
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        // Comprobar permisos
        String rol = (String) session.getAttribute("rol");

        if (!"SuperAdministrador".equals(rol)
                && !"Administrador".equals(rol)) {

            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String accion = request.getParameter("accion");

        try {
            if ("eliminar".equals(accion)) {
                int idContenido = Integer.parseInt(request.getParameter("idContenido"));
                if (idContenido <= 0) {
                    response.sendRedirect(request.getContextPath() + "/admin/contenido.jsp?error=datos");
                    return;
                }
                try {
                    Contenido anterior = contenidoDAO.obtenerPorId(idContenido);
                    boolean eliminado = contenidoDAO.eliminar(idContenido);
                    String filtro = anterior == null ? "" : "&idModulo=" + anterior.getIdModulo();
                    response.sendRedirect(request.getContextPath() + "/admin/contenido.jsp?"
                            + (eliminado ? "eliminado=1" : "error=eliminar") + filtro);
                } catch (SQLException e) {
                    log("No se pudo eliminar el contenido; puede tener progreso asociado.", e);
                    response.sendRedirect(request.getContextPath() + "/admin/contenido.jsp?error=referencias");
                }
                return;
            }

            String titulo = request.getParameter("titulo");
            String descripcion = request.getParameter("descripcion");
            String cuerpo = request.getParameter("cuerpo");

            int idModulo = Integer.parseInt(
                request.getParameter("idModulo")
            );

            int idCursoAcademico = Integer.parseInt(
                request.getParameter("idCursoAcademico")
            );

            int idTipoContenido = Integer.parseInt(
                request.getParameter("idTipoContenido")
            );

            int orden = Integer.parseInt(
                request.getParameter("orden")
            );

            boolean publicado = Boolean.parseBoolean(
                request.getParameter("publicado")
            );

            // Validar que el módulo y el curso académico pertenecen al mismo ciclo.
            if (idModulo <= 0 || idCursoAcademico <= 0
                    || !contenidoDAO.pertenecenAlMismoCiclo(idModulo, idCursoAcademico)) {
                response.sendRedirect(request.getContextPath()
                        + "/admin/nuevoContenido.jsp?error=relacion"
                        + (request.getParameter("idContenido") == null ? "" : "&id=" + request.getParameter("idContenido")));
                return;
            }

            // Validaciones
            if (titulo == null || titulo.trim().isEmpty()
                    || cuerpo == null || cuerpo.trim().isEmpty()
                    || idModulo <= 0
                    || idCursoAcademico <= 0
                    || idTipoContenido <= 0
                    || orden < 0) {

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Los datos del contenido no son válidos."
                );
                return;
            }

            Contenido contenido = new Contenido();

            contenido.setIdModulo(idModulo);
            contenido.setIdCursoAcademico(idCursoAcademico);
            contenido.setIdTipoContenido(idTipoContenido);

            contenido.setTitulo(titulo.trim());
            contenido.setDescripcion(descripcion);
            contenido.setCuerpo(cuerpo);

            contenido.setOrden(orden);
            contenido.setPublicado(publicado);

            boolean resultado = false;

            // CREAR
            if ("crear".equals(accion)) {

                resultado = contenidoDAO.crear(contenido);

            // MODIFICAR
            } else if ("modificar".equals(accion)) {

                String idParam = request.getParameter("idContenido");

                if (idParam == null || idParam.isEmpty()) {
                    response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Falta el identificador del contenido."
                    );
                    return;
                }

                int idContenido = Integer.parseInt(idParam);

                if (idContenido <= 0
                        || contenidoDAO.obtenerPorId(idContenido) == null) {

                    response.sendError(
                        HttpServletResponse.SC_NOT_FOUND,
                        "El contenido no existe."
                    );
                    return;
                }

                contenido.setIdContenido(idContenido);

                resultado = contenidoDAO.modificar(contenido);

            } else {

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Acción no reconocida."
                );
                return;
            }

            if (resultado) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/contenido.jsp?resultado=ok&idModulo=" + idModulo
                );

            } else {

                response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "No se pudo guardar el contenido."
                );
            }

        } catch (NumberFormatException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Uno de los campos numéricos no es válido."
            );

        } catch (Exception e) {

            log("Error al gestionar contenido", e);

            response.sendError(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                "Se produjo un error al gestionar el contenido."
            );
        }
    }
}
