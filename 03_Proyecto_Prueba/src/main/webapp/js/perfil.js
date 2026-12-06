const botones = document.querySelectorAll('.nav-segundario-perfil [data-panel]');
const paneles = document.querySelectorAll('.panel-seccion');

botones.forEach((boton) => {
    boton.addEventListener('click', () => {
        const destinoId = boton.dataset.panel;

        // Ocultar todos los paneles
        paneles.forEach((panel) => panel.classList.add('oculto'));

        // Mostrar solo el panel pulsado
        const panelActivo = document.getElementById(destinoId);
        if (panelActivo) {
            panelActivo.classList.remove('oculto');
        }

        // Actualizar estado visual del botón activo
        botones.forEach((b) => b.classList.remove('activo'));
        boton.classList.add('activo');
    });
});