package by.web.listeners;


import by.fixcar.db.ConnectionManager;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

@WebListener
public class ConnectionListener implements ServletContextListener {
    @Override
    public void contextDestroyed(ServletContextEvent sce){
        ConnectionManager.close();
    }
}
