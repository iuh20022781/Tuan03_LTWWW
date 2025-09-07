package iuh.fit.se.web;

import iuh.fit.se.model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/registration-form")
public class RegistrationServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String first = req.getParameter("firstName");
        String last  = req.getParameter("lastName");
        String email = req.getParameter("email");
        String gender = req.getParameter("gender");
        String address = req.getParameter("address");
        String country = req.getParameter("country");
        String state = req.getParameter("state");
        String city = req.getParameter("city");
        String[] hobbies = req.getParameterValues("hobbies");
        String qualification = req.getParameter("qualification");

        int y = Integer.parseInt(req.getParameter("year"));
        int m = Integer.parseInt(req.getParameter("month"));
        int d = Integer.parseInt(req.getParameter("day"));

        Student st = new Student(first, last, email, gender,
                LocalDate.of(y, m, d), address, country, state, city, hobbies, qualification);

        req.setAttribute("student", st);
        req.getRequestDispatcher("/result-form.jsp").forward(req, resp);
    }
}
