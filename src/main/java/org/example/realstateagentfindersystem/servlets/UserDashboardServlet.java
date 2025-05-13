package org.example.realstateagentfindersystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.realstateagentfindersystem.fileHandlers.UserDashboardSessionHandler;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "UserDashboard", urlPatterns = "/user-dashboard")
public class UserDashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("email");
        String password = (String) session.getAttribute("password");

        HashMap<String, String> user = UserDashboardSessionHandler.userSession(email, password);
        ArrayList<HashMap<String, String>> agentsList = UserDashboardSessionHandler.agentsList();

        request.setAttribute("user", user);
        request.setAttribute("agents", agentsList);

        request.getRequestDispatcher("/UserDashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        String email = (String) session.getAttribute("email");
        String password = (String) session.getAttribute("password");

        HashMap<String, String> user = UserDashboardSessionHandler.userSession(email, password);

        String userName = user.get("name");
        HttpSession newSession = request.getSession(true);
        newSession.setAttribute("userName", userName);
        response.sendRedirect("user-appointments");

    }
}
