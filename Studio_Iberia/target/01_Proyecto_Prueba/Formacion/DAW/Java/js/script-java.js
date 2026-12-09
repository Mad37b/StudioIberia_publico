
/** Modal */
document.addEventListener("DOMContentLoaded", () => {
    const abrirMenu = document.getElementById("abrirMenu");
    const cerrarMenu = document.getElementById("cerrarMenu");
    const modalNav = document.getElementById("modalNav");

    // Abrir modal al hacer clic en el icono de hamburguesa
    abrirMenu.addEventListener("click", () => {
        modalNav.classList.add("activo");
    });

    // Cerrar modal al hacer clic en la 'X'
    cerrarMenu.addEventListener("click", () => {
        modalNav.classList.remove("activo");
    });

    // Extra: Cerrar la modal si el usuario hace clic fuera de la caja de contenido
    modalNav.addEventListener("click", (e) => {
        if (e.target === modalNav) {
            modalNav.classList.remove("activo");
        }
    });
});