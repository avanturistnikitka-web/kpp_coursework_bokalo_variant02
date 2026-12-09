package ua.edu.coursework.eco.service;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class DBUtil {

    private static final String DEFAULT_URL =
            "jdbc:mysql://localhost:3306/eco_incidents?useSSL=false&serverTimezone=UTC&characterEncoding=utf8";
    private static final String DEFAULT_USER = "root";
    private static final String DEFAULT_PASSWORD = "";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new IllegalStateException("MySQL JDBC Driver not found on classpath", e);
        }
    }

    private DBUtil() {
    }

    public static Connection getConnection() throws SQLException {
        String url = System.getProperty(
                "db.url",
                System.getenv().getOrDefault("DB_URL", DEFAULT_URL)
        );
        String user = System.getProperty(
                "db.user",
                System.getenv().getOrDefault("DB_USER", DEFAULT_USER)
        );
        String password = System.getProperty(
                "db.password",
                System.getenv().getOrDefault("DB_PASSWORD", DEFAULT_PASSWORD)
        );
        return DriverManager.getConnection(url, user, password);
    }
}
