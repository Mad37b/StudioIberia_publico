/* ================================================================
   DATOS DE FORMACIÓN
   ================================================================ */

const cursos = {

  1: [

    {
      nombre: "Sistemas Informáticos",
      icono: "🖥️",
      descripcion:
        "Administración de sistemas operativos, redes y configuración de equipos informáticos.",
      subtemas: [
        "Sistemas operativos",
        "Redes",
        "Configuración de equipos",
        "Seguridad informática"
      ]
    },

    {
      nombre: "Bases de Datos",
      icono: "🗄️",
      descripcion:
        "Diseño, creación y consulta de bases de datos relacionales y no relacionales.",
      subtemas: [
        "Bases de datos relacionales",
        "SQL",
        "Modelado de datos",
        "Bases de datos NoSQL"
      ]
    },

    {
      nombre: "Programación",
      icono: "<img class='icono-ingles' src='/img/java logo.webp'alt='ingles'>",
      descripcion:"Fundamentos de programación, estructuras de datos y programación orientada a objetos.",
      subtemas: [
        "Algoritmos",
        "Estructuras de datos",
        "Programación orientada a objetos",
        "Excepciones"
      ],
      temario: "/Formación/DAW/Java/Java.html"
    },

    {
      nombre: "Lenguajes de Marcas",
      icono: "<img class='icono-ingles' src='/img/HTML5_logo.png'alt='HTML'>",
      descripcion:
        "Creación y gestión de información mediante lenguajes de marcas y tecnologías relacionadas.",
      subtemas: [
        "HTML",
        "CSS",
        "XML",
        "JSON",
        "Sistemas de gestión de información"
      ]
    },

    {
      nombre: "Entornos de Desarrollo",
      icono: "IDE",
      descripcion:
        "Uso de herramientas y entornos destinados al desarrollo, prueba y mantenimiento de aplicaciones.",
      subtemas: [
        "IDEs",
        "Git",
        "Control de versiones",
        "Pruebas",
        "Refactorización"
      ]
    },

    {
      nombre: "Itinerario Personal para la Empleabilidad I",
      icono: "💼",
      descripcion:
        "Derechos laborales, prevención de riesgos y preparación para la incorporación al mercado laboral.",
      subtemas: [
        "Derechos laborales",
        "Prevención de riesgos",
        "Empleabilidad",
        "Orientación profesional"
      ]
    },

    {
      nombre: "Inglés Profesional",
      icono: "<img class='icono-ingles' src='/img/ingles.png'alt='ingles'> ",
      descripcion:
        "Vocabulario técnico y comunicación profesional en inglés aplicada al ámbito informático.",
      subtemas: [
        "Vocabulario técnico",
        "Comunicación profesional",
        "Documentación técnica",
        "Inglés informático"
      ]
    },

    {
      nombre: "Módulo Profesional Optativo",
      icono: "✦",
      descripcion:
        "Módulo optativo determinado por la Comunidad Autónoma o el centro educativo.",
      subtemas: [
        "Contenido según centro",
        "Contenido según Comunidad Autónoma"
      ]
    },

    {
      nombre: "Formación en Empresa",
      icono: "🏢",
      descripcion:
        "Fase de formación práctica desarrollada en una empresa u organismo equiparado.",
      subtemas: [
        "Formación práctica",
        "Entorno profesional",
        "Competencias profesionales"
      ]
    }

  ],


  2: [

    {
      nombre: "Desarrollo Web en Entorno Cliente",
      icono: "<img class='icono-ingles' src='/img/javascript.webp'alt='ingles'>",
      descripcion:
        "Desarrollo de aplicaciones web ejecutadas en el navegador mediante JavaScript y tecnologías frontend.",
      subtemas: [
        "JavaScript",
        "DOM",
        "Eventos",
        "APIs",
        "Frameworks y librerías"
      ]
    },

    {
      nombre: "Desarrollo Web en Entorno Servidor",
      icono: "<img class='icono-ingles' src='/img/php logo.png'alt='php.png'>",
      descripcion:
        "Programación del lado del servidor, acceso a datos, seguridad y desarrollo de servicios web.",
      subtemas: [
        "Programación servidor",
        "Bases de datos",
        "Sesiones",
        "Seguridad",
        "Servicios web"
      ]
    },

    {
      nombre: "Despliegue de Aplicaciones Web",
      icono: "<img class='icono-ingles' src='/img/servidor web.png'alt='servidor web.png'>",
      descripcion:
        "Configuración de servidores y tecnologías necesarias para poner aplicaciones web en producción.",
      subtemas: [
        "Servidores web",
        "Contenedores",
        "Cloud",
        "CI/CD",
        "Puesta en producción"
      ]
    },

    {
      nombre: "Diseño de Interfaces Web",
      icono: "<img class='icono-ingles' src='/img/css3 logo.png'alt='ingles'>",
      descripcion:
        "Diseño de interfaces accesibles, usables y adaptables a diferentes dispositivos.",
      subtemas: [
        "HTML",
        "CSS",
        "Responsive Design",
        "Accesibilidad",
        "UI/UX"
      ]
    },

    {
      nombre: "Itinerario Personal para la Empleabilidad II",
      icono: "💼",
      descripcion:
        "Continuación del itinerario de empleabilidad y preparación para el desarrollo profesional.",
      subtemas: [
        "Emprendimiento",
        "Empresa",
        "Mercado laboral",
        "Proyecto profesional"
      ]
    },

    {
      nombre: "Digitalización Aplicada",
      icono: "⚙️",
      descripcion:
        "Aplicación de tecnologías digitales a los diferentes sectores productivos.",
      subtemas: [
        "Transformación digital",
        "Cloud",
        "Big Data",
        "Inteligencia Artificial",
        "Ciberseguridad"
      ]
    },

    {
      nombre: "Sostenibilidad Aplicada",
      icono: "♻️",
      descripcion:
        "Aplicación de criterios de sostenibilidad y eficiencia al sistema productivo.",
      subtemas: [
        "Economía circular",
        "Eficiencia energética",
        "Sostenibilidad",
        "Criterios ESG"
      ]
    },

    {
      nombre: "Proyecto Intermodular DAW",
      icono: "🚀",
      descripcion:
        "Proyecto integrador que combina los conocimientos adquiridos durante el ciclo.",
      subtemas: [
        "Análisis",
        "Diseño",
        "Desarrollo",
        "Bases de datos",
        "Documentación",
        "Presentación"
      ]
    },

    {
      nombre: "Módulo Profesional Optativo",
      icono: "✦",
      descripcion:
        "Módulo optativo determinado por la Comunidad Autónoma o el centro educativo.",
      subtemas: [
        "Contenido según centro",
        "Contenido según Comunidad Autónoma"
      ]
    },

    {
      nombre: "Formación en Empresa",
      icono: "🏢",
      descripcion:
        "Fase principal de formación práctica desarrollada en una empresa u organismo equiparado.",
      subtemas: [
        "Formación práctica",
        "Entorno profesional",
        "Competencias profesionales"
      ]
    }

  ]

};


/* ================================================================
   CONFIGURACIÓN
   ================================================================ */

const MODULOS_POR_PAGINA = 6;

let cursoActual = 1;
let paginaActual = 1;


/* ================================================================
   ELEMENTOS DEL DOM
   ================================================================ */

const grid =
  document.getElementById("modulos-grid");

const paginacion =
  document.getElementById("paginacion");

const infoTitulo =
  document.getElementById("info-titulo");

const infoDescripcion =
  document.getElementById("info-descripcion");

const infoSubtemas =
  document.getElementById("info-subtemas");

  const infoTemario = document.getElementById("btn-temario")

const tabs =
  document.querySelectorAll(".curso-tab");


/* ================================================================
   CREAR TARJETA
   ================================================================ */

function crearTarjeta(modulo, indice) {

const botonTemario = document.createElement("a");
botonTemario.classList.add("btn-temario");
botonTemario.textContent = "Temario";

if (modulo.temario) {
    botonTemario.href = modulo.temario;
}


  const tarjeta =
    document.createElement("article");

  tarjeta.classList.add("modulo-card");


  tarjeta.innerHTML = `

    <h3>${modulo.nombre}</h3>
    <div class="modulo-icono">${modulo.icono}</div>
  
  `;


  tarjeta.addEventListener("click", () => {

    seleccionarModulo(modulo);

    document
      .querySelectorAll(".modulo-card")
      .forEach(card => {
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

  grid.innerHTML = "";


  const modulos =
    cursos[cursoActual];


  const inicio =
    (paginaActual - 1) * MODULOS_POR_PAGINA;


  const fin =
    inicio + MODULOS_POR_PAGINA;


  const modulosPagina =
    modulos.slice(inicio, fin);


  modulosPagina.forEach((modulo, indice) => {

    const tarjeta =
      crearTarjeta(modulo, indice);

    grid.appendChild(tarjeta);

  });


  crearPaginacion(modulos.length);


  // Seleccionamos automáticamente
  // el primer módulo de la página.

  if (modulosPagina.length > 0) {

    seleccionarModulo(
      modulosPagina[0]
    );

    grid.querySelector(".modulo-card")?.classList.add("seleccionado");

  }

}


/* ================================================================
   SELECCIONAR MÓDULO
   ================================================================ */

function seleccionarModulo(modulo) {

  infoTitulo.textContent = modulo.nombre;


  infoDescripcion.textContent = modulo.descripcion;

 infoTemario.href = modulo.temario;
  infoSubtemas.innerHTML = "";

 
  modulo.subtemas.forEach(subtema => {

    const li = document.createElement("li");
   
    a.setAttribute("href")
    li.textContent = subtema;
    
    infoSubtemas.appendChild(li);

  });

}


/* ================================================================
   PAGINACIÓN
   ================================================================ */

function crearPaginacion(totalModulos) {

  paginacion.innerHTML = "";


  const totalPaginas =
    Math.ceil(
      totalModulos /
      MODULOS_POR_PAGINA
    );


  for (
    let i = 1;
    i <= totalPaginas;
    i++
  ) {

    const boton =
      document.createElement("button");


    boton.textContent = i;


    if (i === paginaActual) {

      boton.classList.add("activo");

    }


    boton.addEventListener("click", () => {

      paginaActual = i;

      mostrarModulos();

    });


    paginacion.appendChild(boton);

  }

}


/* ================================================================
   CAMBIO DE CURSO
   ================================================================ */

tabs.forEach(tab => {

  tab.addEventListener("click", () => {

    tabs.forEach(t => {

      t.classList.remove("activo");

    });


    tab.classList.add("activo");


    cursoActual =
      Number(
        tab.dataset.curso
      );


    paginaActual = 1;


    mostrarModulos();

  });

});


/* ================================================================
   INICIALIZACIÓN
   ================================================================ */

mostrarModulos();