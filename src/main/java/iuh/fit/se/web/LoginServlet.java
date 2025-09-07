package iuh.fit.se.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // Demo: không xác thực thật, chỉ echo tên người dùng
        String username = req.getParameter("username");
        req.setAttribute("username", username);
        req.getRequestDispatcher("/i18n-login.jsp").forward(req, resp);
    }
}
