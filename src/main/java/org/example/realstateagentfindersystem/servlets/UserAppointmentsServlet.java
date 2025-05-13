package org.example.realstateagentfindersystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.realstateagentfindersystem.fileHandlers.AppointmentsFileHandler;
import org.example.realstateagentfindersystem.fileHandlers.UserDashboardSessionHandler;
import org.example.realstateagentfindersystem.models.Appointment;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name="UserAppointments", urlPatterns = "/user-appointments")
public class UserAppointmentsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ArrayList<HashMap<String, String>>  agents = UserDashboardSessionHandler.agentsList();
        request.setAttribute("agents", agents);
        request.getRequestDispatcher("/UserAppointments.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws  ServletException, IOException {

        String agentName = request.getParameter("agentName");
        String type = request.getParameter("appointmentType");
        String priority = request.getParameter("priority");
        String date = request.getParameter("appointmentDate");
        String time = request.getParameter("appointmentTime");
        String notes = request.getParameter("notes");

        HttpSession session = request.getSession();
        String createdUser = (String) session.getAttribute("userName");

        Appointment appointment = new Appointment();
        appointment.setAppointmentId();
        appointment.setAppointmentAgentName(agentName);
        appointment.setAppointmentCreatedUserName(createdUser);
        appointment.setAppointmentType(type);
        appointment.setPriority(priority);
        appointment.setAppointmentDate(date);
        appointment.setAppointmentTime(time);
        appointment.setSpecialNotes(notes);

        boolean isAppointmentCreated = AppointmentsFileHandler.createAppointment(appointment);

        if (isAppointmentCreated) {
            request.setAttribute("modalMessage", "Appointment Created Successfully ✅");
        } else {
            request.setAttribute("modalMessage", "Failed to Create Appointment ❌");
        }
        request.getRequestDispatcher("/UserAppointments.jsp").forward(request, response);
    }

}
