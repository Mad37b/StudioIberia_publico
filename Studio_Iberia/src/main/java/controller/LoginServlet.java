package controller;

import dao.UsuarioDAO;
import model.Usuario;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
// Login de administradores
@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        request.setCharacterEncoding("UTF-8");
        String identificador = request.getParameter("usuario");
        String password = request.getParameter("password");

        if (identificador == null || identificador.isBlank()
                || password == null || password.isBlank()) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=datos");
            return;
        }

        Usuario usuario = new UsuarioDAO().login(identificador.trim(), password);
        if (usuario == null || !("SuperAdministrador".equals(usuario.getRol())
                || "Administrador".equals(usuario.getRol()))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=1");
            return;
        }

        HttpSession anterior = request.getSession(false);
        if (anterior != null) {
            anterior.invalidate();
        }

        usuario.setPassword(null);
        HttpSession session = request.getSession(true);
        session.setAttribute("usuario", usuario);
        session.setAttribute("rol", usuario.getRol());
        session.setMaxInactiveInterval(30 * 60);
        response.sendRedirect(request.getContextPath() + "/admin/index.jsp");
    }
}
