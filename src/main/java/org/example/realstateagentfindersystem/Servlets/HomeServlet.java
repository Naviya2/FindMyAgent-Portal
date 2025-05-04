package org.example.realstateagentfindersystem.Servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.example.realstateagentfindersystem.FileHandlers.UserCountHandler;

import java.io.IOException;
import java.util.HashMap;

@WebServlet(name="HomeServlet", urlPatterns = "/home")
public class HomeServlet extends HttpServlet {

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        UserCountHandler usCount = new UserCountHandler();
        HashMap<String, Integer> stats= new HashMap<>();
        try {
            int userCount = usCount.UsersCount("users.txt");
            int agentCount = usCount.AgentsCount("agents.txt");
            int activeAgents = usCount.activeAgents();

            stats.put("totalUsers", userCount);
            stats.put("totalAgents", agentCount);
            stats.put("activeAgents", activeAgents);

        } catch (IOException e) {
            stats.put("totalUsers", 0);
            stats.put("totalAgents", 0);
            stats.put("activeAgents", 0);
            System.out.println("Error : "+e);
        }

        request.setAttribute("stats", stats);
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}
