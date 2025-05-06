package org.example.realstateagentfindersystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.realstateagentfindersystem.fileHandlers.RegistrationHandler;
import org.example.realstateagentfindersystem.models.Agent;
import org.example.realstateagentfindersystem.models.User;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet(name = "AgentSignup", urlPatterns = "/agent-signup")
@MultipartConfig
public class AgentSignupServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String contact = request.getParameter("contact");
        String password = request.getParameter("password");
        String licenseNumber = request.getParameter("licenseNumber");
        String agency = request.getParameter("agency");
        String[] specialties = request.getParameterValues("specialties");
        String confirmPassword = request.getParameter("confirmPassword");
        LocalDate date = LocalDate.now();

        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match !");

            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.setAttribute("contact", contact);
            request.setAttribute("licenseNumber", licenseNumber);
            request.setAttribute("agency", agency);

            request.getRequestDispatcher("/AgentSignup.jsp").forward(request, response);
        }

        Agent agent = new Agent();
        agent.setUserId();
        agent.setName(name);
        agent.setContactNumber(contact);
        agent.setEmail(email);
        agent.setPassword(password);
        agent.setLicenseNumber(licenseNumber);
        agent.setAgency(agency);
        agent.setSpecialization(specialties);
        agent.setDate(date);

        RegistrationHandler reg = new RegistrationHandler();
        boolean isAccCreated = reg.agentRegistrationFileHandler(agent);

        if (isAccCreated) {
            request.setAttribute("success", "Account Created Successfully. Please Login !!");
            request.getRequestDispatcher("/AgentLogin.jsp").forward(request, response);
        }
    }

    @Override
    protected  void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        getServletContext().getRequestDispatcher("/AgentSignup.jsp").forward(request, response);
    }
}
