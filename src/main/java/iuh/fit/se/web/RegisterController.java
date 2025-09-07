package iuh.fit.se.web;

import iuh.fit.se.dao.UserRepo;
import iuh.fit.se.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet({"/account/register","/account/list"})
public class RegisterController extends HttpServlet {
    private final UserRepo repo = new UserRepo();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        if ("/account/list".equals(path)) {
            req.setAttribute("users", repo.all());
            req.getRequestDispatcher("/WEB-INF/views/user-list.jsp").forward(req, resp);
        } else {
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User u = new User(
                req.getParameter("username"),
                req.getParameter("email"),
                req.getParameter("fullName"),
                req.getParameter("password")
        );
        repo.add(u);
        resp.sendRedirect(req.getContextPath()+"/account/list");
    }
}
