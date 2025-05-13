package org.example.realstateagentfindersystem.fileHandlers;

import org.example.realstateagentfindersystem.models.Property;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;

public class PropertiesFileHandler {

    public static boolean addProperty(Property property) {
        boolean isPropertyAdded = false;

        String title = property.getPropertyTitle();
        String type = property.getPropertyType();
        String price = String.valueOf(property.getPrice());
        String status = property.getStatus();
        String address = property.getAddress();
        String city = property.getCity();
        String province = property.getProvince();
        String bedroomCount = String.valueOf(property.getBedroomCount());
        String bathroomCount = String.valueOf(property.getBathroomCount());
        String size = String.valueOf(property.getSize());
        String[] amenitiesList = property.getAmenities();
        String image = property.getPropertyImage();

        String amenities = String.join("," , amenitiesList);

        File file = new File("D:\\Lab Submissions\\Y1S2\\OOP Projects\\RealStateAgentFinderSystem\\src\\app-data\\properties.txt");

        try (BufferedWriter writer =  new BufferedWriter(new FileWriter(file, true))) {
            String details = String.join("|", title, type, price, status, address, city, province, bedroomCount, bathroomCount, size,amenities, image);
            writer.write(details);
            writer.newLine();
            isPropertyAdded = true;

        } catch (IOException e) {
            System.out.println("Error : " +e.getMessage());
        }

        return isPropertyAdded;
    }
}
