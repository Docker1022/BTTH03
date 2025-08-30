package Test;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    private final String serverName = "DESKTOP-NVIT459\\MYSQLSERVER";
    private final String dbName = "LoginDB";
    private final String portNumber = "1433";
    private final String instance = "";

    public Connection getConnectionW() throws Exception {
        String url = "jdbc:sqlserver://" + serverName + (instance != null && !instance.trim().isEmpty() ? "\\" + instance : "") + ":" + portNumber
                + ";integratedSecurity=true;encrypt=true;trustServerCertificate=true;databaseName=" + dbName;
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        return DriverManager.getConnection(url);
    }
}