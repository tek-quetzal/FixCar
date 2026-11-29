package by.web.servlets;

import by.fixcar.exceptions.ValidationException;
import by.fixcar.service.exceptions.DuplicateEntityException;
import by.fixcar.service.services.CarService;
import by.fixcar.service.services.ClientService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
@WebServlet("/cars")
public class CarServlet extends HttpServlet {

    private final CarService carService = new CarService();
    private final ClientService clientService = new ClientService();


    private int parseIntOrThrow(String value,String errorMessage){
        try {
            return Integer.parseInt(value.trim());
        } catch (NumberFormatException | NullPointerException e) {
            throw new ValidationException(errorMessage);
        }
    }


    private void showCars(HttpServletRequest req,HttpServletResponse resp) throws ServletException, IOException {
        String filterOwnerId = req.getParameter("filterOwnerId");
        if(filterOwnerId!=null && !filterOwnerId.isBlank()){
            req.setAttribute("cars", carService.getByOwnerId(Integer.parseInt(filterOwnerId)));
        }
        else{
            req.setAttribute("cars", carService.getAll());
        }
        req.setAttribute("clients", clientService.getAll());
        req.getRequestDispatcher("/WEB-INF/jsp/cars.jsp").forward(req,resp);
    }

    private void showForm(HttpServletRequest req,HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("clients", clientService.getAll());
        req.getRequestDispatcher("/WEB-INF/jsp/car-form.jsp").forward(req,resp);
    }

    private void filterPathRedirect(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String filterOwnerId = req.getParameter("filterOwnerId");
        String path = req.getContextPath() + "/cars";
        if (filterOwnerId != null && !filterOwnerId.isBlank()) {
            path += "?filterOwnerId=";
            path += parseIntOrThrow(filterOwnerId,"Передан некорректный ID владельца для фильтра");
        }
        resp.sendRedirect(path);
    }



    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if("create".equals(action)){
            showForm(req,resp);
        }
        else if("change".equals(action)){
            int id = parseIntOrThrow(req.getParameter("id"), "Некорректный ID автомобиля");
            req.setAttribute("car",carService.getById(id));
            showForm(req,resp);
        }
        else{
            showCars(req,resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String action = req.getParameter("action");
        String brand = req.getParameter("brand");
        String model = req.getParameter("model");
        String licensePlate = req.getParameter("licensePlate");

        try {
            if ("change".equals(action)) {
                int id = parseIntOrThrow(req.getParameter("id"), "Некорректный ID автомобиля");
                int year = parseIntOrThrow(req.getParameter("year"), "Год выпуска должен быть указан числом");
                int ownerId = parseIntOrThrow(req.getParameter("ownerId"), "Необходимо выбрать владельца автомобиля");
                carService.update(id,brand,model,year,licensePlate,ownerId);

            } else if ("create".equals(action)) {
                int year = parseIntOrThrow(req.getParameter("year"), "Год выпуска должен быть указан числом");
                int ownerId = parseIntOrThrow(req.getParameter("ownerId"), "Необходимо выбрать владельца автомобиля");
                carService.create(brand,model,year,licensePlate,ownerId);

            } else if ("delete".equals(action)) {
                int id = parseIntOrThrow(req.getParameter("id"), "Некорректный ID автомобиля");
                carService.delete(id);
            }
            else { resp.sendError(400, "Неизвестное действие"); return; }

            filterPathRedirect(req,resp);

        }

        catch(ValidationException | DuplicateEntityException e){
            if ("delete".equals(action)) {
                req.setAttribute("error", e.getMessage());
                showCars(req,resp);
            }
            else{
                req.setAttribute("error", e.getMessage());
                showForm(req,resp);
            }
        }
    }
}
