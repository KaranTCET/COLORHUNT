package controller;


import dao.UserDAO;
import model.User;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/LoginServlet")

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String pass = req.getParameter("password");

        User u = UserDAO.login(email, pass);

        if (u != null) {
            HttpSession session = req.getSession();
            session.setAttribute("user", u);

            if (u.getRole().equals("admin"))
                resp.sendRedirect("admin.jsp");
            else
                resp.sendRedirect("dashboard.jsp");
        } else {
            resp.sendRedirect("login.jsp?error=1");
        }
    }
}
