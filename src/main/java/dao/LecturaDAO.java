package dao;

import config.ConexionBD;
import model.Lectura;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LecturaDAO {

    // ALTA
    public boolean insertar(Lectura l) {
        String sql = "INSERT INTO lecturas (nombre, apellido, id_usuario, alerta_usuario, ip_maquina, " +
                     "particulas_malas, co2_aire, temperatura_aire, concentracion_gases, " +
                     "alerta_amarilla, alerta_roja, alerta_azul) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, l.getNombre());
            ps.setString(2, l.getApellido());
            ps.setInt(3, l.getIdUsuario());
            ps.setString(4, l.getAlertaUsuario());
            ps.setString(5, l.getIpMaquina());
            ps.setDouble(6, l.getParticulasMalas());
            ps.setDouble(7, l.getCo2Aire());
            ps.setDouble(8, l.getTemperaturaAire());
            ps.setDouble(9, l.getConcentracionGases());
            ps.setBoolean(10, l.isAlertaAmarilla());
            ps.setBoolean(11, l.isAlertaRoja());
            ps.setBoolean(12, l.isAlertaAzul());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // OBTENER ÚLTIMA LECTURA PARA LA WEB EN TIEMPO REAL
    public Lectura obtenerUltima() {
        String sql = "SELECT * FROM lecturas ORDER BY id DESC LIMIT 1";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                Lectura l = new Lectura();
                l.setId(rs.getInt("id"));
                l.setNombre(rs.getString("nombre"));
                l.setApellido(rs.getString("apellido"));
                l.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
                l.setIdUsuario(rs.getInt("id_usuario"));
                l.setAlertaUsuario(rs.getString("alerta_usuario"));
                l.setIpMaquina(rs.getString("ip_maquina"));
                l.setParticulasMalas(rs.getDouble("particulas_malas"));
                l.setCo2Aire(rs.getDouble("co2_aire"));
                l.setTemperaturaAire(rs.getDouble("temperatura_aire"));
                l.setConcentracionGases(rs.getDouble("concentracion_gases"));
                l.setAlertaAmarilla(rs.getBoolean("alerta_amarilla"));
                l.setAlertaRoja(rs.getBoolean("alerta_roja"));
                l.setAlertaAzul(rs.getBoolean("alerta_azul"));
                return l;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // LECTURA COMPLETA
    public List<Lectura> listarTodas() {
        List<Lectura> lista = new ArrayList<>();
        String sql = "SELECT * FROM lecturas ORDER BY id DESC";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Lectura l = new Lectura();
                l.setId(rs.getInt("id"));
                l.setNombre(rs.getString("nombre"));
                l.setApellido(rs.getString("apellido"));
                l.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
                l.setIdUsuario(rs.getInt("id_usuario"));
                l.setAlertaUsuario(rs.getString("alerta_usuario"));
                l.setIpMaquina(rs.getString("ip_maquina"));
                l.setParticulasMalas(rs.getDouble("particulas_malas"));
                l.setCo2Aire(rs.getDouble("co2_aire"));
                l.setTemperaturaAire(rs.getDouble("temperatura_aire"));
                l.setConcentracionGases(rs.getDouble("concentracion_gases"));
                l.setAlertaAmarilla(rs.getBoolean("alerta_amarilla"));
                l.setAlertaRoja(rs.getBoolean("alerta_roja"));
                l.setAlertaAzul(rs.getBoolean("alerta_azul"));
                lista.add(l);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    // MODIFICACIÓN
    public boolean actualizar(Lectura l) {
        String sql = "UPDATE lecturas SET nombre=?, apellido=?, id_usuario=?, alerta_usuario=?, ip_maquina=?, " +
                     "particulas_malas=?, co2_aire=?, temperatura_aire=?, concentracion_gases=?, " +
                     "alerta_amarilla=?, alerta_roja=?, alerta_azul=? WHERE id=?";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, l.getNombre());
            ps.setString(2, l.getApellido());
            ps.setInt(3, l.getIdUsuario());
            ps.setString(4, l.getAlertaUsuario());
            ps.setString(5, l.getIpMaquina());
            ps.setDouble(6, l.getParticulasMalas());
            ps.setDouble(7, l.getCo2Aire());
            ps.setDouble(8, l.getTemperaturaAire());
            ps.setDouble(9, l.getConcentracionGases());
            ps.setBoolean(10, l.isAlertaAmarilla());
            ps.setBoolean(11, l.isAlertaRoja());
            ps.setBoolean(12, l.isAlertaAzul());
            ps.setInt(13, l.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // BAJA
    public boolean eliminar(int id) {
        String sql = "DELETE FROM lecturas WHERE id=?";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}