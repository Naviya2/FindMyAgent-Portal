package org.example.realstateagentfindersystem.FileHandlers;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;

public class LoginHandler {
    public  boolean isLoginSuccesfull(String email, String password) throws IOException {
        boolean loginSuccessfull = false;
        InputStream is = getClass().getClassLoader().getResourceAsStream("agents.txt");

        try (BufferedReader br = new BufferedReader(new InputStreamReader(is))) {
            String line;
            while ((line = br.readLine()) != null) {
                String[] details = line.split("\\|");

                if (details[0].equals(email) && details[1].equals(password)) {
                    loginSuccessfull = true;
                    break;
                }
            }

        }
        return loginSuccessfull;
    }
}
