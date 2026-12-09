package controller;

import dao.CursoDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/gestionarCurso")
public class GestionarCursoServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        Object rol = session == null ? null : session.getAttribute("rol");
        if (session == null || session.getAttribute("usuario") == null
                || !("Administrador".equals(rol) || "SuperAdministrador".equals(rol))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        String accion = request.getParameter("accion");
        try {
            int idCurso = Integer.parseInt(request.getParameter("idCurso"));
            CursoDAO dao = new CursoDAO();
            boolean resultado;
            if ("eliminar".equals(accion)) {
                resultado = dao.eliminar(idCurso);
            } else if ("actualizar".equals(accion)) {
                int idCiclo = Integer.parseInt(request.getParameter("idCiclo"));
                String nombre = request.getParameter("nombre");
                String inicio = request.getParameter("fechaInicio");
                String fin = request.getParameter("fechaFin");
                boolean activo = request.getParameter("activo") != null;
                if (idCurso <= 0 || idCiclo <= 0 || nombre == null || nombre.isBlank()) {
                    response.sendRedirect(request.getContextPath() + "/admin/nuevo-curso.jsp?id=" + idCurso + "&error=datos");
                    return;
                }
                resultado = dao.actualizar(idCurso, idCiclo, nombre.trim(), inicio, fin, activo);
            } else {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Acción no reconocida.");
                return;
            }
            response.sendRedirect(request.getContextPath() + "/admin/cursos.jsp?"
                    + (resultado ? ("eliminar".equals(accion) ? "eliminado=1" : "actualizado=1") : "error=gestionar"));
        } catch (IllegalArgumentException e) {
            response.sendRedirect(request.getContextPath() + "/admin/cursos.jsp?error=datos");
        }
    }
}
