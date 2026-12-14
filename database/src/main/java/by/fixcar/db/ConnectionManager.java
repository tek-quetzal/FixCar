package by.fixcar.db;
import by.fixcar.exceptions.DataAccessException;
import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class ConnectionManager {
    private static final String configFile  = "access.properties";
    private static final String URL_KEY = "db.url";
    private static final String LOGIN_KEY  = "db.login";
    private static final String PASSWORD_KEY = "db.password";
    private static  HikariDataSource DATA_SOURCE = null;


    static {
        Properties properties = new Properties();
        try(InputStream inputStream = ConnectionManager.class.getClassLoader().getResourceAsStream(configFile)){
            properties.load(inputStream);
            Class.forName("org.postgresql.Driver");


            HikariConfig config = new HikariConfig();
            config.setJdbcUrl(properties.getProperty(URL_KEY));
            config.setUsername(properties.getProperty(LOGIN_KEY));
            config.setPassword(properties.getProperty(PASSWORD_KEY));
            config.setMaximumPoolSize(10);
            config.setConnectionTimeout(10000);
            config.setPoolName("FixCarPool");
            DATA_SOURCE = new HikariDataSource(config);


        }

        catch (NullPointerException e){
            throw new DataAccessException("Файл " + configFile + " не найден! Он должен находится в database/src/main/resources",e);
        }

        catch (IOException | ClassNotFoundException e) {
            throw new DataAccessException("Ошибка инициализации драйвера или файла " + configFile, e);
        }
    }

    public static Connection getConnection(){
        try{
            return DATA_SOURCE.getConnection();
        } catch (SQLException e) {
            throw new DataAccessException("Ошибка получения доступа к базе данных!", e);
        }
    }
    public static void close() {
        if (DATA_SOURCE != null) {
            DATA_SOURCE.close();
        }
    }

    private ConnectionManager(){}
}

