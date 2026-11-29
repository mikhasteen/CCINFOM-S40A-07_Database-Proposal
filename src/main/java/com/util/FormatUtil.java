//this class sets the format for inputs placed by the user 

package com.util;

public class FormatUtil{

    //email format
    public static String emailformat(String input){
        if (input == null){
            return null;
        }

        String email = input.trim().toLowerCase();

        if (email.length() <= 100 && email.matches("^[A-Za-z0-9+_.]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2.}$")){
            return email;
        }
        else{
            return null;
        }
    }

    //passport format 
    public static String passportformat(String input){
        if (input == null){
            return null;
        }

        String passport = input.trim().toUpperCase();

        if (passport.matches("[A-Z0-9]{6,9}")){
            return passport;
        }
        else{
            return null;
        }
    }

    //phone number only accepts digit inputs
    public static String phoneformat(String input){
        if(input == null){
            return null;
        }

        String phone = input.trim().replaceAll("]\\s\\-().]", "");

        if(phone.matches("\\+[1-9]\\d{7, 13}")){
            return phone;
        }
        else{
            return null;
        }
    }

    //phone number format (depending on country)
    public static String phoneformat(String countryCode, String number){
        if(countryCode == null || number == null){
            return null;
        }

        if(!number.trim().matches("[0-9\\s\\-().]+")){
            return null;
        }

        String digit = number.replaceAll("[^0-9]", "");
        digit = digit.replaceFirst("^0+", "");

        String phone = countryCode.trim() + digit;

        if(phone.matches("\\+[1-9]\\d{7, 13")){
            return phone;
        }
        else{
            return null;
        }
    }
}