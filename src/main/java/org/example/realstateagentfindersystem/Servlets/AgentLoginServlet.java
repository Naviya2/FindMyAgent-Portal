package org.example.realstateagentfindersystem.Servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.example.realstateagentfindersystem.FileHandlers.LoginHandler;

import java.io.*;

@WebServlet(name="AgentLogin", urlPatterns = "/agent-login")
public class AgentLoginServlet extends HttpServlet {
    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        LoginHandler login = new LoginHandler();
        boolean isLoginSuccessfull = login.isLoginSuccesfull(email, password);

        if (isLoginSuccessfull) {
            getServletContext().getRequestDispatcher("/AgentDashboard.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Email or Password is Incorrect !");
            request.getRequestDispatcher("UserLogin.jsp").forward(request, response);
        }

    }

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        getServletContext().getRequestDispatcher("/AgentLogin.jsp").forward(request, response);
    }

}
