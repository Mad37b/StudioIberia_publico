
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if (session.getAttribute("usuario") == null
            || (!"SuperAdministrador".equals(session.getAttribute("rol"))
            && !"Administrador".equals(session.getAttribute("rol")))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Configuración | Studio Iberia</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
        <script src="${pageContext.request.contextPath}/js/admin.js" defer></script>
    </head>
    <body>
        <div class="admin-layout">

            <aside class="sidebar">
                <div class="logo">Studio Iberia</div>
                <nav>
                    <a class="" href="index.jsp">🏠 Inicio</a>
                    <a class="" href="usuarios.jsp">👥 Usuarios</a>
                    <a class="" href="ramas.jsp">🎓 Educación</a>
                    <a class="" href="ciclos.jsp">🧩 Ciclos</a>
                    <a class="" href="cursos.jsp">📅 Cursos académicos</a>
                    <a class="" href="ciclos.jsp">📚 Módulos</a>
                    <a class="" href="contenido.jsp">📄 Contenido</a>
                    <a class="active" href="configuracion.jsp">⚙️ Configuración</a>
                </nav>
                <div class="bottom">
                    <button id="themeBtn">🌙 Modo oscuro</button>
                    <a href="${pageContext.request.contextPath}/logout">🚪 Cerrar sesión</a>
                </div>
            </aside>

            <main class="content">
                <header>
                    <div>
                        <small>ADMINISTRACIÓN</small>
                        <h1>Configuración</h1>
                        <p>Administración general de Studio Iberia</p>
                    </div>
                </header>

                <section class="panel">
                    <div class="panel-header">
                        <div>
                            <h2>Información de la plataforma</h2>
                            <p>Datos generales de Studio Iberia.</p>
                        </div>
                    </div>
                    <div class="config-info">
                        <div>
                            <label>Nombre de la plataforma</label>
                            <p>Studio Iberia</p>
                        </div>
                        <div>
                            <label>Tipo de plataforma</label>
                            <p>Formación y recursos educativos</p>
                        </div>
                        <div>
                            <label>Área de administración</label>
                            <p>Panel privado de gestión</p>
                        </div>
                    </div>
                </section>

                <section class="panel">
                    <div class="panel-header">
                        <div>
                            <h2>Preferencias</h2>
                            <p>Opciones generales de funcionamiento.</p>
                        </div>
                    </div>
                    <div class="config-info">
                        <div>
                            <label>Idioma</label>
                            <p>Español</p>
                        </div>
                        <div>
                            <label>Apariencia</label>
                            <p>Modo claro / modo oscuro</p>
                        </div>
                    </div>
                </section>

                <section class="panel">
                    <div class="panel-header">
                        <div>
                            <h2>Administración y acceso</h2>
                            <p>Información sobre el acceso al panel privado.</p>
                        </div>
                    </div>
                    <div class="config-info">
                        <div>
                            <label>Usuario conectado</label>
                            <p><%= session.getAttribute("usuario") instanceof model.Usuario
                    ? ((model.Usuario) session.getAttribute("usuario")).getNombre()
                    : "Usuario"%></p>
                        </div>
                        <div>
                            <label>Rol actual</label>
                            <p><%= session.getAttribute("rol")%></p>
                        </div>
                        <div>
                            <label>Sesión</label>
                            <p>Activa</p>
                        </div>
                    </div>
                </section>
            </main>
        </div>
    </body>
</html>
