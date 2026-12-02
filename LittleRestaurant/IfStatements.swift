
//
//  IfStatements.swift
//  Aboutview
//
//  Created by Aaron Dominguez Lopez on 11/28/26.
//

/*
 ----- IF STATEMENTS -----
 
 -- syntax --
 
 if condition1 {
    // this block runs if condition1 is true
 } else if condition2 {
    //this block runs if condition1 is false and condition2 is true
 } else {
    //this block runs if none of the above conditions are true
 */


import Playgrounds

#Playground {
    
    var guests:Int = 17
    let capacity:Int = 10
    
    if guests > capacity {
        print("Over capacity")
    } else {
        print("We can seat this party")
    }
    
    //Example 2
    //rating >= 4.5 - Excellent
    //rating >= 3.5 - Good
    //Needs imptrovement <
    
    var rating:Double = 4.2
    
    if rating >= 4.5 {
        print("Excelent")
    } else if rating >= 3.5 {
        print("Good")
    } else {
        print("Needs improvement")
    }
    
    //Example 3
    let userName:String = "Mike"
    
    if userName == "Mike" {
        print("Welcome Mike")
    } else {
        print("Unknown user")
    }
    
    //Example 4
    let price = 12.0
    
    if price > 10 {
        print("Premium")
    } else {
        print("Regular")
    }
    
    /*Ternary operator
     condition ? true : false
    */
    price > 10 ? print("Premium") : print("Regular")
}
