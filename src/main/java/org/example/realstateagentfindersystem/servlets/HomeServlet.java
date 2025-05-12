package org.example.realstateagentfindersystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.example.realstateagentfindersystem.fileHandlers.StatsHandler;

import java.io.IOException;
import java.util.HashMap;

@WebServlet(name="HomeServlet", urlPatterns = "/home")
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HashMap<String, Integer> stats = StatsHandler.statsHandler();
        request.setAttribute("stats", stats);
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}
