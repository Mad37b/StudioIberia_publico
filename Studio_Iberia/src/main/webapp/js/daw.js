
/* ================================================================
   DATOS DEL CMS
   ================================================================ */

// Los módulos proceden exclusivamente de modulo.jsp.
// No se mantienen módulos escritos manualmente en este archivo.

const datosCMS = window.modulosDesdeBD || {};

const cursos = {
    1: Array.isArray(datosCMS[1]) ? datosCMS[1] : [],
    2: Array.isArray(datosCMS[2]) ? datosCMS[2] : [],
    3: Array.isArray(datosCMS[3]) ? datosCMS[3] : []
};


/* ================================================================
   CONFIGURACIÓN
   ================================================================ */

const MODULOS_POR_PAGINA = 6;

const pestañaActiva = document.querySelector(".curso-tab.activo");

let cursoActual = pestañaActiva
    ? Number(pestañaActiva.dataset.curso)
    : 1;

let paginaActual = 1;


/* ================================================================
   ELEMENTOS DEL DOM
   ================================================================ */

const grid = document.getElementById("modulos-grid");
const paginacion = document.getElementById("paginacion");

const infoTitulo = document.getElementById("info-titulo");
const infoDescripcion = document.getElementById("info-descripcion");
const infoSubtemas = document.getElementById("info-subtemas");
const infoTemario = document.getElementById("btn-temario");

const tabs = document.querySelectorAll(".curso-tab");


/* ================================================================
   RESOLVER RUTAS
   ================================================================ */

function resolverRuta(ruta) {
    if (!ruta) return "";

    if (/^https?:\/\//i.test(ruta)) {
        return ruta;
    }

    const contextPath = window.CONTEXT_PATH || "";

    if (ruta.startsWith("/")) {
        return contextPath + ruta;
    }

    return contextPath + "/" + ruta.replace(/^\.?\//, "");
}


/* ================================================================
   REPRESENTAR ICONOS
   ================================================================ */

function representarIcono(contenedor, valor) {
    const icono = String(valor || "").trim();

    if (!icono) {
        contenedor.textContent = "📘";
        return;
    }

    // Clases de Font Awesome.
    if (/^(fa-solid|fa-regular|fa-brands|fa-light|fa-thin|fa-duotone)\s+fa-[a-z0-9-]+(?:\s+fa-[a-z0-9-]+)*$/i.test(icono)|| /^fa-[a-z0-9-]+$/i.test(icono)) {

        const elemento = document.createElement("i");
        elemento.className = icono;
        contenedor.appendChild(elemento);
        return;
    }

    // Imágenes: URL, ruta absoluta o ruta relativa.
    if (/^(https?:\/\/|\/|\.\/|\.\.\/)/i.test(icono) || /\.(png|jpe?g|webp|gif|svg)(\?.*)?$/i.test(icono)) {

        const imagen = document.createElement("img");

        imagen.src = resolverRuta(icono);
        imagen.alt = "";
        imagen.className = "icono-ingles";

        contenedor.appendChild(imagen);
        return;
    }

    // Emoji, texto o abreviatura.
    contenedor.textContent = icono;
}


/* ================================================================
   CREAR TARJETA
   ================================================================ */

function crearTarjeta(modulo) {
    const tarjeta = document.createElement("article");
    tarjeta.classList.add("modulo-card");

    const titulo = document.createElement("h3");
    titulo.textContent = modulo.nombre || "Módulo sin nombre";

    const icono = document.createElement("div");
    icono.className = "modulo-icono";

    representarIcono(icono, modulo.icono);

    tarjeta.appendChild(titulo);
    tarjeta.appendChild(icono);

    tarjeta.addEventListener("click", function () {
        seleccionarModulo(modulo);

        document.querySelectorAll(".modulo-card").forEach(function (card) {
            card.classList.remove("seleccionado");
        });

        tarjeta.classList.add("seleccionado");
    });

    return tarjeta;
}


/* ================================================================
   MOSTRAR MÓDULOS
   ================================================================ */

function mostrarModulos() {
    if (!grid || !paginacion) {
        console.error("No se encuentran los elementos del listado de módulos.");
        return;
    }

    grid.innerHTML = "";
    paginacion.innerHTML = "";

    const modulos = cursos[cursoActual] || [];

    const totalPaginas = Math.ceil(
        modulos.length / MODULOS_POR_PAGINA
    );

    if (totalPaginas > 0 && paginaActual > totalPaginas) {
        paginaActual = totalPaginas;
    }

    const inicio = (paginaActual - 1) * MODULOS_POR_PAGINA;
    const fin = inicio + MODULOS_POR_PAGINA;

    const modulosPagina = modulos.slice(inicio, fin);

    // Crear las tarjetas recibidas del CMS.
    modulosPagina.forEach(function (modulo) {
        const tarjeta = crearTarjeta(modulo);
        grid.appendChild(tarjeta);
    });

    crearPaginacion(modulos.length);

    // Seleccionar automáticamente el primer módulo de la página.
    if (modulosPagina.length > 0) {
        seleccionarModulo(modulosPagina[0]);

        grid.querySelector(".modulo-card")
            ?.classList.add("seleccionado");
    } else {
        limpiarInformacionModulo();
    }
}


/* ================================================================
   SELECCIONAR MÓDULO
   ================================================================ */


/* ================================================================
   SELECCIONAR MÓDULO
   ================================================================ */


function seleccionarModulo(modulo) {
    if (!modulo) return;

    if (infoTitulo) {
        infoTitulo.textContent = modulo.nombre || "Módulo sin nombre";
    }

    if (infoDescripcion) {
        infoDescripcion.textContent =
            modulo.descripcion || "No hay descripción disponible.";
    }

    if (infoTemario) {
        const idModulo = Number(modulo.idModulo);

        if (Number.isInteger(idModulo) && idModulo > 0) {
            const contextPath = window.CONTEXT_PATH || "";

            infoTemario.href =
                contextPath + "/cliente/presentacion.jsp?idModulo=" + idModulo;

            infoTemario.textContent = "Ver módulo";
            infoTemario.style.display = "inline-flex";
        } else {
            infoTemario.href = "#";
            infoTemario.style.display = "none";

            console.error("Identificador de módulo no válido:", modulo);
        }
    }

    if (infoSubtemas) {
        infoSubtemas.innerHTML = "";

        const subtemas = Array.isArray(modulo.subtemas)
            ? modulo.subtemas
            : [];

        subtemas.forEach(function (subtema) {
            const li = document.createElement("li");
            li.textContent = subtema;
            infoSubtemas.appendChild(li);
        });
    }
}

/* ================================================================
   LIMPIAR INFORMACIÓN DEL MÓDULO
   ================================================================ */

function limpiarInformacionModulo() {
    if (infoTitulo) {
        infoTitulo.textContent = "Sin módulos disponibles";
    }

    if (infoDescripcion) {
        infoDescripcion.textContent =
            "Todavía no hay módulos registrados para este curso.";
    }

    if (infoSubtemas) {
        infoSubtemas.innerHTML = "";
    }

    if (infoTemario) {
        infoTemario.style.display = "none";
        infoTemario.href = "#";
    }
}


/* ================================================================
   PAGINACIÓN FRONTEND
   ================================================================ */

function crearPaginacion(totalModulos) {
    paginacion.innerHTML = "";

    const totalPaginas = Math.ceil(
        totalModulos / MODULOS_POR_PAGINA
    );

    // No mostrar paginación si no hace falta.
    if (totalPaginas <= 1) return;

    for (let i = 1; i <= totalPaginas; i++) {
        const boton = document.createElement("button");

        boton.textContent = i;

        if (i === paginaActual) {
            boton.classList.add("activo");
        }

        boton.addEventListener("click", function () {
            paginaActual = i;
            mostrarModulos();
        });

        paginacion.appendChild(boton);
    }
}


/* ================================================================
   CAMBIO DE CURSO
   ================================================================ */

tabs.forEach(function (tab) {
    tab.addEventListener("click", function () {

        tabs.forEach(function (elemento) {
            elemento.classList.remove("activo");
        });

        tab.classList.add("activo");

        cursoActual = Number(tab.dataset.curso);
        paginaActual = 1;

        mostrarModulos();
    });
});


/* ================================================================
   INICIALIZACIÓN
   ================================================================ */

mostrarModulos();
