// Cambiar titulo de la pagina
window.onload = function () {

    const titulo = document.getElementById("titulo");
    const texto = document.getElementById("contenido-tema");

    // Botones de navegación
    const botonAnterior = document.getElementById("Anterior");
    const botonPaginaAnterior = document.getElementById("PaginaAnterior");
    const paginaActual = document.getElementById("PaginaActual");
    const botonPaginaSiguiente = document.getElementById("PaginaSiguiente");
    const botonSiguiente = document.getElementById("Siguiente");

    let i = 0; // Contador de temarios
    let pagina = 0; // Contador de páginas


    // ==========================================
    // CAMBIAR DE TEXTO POR BOTÓN
    // CARRUSEL DE DATOS
    // ==========================================

    // h1
    function mostrarTitulo(elemento) {

        const h1 = document.createElement("h1");

        h1.textContent = elemento.texto;

        texto.appendChild(h1);
    }


    // img
    function mostrarImagen(elemento) {

        const img = document.createElement("img");

        img.src = elemento.src;
        img.alt = "";

        texto.appendChild(img);
    }


    // h2
    function mostrarSubTitulo(elemento) {

        const subtitulo = document.createElement("h2");

        subtitulo.textContent = elemento.texto;

        texto.appendChild(subtitulo);
    }


    // span
    // De momento no lo necesitamos porque no es un tipo
    // definido en nuestro JSON.

    function mostrarEnlaceVideo(elemento) {

        const iframe = document.createElement("iframe");

        iframe.src = "https://www.youtube.com/watch?v=ZqGSg4b_cZA&t=21s";
        iframe.video = 640;
        iframe.title = "Java el Documental (2026)";
        texto.appendChild(iframe);
    }
    // p
    function mostrarParrafo(elemento) {

        const parrafo = document.createElement("p");

        parrafo.textContent = elemento.texto;

        texto.appendChild(parrafo);
    }


    // em
    // De momento no lo necesitamos porque no es un tipo
    // definido en nuestro JSON.


    // code
    function mostrarCodigoJava(elemento) {

        const codigoJava = document.createElement("code");

        codigoJava.textContent = elemento.codigo;

        texto.appendChild(codigoJava);
    }


    // ==========================================
    // DATOS
    // ==========================================

    let datos;


    // ==========================================
    // 1. FUNCIONES CONTENIDO
    // ==========================================

    function mostrarContenido() {

        // Título general del temario
        titulo.textContent = datos.temarios[i].titulo;

        // Limpiamos el contenido anterior
        texto.innerHTML = "";

        // Obtenemos el temario actual
        const temario = datos.temarios[i];

        // Obtenemos la página actual
        const paginaActual = temario.paginas[pagina];

        // Recorremos el contenido de la página
        paginaActual.contenido.forEach(elemento => {

            /*
            if (elemento.tipo === "Titulo") {
                mostrarTitulo(elemento);
            }
            */

            if (elemento.tipo === "subtitulo") {
                mostrarSubTitulo(elemento);
            }

            if (elemento.tipo === "Descripcion") {
                mostrarParrafo(elemento);
            }

            if (elemento.tipo === "imagen") {
                mostrarImagen(elemento);
            }

            if (elemento.tipo === "video") {
                mostrarEnlaceVideo(elemento);
            }

            if (elemento.tipo === "codigo") {
                mostrarCodigoJava(elemento);
            }

        });

        console.log("Temario:", i + 1);
        console.log("Página:", pagina + 1);
    }


    // ==========================================
    // 2. PAGINACIÓN
    //    INFORMACIÓN DE PÁGINA + BOTONES
    // ==========================================

    function actualizarPaginacion() {

        const temario = datos.temarios[i];

        // Número total de páginas
        const totalPaginas = temario.paginas.length;


        // --------------------------------------
        // INFORMACIÓN DE PÁGINA
        // --------------------------------------

        paginaActual.textContent =
            `${pagina + 1} de ${totalPaginas}`;


        // --------------------------------------
        // PÁGINA ANTERIOR
        // --------------------------------------

        if (pagina === 0) {

            botonPaginaAnterior.disabled = true;

        } else {

            botonPaginaAnterior.disabled = false;
        }


        // --------------------------------------
        // PÁGINA SIGUIENTE
        // --------------------------------------

        if (pagina === totalPaginas - 1) {

            botonPaginaSiguiente.disabled = true;

        } else {

            botonPaginaSiguiente.disabled = false;
        }


        // --------------------------------------
        // TEMARIO ANTERIOR
        // --------------------------------------

        if (i === 0) {

            botonAnterior.disabled = true;

            botonAnterior.textContent =
                "Temario anterior";

        } else {

            botonAnterior.disabled = false;

            botonAnterior.textContent =
                `Temario anterior: ${datos.temarios[i - 1].titulo}`;
        }


        // --------------------------------------
        // TEMARIO SIGUIENTE
        // --------------------------------------

        if (i === datos.temarios.length - 1) {

            botonSiguiente.disabled = true;

            botonSiguiente.textContent =
                "Temario siguiente";

        } else {

            botonSiguiente.disabled = false;

            botonSiguiente.textContent =
                `Temario siguiente: ${datos.temarios[i + 1].titulo}`;
        }
    }


    // ==========================================
    // 3. FUNCIONES DE PÁGINAS
    // ==========================================

    function paginaAnterior() {

        if (pagina > 0) {

            pagina--;

            mostrarContenido();
            actualizarPaginacion();
        }
    }


    function paginaSiguiente() {

        const totalPaginas =
            datos.temarios[i].paginas.length;

        if (pagina < totalPaginas - 1) {

            pagina++;

            mostrarContenido();
            actualizarPaginacion();
        }
    }


    // ==========================================
    // 4. CARRUSEL DE TEMARIOS
    // ==========================================

    function sigContenido() {

        if (i < datos.temarios.length - 1) {

            i++;

            // Al cambiar de temario volvemos a la página 1
            pagina = 0;

        } else {

            i = datos.temarios.length - 1;
        }

        mostrarContenido();
        actualizarPaginacion();
    }


    function antContenido() {

        if (i > 0) {

            i--;

            // Al cambiar de temario volvemos a la página 1
            pagina = 0;

        } else {

            i = 0;
        }

        mostrarContenido();
        actualizarPaginacion();
    }


    // ==========================================
    // 5. IMPRIMIR JSON
    // ==========================================

    function imprimirJson() {

        console.log(datos);
    }


    // ==========================================
    // 6. EVENTOS
    // ==========================================

    // Cambiar de temario
    botonAnterior.addEventListener("click", antContenido);
    botonSiguiente.addEventListener("click", sigContenido);

    // Cambiar de página
    botonPaginaAnterior.addEventListener("click", paginaAnterior);
    botonPaginaSiguiente.addEventListener("click", paginaSiguiente);


    // ==========================================
    // 7. CARGAR JSON
    // ==========================================

    fetch("js/contenido.json")

        .then(respuesta => respuesta.json())

        .then(json => {

            datos = json;

            mostrarContenido();
            actualizarPaginacion();

            imprimirJson();

        })

        .catch(error => {

            console.error("Error al cargar el JSON:", error);

        });

};