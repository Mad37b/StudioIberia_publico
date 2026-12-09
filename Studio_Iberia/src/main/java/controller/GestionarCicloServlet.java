package controller;

import dao.CicloDAO;
import dao.RamaDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/gestionarCiclo")
public class GestionarCicloServlet extends HttpServlet {

    private boolean autorizado(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        Object rol = session == null ? null : session.getAttribute("rol");
        return session != null && session.getAttribute("usuario") != null
                && ("Administrador".equals(rol) || "SuperAdministrador".equals(rol));
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        if (!autorizado(request)) {
            response.sendRedirect(request.getContextPath() + "/login/login.html");
            return;
        }

        String destino = request.getContextPath() + "/admin/ciclos.jsp";
        String idRamaParam = request.getParameter("idRama");
        int idRama = 0;

        try {
            String accion = request.getParameter("accion");
            String idParam = request.getParameter("id");
            int id = (idParam == null || idParam.isBlank()) ? 0 : Integer.parseInt(idParam);
            if (idRamaParam != null && !idRamaParam.isBlank()) idRama = Integer.parseInt(idRamaParam);

            CicloDAO dao = new CicloDAO();

            if ("guardar".equals(accion)) {
                idRama = Integer.parseInt(request.getParameter("idRama"));
                String nombre = request.getParameter("nombre");
                String siglas = request.getParameter("siglas");
                if (idRama <= 0 || new RamaDAO().obtener(idRama) == null
                        || nombre == null || nombre.isBlank()
                        || siglas == null || siglas.isBlank()) {
                    throw new IllegalArgumentException("Datos del ciclo no válidos");
                }
                boolean guardado = dao.guardar(id == 0 ? null : id, idRama, nombre.trim(),
                        siglas.trim().toUpperCase(), request.getParameter("descripcion"),
                        request.getParameter("estado") != null);
                if (!guardado) throw new IllegalStateException("No se guardó el ciclo");
            } else if ("estado".equals(accion)) {
                if (id <= 0) throw new IllegalArgumentException("ID no válido");
                if (!dao.cambiarEstado(id, "1".equals(request.getParameter("estado"))))
                    throw new IllegalStateException("No se actualizó el estado del ciclo");
            } else if ("eliminar".equals(accion)) {
                if (id <= 0) throw new IllegalArgumentException("ID no válido");
                if (!dao.eliminar(id)) throw new IllegalStateException("No se eliminó el ciclo");
            } else {
                throw new IllegalArgumentException("Acción no válida");
            }

            response.sendRedirect(destino + "?ok=1" + (idRama > 0 ? "&idRama=" + idRama : ""));
        } catch (Exception e) {
            getServletContext().log("Error gestionando ciclo", e);
            response.sendRedirect(destino + "?error=1" + (idRama > 0 ? "&idRama=" + idRama : ""));
        }
    }
}
