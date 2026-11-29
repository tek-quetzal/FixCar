package by.web.filters;

import by.fixcar.service.exceptions.NotFoundException;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;


@WebFilter("/*")
public class ExceptionFilter extends HttpFilter {

    @Override
    protected void doFilter(HttpServletRequest req, HttpServletResponse resp, FilterChain chain) throws IOException, ServletException {
        try{
            chain.doFilter(req, resp);
        }
        catch(NotFoundException e){
            resp.setStatus(404);
            req.setAttribute("uri",req.getRequestURI());
            req.setAttribute("error",e.getMessage());
            req.getRequestDispatcher("/WEB-INF/jsp/error-404.jsp").forward(req,resp);
        }
        catch(NumberFormatException e){
            resp.setStatus(400);
            req.setAttribute("uri",req.getRequestURI());
            req.setAttribute("error","В поле, где ожидалось число, введено некорректное значение");
            req.getRequestDispatcher("/WEB-INF/jsp/error-404.jsp").forward(req,resp);
        }

    }
}
