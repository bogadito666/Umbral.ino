package config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConexionBD {
    private static final String URL = "jdbc:mysql://localhost:3306/calidad_de_aire?useSSL=false&serverTimezone=UTC";
    private static final String USER = "proyecto"; // Tu usuario de MySQL
    private static final String PASSWORD = "Fat-ima5totc"; // Tu contraseña de MySQL

    public static Connection getConexion() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return con;
    }
}