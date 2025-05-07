package org.example.realstateagentfindersystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.example.realstateagentfindersystem.fileHandlers.LoginHandler;

import java.io.*;

@WebServlet(name="AgentLogin", urlPatterns = "/agent-login")
public class AgentLoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        LoginHandler login = new LoginHandler();
        boolean isLoginSuccessfull = login.isLoginSuccesfull(email, password, "agent");

        if (isLoginSuccessfull) {
            getServletContext().getRequestDispatcher("/AdminDashboard.jsp").forward(request, response);
            LoginHandler.agentStatusUpdater(email, password);
        } else {
            request.setAttribute("error", "Email or Password is Incorrect !");
            request.getRequestDispatcher("AgentLogin.jsp").forward(request, response);
        }

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        getServletContext().getRequestDispatcher("/AgentLogin.jsp").forward(request, response);
    }

}
