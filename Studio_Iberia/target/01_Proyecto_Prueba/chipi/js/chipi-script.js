/* ==========================================================
   chipi-script.js
   Interacción inicial del prototipo de Chipi.
   Esta versión no conecta todavía con el backend ni con una IA.
   ========================================================== */

document.addEventListener("DOMContentLoaded", function () {
    const texto = document.getElementById("texto");
    const botonAnterior = document.getElementById("anterior");
    const botonSiguiente = document.getElementById("siguiente");
    const botonReiniciar = document.getElementById("reiniciar");
    const botonVoz = document.getElementById("voz");
    const progreso = document.getElementById("progreso");
    const estadoVoz = document.getElementById("estado-voz");

    if (!texto || !botonAnterior || !botonSiguiente) {
        console.error("Chipi: no se han encontrado los elementos necesarios del HTML.");
        return;
    }

    // Mensajes provisionales de bienvenida para probar la interfaz.
    // El contenido didáctico se incorporará cuando se defina el JSON de lecciones.
    const mensajes = [
        "¡Hola! Soy Chipi, el asistente educativo de Studio Iberia.",
        "Estoy aquí para acompañarte mientras aprendes Formación Profesional y desarrollo de aplicaciones.",
        "Podremos recorrer lecciones, repasar conceptos y resolver dudas. Poco a poco iremos incorporando esas funciones.",
        "De momento, esta es mi primera versión. ¡Vamos paso a paso!"
    ];

    let indice = 0;
    let vozActiva = false;

    function detenerVoz() {
        if ("speechSynthesis" in window) {
            window.speechSynthesis.cancel();
        }
    }

    function leerMensaje() {
        if (!vozActiva || !("speechSynthesis" in window)) return;

        detenerVoz();
        const lectura = new SpeechSynthesisUtterance(mensajes[indice]);
        lectura.lang = "es-ES";
        lectura.rate = 1;
        window.speechSynthesis.speak(lectura);
    }

    function mostrarMensaje() {
        texto.textContent = mensajes[indice];
        progreso.textContent = (indice + 1) + " / " + mensajes.length;
        botonAnterior.disabled = indice === 0;
        botonSiguiente.disabled = indice === mensajes.length - 1;
        leerMensaje();
    }

    botonAnterior.addEventListener("click", function () {
        if (indice > 0) {
            indice--;
            mostrarMensaje();
        }
    });

    botonSiguiente.addEventListener("click", function () {
        if (indice < mensajes.length - 1) {
            indice++;
            mostrarMensaje();
        }
    });

    botonReiniciar.addEventListener("click", function () {
        indice = 0;
        mostrarMensaje();
    });

    botonVoz.addEventListener("click", function () {
        if (!("speechSynthesis" in window)) {
            estadoVoz.textContent = "Este navegador no permite la lectura por voz.";
            botonVoz.disabled = true;
            return;
        }

        vozActiva = !vozActiva;
        botonVoz.setAttribute("aria-pressed", String(vozActiva));
        botonVoz.textContent = vozActiva ? "Desactivar lectura en voz alta" : "Activar lectura en voz alta";
        estadoVoz.textContent = vozActiva
            ? "La lectura por voz está activada."
            : "La lectura por voz está desactivada.";

        if (vozActiva) {
            leerMensaje();
        } else {
            detenerVoz();
        }
    });

    window.addEventListener("beforeunload", detenerVoz);
    mostrarMensaje();
});
