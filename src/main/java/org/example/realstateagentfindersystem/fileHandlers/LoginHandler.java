package org.example.realstateagentfindersystem.fileHandlers;

import java.io.*;

public class LoginHandler {
    public  boolean isLoginSuccesfull(String email, String password, String role) throws IOException {
        boolean loginSuccessfull = false;
        String path;
        if (role.equals("user")) {
            path = "D:\\Lab Submissions\\Y1S2\\OOP Projects\\RealStateAgentFinderSystem\\src\\app-data\\users.txt";
        } else {
            path = "D:\\Lab Submissions\\Y1S2\\OOP Projects\\RealStateAgentFinderSystem\\src\\app-data\\agents.txt";
        }

        try (BufferedReader br = new BufferedReader(new FileReader(path))) {
            String line;
            while ((line = br.readLine()) != null) {
                String[] details = line.split("\\|");

                if (details[2].equals(email) && details[3].equals(password)) {
                    loginSuccessfull = true;
                    break;
                }
            }
        } catch (IOException e) {
            System.out.println("Error : "+e);
        }
        return loginSuccessfull;
    }

    public static void agentStatusUpdater(String email, String password) {
        try (BufferedReader bfw = new BufferedReader(new FileReader("D:\\Lab Submissions\\Y1S2\\OOP Projects\\RealStateAgentFinderSystem\\src\\app-data\\agents.txt"))) {
            String line;
            while ((line = bfw.readLine()) != null) {
                String[] parts = line.split("\\|");

                if (parts[2].equals(email) && parts[3].equals(password)) {
                    parts[8] = "Online";
                    File newfile = new File("D:\\Lab Submissions\\Y1S2\\OOP Projects\\RealStateAgentFinderSystem\\src\\app-data\\agents.txt");
                    try (BufferedWriter writer = new BufferedWriter(new FileWriter(newfile))) {
                        String updatedLine = String.join("|", parts);
                            writer.write(updatedLine);
                    } catch (IOException e) {
                        System.out.println("Error : "+e);
                    }
                }
            }
        } catch (IOException e) {
            System.out.println("Error : "+e);
        }
    }
}
