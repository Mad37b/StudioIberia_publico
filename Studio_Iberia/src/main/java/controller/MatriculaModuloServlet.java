
package controller;

import dao.MatriculaModuloDAO;
import dao.ModuloDAO;
import model.Modulo;
import model.Usuario;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/matriculaModulo")
public class MatriculaModuloServlet extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String cp = request.getContextPath();

        // Comprobar sesión y rol.
        HttpSession session = request.getSession(false);

        Object objeto = session == null
                ? null
                : session.getAttribute("usuario");

        Object rol = session == null
                ? null
                : session.getAttribute("rol");

        if (!(objeto instanceof Usuario usuario)
                || !"Estudiante".equalsIgnoreCase(String.valueOf(rol))) {

            response.sendRedirect(cp + "/login/login.html");
            return;
        }

        // Recuperar identificadores.
        int idModulo;
        int idCurso;

        try {
            idModulo = Integer.parseInt(
                    request.getParameter("idModulo"));

            idCurso = Integer.parseInt(
                    request.getParameter("idCursoAcademico"));

        } catch (NumberFormatException e) {

            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Los identificadores del módulo o curso no son válidos."
            );
            return;
        }

        if (idModulo <= 0 || idCurso <= 0) {

            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Debes seleccionar un módulo y un curso académico."
            );
            return;
        }

        try {

            // Comprobar que el módulo existe y está activo.
            Modulo modulo = new ModuloDAO().obtenerModulo(idModulo);

            if (modulo == null || !modulo.isEstado()) {

                response.sendError(
                        HttpServletResponse.SC_NOT_FOUND,
                        "El módulo seleccionado no está disponible."
                );
                return;
            }

            // Registrar la matrícula específica del módulo.
            boolean resultado = new MatriculaModuloDAO().matricular(
                    usuario.getId(),
                    idModulo,
                    idCurso
            );

            if (resultado) {

                response.sendRedirect(
                        cp + "/cliente/presentacion.jsp"
                        + "?idModulo=" + idModulo
                        + "&idCursoAcademico=" + idCurso
                        + "&inscripcion=ok"
                );

            } else {

                response.sendRedirect(
                        cp + "/cliente/presentacion.jsp"
                        + "?idModulo=" + idModulo
                        + "&idCursoAcademico=" + idCurso
                        + "&inscripcion=error"
                );
            }

        } catch (RuntimeException e) {

            log("No se pudo registrar la matrícula del módulo.", e);

            response.sendRedirect(
                    cp + "/cliente/presentacion.jsp"
                    + "?idModulo=" + idModulo
                    + "&idCursoAcademico=" + idCurso
                    + "&inscripcion=error"
            );
        }
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        response.sendError(
                HttpServletResponse.SC_METHOD_NOT_ALLOWED,
                "La inscripción debe realizarse mediante POST."
        );
    }
}
