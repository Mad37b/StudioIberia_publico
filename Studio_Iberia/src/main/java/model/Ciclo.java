package model;

public class Ciclo {
    private int id;
    private int idFormacion;
    private String nombre;
    private String siglas;
    private String descripcion;
    private boolean estado;
    public int getId(){return id;} public void setId(int v){id=v;}
    public int getIdFormacion(){return idFormacion;} public void setIdFormacion(int v){idFormacion=v;}
    public String getNombre(){return nombre;} public void setNombre(String v){nombre=v;}
    public String getSiglas(){return siglas;} public void setSiglas(String v){siglas=v;}
    public String getDescripcion(){return descripcion;} public void setDescripcion(String v){descripcion=v;}
    public boolean isEstado(){return estado;} public void setEstado(boolean v){estado=v;}
}
