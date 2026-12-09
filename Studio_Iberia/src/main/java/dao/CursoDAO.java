
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Curso;
import util.ConexionBD;

public class CursoDAO {

    /**
     * Lista los cursos académicos registrados.
     * Incluye el nombre del ciclo, la formación y el número de módulos.
     */
    public List<Curso> listar() {

        List<Curso> cursos = new ArrayList<>();

        String sql = """
            SELECT
                ca.Id_CursoAcademico,
                ca.Id_Ciclo,
                c.Nombre AS nombreCiclo,
                f.Nombre AS nombreFormacion,
                ca.Nombre AS cursoAcademico,
                ca.Fecha_Inicio,
                ca.Fecha_Fin,
                COUNT(DISTINCT m.Id_Modulo) AS totalModulos,
                ca.Activo
            FROM curso_academico ca
            INNER JOIN ciclo c
                ON ca.Id_Ciclo = c.Id_Ciclo
            INNER JOIN formacion f
                ON c.Id_Formacion = f.Id_Formacion
            LEFT JOIN modulo m
                ON c.Id_Ciclo = m.Id_Ciclo
            GROUP BY
                ca.Id_CursoAcademico,
                ca.Id_Ciclo,
                c.Nombre,
                f.Nombre,
                ca.Nombre,
                ca.Fecha_Inicio,
                ca.Fecha_Fin,
                ca.Activo
            ORDER BY ca.Id_CursoAcademico DESC
            """;

        try (Connection conexion = ConexionBD.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Curso curso = new Curso();

                curso.setIdCurso(
                    rs.getInt("Id_CursoAcademico")
                );

                curso.setIdCiclo(
                    rs.getInt("Id_Ciclo")
                );

                curso.setNombre(
                    rs.getString("nombreCiclo")
                );

                curso.setFormacion(
                    rs.getString("nombreFormacion")
                );

                curso.setCursoAcademico(
                    rs.getString("cursoAcademico")
                );

                curso.setModulos(
                    rs.getInt("totalModulos")
                );

                curso.setActivo(
                    rs.getBoolean("Activo")
                );

                cursos.add(curso);
            }

        } catch (SQLException e) {
            System.err.println("Error al listar cursos académicos:");
            e.printStackTrace();
        }

        return cursos;
    }

    /**
     * Obtiene un curso académico por su identificador.
     */
    public Curso obtenerPorId(int idCurso) {

        String sql = """
            SELECT
                ca.Id_CursoAcademico,
                ca.Id_Ciclo,
                c.Nombre AS nombreCiclo,
                f.Nombre AS nombreFormacion,
                ca.Nombre AS cursoAcademico,
                ca.Fecha_Inicio,
                ca.Fecha_Fin,
                COUNT(DISTINCT m.Id_Modulo) AS totalModulos,
                ca.Activo
            FROM curso_academico ca
            INNER JOIN ciclo c
                ON ca.Id_Ciclo = c.Id_Ciclo
            INNER JOIN formacion f
                ON c.Id_Formacion = f.Id_Formacion
            LEFT JOIN modulo m
                ON c.Id_Ciclo = m.Id_Ciclo
            WHERE ca.Id_CursoAcademico = ?
            GROUP BY
                ca.Id_CursoAcademico,
                ca.Id_Ciclo,
                c.Nombre,
                f.Nombre,
                ca.Nombre,
                ca.Fecha_Inicio,
                ca.Fecha_Fin,
                ca.Activo
            """;

        try (Connection conexion = ConexionBD.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setInt(1, idCurso);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Curso curso = new Curso();

                    curso.setIdCurso(
                        rs.getInt("Id_CursoAcademico")
                    );

                    curso.setIdCiclo(
                        rs.getInt("Id_Ciclo")
                    );

                    curso.setNombre(
                        rs.getString("nombreCiclo")
                    );

                    curso.setFormacion(
                        rs.getString("nombreFormacion")
                    );

                    curso.setCursoAcademico(
                        rs.getString("cursoAcademico")
                    );
                    curso.setFechaInicio(rs.getString("Fecha_Inicio"));
                    curso.setFechaFin(rs.getString("Fecha_Fin"));

                    curso.setModulos(
                        rs.getInt("totalModulos")
                    );

                    curso.setActivo(
                        rs.getBoolean("Activo")
                    );

                    return curso;
                }
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener el curso académico:");
            e.printStackTrace();
        }

        return null;
    }

    /**
     * Crea un nuevo curso académico.
     */
    public boolean crear(
            int idCiclo,
            String nombre,
            String fechaInicio,
            String fechaFin,
            boolean activo) {

        String sql = """
            INSERT INTO curso_academico
                (Id_Ciclo, Nombre, Fecha_Inicio, Fecha_Fin, Activo)
            VALUES (?, ?, ?, ?, ?)
            """;

        try (Connection conexion = ConexionBD.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setInt(1, idCiclo);
            ps.setString(2, nombre);
            setFecha(ps, 3, fechaInicio);
            setFecha(ps, 4, fechaFin);
            ps.setBoolean(5, activo);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al crear el curso académico:");
            e.printStackTrace();
        }

        return false;
    }

    /**
     * Actualiza un curso académico existente.
     */
    public boolean actualizar(
            int idCurso,
            int idCiclo,
            String nombre,
            String fechaInicio,
            String fechaFin,
            boolean activo) {

        String sql = """
            UPDATE curso_academico
            SET
                Id_Ciclo = ?,
                Nombre = ?,
                Fecha_Inicio = ?,
                Fecha_Fin = ?,
                Activo = ?
            WHERE Id_CursoAcademico = ?
            """;

        try (Connection conexion = ConexionBD.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setInt(1, idCiclo);
            ps.setString(2, nombre);
            setFecha(ps, 3, fechaInicio);
            setFecha(ps, 4, fechaFin);
            ps.setBoolean(5, activo);
            ps.setInt(6, idCurso);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al actualizar el curso académico:");
            e.printStackTrace();
        }

        return false;
    }

    /**
     * Elimina un curso académico por su identificador.
     */
    public boolean eliminar(int idCurso) {

        String sql = """
            DELETE FROM curso_academico
            WHERE Id_CursoAcademico = ?
            """;

        try (Connection conexion = ConexionBD.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setInt(1, idCurso);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al eliminar el curso académico:");
            e.printStackTrace();
        }

        return false;
    }

    /** Obtiene la edición académica activa de un ciclo, si existe. */
    public Curso obtenerActivoPorCiclo(int idCiclo) {
        String sql = "SELECT ca.Id_CursoAcademico, ca.Id_Ciclo, ca.Nombre, ca.Fecha_Inicio, ca.Fecha_Fin, ca.Activo, c.Nombre AS nombreCiclo, f.Nombre AS nombreFormacion "
                + "FROM curso_academico ca INNER JOIN ciclo c ON c.Id_Ciclo=ca.Id_Ciclo "
                + "INNER JOIN formacion f ON f.Id_Formacion=c.Id_Formacion "
                + "WHERE ca.Id_Ciclo=? AND ca.Activo=1 ORDER BY ca.Id_CursoAcademico DESC LIMIT 1";
        try (Connection conexion = ConexionBD.getConexion(); PreparedStatement ps = conexion.prepareStatement(sql)) {
            ps.setInt(1, idCiclo);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Curso curso = new Curso();
                    curso.setIdCurso(rs.getInt("Id_CursoAcademico"));
                    curso.setIdCiclo(rs.getInt("Id_Ciclo"));
                    curso.setNombre(rs.getString("nombreCiclo"));
                    curso.setFormacion(rs.getString("nombreFormacion"));
                    curso.setCursoAcademico(rs.getString("Nombre"));
                    curso.setFechaInicio(rs.getString("Fecha_Inicio"));
                    curso.setFechaFin(rs.getString("Fecha_Fin"));
                    curso.setActivo(rs.getBoolean("Activo"));
                    return curso;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("No se pudo consultar la edición académica activa", e);
        }
        return null;
    }

    private void setFecha(PreparedStatement ps, int indice, String fecha) throws SQLException {
        if (fecha == null || fecha.isBlank()) {
            ps.setNull(indice, java.sql.Types.DATE);
        } else {
            ps.setDate(indice, java.sql.Date.valueOf(fecha));
        }
    }

}
