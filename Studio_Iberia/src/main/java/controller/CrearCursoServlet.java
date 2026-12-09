package controller;

import dao.CursoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/crearCurso")
public class CrearCursoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        if (request.getSession(false) == null
                || request.getSession(false).getAttribute("usuario") == null
                || (!"SuperAdministrador".equals(request.getSession(false).getAttribute("rol"))
                && !"Administrador".equals(request.getSession(false).getAttribute("rol")))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            int idCiclo = Integer.parseInt(request.getParameter("idCiclo"));
            String nombreParametro = request.getParameter("nombre");
            String nombre = nombreParametro == null ? "" : nombreParametro.trim();
            if (idCiclo <= 0) throw new IllegalArgumentException("Ciclo no válido");
            String fechaInicio = request.getParameter("fechaInicio");
            String fechaFin = request.getParameter("fechaFin");
            boolean activo = request.getParameter("activo") != null;

            if (nombre.isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/admin/nuevo-curso.jsp?error=datos");
                return;
            }

            boolean creado = new CursoDAO().crear(
                    idCiclo, nombre, fechaInicio, fechaFin, activo
            );

            if (creado) {
                response.sendRedirect(request.getContextPath() + "/admin/cursos.jsp?creado=1");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/nuevo-curso.jsp?error=duplicado");
            }

        } catch (IllegalArgumentException e) {
            response.sendRedirect(request.getContextPath() + "/admin/nuevo-curso.jsp?error=datos");
        } catch (RuntimeException e) {
            getServletContext().log("Error al crear el curso académico", e);
            response.sendRedirect(request.getContextPath() + "/admin/nuevo-curso.jsp?error=guardar");
        }
    }
}
