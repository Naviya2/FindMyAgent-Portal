package org.example.realstateagentfindersystem.fileHandlers;

import java.io.*;

public class UserCountHandler {
    public int UsersCount(String filename) throws IOException {
        return LinesCount(filename);
    }

    public int AgentsCount(String filename) throws IOException {
        return LinesCount(filename);
    }

    public int LinesCount(String filename) throws IOException{
        File file = new File(filename);
        try (BufferedReader br = new BufferedReader(new FileReader(file))) {
            int linesCount = 0;
            while ((br.readLine()) != null) {
                linesCount++;
            }
            return  linesCount;
        }
    }

    public int activeAgents() throws IOException{
        try (BufferedReader br = new BufferedReader(new FileReader("D:\\Lab Submissions\\Y1S2\\OOP Projects\\RealStateAgentFinderSystem\\src\\app-data\\agents.txt"))) {
            int activeCount = 0;
            String line;
            while ((line = br.readLine()) != null) {
                String[] parts =  line.split("\\|");
                if (parts[16].equals("Online")){
                    activeCount++;
                }
            }
            return activeCount;
        }
    }
}
