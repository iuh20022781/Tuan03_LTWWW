package iuh.fit.se.web;

import iuh.fit.se.shop.CartBean;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import iuh.fit.se.shop.*;
import java.io.IOException;

@WebServlet("/cart")
public class CartController extends HttpServlet {
    private CartBean getCart(HttpSession session){
        CartBean cart = (CartBean) session.getAttribute("cart");
        if(cart==null){ cart=new CartBean(); session.setAttribute("cart", cart); }
        return cart;
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        CartBean cart = getCart(req.getSession());

        if (action == null) {
            req.getRequestDispatcher("/WEB-INF/views/shoppingCart.jsp").forward(req, resp);
            return;
        }

        switch (action) {
            case "add": {
                String id = req.getParameter("id");
                String model = req.getParameter("model");
                double price = Double.parseDouble(req.getParameter("price"));
                int qty = Integer.parseInt(req.getParameter("qty"));
                cart.add(id, model, price, qty);
                break;
            }
            case "update": {
                int idx = Integer.parseInt(req.getParameter("index"));
                int qty = Integer.parseInt(req.getParameter("qty"));
                cart.update(idx, qty);
                break;
            }
            case "delete": {
                int idx = Integer.parseInt(req.getParameter("index"));
                cart.delete(idx);
                break;
            }
            default:
                // không làm gì
                break;
        }

        req.getRequestDispatcher("/WEB-INF/views/shoppingCart.jsp").forward(req, resp);
    }


    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/shoppingCart.jsp").forward(req, resp);
    }
}
