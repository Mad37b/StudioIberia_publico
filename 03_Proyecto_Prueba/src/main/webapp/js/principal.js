document.addEventListener("DOMContentLoaded", () => {
    
    // ================= 1. ACTIVAR MODAL =================
    const botonChipi = document.getElementById("boton-modal");
    const cerrar = document.getElementById("quitar-modal");
    const modal = document.getElementById("mi-modal");

    function abrirModales() {
        if (modal) modal.classList.replace("modal-desactivada", "modal-activada");
    }

    if (botonChipi) {
        botonChipi.addEventListener("click", abrirModales);
    }

    function cerrarModales(event) {
        event.stopPropagation();
        if (modal) modal.classList.replace("modal-activada", "modal-desactivada");
    }

    if (cerrar) {
        cerrar.addEventListener("click", cerrarModales);
    }


    // ================= 2. CARRUSEL Y CONTENIDO =================
    const botonIzq = document.getElementById("Anterior");
    const botonDcha = document.getElementById("Siguiente");
    const imagenes = document.querySelectorAll(".contenedorImagenes img");
    let i = 0;

    const encabezado = document.getElementById("encabezado");
    const texto = document.getElementById("texto");
    const contenido = document.getElementById("cajaEnlace"); // Contenedor del botón

    const arrayH1 = [
        "Link Engine", 
        "Formación DAW", 
        "Descubre el Proyecto", 
        "Motor Gráfico", 
        "Cultura y Divulgación"
    ];

    const textoAñadir = [
        "texto 1: Aquí verás cómo se hace un motor gráfico desde cero y qué lenguajes de programación se necesitan.",
        "texto 2: Aprende con documentación en español, de forma dinámica, práctica y mucho más sencilla.",
        "texto 3: Descubre todo lo que tenemos que enseñar y aprender juntos en este viaje tecnológico.",
        "texto 4: Manual paso a paso y guías prácticas para empezar a desarrollar tus propios motores gráficos.",
        "texto 5: Desarrollaremos cultura tecnológica por nuestros propios medios para divulgarla a todo el mundo."
    ];

    // Un botón por cada posición (alineado con los arrays anteriores)
    const añadirBotones = [
        { id: "enlace-motor", texto: "Entiende desde cero", accion: "motor", clase: "btn-enlace" },
        { id: "enlace-formacion", texto: "Entra en DAW", accion: "daw", clase: "btn-enlace" },
        { id: "enlace-cultura", texto: "Vista rápida", accion: "modal", clase: "btn-enlace" },
        { id: "favorito", texto: "Guardar", accion: "favorito", clase: "btn-enlace" },
        { id: "enlace-chipi", texto: "Conoce a Chipi", accion: "chipi", clase: "btn-enlace" }
    ];

    // ================= 3. FUNCIÓN PARA ACTUALIZAR TODO (IMAGEN, TEXTO Y BOTÓN) =================
function actualizarCarrusel() {
        if (imagenes.length === 0) return;

        // 1. Cambiar la imagen activa
        imagenes.forEach(img => img.classList.remove("active"));
        imagenes[i].classList.add("active");

        // 2. Actualizar el título y el párrafo (asegúrate de que los IDs en tu HTML coincidan)
        if (encabezado) {
            encabezado.textContent = arrayH1[i];
        }
        
        if (texto) {
            texto.textContent = textoAñadir[i];
        }

        // 3. Actualizar el botón correspondiente al slide actual
            if (contenido) {
            // Buscamos si ya hay un botón dentro y lo borramos antes de poner el nuevo
            let botonViejo = contenido.querySelector("button");
            if (botonViejo) {
                botonViejo.remove();
            }

            let btnData = añadirBotones[i]; 
            let boton = document.createElement("button");
            boton.id = btnData.id;
            boton.className = btnData.clase;
            boton.textContent = btnData.texto;

            boton.addEventListener("click", () => {
                console.log(`Acción ejecutada (${btnData.id}): ${btnData.accion}`);
            });

            contenido.appendChild(boton);
        }
    }

    // ================= 4. MOVER IMÁGENES =================
    function moverImagenes(direccion) {
        if (direccion === 'derecha') {
            i++;
            if (i >= imagenes.length) {
                i = 0;
            }
        } else if (direccion === 'izquierda') {
            i--;
            if (i < 0) {
                i = imagenes.length - 1;
            }
        }

        actualizarCarrusel();
    }

    if (botonIzq) {
        botonIzq.addEventListener("click", () => moverImagenes("izquierda"));
    }
    if (botonDcha) {
        botonDcha.addEventListener("click", () => moverImagenes("derecha"));
    }
    // Inicializar la primera slide al cargar la página
    actualizarCarrusel();

});