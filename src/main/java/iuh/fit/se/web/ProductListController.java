package iuh.fit.se.web;

import iuh.fit.se.shop.ProductList;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/products")
public class ProductListController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("products", ProductList.all());
        req.getRequestDispatcher("/WEB-INF/views/modelList.jsp").forward(req, resp);
    }
}
