package controller;

import dao.UsuarioDAO;
import model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/admin/usuarios")
public class UsuarioAdminServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String cp = request.getContextPath();
        HttpSession session = request.getSession(false);
        Object rolSesion = session == null ? null : session.getAttribute("rol");
        if (session == null || session.getAttribute("usuario") == null
                || !("SuperAdministrador".equals(rolSesion) || "Administrador".equals(rolSesion))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String accion = request.getParameter("accion");
        try {
            int id = Integer.parseInt(request.getParameter("idUsuario"));
            UsuarioDAO dao = new UsuarioDAO();
            if ("actualizar".equals(accion)) {
                boolean ok = dao.actualizarDesdeAdmin(id,
                        request.getParameter("nombre"),
                        request.getParameter("correo"),
                        request.getParameter("rol"));
                response.sendRedirect(cp + "/admin/usuarios.jsp?resultado=" + (ok ? "actualizado" : "error"));
            } else if ("eliminar".equals(accion)) {
                Object usuarioSesion = session.getAttribute("usuario");
                if (usuarioSesion instanceof Usuario actual && actual.getId() == id) {
                    response.sendRedirect(cp + "/admin/usuarios.jsp?resultado=errorEliminar");
                    return;
                }
                boolean ok = dao.eliminarDesdeAdmin(id);
                response.sendRedirect(cp + "/admin/usuarios.jsp?resultado=" + (ok ? "eliminado" : "errorEliminar"));
            } else {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Acción no válida.");
            }
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Identificador de usuario no válido.");
        } catch (RuntimeException e) {
            log("Error al gestionar el usuario desde administración.", e);
            response.sendRedirect(cp + "/admin/usuarios.jsp?resultado=error");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
    }
}
