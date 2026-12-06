package controller;

import dao.UsuarioDAO;
import model.Usuario;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws IOException {

        Usuario usuario = new UsuarioDAO().login(
            request.getParameter("usuario"),
            request.getParameter("password")
        );

        if (usuario == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp?error=1");
            return;
        }

        HttpSession session = request.getSession(true);

        session.setAttribute("usuario", usuario);
        session.setAttribute("rol", usuario.getRol());

        response.sendRedirect(request.getContextPath() + "/admin/index.jsp");
    }
}