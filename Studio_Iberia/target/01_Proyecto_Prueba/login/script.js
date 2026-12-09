document.addEventListener("DOMContentLoaded", () => {
    const params = new URLSearchParams(window.location.search);
    const loginMessage = document.getElementById("mensaje-acceso");
    if (loginMessage) {
        if (params.get("registro") === "ok") loginMessage.textContent = "Cuenta creada correctamente. Ya puedes iniciar sesión.";
        else if (params.get("error") === "1") loginMessage.textContent = "Usuario o contraseña incorrectos.";
        else if (params.get("error") === "rol") loginMessage.textContent = "Esta zona es exclusiva para estudiantes.";
        else if (params.get("error") === "datos") loginMessage.textContent = "Completa todos los campos.";
    }
    const registerMessage = document.getElementById("mensaje-registro");
    if (registerMessage) {
        if (params.get("error") === "datos") registerMessage.textContent = "Revisa los datos: nombre de al menos 3 caracteres, correo válido y contraseña de 8 o más caracteres coincidente.";
        else if (params.get("error") === "duplicado") registerMessage.textContent = "Ese correo ya está registrado.";
        else if (params.get("error") === "servidor") registerMessage.textContent = "No se pudo completar el registro. Inténtalo más tarde.";
    }
    const ver = document.getElementById("ver-pass");
    const password = document.getElementById("password");
    if (ver && password) ver.addEventListener("change", () => { password.type = ver.checked ? "text" : "password"; });
    const form = document.querySelector("form");
    if (form && form.querySelector("#password2")) {
        form.addEventListener("submit", event => {
            const p1 = form.querySelector("#password").value;
            const p2 = form.querySelector("#password2").value;
            if (p1 !== p2) { event.preventDefault(); registerMessage.textContent = "Las contraseñas no coinciden."; }
        });
    }
});
