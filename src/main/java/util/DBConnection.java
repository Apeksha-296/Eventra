package util;

import java.nio.file.Files;
import java.nio.file.Path;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class DBConnection {
    private static final String URL = System.getenv().getOrDefault(
            "EVENTRA_DB_URL", "jdbc:h2:file:./data/eventra;DATABASE_TO_LOWER=TRUE");
    private static final String USER = System.getenv().getOrDefault("EVENTRA_DB_USER", "sa");
    private static final String PASSWORD = System.getenv().getOrDefault("EVENTRA_DB_PASSWORD", "");

    private DBConnection() {}

    public static Connection getConnection() throws SQLException {
        if (URL.startsWith("jdbc:h2:")) {
            try {
                Class.forName("org.h2.Driver");
            } catch (ClassNotFoundException e) {
                throw new SQLException("H2 database driver is missing from the application", e);
            }
        }
        if (URL.startsWith("jdbc:h2:file:")) {
            String file = URL.substring("jdbc:h2:file:".length()).split(";", 2)[0];
            Path path = Path.of(file).toAbsolutePath().getParent();
            try {
                if (path != null) Files.createDirectories(path);
            } catch (java.io.IOException e) {
                throw new SQLException("Could not create database directory", e);
            }
        }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
