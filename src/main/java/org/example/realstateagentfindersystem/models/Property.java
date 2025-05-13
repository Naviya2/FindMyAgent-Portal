package org.example.realstateagentfindersystem.models;

public class Property {
    private String propertyTitle;
    private String propertyType;
    private double price;
    private String status;
    private String address;
    private String city;
    private String province;
    private int bedroomCount;
    private int bathroomCount;
    private double size;
    private String[] amenities;
    private String propertyImage;

    public Property() {}

    public Property(String propertyTitle, String propertyType, double price, String status, String address, String city, String province, int bedroomCount, int bathroomCount, double size, String[] amenities, String propertyImage) {
        this.propertyTitle = propertyTitle;
        this.propertyType = propertyType;
        this.price = price;
        this.status = status;
        this.address = address;
        this.city = city;
        this.province = province;
        this.bedroomCount = bedroomCount;
        this.bathroomCount = bathroomCount;
        this.size = size;
        this.amenities = amenities;
        this.propertyImage = propertyImage;
    }

    public String getPropertyTitle() {
        return propertyTitle;
    }

    public String getPropertyType() {
        return propertyType;
    }

    public double getPrice() {
        return price;
    }

    public String getStatus() {
        return status;
    }

    public String getAddress() {
        return address;
    }

    public String getProvince() {
        return province;
    }

    public String getCity() {
        return city;
    }

    public int getBedroomCount() {
        return bedroomCount;
    }

    public int getBathroomCount() {
        return bathroomCount;
    }

    public double getSize() {
        return size;
    }

    public String[] getAmenities() {
        return amenities;
    }

    public String getPropertyImage() {
        return propertyImage;
    }
}
