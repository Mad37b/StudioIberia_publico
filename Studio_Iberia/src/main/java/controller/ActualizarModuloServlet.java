
package controller;

import dao.ModuloDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/actualizarModulo")
public class ActualizarModuloServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");


        var session = request.getSession(false);

        // Comprobar sesión y permisos
        if (session == null
                || session.getAttribute("usuario") == null
                || (!"SuperAdministrador".equals(session.getAttribute("rol"))
                && !"Administrador".equals(session.getAttribute("rol")))) {

            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int idCiclo = 0;

        try {
            int idModulo = Integer.parseInt(request.getParameter("idModulo"));
            idCiclo = Integer.parseInt(request.getParameter("idCiclo"));
            int curso = Integer.parseInt(request.getParameter("curso"));

            String nombre = request.getParameter("nombre");
            String descripcion = request.getParameter("descripcion");

            int orden = Integer.parseInt(request.getParameter("orden"));
            boolean estado = request.getParameter("estado") != null;

            // Validar datos
            if (idModulo <= 0
                    || idCiclo <= 0
                    || (curso < 1 || curso > 3)
                    || nombre == null
                    || nombre.trim().isEmpty()
                    || orden < 0) {

                response.sendRedirect(request.getContextPath()
                        + "/admin/modulos.jsp?idCiclo=" + idCiclo
                        + "&error=datos");
                return;
            }

            // Actualizar módulo
            boolean actualizado = new ModuloDAO().actualizar(
                    idModulo,
                    idCiclo,
                    curso,
                    nombre.trim(),
                    descripcion == null ? "" : descripcion.trim(),
                    orden,
                    estado,
                    request.getParameter("icono"),
                    request.getParameter("textoEnlace"),
                    request.getParameter("enlace")
            );

            String resultado = actualizado
                    ? "&modificado=1"
                    : "&error=guardar";

            response.sendRedirect(request.getContextPath()
                    + "/admin/modulos.jsp?idCiclo=" + idCiclo + resultado);

        } catch (NumberFormatException e) {

            response.sendRedirect(request.getContextPath()
                    + "/admin/modulos.jsp?idCiclo=" + idCiclo + "&error=datos");

        } catch (RuntimeException e) {

            getServletContext().log("Error al actualizar módulo", e);

            response.sendRedirect(request.getContextPath() + "/admin/modulos.jsp?idCiclo=" + idCiclo+ "&error=guardar");
        }
    }
}
