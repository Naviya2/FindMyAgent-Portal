package org.example.realstateagentfindersystem;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name="UserLogin", urlPatterns = "/user-login")
public class UserLoginServlet extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");


    }

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {

    }

}
