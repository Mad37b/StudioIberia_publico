package controller;

import dao.ContenidoDAO;
import dao.MatriculaModuloDAO;
import dao.ProgresoDAO;
import model.Contenido;
import model.Usuario;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/contenidoEstudiante")
public class ContenidoEstudianteServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Usuario usuario = obtenerEstudiante(request, response);
        if (usuario == null) return;
        try {
            int idCurso = Integer.parseInt(request.getParameter("idCursoAcademico"));
            int idModulo = Integer.parseInt(request.getParameter("idModulo"));
            if (idCurso <= 0 || idModulo <= 0 || !new MatriculaModuloDAO().estaMatriculado(usuario.getId(), idModulo, idCurso)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "No tienes matrícula activa para este curso.");
                return;
            }
            List<Contenido> contenidos = new ContenidoDAO().listarPublicadosPorModuloYCurso(idModulo, idCurso);
            java.util.Set<Integer> completados = new ProgresoDAO().listarIdsCompletados(usuario.getId(), idModulo, idCurso);
            StringBuilder json = new StringBuilder("[");
            boolean primero = true;
            for (Contenido c : contenidos) {
                if (!primero) json.append(',');
                primero = false;
                boolean completado = completados.contains(c.getIdContenido());
                json.append("{\"id\":").append(c.getIdContenido())
                    .append(",\"titulo\":\"").append(escapar(c.getTitulo())).append("\"")
                    .append(",\"descripcion\":\"").append(escapar(c.getDescripcion())).append("\"")
                    .append(",\"orden\":").append(c.getOrden())
                    .append(",\"completado\":").append(completado)
                    .append(",\"cuerpo\":\"").append(escapar(c.getCuerpo())).append("\"}");
            }
            json.append(']');
            response.setCharacterEncoding("UTF-8");
            response.setContentType("application/json;charset=UTF-8");
            response.getWriter().write(json.toString());
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Faltan los identificadores del curso o módulo.");
        } catch (SQLException | RuntimeException e) {
            log("Error al consultar el temario del estudiante", e);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "No se pudo cargar el temario.");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Usuario usuario = obtenerEstudiante(request, response);
        if (usuario == null) return;
        request.setCharacterEncoding("UTF-8");
        try {
            int idContenido = Integer.parseInt(request.getParameter("idContenido"));
            Contenido contenido = new ContenidoDAO().obtenerPorId(idContenido);
            int idModulo = Integer.parseInt(request.getParameter("idModulo"));
            int idCurso = Integer.parseInt(request.getParameter("idCursoAcademico"));
            if (contenido == null || !contenido.isPublicado()
                    || contenido.getIdModulo() != idModulo
                    || contenido.getIdCursoAcademico() != idCurso
                    || !new MatriculaModuloDAO().estaMatriculado(usuario.getId(), idModulo, idCurso)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "No puedes completar este contenido.");
                return;
            }
            boolean actualizado = new ProgresoDAO().marcarCompletado(usuario.getId(), idContenido);
            if (actualizado) {
                response.sendRedirect(request.getContextPath()
                        + "/cliente/contenido.jsp?idModulo=" + idModulo
                        + "&idCursoAcademico=" + idCurso + "&progreso=ok");
            } else {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                        "No se pudo guardar el progreso.");
            }
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Los identificadores de contenido, módulo o curso no son válidos.");
        } catch (SQLException e) {
            log("Error al comprobar el contenido", e);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "No se pudo actualizar el progreso.");
        }
    }

    private Usuario obtenerEstudiante(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        Object objeto = session == null ? null : session.getAttribute("usuario");
        Object rol = session == null ? null : session.getAttribute("rol");
        if (!(objeto instanceof Usuario usuario) || !"Estudiante".equalsIgnoreCase(String.valueOf(rol))) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "Inicia sesión como estudiante para acceder al temario.");
            return null;
        }
        return usuario;
    }

    private String escapar(String valor) {
        if (valor == null) return "";
        return valor.replace("\\", "\\\\").replace("\"", "\\\"")
                .replace("\n", "\\n").replace("\r", "\\r").replace("\t", "\\t");
    }
}
