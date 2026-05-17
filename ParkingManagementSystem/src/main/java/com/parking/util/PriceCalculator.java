package com.parking.util;

public class PriceCalculator {

    public static double calculateAmount(String vehicleType, int noOfDays) {

        double rate = 0;

        if (vehicleType.equalsIgnoreCase("bike")) {
            rate = 10;
        } else if (vehicleType.equalsIgnoreCase("car")) {
            rate = 30;
        } else if (vehicleType.equalsIgnoreCase("truck")) {
            rate = 50;
        }

        double baseAmount = rate * noOfDays;

        double discount = 0;
        if (noOfDays >= 30) {
            discount = baseAmount * 0.05;
        }

        double serviceCharge = baseAmount * 0.02;

        return baseAmount - discount + serviceCharge;
    }
}
