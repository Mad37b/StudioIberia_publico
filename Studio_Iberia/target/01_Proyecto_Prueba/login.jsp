
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Anton&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/login.css" rel="stylesheet">
    <title>Administración — Studio Iberia</title>
</head>
<body>
    <main class="LoginPadre">
        
            <%@ page import="java.sql.Connection" %>
             <%@ page import="java.sql.*" %>
            <%@ page import="util.ConexionBD" %>

            <%
    try (Connection conexion = ConexionBD.getConexion()) {
        out.println("<h1>Conexión establecida</h1>");
    } catch (SQLException e) {
        out.println("<h1>Error de conexión</h1>");
    }
%>

        <section class="LoginHijo">
            <div class="formulario">
                <span class="etiqueta-login">STUDIO IBERIA • ADMINISTRACIÓN PRIVADA</span>
                <h1>Inicia Sesión</h1>
                <p class="subtitulo-login">Acceso exclusivo al panel de administración de Studio Iberia.</p>

                <% if (request.getParameter("error") != null) { %>
                    <div class="error">Usuario o contraseña incorrectos.</div>
                <% } %>

                <form action="${pageContext.request.contextPath}/login" method="post">
                    <div class="campo-form">
                        <label for="usuario">Usuario o correo</label>
                        <input id="usuario" name="usuario" type="text" placeholder="Nombre de usuario o correo" autocomplete="username" required>
                    </div>

                    <div class="campo-form">
                        <label for="password">Contraseña</label>
                        <input id="password" name="password" type="password" placeholder="Contraseña" autocomplete="current-password" required>
                    </div>

                    <div class="ver-password">
                        <input id="ver-pass" type="checkbox">
                        <label for="ver-pass">Ver contraseña</label>
                    </div>

                    <div class="acciones-form">
                        <input id="enviar" type="submit" value="Acceder al CMS">
                        <input id="recuperar" type="button" name="recuperarContraseña" value="Recuperar contraseña">
                    </div>
                </form>
            </div>
        </section>
    </main>
</body>
</html>
