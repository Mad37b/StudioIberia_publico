<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% String cp = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Studio Iberia | Bienvenido</title>
    <link rel="stylesheet" href="<%= cp %>/css/css-fuentes.css">
    <link rel="stylesheet" href="<%= cp %>/css/css-general.css">
    <style>
        *{box-sizing:border-box}
        body{min-height:100vh;margin:0;display:flex;flex-direction:column;background:linear-gradient(135deg,#101827,#1d3554);color:#fff;font-family:inherit}
        .bienvenida{width:min(1100px,92%);margin:auto;padding:3rem 0}
        .marca{text-align:center;margin-bottom:2.5rem}
        .marca img{width:min(230px,55vw);height:auto;object-fit:contain}
        .marca h1{margin:.8rem 0 .4rem;font-size:clamp(2rem,4vw,3rem)}
        .marca p{max-width:680px;margin:auto;color:#d7e2ef;line-height:1.6}
        .accesos{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:1.5rem}
        .acceso{display:flex;flex-direction:column;justify-content:space-between;gap:1.2rem;padding:2rem;border:1px solid rgba(255,255,255,.2);border-radius:20px;background:rgba(255,255,255,.09);box-shadow:0 16px 40px rgba(0,0,0,.18);backdrop-filter:blur(8px)}
        .acceso h2{margin:0 0 .5rem;font-size:1.6rem}
        .acceso p{margin:0;color:#d7e2ef;line-height:1.6}
        .acceso a{display:inline-flex;align-self:flex-start;align-items:center;justify-content:center;padding:.85rem 1.3rem;border-radius:10px;background:#fff;color:#15243a;text-decoration:none;font-weight:700;transition:transform .2s,background .2s}
        .acceso a:hover{transform:translateY(-2px);background:#dcecff}
        footer{text-align:center;padding:1.2rem;color:#c1ccda;font-size:.9rem}
        @media(max-width:680px){.accesos{grid-template-columns:1fr}.bienvenida{padding:2rem 0}.acceso{padding:1.5rem}}
    </style>
</head>
<body>
    <main class="bienvenida">
        <header class="marca">
            <img src="<%= cp %>/img/StudioIberia2.png" alt="Logotipo de Studio Iberia">
            <h1>Bienvenido a Studio Iberia</h1>
            <p>Un espacio para aprender, reforzar conocimientos y descubrir proyectos de formación, cultura y tecnología.</p>
        </header>
        <section class="accesos" aria-label="Áreas de acceso">
            <article class="acceso">
                <div>
                    <h2>Parte pública</h2>
                    <p>Explora los contenidos, conoce nuestra propuesta formativa y accede a los recursos abiertos de Studio Iberia.</p>
                </div>
                <a href="<%= cp %>/principal.html">Entrar en la parte pública</a>
            </article>
            <article class="acceso">
                <div>
                    <h2>Parte privada</h2>
                    <p>Accede a tu cuenta, consulta tus matrículas y continúa tu formación. El personal autorizado puede gestionar la plataforma.</p>
                </div>
                <a href="<%= cp %>/login.jsp">Entrar en la parte privada</a>
            </article>
        </section>
    </main>
    <footer>Studio Iberia · Educación, ocio y divulgación cultural</footer>
</body>
</html>
