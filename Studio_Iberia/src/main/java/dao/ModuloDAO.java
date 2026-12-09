package dao;

import model.Modulo;
import model.Ciclo;
import util.ConexionBD;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ModuloDAO {

    // Obtener ciclo
    public Ciclo obtenerCiclo(int idCiclo) {

        String sql = """
            SELECT Id_Ciclo, Nombre, Siglas
            FROM ciclo
            WHERE Id_Ciclo = ?
        """;

        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idCiclo);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    Ciclo ciclo = new Ciclo();

                    ciclo.setId(rs.getInt("Id_Ciclo"));
                    ciclo.setNombre(rs.getString("Nombre"));
                    ciclo.setSiglas(rs.getString("Siglas"));

                    return ciclo;
                }
            }

        } catch (SQLException e) {
            throw new RuntimeException("Error al consultar el ciclo: " + e.getMessage(), e);
        }

        return null;
    }

    // Obtener ciclo mediante sus siglas (DAW, ASIR, etc.)
    public Ciclo obtenerCicloPorSiglas(String siglas) {

        String sql = """
        SELECT Id_Ciclo, Nombre, Siglas
        FROM ciclo
        WHERE Siglas = ?
          AND Estado = 1
        LIMIT 1
    """;

        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, siglas);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    Ciclo ciclo = new Ciclo();

                    ciclo.setId(rs.getInt("Id_Ciclo"));
                    ciclo.setNombre(rs.getString("Nombre"));
                    ciclo.setSiglas(rs.getString("Siglas"));

                    return ciclo;
                }
            }

        } catch (SQLException e) {
            throw new RuntimeException(
                    "Error al buscar el ciclo: " + e.getMessage(), e
            );
        }

        return null;
    }


    public Modulo obtenerModulo(int idModulo) {
        String sql = "SELECT Id_Modulo, Id_Ciclo, Nombre, Descripcion, Orden, Estado, Curso, Icono, TextoEnlace, Enlace FROM modulo WHERE Id_Modulo=?";
        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idModulo);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Modulo m = new Modulo();
                    m.setId(rs.getInt("Id_Modulo")); m.setNombre(rs.getString("Nombre"));
                    m.setDescripcion(rs.getString("Descripcion")); m.setOrden(rs.getInt("Orden"));
                    m.setEstado(rs.getBoolean("Estado")); m.setCurso(rs.getInt("Curso"));
                    m.setIcono(rs.getString("Icono")); m.setTextoEnlace(rs.getString("TextoEnlace"));
                    m.setEnlace(rs.getString("Enlace"));
                    return m;
                }
            }
        } catch (SQLException e) { throw new RuntimeException("No se pudo consultar el módulo", e); }
        return null;
    }

    // Listar todos los módulos de un ciclo
    public List<Modulo> listarPorCiclo(int idCiclo) {

        List<Modulo> modulos = new ArrayList<>();

        String sql = """
            SELECT Id_Modulo, Nombre, Descripcion, Orden, Estado, Curso, Icono, TextoEnlace, Enlace
            FROM modulo
            WHERE Id_Ciclo = ?
            ORDER BY Curso, Orden, Nombre
        """;

        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idCiclo);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Modulo modulo = new Modulo();

                    modulo.setId(rs.getInt("Id_Modulo"));
                    modulo.setNombre(rs.getString("Nombre"));
                    modulo.setDescripcion(rs.getString("Descripcion"));
                    modulo.setOrden(rs.getInt("Orden"));
                    modulo.setEstado(rs.getBoolean("Estado"));
                    modulo.setCurso(rs.getInt("Curso"));
                    modulo.setIcono(rs.getString("Icono"));
                    modulo.setTextoEnlace(rs.getString("TextoEnlace"));
                    modulo.setEnlace(rs.getString("Enlace"));

                    modulos.add(modulo);
                }
            }

        } catch (SQLException e) {
            throw new RuntimeException("Error al listar módulos: " + e.getMessage(), e);
        }

        return modulos;
    }

    // Listar módulos activos de un ciclo y curso (1.º o 2.º)
    public List<Modulo> listarPorCicloYCurso(int idCiclo, int curso) {

        List<Modulo> modulos = new ArrayList<>();

        String sql = """
            SELECT Id_Modulo, Nombre, Descripcion, Orden, Estado, Curso, Icono, TextoEnlace, Enlace
            FROM modulo
            WHERE Id_Ciclo = ?
              AND Curso = ?
              AND Estado = 1
            ORDER BY Orden, Nombre
        """;

        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idCiclo);
            ps.setInt(2, curso);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Modulo modulo = new Modulo();

                    modulo.setId(rs.getInt("Id_Modulo"));
                    modulo.setNombre(rs.getString("Nombre"));
                    modulo.setDescripcion(rs.getString("Descripcion"));
                    modulo.setOrden(rs.getInt("Orden"));
                    modulo.setEstado(rs.getBoolean("Estado"));
                    modulo.setCurso(rs.getInt("Curso"));
                    modulo.setIcono(rs.getString("Icono"));
                    modulo.setTextoEnlace(rs.getString("TextoEnlace"));
                    modulo.setEnlace(rs.getString("Enlace"));

                    modulos.add(modulo);
                }
            }

        } catch (SQLException e) {
            throw new RuntimeException("Error al listar módulos por curso: " + e.getMessage(), e);
        }

        return modulos;
    }


    // Listado completo para los filtros del CMS, incluidos módulos inactivos.
    public List<Modulo> listarTodos() {
        List<Modulo> modulos = new ArrayList<>();
        String sql = "SELECT Id_Modulo, Nombre, Descripcion, Orden, Estado, Curso, Icono, TextoEnlace, Enlace "
                + "FROM modulo ORDER BY Id_Modulo ASC";
        try (Connection con = ConexionBD.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Modulo modulo = new Modulo();
                modulo.setId(rs.getInt("Id_Modulo"));
                modulo.setNombre(rs.getString("Nombre"));
                modulo.setDescripcion(rs.getString("Descripcion"));
                modulo.setOrden(rs.getInt("Orden"));
                modulo.setEstado(rs.getBoolean("Estado"));
                modulo.setCurso(rs.getInt("Curso"));
                modulo.setIcono(rs.getString("Icono"));
                modulo.setTextoEnlace(rs.getString("TextoEnlace"));
                modulo.setEnlace(rs.getString("Enlace"));
                modulos.add(modulo);
            }
        } catch (SQLException e) {
            throw new RuntimeException("No se pudieron listar los módulos del CMS.", e);
        }
        return modulos;
    }

    // Crear módulo (compatibilidad con formularios anteriores)
    public boolean crear(int idCiclo, String nombre, String descripcion, int orden) {

        return crear(idCiclo, 1, nombre, descripcion, orden, "", "Ver contenido", "");
    }

    // Crear módulo indicando primero o segundo
    public boolean crear(int idCiclo, int curso, String nombre,
            String descripcion, int orden) {
        return crear(idCiclo, curso, nombre, descripcion, orden, "", "Ver contenido", "");
    }

    public boolean crear(int idCiclo, int curso, String nombre,
            String descripcion, int orden, String icono, String textoEnlace, String enlace) {

        if (curso < 1 || curso > 3) {
            throw new IllegalArgumentException("El curso debe ser 1, 2 o 3.");
        }

        String sql = """
            INSERT INTO modulo
                (Id_Ciclo, Curso, Nombre, Descripcion, Orden, Estado, Icono, TextoEnlace, Enlace)
            VALUES (?, ?, ?, ?, ?, 1, ?, ?, ?)
        """;

        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idCiclo);
            ps.setInt(2, curso);
            ps.setString(3, nombre);
            ps.setString(4, descripcion);
            ps.setInt(5, orden);
            ps.setString(6, icono);
            ps.setString(7, textoEnlace);
            ps.setString(8, enlace);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            throw new RuntimeException("Error al crear el módulo: " + e.getMessage(), e);
        }
    }

    // Modificar módulo (compatibilidad con formularios anteriores)
    public boolean actualizar(
            int idModulo,
            int idCiclo,
            String nombre,
            String descripcion,
            int orden,
            boolean estado) {

        return actualizar(idModulo, idCiclo, 1, nombre,
                descripcion, orden, estado, "", "Ver contenido", "");
    }

    // Modificar módulo indicando primero o segundo
    public boolean actualizar(
            int idModulo, int idCiclo, int curso, String nombre,
            String descripcion, int orden, boolean estado) {
        return actualizar(idModulo, idCiclo, curso, nombre, descripcion, orden, estado, "", "Ver contenido", "");
    }

    public boolean actualizar(
            int idModulo, int idCiclo, int curso, String nombre,
            String descripcion, int orden, boolean estado,
            String icono, String textoEnlace, String enlace) {

        if (curso < 1 || curso > 3) {
            throw new IllegalArgumentException("El curso debe ser 1, 2 o 3.");
        }

        String sql = """
            UPDATE modulo
            SET Curso = ?, Nombre = ?, Descripcion = ?, Orden = ?, Estado = ?,
                Icono = ?, TextoEnlace = ?, Enlace = ?
            WHERE Id_Modulo = ? AND Id_Ciclo = ?
        """;

        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, curso);
            ps.setString(2, nombre);
            ps.setString(3, descripcion);
            ps.setInt(4, orden);
            ps.setBoolean(5, estado);
            ps.setString(6, icono);
            ps.setString(7, textoEnlace);
            ps.setString(8, enlace);
            ps.setInt(9, idModulo);
            ps.setInt(10, idCiclo);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            throw new RuntimeException("Error al actualizar el módulo: " + e.getMessage(), e);
        }
    }

    // Eliminar módulo
    public boolean eliminar(int idModulo, int idCiclo) {

        String sql = """
            DELETE FROM modulo
            WHERE Id_Modulo = ?
              AND Id_Ciclo = ?
        """;

        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idModulo);
            ps.setInt(2, idCiclo);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            throw new RuntimeException("Error al eliminar el módulo: " + e.getMessage(), e);
        }
    }

    // Devuelve el primer módulo activo asociado al curso académico
    public int obtenerPrimerModuloPorCurso(int idCursoAcademico) {

        String sql = """
            SELECT m.Id_Modulo
            FROM modulo m
            INNER JOIN curso_academico ca
                ON ca.Id_Ciclo = m.Id_Ciclo
            WHERE ca.Id_CursoAcademico = ?
              AND m.Estado = 1
            ORDER BY m.Orden, m.Id_Modulo
            LIMIT 1
        """;

        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idCursoAcademico);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }

        } catch (SQLException e) {
            throw new RuntimeException("No se pudo localizar el módulo del curso.", e);
        }
    }
}
