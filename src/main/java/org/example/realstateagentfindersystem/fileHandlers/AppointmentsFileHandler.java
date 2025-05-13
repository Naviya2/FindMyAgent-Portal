package org.example.realstateagentfindersystem.fileHandlers;

import org.example.realstateagentfindersystem.models.Appointment;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;

public class AppointmentsFileHandler {

    public static boolean createAppointment(Appointment appointment) {
        boolean isAppointmentCreated = false;

        String id = appointment.generateAppointmentId();
        String appointmentAgent =  appointment.getAppointmentAgentName();
        String appointmentCreatedUser = appointment.getAppointmentCreatedUserName();
        String type = appointment.getAppointmentType();
        String priority = appointment.getPriority();
        String date = appointment.getAppointmentDate();
        String time = appointment.getAppointmentTime();
        String notes = appointment.getSpecialNotes();

        File file = new File("D:\\Lab Submissions\\Y1S2\\OOP Projects\\RealStateAgentFinderSystem\\src\\app-data\\appointments.txt");

        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, true))){
            String details = String.join("|", id, appointmentAgent,appointmentCreatedUser, type, priority, date, time, notes);
            writer.write(details);
            writer.newLine();
            isAppointmentCreated = true;

        } catch (IOException e) {
            System.out.println("Error : "+e.getMessage());
        }
        return isAppointmentCreated;
    }
}
