package org.example.realstateagentfindersystem.fileHandlers;

import org.example.realstateagentfindersystem.models.Admin;
import org.example.realstateagentfindersystem.models.Agent;
import org.example.realstateagentfindersystem.models.User;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.time.LocalDate;

public class RegistrationHandler {
    public boolean userRegistrationFileHandler(User user) {

        String userId = user.getUserId();
        String name = user.getName();
        String contactNumber = user.getContactNumber();
        String email = user.getEmail();
        String password = user.getPassword();
        LocalDate date = user.getDate();

        File file = new File("D:\\Lab Submissions\\Y1S2\\OOP Projects\\RealStateAgentFinderSystem\\src\\app-data\\users.txt");

        boolean isAccountCreated = false;

        try (BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(file, true))){
            String details = String.join("|", userId, name, email, password, contactNumber, date.toString());
            bufferedWriter.write(details+"\n");
            isAccountCreated = true;

        } catch (IOException e) {
            System.out.println("Error : "+e);
        }
        return isAccountCreated;
    }

    public boolean agentRegistrationFileHandler(Agent agent) {
        String agentId = agent.getUserId();
        String name = agent.getName();
        String email = agent.getEmail();
        String contactNumber = agent.getContactNumber();
        String licenseNumber = agent.getLicenseNumber();
        String agency = agent.getAgency();
        String location = agent.getLocation();
        String propertiesSold = agent.getPropertiesSold();
        String experience = agent.getExperience();
        String bio = agent.getBio();
        String reviewsCount = Integer.toString(agent.getReviewsCount());
        String[] languages = agent.getLanguages();
        String[] specialties = agent.getSpecialization();
        String password = agent.getPassword();
        String image = agent.getAgentImage();
        LocalDate date = agent.getDate();

        String languagesList = String.join(",", languages);
        String specializations = String.join(",", specialties);

        File file = new File("D:\\Lab Submissions\\Y1S2\\OOP Projects\\RealStateAgentFinderSystem\\src\\app-data\\agents.txt");

        boolean isAccountCreated = false;

        try (BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(file, true))){
            String details = String.join("|", agentId, name, email, password, licenseNumber, agency, location, propertiesSold, experience, bio, reviewsCount, contactNumber, languagesList, specializations, image, date.toString(), "Offline");
            bufferedWriter.write(details+"\n");
            isAccountCreated = true;

        } catch (IOException e) {
            System.out.println("Error : "+e.getMessage());
        }
        return isAccountCreated;
    }

    public static boolean adminRegistrationFileHandler(Admin admin) {
        String adminId = admin.generateUserId();
        String adminName = admin.getName();
        String contactNumber = admin.getContactNumber();
        String email = admin.getEmail();
        String password = admin.getPassword();
        LocalDate date = admin.getDate();
        String role = admin.getRole();

        File file = new File("D:\\Lab Submissions\\Y1S2\\OOP Projects\\RealStateAgentFinderSystem\\src\\app-data\\admins.txt");

        boolean isAccountCreated = false;

        try(BufferedWriter writer = new BufferedWriter(new FileWriter(file, true))) {
            String details = String.join("|", adminId, adminName, email, password, contactNumber, role, date.toString());
            writer.write(details+"\n");
            isAccountCreated = true;

        } catch (IOException e) {
            System.out.println("Error : "+e.getMessage());
        }
        return isAccountCreated;
    }

}
