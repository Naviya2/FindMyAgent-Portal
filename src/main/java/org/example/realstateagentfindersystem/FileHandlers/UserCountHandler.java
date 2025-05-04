package org.example.realstateagentfindersystem.FileHandlers;

import java.io.*;

public class UserCountHandler {
    public int UsersCount(String filename) throws IOException {
        return LinesCount(filename);
    }

    public int AgentsCount(String filename) throws IOException {
        return LinesCount(filename);
    }

    public int LinesCount(String filename) throws IOException{
        InputStream is = getClass().getClassLoader().getResourceAsStream(filename);
        if (is == null) {
            throw new FileNotFoundException("File not found: " + filename);
        }

        try (BufferedReader br = new BufferedReader(new InputStreamReader(is))) {
            int linesCount = 0;
            while ((br.readLine()) != null) {
                linesCount++;
            }
            return  linesCount;
        }
    }

    public int activeAgents() throws IOException{
        InputStream is = getClass().getClassLoader().getResourceAsStream("agents.txt");
        if (is == null) {
            throw new FileNotFoundException("File not found: " + "agents.txt");
        }

        try (BufferedReader br = new BufferedReader(new InputStreamReader(is))) {
            int activeCount = 0;
            String line;
            while ((line = br.readLine()) != null) {
                String[] parts =  line.split("\\|");
                if (parts[6].equals("Online")){
                    activeCount++;
                }
            }
            return  activeCount;
        }
    }
}
