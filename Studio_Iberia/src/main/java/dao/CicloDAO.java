package dao;

import model.Ciclo;
import util.ConexionBD;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CicloDAO {
    private Ciclo map(ResultSet rs) throws SQLException {
        Ciclo c=new Ciclo(); c.setId(rs.getInt("Id_Ciclo")); c.setIdFormacion(rs.getInt("Id_Formacion"));
        c.setNombre(rs.getString("Nombre")); c.setSiglas(rs.getString("Siglas"));
        c.setDescripcion(rs.getString("Descripcion")); c.setEstado(rs.getBoolean("Estado")); return c;
    }
    public List<Ciclo> listar(){ return listarActivos(); }
    public List<Ciclo> listarActivos(){return consultar("SELECT * FROM ciclo WHERE Estado=1 ORDER BY Nombre",0);}
    public List<Ciclo> listarTodos(){return consultar("SELECT * FROM ciclo ORDER BY Nombre",0);}
    public List<Ciclo> listarPorRama(int idRama, boolean soloActivos){
        return consultar("SELECT * FROM ciclo WHERE Id_Formacion=? "+(soloActivos?"AND Estado=1 ":"")+"ORDER BY Nombre",idRama);
    }
    private List<Ciclo> consultar(String sql,int id){
        List<Ciclo> lista=new ArrayList<>();
        try(Connection c=ConexionBD.conectar();PreparedStatement p=c.prepareStatement(sql)){
            if(id>0)p.setInt(1,id); try(ResultSet rs=p.executeQuery()){while(rs.next())lista.add(map(rs));}
        }catch(SQLException e){throw new RuntimeException("Error al consultar ciclos",e);} return lista;
    }
    public Ciclo obtener(int id){
        try(Connection c=ConexionBD.conectar();PreparedStatement p=c.prepareStatement("SELECT * FROM ciclo WHERE Id_Ciclo=?")){
            p.setInt(1,id);try(ResultSet rs=p.executeQuery()){return rs.next()?map(rs):null;}
        }catch(SQLException e){throw new RuntimeException("Error al consultar ciclo",e);}
    }
    public boolean guardar(Integer id,int idRama,String nombre,String siglas,String descripcion,boolean estado){
        String sql=id==null?"INSERT INTO ciclo (Id_Formacion,Nombre,Siglas,Descripcion,Estado) VALUES (?,?,?,?,?)":"UPDATE ciclo SET Id_Formacion=?,Nombre=?,Siglas=?,Descripcion=?,Estado=? WHERE Id_Ciclo=?";
        try(Connection c=ConexionBD.conectar();PreparedStatement p=c.prepareStatement(sql)){
            p.setInt(1,idRama);p.setString(2,nombre);p.setString(3,siglas);p.setString(4,descripcion);p.setBoolean(5,estado);if(id!=null)p.setInt(6,id);return p.executeUpdate()>0;
        }catch(SQLException e){throw new RuntimeException("No se pudo guardar el ciclo",e);}
    }
    public boolean cambiarEstado(int id,boolean estado){try(Connection c=ConexionBD.conectar();PreparedStatement p=c.prepareStatement("UPDATE ciclo SET Estado=? WHERE Id_Ciclo=?")){p.setBoolean(1,estado);p.setInt(2,id);return p.executeUpdate()>0;}catch(SQLException e){throw new RuntimeException(e);}}
    public boolean eliminar(int id){try(Connection c=ConexionBD.conectar();PreparedStatement p=c.prepareStatement("DELETE FROM ciclo WHERE Id_Ciclo=?")){p.setInt(1,id);return p.executeUpdate()>0;}catch(SQLException e){throw new RuntimeException("No se puede eliminar un ciclo con cursos o módulos asociados",e);}}

    public List<Ciclo> listarCiclos(){return listar();}
}
