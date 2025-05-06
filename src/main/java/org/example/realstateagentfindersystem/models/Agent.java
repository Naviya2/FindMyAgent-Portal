package org.example.realstateagentfindersystem.models;

import java.time.LocalDate;
import java.util.UUID;

public class Agent extends User {
    private String licenseNumber;
    private String agency;
    private String[] specialization;

    public Agent() {}

    public Agent(String name, String contactNumber, String email, String password, LocalDate date, String licenseNumber, String agency, String[] specialization) {
        super(name, contactNumber, email, password, date);
        super.userId = generateUserId();
        this.licenseNumber = licenseNumber;
        this.agency = agency;
        this.specialization = specialization;
    }

    public String getLicenseNumber() {
        return licenseNumber;
    }

    public void setLicenseNumber(String licenseNumber) {
        this.licenseNumber = licenseNumber;
    }

    public String getAgency() {
        return agency;
    }

    public void setAgency(String agency) {
        this.agency = agency;
    }

    public String[] getSpecialization() {
        return specialization;
    }

    public void setSpecialization(String[] specialization) {
        this.specialization = specialization;
    }

    @Override
    public String generateUserId() {
        return "AG-"+ UUID.randomUUID().toString().substring(0, 8);
    }
}
