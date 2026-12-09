document.addEventListener("DOMContentLoaded", () => {
    const params = new URLSearchParams(window.location.search);
    const idCurso = params.get("idCursoAcademico");
    const idModulo = params.get("idModulo");
    const api = "../../../contenidoEstudiante";
    const titulo = document.getElementById("titulo");
    const contenedor = document.getElementById("contenido-tema");
    const estado = document.getElementById("estado-temario");
    const botonCompletar = document.getElementById("marcarCompletado");
    const estadoCompletado = document.getElementById("estado-completado");
    const anterior = document.getElementById("Anterior");
    const siguiente = document.getElementById("Siguiente");
    const paginaAnterior = document.getElementById("PaginaAnterior");
    const paginaSiguiente = document.getElementById("PaginaSiguiente");
    const paginaActual = document.getElementById("PaginaActual");

    let temarios = [];
    let indiceTemario = 0;
    let indicePagina = 0;
    let paginaSeleccionada = null;

    function crearElemento(tipo, texto) {
        const mapa = { Titulo: "h1", subtitulo: "h2", Descripcion: "p", codigo: "pre" };
        const elemento = document.createElement(mapa[tipo] || "p");
        elemento.textContent = texto || "";
        return elemento;
    }

    function pintarElemento(item) {
        if (item.tipo === "imagen") {
            const img = document.createElement("img");
            img.src = item.src || "";
            img.alt = item.alt || "Material de apoyo del temario";
            img.loading = "lazy";
            contenedor.appendChild(img);
            return;
        }
        if (item.tipo === "video") {
            const iframe = document.createElement("iframe");
            iframe.src = item.src || "";
            iframe.title = "Vídeo de apoyo";
            iframe.loading = "lazy";
            iframe.allow = "accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share";
            iframe.allowFullscreen = true;
            contenedor.appendChild(iframe);
            return;
        }
        if (item.tipo === "codigo") {
            const pre = document.createElement("pre");
            const code = document.createElement("code");
            code.textContent = item.codigo || item.texto || "";
            pre.appendChild(code);
            contenedor.appendChild(pre);
            return;
        }
        contenedor.appendChild(crearElemento(item.tipo, item.texto));
    }

    function actualizarBoton() {
        if (!paginaSeleccionada) {
            botonCompletar.disabled = true;
            estadoCompletado.textContent = "";
            return;
        }
        botonCompletar.disabled = paginaSeleccionada.completado;
        botonCompletar.textContent = paginaSeleccionada.completado ? "Página completada ✓" : "Marcar página como completada";
        estadoCompletado.textContent = paginaSeleccionada.completado ? "Tu progreso está guardado." : "";
    }

    function mostrarContenido() {
        const temario = temarios[indiceTemario];
        const pagina = temario.paginas[indicePagina];
        paginaSeleccionada = pagina;
        titulo.textContent = temario.titulo;
        contenedor.replaceChildren();
        (pagina.contenido || []).forEach(pintarElemento);
        paginaActual.textContent = `${indicePagina + 1} de ${temario.paginas.length}`;
        anterior.disabled = indiceTemario === 0;
        siguiente.disabled = indiceTemario === temarios.length - 1;
        paginaAnterior.disabled = indicePagina === 0;
        paginaSiguiente.disabled = indicePagina === temario.paginas.length - 1;
        anterior.textContent = indiceTemario > 0 ? `Temario anterior: ${temarios[indiceTemario - 1].titulo}` : "Temario anterior";
        siguiente.textContent = indiceTemario < temarios.length - 1 ? `Temario siguiente: ${temarios[indiceTemario + 1].titulo}` : "Temario siguiente";
        actualizarBoton();
    }

    function agruparRegistros(registros) {
        const mapa = new Map();
        registros.forEach(registro => {
            let cuerpo;
            try { cuerpo = JSON.parse(registro.cuerpo); }
            catch (e) { throw new Error(`El contenido «${registro.titulo}» no contiene un JSON de página válido.`); }
            const id = Number(cuerpo.temarioId);
            if (!mapa.has(id)) mapa.set(id, { id, titulo: cuerpo.temarioTitulo || registro.titulo, paginas: [] });
            mapa.get(id).paginas.push({
                idContenido: Number(registro.id),
                numero: Number(cuerpo.pagina || registro.orden),
                contenido: cuerpo.contenido || [],
                completado: Boolean(registro.completado)
            });
        });
        return [...mapa.values()].sort((a, b) => a.id - b.id).map(t => {
            t.paginas.sort((a, b) => a.numero - b.numero);
            return t;
        });
    }

    async function cargarTemario() {
        if (!idCurso || !idModulo) {
            estado.textContent = "Accede al temario desde tu perfil de estudiante para validar tu matrícula.";
            return;
        }
        try {
            const respuesta = await fetch(`${api}?idCursoAcademico=${encodeURIComponent(idCurso)}&idModulo=${encodeURIComponent(idModulo)}`, { credentials: "same-origin" });
            if (respuesta.status === 401) throw new Error("Necesitas iniciar sesión como estudiante. Accede desde tu perfil.");
            if (respuesta.status === 403) throw new Error("No tienes una matrícula activa para este curso o no tienes acceso a este módulo.");
            if (!respuesta.ok) throw new Error("No se ha podido cargar el temario desde la base de datos.");
            const registros = await respuesta.json();
            temarios = agruparRegistros(registros);
            if (!temarios.length) throw new Error("Todavía no hay contenidos publicados para este módulo.");
            estado.textContent = "Contenido cargado desde Studio Iberia.";
            mostrarContenido();
        } catch (error) {
            console.error(error);
            estado.textContent = error.message;
            titulo.textContent = "Temario no disponible";
            contenedor.replaceChildren();
            botonCompletar.disabled = true;
        }
    }

    anterior.addEventListener("click", () => { if (indiceTemario > 0) { indiceTemario--; indicePagina = 0; mostrarContenido(); } });
    siguiente.addEventListener("click", () => { if (indiceTemario < temarios.length - 1) { indiceTemario++; indicePagina = 0; mostrarContenido(); } });
    paginaAnterior.addEventListener("click", () => { if (indicePagina > 0) { indicePagina--; mostrarContenido(); } });
    paginaSiguiente.addEventListener("click", () => { if (indicePagina < temarios[indiceTemario].paginas.length - 1) { indicePagina++; mostrarContenido(); } });

    botonCompletar.addEventListener("click", async () => {
        if (!paginaSeleccionada || paginaSeleccionada.completado) return;
        botonCompletar.disabled = true;
        estadoCompletado.textContent = "Guardando progreso…";
        try {
            const respuesta = await fetch(api, {
                method: "POST",
                credentials: "same-origin",
                headers: { "Content-Type": "application/x-www-form-urlencoded;charset=UTF-8" },
                body: new URLSearchParams({ idContenido: paginaSeleccionada.idContenido })
            });
            if (!respuesta.ok) throw new Error("No se pudo guardar el progreso. Comprueba tu sesión y matrícula.");
            const resultado = await respuesta.json();
            if (!resultado.ok) throw new Error("La base de datos no confirmó el cambio.");
            paginaSeleccionada.completado = true;
            actualizarBoton();
        } catch (error) {
            estadoCompletado.textContent = error.message;
            botonCompletar.disabled = false;
        }
    });

    cargarTemario();
});
