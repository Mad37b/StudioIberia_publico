
package controller;

import dao.ModuloDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/eliminarModulo")
public class EliminarModuloServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");


        var session = request.getSession(false);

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

            if (idModulo <= 0 || idCiclo <= 0) {
                response.sendRedirect(request.getContextPath()
                        + "/admin/modulos.jsp?idCiclo=" + idCiclo + "&error=datos");
                return;
            }

            boolean eliminado = new ModuloDAO().eliminar(idModulo, idCiclo);

            String resultado = eliminado
                    ? "&eliminado=1"
                    : "&error=eliminar";

            response.sendRedirect(request.getContextPath()
                    + "/admin/modulos.jsp?idCiclo=" + idCiclo + resultado);

        } catch (NumberFormatException e) {

            response.sendRedirect(request.getContextPath()
                    + "/admin/modulos.jsp?idCiclo=" + idCiclo + "&error=datos");

        } catch (RuntimeException e) {

            getServletContext().log("Error al eliminar módulo", e);

            response.sendRedirect(request.getContextPath()
                    + "/admin/modulos.jsp?idCiclo=" + idCiclo + "&error=eliminar");
        }
    }
}
