//
//  Variables.swift
//  Aboutview
//
//  Created by Aaron Dominguez Lopez on 11/25/26.
//

import Foundation
import Playgrounds

#Playground("Variebles") {
    var restaurantName = "Little Lemon"
    print("Hello \(restaurantName)")
    
    restaurantName = "Little Lemon Bistro"
    print("Now we are called \(restaurantName)")
    
    let city = "San Diego"
    //let=constants and var=variables
    print("Our restaurant is located in \(city)")
    //string
    var specialDish = "Pasta"
    //int
    var availableTables = 5
    //double
    var dishPrice = 10.95
    //boolean
    var isOpen = true
    
    //Mini Challenge 1:
    //Create one variable of each type that describes something about a restaurant.
    
    //String- the dish of the day
    var dishoftheday: String = "Pizza"
    
    //Integer- how many employees are available in the restaurant
    var employees: Int = 10
    
    //Double- the exact price of the drinks in general
    var drinkPrice: Double = 3.5
    
    //Bool- if the client 
    var paymentapprove: Bool = true
}
