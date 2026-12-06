/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package TestConexionProyectotfc;

/**
 *
 * @author Ulises III
 */
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/perfil6")
public class PerfilServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        resp.setContentType("text/html;charset=UTF-8");
        HttpSession session = req.getSession(false);
        PrintWriter out = resp.getWriter();

        if (session == null || session.getAttribute("nombreUsuario") == null) {
            out.println("<h2>No hay sesión activa</h2>");
            out.println("<a href='login.html'>Iniciar sesión</a>");
            return;
        }

        out.println("<h2>Perfil en sesión</h2>");
        out.println("<p>ID Usuario: " + session.getAttribute("idUsuario") + "</p>");
        out.println("<p>Usuario: " + session.getAttribute("nombreUsuario") + "</p>");
        out.println("<p>Tipo: " + session.getAttribute("tipoUsuario") + "</p>");
        out.println("<a href='logout'>Cerrar sesión</a>");
    }
}
