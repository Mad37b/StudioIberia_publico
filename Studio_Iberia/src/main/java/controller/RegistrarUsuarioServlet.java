package controller;

import dao.UsuarioDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/registrarUsuario")
public class RegistrarUsuarioServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        request.setCharacterEncoding("UTF-8");
        String nombre = request.getParameter("nombre");
        String correo = request.getParameter("correo");
        String password = request.getParameter("password");
        String confirmacion = request.getParameter("password2");
        if (nombre == null || correo == null || password == null || confirmacion == null
                || nombre.trim().length() < 3 || nombre.trim().length() > 100
                || !correo.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")
                || password.length() < 8 || !password.equals(confirmacion)) {
            response.sendRedirect(request.getContextPath() + "/login/registrar.html?error=datos");
            return;
        }
        try {
            boolean creado = new UsuarioDAO().registrarEstudiante(nombre.trim(), correo.trim().toLowerCase(), password);
            response.sendRedirect(request.getContextPath() + (creado
                    ? "/login/login.html?registro=ok"
                    : "/login/registrar.html?error=duplicado"));
        } catch (RuntimeException e) {
            log("Error al registrar estudiante", e);
            response.sendRedirect(request.getContextPath() + "/login/registrar.html?error=servidor");
        }
    }
}
