
package controller;

import dao.RamaDAO;
import model.Rama;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/gestionarRama")
public class GestionarRamaServlet extends HttpServlet {

    // =====================================================
    // COMPROBAR AUTORIZACIÓN
    // =====================================================

    private boolean autorizado(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("usuario") == null) {
            return false;
        }

        Object rol = session.getAttribute("rol");

        return "Administrador".equals(rol)
                || "SuperAdministrador".equals(rol);
    }

    // =====================================================
    // PROCESAR ACCIONES
    // =====================================================

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        if (!autorizado(request)) {
            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        String destino = request.getContextPath() + "/admin/ramas.jsp";

        try {

            request.setCharacterEncoding("UTF-8");

            RamaDAO dao = new RamaDAO();

            String accion = request.getParameter("accion");
            String idParametro = request.getParameter("id");

            int id = (idParametro == null || idParametro.isBlank())
                    ? 0
                    : Integer.parseInt(idParametro);

            // =============================================
            // GUARDAR RAMA
            // =============================================

            if ("guardar".equals(accion)) {

                String nombre = request.getParameter("nombre");

                if (nombre == null || nombre.isBlank()) {
                    throw new IllegalArgumentException(
                            "El nombre de la rama es obligatorio");
                }

                Rama rama = new Rama();

                rama.setId(id);
                rama.setNombre(nombre.trim());
                rama.setDescripcion(request.getParameter("descripcion"));
                rama.setIcono(request.getParameter("icono"));
                rama.setEstado(request.getParameter("estado") != null);

                if (!dao.guardar(rama)) {
                    throw new IllegalStateException("No se guardó la formación");
                }

            }

            // =============================================
            // CAMBIAR ESTADO
            // =============================================

            else if ("estado".equals(accion)) {

                if (id <= 0) {
                    throw new IllegalArgumentException("ID de rama no válido");
                }

                boolean estado = "1".equals(
                        request.getParameter("estado"));

                if (!dao.cambiarEstado(id, estado)) {
                    throw new IllegalStateException("No se actualizó el estado de la formación");
                }

            }

            // =============================================
            // ELIMINAR RAMA
            // =============================================

            else if ("eliminar".equals(accion)) {

                if (id <= 0) {
                    throw new IllegalArgumentException("ID de rama no válido");
                }

                if (!dao.eliminar(id)) {
                    throw new IllegalStateException("No se eliminó la formación");
                }

            }

            else {
                throw new IllegalArgumentException("Acción no válida");
            }

            response.sendRedirect(destino + "?ok=1");

        } catch (Exception e) {

            getServletContext().log(
                    "Error gestionando rama FP", e);

            response.sendRedirect(destino + "?error=1");
        }
    }
}
