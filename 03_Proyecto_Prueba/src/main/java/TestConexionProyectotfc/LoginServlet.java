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
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/login6")
public class LoginServlet extends HttpServlet {

    private static final String URL = "jdbc:mysql://localhost:3306/proyectotfc?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASSWORD = "";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");

        String usuarioInput = req.getParameter("usuario");
        String passwordInput = req.getParameter("password");

        String sql = """
                SELECT u.Id_Usuario, u.nombre_Usuario, u.correo, u.telefono,
                       u.img_Perfil, t.NombreTipoUsuario
                FROM usuario u
                LEFT JOIN tipousuario t ON u.id_tipo_usuario = t.Id_tUsuario
                WHERE u.nombre_Usuario = ? AND u.contraseña = ?
                """;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
                 PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, usuarioInput);
                ps.setString(2, passwordInput);

                try (ResultSet rs = ps.executeQuery()) {
                    PrintWriter out = resp.getWriter();

                    if (rs.next()) {
                        HttpSession session = req.getSession(true);
                        session.setAttribute("idUsuario", rs.getInt("Id_Usuario"));
                        session.setAttribute("nombreUsuario", rs.getString("nombre_Usuario"));
                        session.setAttribute("correo", rs.getString("correo"));
                        session.setAttribute("tipoUsuario", rs.getString("NombreTipoUsuario"));

                        out.println("<h2>Sesión iniciada</h2>");
                        out.println("<p><strong>Usuario:</strong> " + session.getAttribute("nombreUsuario") + "</p>");
                        out.println("<p><strong>Tipo:</strong> " + session.getAttribute("tipoUsuario") + "</p>");
                        out.println("<p><strong>Correo:</strong> " + session.getAttribute("correo") + "</p>");
                        out.println("<p><strong>ID Sesión:</strong> " + session.getId() + "</p>");
                        out.println("<a href='perfil'>Ver perfil desde sesión</a> | <a href='logout'>Cerrar sesión</a>");
                    } else {
                        out.println("<h2>Credenciales incorrectas</h2>");
                        out.println("<p>Usuario o contraseña no válidos en <code>proyectotfc.usuario</code>.</p>");
                        out.println("<a href='login.html'>Volver a intentar</a>");
                    }
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new ServletException("Error en el login contra proyectotfc", e);
        }
    }
}