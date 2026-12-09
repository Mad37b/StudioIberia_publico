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

// Login de Usuarios a través de cliente

@WebServlet("/loginUsuario")
public class LoginClienteServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String identificador = request.getParameter("usuario");
        String password = request.getParameter("password");

        // Comprobar que se han recibido los datos
        if (identificador == null || identificador.isBlank() || password == null || password.isBlank()) {

            response.sendRedirect(
                    request.getContextPath() + "/login/login.html?error=datos");
            return;
        }

        // Buscar usuario en la base de datos
        Usuario usuario = new UsuarioDAO().login(
                identificador.trim(),
                password
        );

        // Comprobar credenciales
        if (usuario == null) {
            response.sendRedirect(request.getContextPath() + "/login/login.html?error=1");
            return;
        }

        // Permitir exclusivamente el acceso a estudiantes
        if (!"Estudiante".equalsIgnoreCase(usuario.getRol())) {

            response.sendRedirect(request.getContextPath() + "/login/login.html?error=rol");
            return;
        }

        // Crear una sesión nueva
        HttpSession sesionAnterior = request.getSession(false);

        if (sesionAnterior != null) {
            sesionAnterior.invalidate();
        }

        HttpSession session = request.getSession(true);

        // No conservar la contraseña en el objeto de sesión
        usuario.setPassword(null);

        session.setAttribute("usuario", usuario);
        session.setAttribute("rol", usuario.getRol());

        // Tiempo máximo de inactividad: 30 minutos
        session.setMaxInactiveInterval(30 * 60);

        // Acceso al perfil del estudiante
        response.sendRedirect(request.getContextPath() + "/principal.jsp"
        );
    }
}
