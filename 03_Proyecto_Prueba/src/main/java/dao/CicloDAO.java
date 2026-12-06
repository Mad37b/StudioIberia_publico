
package dao;

import model.Ciclo;
import util.ConexionBD;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CicloDAO {

    // ==========================================
    // LISTAR CICLOS
    // ==========================================

    public List<Ciclo> listar() {

        List<Ciclo> ciclos = new ArrayList<>();

        String sql = """
            SELECT
                Id_Ciclo,
                Nombre,
                Siglas
            FROM ciclo
            WHERE Estado = 1
            ORDER BY Nombre
        """;

        try (Connection con = ConexionBD.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Ciclo ciclo = new Ciclo();

                ciclo.setId(rs.getInt("Id_Ciclo"));
                ciclo.setNombre(rs.getString("Nombre"));
                ciclo.setSiglas(rs.getString("Siglas"));

                ciclos.add(ciclo);
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                "Error al listar ciclos: " + e.getMessage(), e
            );
        }

        return ciclos;
    }

    // ==========================================
    // MÉTODO ALTERNATIVO PARA COMPATIBILIDAD
    // ==========================================

    public List<Ciclo> listarCiclos() {
        return listar();
    }
}
