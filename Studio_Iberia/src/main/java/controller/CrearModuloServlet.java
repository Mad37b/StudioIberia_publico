
package controller;

import dao.ModuloDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/crearModulo")
public class CrearModuloServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");


        HttpSession session = request.getSession(false);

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
            idCiclo = Integer.parseInt(request.getParameter("idCiclo"));

            int curso = Integer.parseInt(request.getParameter("curso"));
            String nombre = request.getParameter("nombre");
            String descripcion = request.getParameter("descripcion");
            int orden = Integer.parseInt(request.getParameter("orden"));

            // Validar datos
            if (idCiclo <= 0
                    || (curso < 1 || curso > 3)
                    || nombre == null
                    || nombre.trim().isEmpty()
                    || orden < 0) {

                response.sendRedirect(request.getContextPath()
                        + "/admin/modulos.jsp?idCiclo=" + idCiclo
                        + "&error=datos");
                return;
            }

            // Crear módulo
            boolean creado = new ModuloDAO().crear(
                    idCiclo,
                    curso,
                    nombre.trim(),
                    descripcion == null ? "" : descripcion.trim(),
                    orden,
                    request.getParameter("icono"),
                    request.getParameter("textoEnlace"),
                    request.getParameter("enlace")
            );

            String resultado = creado
                    ? "&creado=1"
                    : "&error=guardar";

            response.sendRedirect(request.getContextPath()
                    + "/admin/modulos.jsp?idCiclo=" + idCiclo
                    + resultado);

        } catch (NumberFormatException e) {

            response.sendRedirect(request.getContextPath()
                    + "/admin/modulos.jsp?idCiclo=" + idCiclo + "&error=datos");

        } catch (RuntimeException e) {

            getServletContext().log("Error al crear módulo", e);

            response.sendRedirect(request.getContextPath()
                    + "/admin/modulos.jsp?idCiclo=" + idCiclo
                    + "&error=guardar");
        }
    }
}
