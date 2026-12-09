document.addEventListener("DOMContentLoaded", function () {
    const button = document.getElementById("themeBtn");
    if (!button) return;

    if (localStorage.getItem("studio-theme") === "dark") {
        document.body.classList.add("dark");
        button.textContent = "☀️ Modo claro";
    }

    button.addEventListener("click", function () {
        document.body.classList.toggle("dark");

        const dark = document.body.classList.contains("dark");
        localStorage.setItem("studio-theme", dark ? "dark" : "light");

        button.textContent = dark
            ? "☀️ Modo claro"
            : "🌙 Modo oscuro";
    });
});