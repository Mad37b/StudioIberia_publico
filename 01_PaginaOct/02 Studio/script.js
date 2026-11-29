console.log("hola");

/** Activar modal */


let botonChipi = document.getElementById("boton-modal");
let cerrar = document.getElementById("quitar-modal");
let modal = document.getElementById("mi-modal");

function abrirModales() {


    modal.classList.replace("modal-desactivada", "modal-activada");


}

botonChipi.addEventListener("click", abrirModales);

function cerrarModales(event) {
    event.stopPropagation();
    modal.classList.replace("modal-activada", "modal-desactivada");

}

cerrar.addEventListener("click", cerrarModales);

/** Carrusel Main */

let botonIzq = document.getElementById("Anterior");
let botonDcha = document.getElementById("Siguiente");
const imagenes = document.querySelectorAll(".contenedorImagenes img")
let i = 0;

/** Carrusel contenido */

let encabezado = document.getElementById("encabezado");
let texto = document.getElementById("texto");

const arrayH1 = ["Link Engine" , " Aprende" , " Descubre","Motor grafico" , " Cultura"];

const textoAñadir = [
" texto 1: Aqui verás como se hace un motor gráfico desde cero , que lenguaje de programación se necesita ",
" texto 2 : Aprende con documentación en español , de forma dinámica y más sencilla ",
" texto 3 : descubre todo lo que tenemos que enseñar y aprender juntos",
" texto 4 : Manual para empezar a hacer motores gráficos",
" texto 5 : Desarrollaremos cultura por nuestro propios medios  y divulgarla"
]


function moverImagenes(direccion) {


    imagenes[i].classList.remove("active")

    if (direccion === 'derecha') {
        i++;
        if (i >= imagenes.length) {

            i = 0;

        }
    } else if (direccion === 'izquierda') {
        i--;
        if (i < 0) {

            i = imagenes.length - 1

        }
    }

    imagenes[i].classList.add("active");

    // Actualizamos el texto y el título según el índice actual
    encabezado.textContent = arrayH1[i];
    texto.textContent = textoAñadir[i];
}




botonIzq.addEventListener("click", () => moverImagenes("izquierda"));
botonDcha.addEventListener("click", () => moverImagenes("derecha"));






