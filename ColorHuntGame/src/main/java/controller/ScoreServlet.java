//package controller;
//
//import javax.servlet.*;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;
//import java.io.IOException;
//
//@WebServlet("/ScoreServlet")
//public class ScoreServlet extends HttpServlet {
//
//    protected void doGet(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//
//        HttpSession session = request.getSession(false);
//
//        if (session == null || session.getAttribute("user") == null) {
//            response.sendRedirect("login.jsp");
//            return;
//        }
//
//        int score = Integer.parseInt(request.getParameter("score"));
//        double accuracy = Double.parseDouble(request.getParameter("accuracy"));
//        int level = Integer.parseInt(request.getParameter("level"));
//
//        request.setAttribute("score", score);
//        request.setAttribute("accuracy", accuracy);
//        request.setAttribute("level", level);
//
//        request.getRequestDispatcher("result.jsp").forward(request, response);
//    }
//}
package controller;

import dao.ScoreDAO;
import model.Score;
import model.User;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/ScoreServlet")
public class ScoreServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User u = (User) session.getAttribute("user");

        if (u == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int score = Integer.parseInt(request.getParameter("score"));
        double accuracy = Double.parseDouble(request.getParameter("accuracy"));
        int level = Integer.parseInt(request.getParameter("level"));

        // SAVE SCORE
        Score s = new Score();
        s.setUserId(u.getId());
        s.setScore(score);
        s.setAccuracy(accuracy);
        s.setLevel(level);

        ScoreDAO.saveScore(s);

        request.setAttribute("score", score);
        request.setAttribute("accuracy", accuracy);
        request.setAttribute("level", level);

        request.getRequestDispatcher("result.jsp").forward(request, response);
    }
}
