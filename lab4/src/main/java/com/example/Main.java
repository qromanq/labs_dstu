package com.example;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class Main {
    private static final Logger logger = LoggerFactory.getLogger(Main.class);
    
    public static void main(String[] args) {
        logger.info("Hello, World!");
        System.out.println("Приложение запущено");
    }
    
    public static String getGreeting() {
        return "Hello, World!";
    }
}