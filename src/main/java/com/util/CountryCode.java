package com.util;

public class CountryCode {
    public static final String[][] LIST ={
        {"Philippines", "+63"},
        {"United States", "+1"},
        {"India", "+91"},
        {"China", "+86"},
        {"United Kingdom", "+44"},
        {"Sweden", "+46"}
    };

    public static boolean isValid(String code){
        if(code == null){
            return false;
        }
        for(int i = 0; i < LIST.length; i++){
            if(LIST[i][1].equals(code.trim())){
                return true;
            }
        }
        return false;
    }
}
