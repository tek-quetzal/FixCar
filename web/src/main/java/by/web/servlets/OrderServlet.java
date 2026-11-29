package by.web.servlets;

import by.fixcar.exceptions.ValidationException;
import by.fixcar.model.Status;
import by.fixcar.service.exceptions.DuplicateEntityException;
import by.fixcar.service.services.CarService;
import by.fixcar.service.services.MechanicService;
import by.fixcar.service.services.OrderService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/orders")
public class OrderServlet extends HttpServlet {
    private final MechanicService mechanicService = new MechanicService();
    private final CarService carService = new CarService();
    private final OrderService orderService = new OrderService();



    private int parseIntOrThrow(String value,String errorMessage){
        try {
            return Integer.parseInt(value.trim());
        } catch (NumberFormatException|NullPointerException e) {
            throw new ValidationException(errorMessage);
        }
    }

    private Status parseStatusOrThrow(String value,String errorMessage){
        try {
            return Status.valueOf(value);
        } catch (NumberFormatException|NullPointerException e) {
            throw new ValidationException(errorMessage);
        }
    }


    private BigDecimal parseCostOrThrow(String value, String errorMessage){
        try {
            String normalCost = value.trim().replace(",",".");
            return new BigDecimal(normalCost);
        } catch (NumberFormatException|NullPointerException e) {
            throw new ValidationException(errorMessage);
        }
    }





    private void showOrders(HttpServletRequest req,HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("cars", carService.getAll());
        req.setAttribute("mechanics", mechanicService.getAll());
        req.setAttribute("statuses", Status.values());

        String carIdParam = req.getParameter("carId");
        String mechanicIdParam = req.getParameter("mechanicId");
        String statusParam = req.getParameter("status");

        Status status = (statusParam == null || statusParam.isBlank()) ? null : Status.valueOf(statusParam);
        Integer mechanicId = (mechanicIdParam == null || mechanicIdParam.isBlank()) ? null : Integer.parseInt(mechanicIdParam);
        Integer carId =  (carIdParam == null || carIdParam.isBlank()) ? null : Integer.parseInt(carIdParam);
        req.setAttribute("orders",orderService.filter(status, mechanicId,carId));

        req.getRequestDispatcher("/WEB-INF/jsp/orders.jsp").forward(req,resp);
    }

    private void showForm(HttpServletRequest req,HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("cars", carService.getAll());
        req.setAttribute("mechanics", mechanicService.getAll());
        req.setAttribute("statuses", Status.values());
        req.getRequestDispatcher("/WEB-INF/jsp/order-form.jsp").forward(req,resp);
    }



    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if("create".equals(action)){
            showForm(req,resp);
        }
        else if("change".equals(action)){
            int id = Integer.parseInt(req.getParameter("id"));
            req.setAttribute("order",orderService.getById(id));
            showForm(req,resp);
        }
        else{
            showOrders(req,resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        String description = req.getParameter("description");

        try {
            if ("change".equals(action)) {
                int id = parseIntOrThrow(req.getParameter("id"),"Некорректный ID заказа");
                int mechanicId = parseIntOrThrow(req.getParameter("mechanicId"),"Вам нужно выбрать механика");
                Status status = parseStatusOrThrow(req.getParameter("status"),"Вам нужно выбрать статус");
                BigDecimal cost = parseCostOrThrow(req.getParameter("cost"),"Стоимость должна быть указана числом");
                orderService.update(id,description,cost,status,mechanicId);
            }
            else if ("create".equals(action)) {
                int carId = parseIntOrThrow(req.getParameter("carId"),"Вам нужно выбрать автомобиль");
                int mechanicId = parseIntOrThrow(req.getParameter("mechanicId"),"Вам нужно выбрать механика");
                BigDecimal cost = parseCostOrThrow(req.getParameter("cost"),"Стоимость должна быть указана числом");
                orderService.create(description,cost,carId,mechanicId);

            } else if ("delete".equals(action)) {
                int id = parseIntOrThrow(req.getParameter("id"),"Некорректный ID заказа");
                orderService.delete(id);
            }
            else { resp.sendError(400, "Неизвестное действие"); return; }


            String filter = req.getParameter("ownerId");
            String path = req.getContextPath() + "/cars";
            if(filter != null && !filter.isBlank()){
                path+="?ownerId=";
                path+=filter;
            }

            resp.sendRedirect(path);

        }

        catch(ValidationException | DuplicateEntityException e){
            if ("delete".equals(action)) {
                req.setAttribute("error", e.getMessage());

            }
            else{
                req.setAttribute("error", e.getMessage());

            }
        }
    }

}
