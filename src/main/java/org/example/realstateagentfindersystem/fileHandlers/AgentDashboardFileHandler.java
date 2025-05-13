package org.example.realstateagentfindersystem.fileHandlers;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.util.HashMap;

public class AgentDashboardFileHandler {
    public static HashMap<String, String> agentSession(String email, String password) {
        File file = new File("D:\\Lab Submissions\\Y1S2\\OOP Projects\\RealStateAgentFinderSystem\\src\\app-data\\agents.txt");
        HashMap<String, String> agentDetails = new HashMap<>();

        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split("\\|");
                if (parts[2].equals(email) && parts[3].equals(password)) {
                    String agentId = parts[0];
                    String name = parts[1];
                    String image = parts[14];
                    String rating = parts[10];
                    String contactNumber = parts[11];

                    agentDetails.put("image", image);
                    agentDetails.put("id", agentId);
                    agentDetails.put("name", name);
                    agentDetails.put("rating", rating);
                    agentDetails.put("contact", contactNumber);
                    break;
                }
            }
        } catch (IOException e) {
            System.out.println("Error : " + e.getMessage());
        }
        return agentDetails;
    }
}
