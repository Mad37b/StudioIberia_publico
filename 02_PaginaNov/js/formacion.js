/* ================================================================
   DATOS DE FORMACIÓN
   ================================================================ */

const formacion = {

    medio: {

        nivel: "GRADO MEDIO",

        titulo:
            "Sistemas Microinformáticos y Redes",

        ciclos: [

            {
                titulo:
                    "Sistemas Microinformáticos y Redes",

                descripcion:
                    "Montaje y mantenimiento de equipos, sistemas operativos, redes locales, seguridad y servicios de red."
            }

        ]

    },


    superior: {

        nivel: "GRADO SUPERIOR",

        titulo:
            "Desarrollo y Sistemas",

        ciclos: [

            {
                titulo:
                    "Administración de Sistemas Informáticos en Red",

                descripcion:
                    "Administración de sistemas, redes, servicios, bases de datos y seguridad.",
                bloqueado: true
            },

            {
                titulo:
                    "Desarrollo de Aplicaciones Multiplataforma",

                descripcion:
                    "Desarrollo de aplicaciones para diferentes plataformas y dispositivos.",
                bloqueado: true
            },

            {
                titulo:
                    "Desarrollo de Aplicaciones Web",

                descripcion:
                    "Desarrollo frontend, backend, bases de datos, despliegue y aplicaciones web.",
                url: "/Formación/DAW/DAW copy.html"
            }

        ]

    },


    especializacion: {

        nivel:
            "ESPECIALIZACIÓN / MÁSTER FP",

        titulo:
            "Cursos de Especialización",

        ciclos: [

            {
                titulo:
                    "Inteligencia Artificial y Big Data",

                descripcion:
                    "Modelos de inteligencia artificial, aprendizaje automático, programación de IA y Big Data."
            },

            {
                titulo:
                    "Desarrollo de Videojuegos y Realidad Virtual",

                descripcion:
                    "Programación de videojuegos, motores, diseño 2D/3D, realidad virtual y aumentada."
            },

            {
                titulo:
                    "Ciberseguridad",

                descripcion:
                    "Especialización avanzada orientada a la seguridad de sistemas y redes."
            }

        ]

    }

};


/* ================================================================
   ELEMENTOS
   ================================================================ */

const tarjetasRama =
    document.querySelectorAll(".rama-card");

const contenidoRama =
    document.getElementById("contenido-rama");

const ramaEtiqueta =
    document.getElementById("rama-etiqueta");

const ramaTitulo =
    document.getElementById("rama-titulo");

const ciclosGrid =
    document.getElementById("ciclos-grid");

const cerrarRama =
    document.getElementById("cerrar-rama");


/* ================================================================
   ABRIR RAMA
   ================================================================ */

function abrirRama(tipo) {

    const rama =
        formacion[tipo];

    ramaEtiqueta.textContent =
        rama.nivel;

    ramaTitulo.textContent =
        rama.titulo;

    ciclosGrid.innerHTML = "";


    rama.ciclos.forEach(ciclo => {

        const tarjeta = document.createElement("article");

        tarjeta.classList.add("ciclo-card");

        if (ciclo.bloqueado) {
            tarjeta.classList.add("bloqueado");
        }

        if (ciclo.url) {
            tarjeta.onclick = () => {
                window.location.href = ciclo.url;
            };
        }


        tarjeta.innerHTML = `

            <span class="nivel">
                ${rama.nivel}
            </span>

            <h3>
                ${ciclo.titulo}
            </h3>

            <p>
                ${ciclo.descripcion}
            </p>

        `;


        ciclosGrid.appendChild(tarjeta);

    });

    contenidoRama.classList.add("visible");


    contenidoRama.scrollIntoView({
        behavior: "smooth",
        block: "start"
    });

}


/* ================================================================
   CLIC EN LAS TRES TARJETAS
   ================================================================ */

tarjetasRama.forEach(tarjeta => {

    tarjeta.addEventListener("click", () => {

        abrirRama(
            tarjeta.dataset.rama
        );

    });

});


/* ================================================================
   CERRAR
   ================================================================ */

cerrarRama.addEventListener("click", () => {

    contenidoRama.classList.remove("visible");

});