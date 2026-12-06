
package model;

import java.sql.Timestamp;

public class Matricula {

    private int idMatricula;
    private int idUsuario;
    private int idCursoAcademico;

    private String nombreCurso;
    private String nombreCiclo;
    private String siglasCiclo;

    private Timestamp fechaMatricula;
    private boolean activo;

    public Matricula() {
    }

    public int getIdMatricula() {
        return idMatricula;
    }

    public void setIdMatricula(int idMatricula) {
        this.idMatricula = idMatricula;
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public int getIdCursoAcademico() {
        return idCursoAcademico;
    }

    public void setIdCursoAcademico(int idCursoAcademico) {
        this.idCursoAcademico = idCursoAcademico;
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

    public String getSiglasCiclo() {
        return siglasCiclo;
    }

    public void setSiglasCiclo(String siglasCiclo) {
        this.siglasCiclo = siglasCiclo;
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
