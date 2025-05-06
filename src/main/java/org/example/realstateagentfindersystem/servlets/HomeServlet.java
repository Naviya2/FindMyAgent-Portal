package org.example.realstateagentfindersystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.example.realstateagentfindersystem.fileHandlers.UserCountHandler;

import java.io.IOException;
import java.util.HashMap;

@WebServlet(name="HomeServlet", urlPatterns = "/home")
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        UserCountHandler usCount = new UserCountHandler();
        HashMap<String, Integer> stats= new HashMap<>();
        try {
            int userCount = usCount.UsersCount("D:\\Lab Submissions\\Y1S2\\OOP Projects\\RealStateAgentFinderSystem\\src\\app-data\\users.txt");
            int agentCount = usCount.AgentsCount("D:\\Lab Submissions\\Y1S2\\OOP Projects\\RealStateAgentFinderSystem\\src\\app-data\\agents.txt");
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
