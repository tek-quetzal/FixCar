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
@WebServlet("/orders")
public class OrderServlet extends HttpServlet {
    private final MechanicService mechanicService = new MechanicService();
    private final CarService carService = new CarService();
    private final OrderService orderService = new OrderService();







    private void filter(String carId,String mechanicId, String status){


    }

    private Integer parseIntOrThrow(String value,String errorMessage){
        try {
            return Integer.parseInt(value.trim());
        } catch (NumberFormatException e) {
            throw new ValidationException(errorMessage);
        }
        catch (NullPointerException e){
            return null;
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


    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");


        if("create".equals(action)){

        }
        else if("change".equals(action)){

        }
        else{
            showOrders(req,resp);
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



            } else if ("create".equals(action)) {



            } else if ("delete".equals(action)) {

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
