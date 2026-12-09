
package dao;

import model.Matricula;
import util.ConexionBD;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.List;

public class MatriculaDAO {

    public List<Matricula> listarPorUsuario(int idUsuario) {

        List<Matricula> lista = new ArrayList<>();

        String sql = """
            SELECT
                m.Id_Matricula,
                m.Id_Usuario,
                m.Id_CursoAcademico,
                m.Fecha_Matricula,
                m.Estado,
                c.Nombre AS NombreCurso,
                ci.Nombre AS NombreCiclo,
                ci.Siglas AS SiglasCiclo

            FROM matriculas m

            INNER JOIN usuario u
                ON m.Id_Usuario = u.Id_Usuario

            INNER JOIN curso_academico c
                ON m.Id_CursoAcademico = c.Id_CursoAcademico

            INNER JOIN ciclo ci
                ON c.Id_Ciclo = ci.Id_Ciclo

            WHERE m.Id_Usuario = ?

            ORDER BY m.Fecha_Matricula DESC
            """;

        try (
            Connection con = ConexionBD.conectar();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setInt(1, idUsuario);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Matricula m = new Matricula();

                    m.setIdMatricula(
                        rs.getInt("Id_Matricula")
                    );

                    m.setIdUsuario(
                        rs.getInt("Id_Usuario")
                    );

                    m.setIdCursoAcademico(
                        rs.getInt("Id_CursoAcademico")
                    );

                    m.setNombreCurso(
                        rs.getString("NombreCurso")
                    );

                    m.setNombreCiclo(
                        rs.getString("NombreCiclo")
                    );

                    m.setSiglasCiclo(
                        rs.getString("SiglasCiclo")
                    );

                    m.setFechaMatricula(
                        rs.getTimestamp("Fecha_Matricula")
                    );

                    m.setActivo(
                        rs.getBoolean("Estado")
                    );

                    lista.add(m);
                }
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                "ERROR AL CONSULTAR MATRÍCULAS: "
                + e.getMessage(), e
            );
        }

        return lista;
    }
    /** Comprueba que la matrícula del estudiante está activa en el curso. */
    public boolean estaMatriculado(int idUsuario, int idCursoAcademico) {
        String sql = "SELECT 1 FROM matriculas WHERE Id_Usuario = ? AND Id_CursoAcademico = ? AND Estado = 1 LIMIT 1";
        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idUsuario);
            ps.setInt(2, idCursoAcademico);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            throw new RuntimeException("No se pudo comprobar la matrícula.", e);
        }
    }

}
