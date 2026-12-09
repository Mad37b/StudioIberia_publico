
package model;

public class Modulo {
    private int id;
    private String nombre;
    private String descripcion;
    private int orden;
    private boolean estado;
    private int curso;
    private String icono;
    private String textoEnlace;
    private String enlace;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public int getOrden() {
        return orden;
    }

    public void setOrden(int orden) {
        this.orden = orden;
    }

    public boolean isEstado() {
        return estado;
    }

    public void setEstado(boolean estado) {
        this.estado = estado;
    }

    public int getCurso() {
        return curso;
    }

    public void setCurso(int curso) {
        this.curso = curso;
    }

    public String getIcono() { return icono; }
    public void setIcono(String icono) { this.icono = icono; }
    public String getTextoEnlace() { return textoEnlace; }
    public void setTextoEnlace(String textoEnlace) { this.textoEnlace = textoEnlace; }
    public String getEnlace() { return enlace; }
    public void setEnlace(String enlace) { this.enlace = enlace; }
}
