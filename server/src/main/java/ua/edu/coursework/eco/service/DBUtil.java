package ua.edu.coursework.eco.service;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public final class DBUtil {

    private static final String DEFAULT_URL =
            "jdbc:mysql://localhost:3306/eco_incidents?useSSL=false&serverTimezone=UTC&characterEncoding=UTF-8";
    private static final String DEFAULT_USER = "root";
    private static final String DEFAULT_PASSWORD = "";

    private static final Properties FILE_PROPS = new Properties();

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new IllegalStateException("MySQL JDBC Driver not found on classpath", e);
        }
        try (InputStream in = DBUtil.class.getClassLoader().getResourceAsStream("db.properties")) {
            if (in != null) {
                FILE_PROPS.load(in);
            }
        } catch (IOException e) {
            throw new IllegalStateException("Failed to load db.properties", e);
        }
    }

    private DBUtil() {
    }

    public static Connection getConnection() throws SQLException {
        String url = System.getProperty("db.url",
                System.getenv().getOrDefault("DB_URL", FILE_PROPS.getProperty("db.url", DEFAULT_URL)));
        String user = System.getProperty("db.user",
                System.getenv().getOrDefault("DB_USER", FILE_PROPS.getProperty("db.user", DEFAULT_USER)));
        String password = System.getProperty("db.password",
                System.getenv().getOrDefault("DB_PASSWORD", FILE_PROPS.getProperty("db.password", DEFAULT_PASSWORD)));
        return DriverManager.getConnection(url, user, password);
    }
}
