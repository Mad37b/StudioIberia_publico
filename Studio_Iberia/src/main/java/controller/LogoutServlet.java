package controller;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        Object rol = session == null ? null : session.getAttribute("rol");
        boolean estudiante = "Estudiante".equalsIgnoreCase(String.valueOf(rol));
        if (session != null) session.invalidate();
        String destino = estudiante ? "/login/login.html" : "/login.jsp";
        response.sendRedirect(request.getContextPath() + destino);
    }
}
