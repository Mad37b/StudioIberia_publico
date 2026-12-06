<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <link href="css/css-general.css" rel="stylesheet">
        <link href="css/css-index.css" rel="stylesheet">
        <link href="css/css-fuentes.css" rel="stylesheet">
        <title>Studio Iberia - Index Backend</title>
    </head>
    <body>

        <main>
            <h1>Studio Iberia</h1>

            <div class="indexPadre">

                <div class="indexHijo">
                    <p>Página privada</p>
                    <a href="${pageContext.request.contextPath}/login.jsp">Acceder</a>
                    <p>Página pública</p>
                    <a href="${pageContext.request.contextPath}/principal.html">Acceder</a>

                </div>
            </div>



        </main>

        <footer></footer>

    </body>
</html>