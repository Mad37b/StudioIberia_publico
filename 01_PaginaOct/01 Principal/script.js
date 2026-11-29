console.log("hola");

/** hacer scroll por cada 750px */

window.addEventListener('wheel', (event) => {

    //event.preventDefault();

    let pantalla = window.innerWidth;

    let cantidadScroll = 1000 ; // por defecto

    if(pantalla == 1024){

        cantidadScroll = 700
        console.log("Pantalla M");
    }else if(pantalla == 1920){


        cantidadScroll = 1000;
        console.log("Pantalla L");
    }else if (pantalla ==2560){

        cantidadScroll=1200

        console.log("Pantalla L2");
    }

    const desplazamiento = event.deltaY > 0 ? cantidadScroll : -cantidadScroll;

    window.scrollBy({

        top: desplazamiento,
        behavior: 'smooth'

    });


})

/** Activar modal */

/**
 * 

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

 */



/** Modal electricista */

function modalElectricista (){

    let imagen= document.querySelector("#electricista"); // Capturado id
    let letraH = document.querySelector("#quitar-modal1")
    let miModal = document.querySelector("#mi-modal1")


    /** Cuando yo hago click en la imagen electricista se abre la modal */
imagen.addEventListener("click",() =>{

miModal.classList.add("modal-activada");



})
/** Si presiono la h1 se quitará la modal */
letraH.addEventListener("click",() =>{

miModal.classList.remove("modal-activada");



})




}
modalElectricista();
/**
 * Modal Programador
 */
function modalProgramador (){


        let imagen= document.querySelector("#desarrollador"); // Capturado id
    let letraH = document.querySelector("#quitar-modal2")
    let miModal = document.querySelector("#mi-modal2")


    /** Cuando yo hago click en la imagen electricista se abre la modal */
imagen.addEventListener("click",() =>{

miModal.classList.add("modal-activada");



})
/** Si presiono la h1 se quitará la modal */
letraH.addEventListener("click",() =>{

miModal.classList.remove("modal-activada");



})
}

modalProgramador();
/**
 * Modal Editor de video
 */
function modalEditor (){

    let imagen= document.querySelector("#editor"); // Capturado id
    let letraH = document.querySelector("#quitar-modal3")
    let miModal = document.querySelector("#mi-modal3")


    /** Cuando yo hago click en la imagen electricista se abre la modal */
imagen.addEventListener("click",() =>{

miModal.classList.add("modal-activada");



})
/** Si presiono la h1 se quitará la modal */
letraH.addEventListener("click",() =>{

miModal.classList.remove("modal-activada");



})


}
modalEditor() ;
/**const div  = document.querySelector();**/