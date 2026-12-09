
package model;

public class Contenido {

    private int idContenido;
    private int idModulo;
    private int idCursoAcademico;
    private int idTipoContenido;

    private String titulo;
    private String descripcion;
    private String cuerpo;

    private int orden;
    private boolean publicado;

    // Datos adicionales para el listado
    private String tipoContenido;
    private String nombreModulo;

    public Contenido() {
    }

    public Contenido(int idModulo, int idCursoAcademico,
                     int idTipoContenido, String titulo,
                     String descripcion, String cuerpo,
                     int orden, boolean publicado) {

        this.idModulo = idModulo;
        this.idCursoAcademico = idCursoAcademico;
        this.idTipoContenido = idTipoContenido;
        this.titulo = titulo;
        this.descripcion = descripcion;
        this.cuerpo = cuerpo;
        this.orden = orden;
        this.publicado = publicado;
    }

    public int getIdContenido() {
        return idContenido;
    }

    public void setIdContenido(int idContenido) {
        this.idContenido = idContenido;
    }

    public int getIdModulo() {
        return idModulo;
    }

    public void setIdModulo(int idModulo) {
        this.idModulo = idModulo;
    }

    public int getIdCursoAcademico() {
        return idCursoAcademico;
    }

    public void setIdCursoAcademico(int idCursoAcademico) {
        this.idCursoAcademico = idCursoAcademico;
    }

    public int getIdTipoContenido() {
        return idTipoContenido;
    }

    public void setIdTipoContenido(int idTipoContenido) {
        this.idTipoContenido = idTipoContenido;
    }

    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public String getCuerpo() {
        return cuerpo;
    }

    public void setCuerpo(String cuerpo) {
        this.cuerpo = cuerpo;
    }

    public int getOrden() {
        return orden;
    }

    public void setOrden(int orden) {
        this.orden = orden;
    }

    public boolean isPublicado() {
        return publicado;
    }

    public void setPublicado(boolean publicado) {
        this.publicado = publicado;
    }

    public String getTipoContenido() {
        return tipoContenido;
    }

    public void setTipoContenido(String tipoContenido) {
        this.tipoContenido = tipoContenido;
    }

    public String getNombreModulo() {
        return nombreModulo;
    }

    public void setNombreModulo(String nombreModulo) {
        this.nombreModulo = nombreModulo;
    }
}
