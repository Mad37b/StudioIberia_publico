
package model;

import java.sql.Timestamp;

public class MatriculaModulo {

    private int idMatriculaModulo;
    private int idUsuario;
    private int idModulo;
    private int idCursoAcademico;

    private String nombreModulo;
    private String nombreCurso;
    private String nombreCiclo;

    private Timestamp fechaMatricula;
    private boolean activo;

    public MatriculaModulo() {
    }

    public int getIdMatriculaModulo() {
        return idMatriculaModulo;
    }

    public void setIdMatriculaModulo(int idMatriculaModulo) {
        this.idMatriculaModulo = idMatriculaModulo;
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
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

    public String getNombreModulo() {
        return nombreModulo;
    }

    public void setNombreModulo(String nombreModulo) {
        this.nombreModulo = nombreModulo;
    }

    public String getNombreCurso() {
        return nombreCurso;
    }

    public void setNombreCurso(String nombreCurso) {
        this.nombreCurso = nombreCurso;
    }

    public String getNombreCiclo() {
        return nombreCiclo;
    }

    public void setNombreCiclo(String nombreCiclo) {
        this.nombreCiclo = nombreCiclo;
    }

    public Timestamp getFechaMatricula() {
        return fechaMatricula;
    }

    public void setFechaMatricula(Timestamp fechaMatricula) {
        this.fechaMatricula = fechaMatricula;
    }

    public boolean isActivo() {
        return activo;
    }

    public void setActivo(boolean activo) {
        this.activo = activo;
    }
}
