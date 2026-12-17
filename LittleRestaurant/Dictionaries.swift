// xcode: set sdk=iOS
//
//  Dictionaries.swift
//  
//
//  Created by Aaron Dominguez Lopez on 12/7/26.
//

/*
 ---- DICTIONARIES -----
 Unordered collection that stores key-value pairs.
 Each key must be unique.
 Keys and values can be any type,but all keys must share the same type and all values must share the same type.
 
 -- Syntax --
 
 var/let dictionaryName:[keyType: ValueType] = [
 key1: value1,
 key2: value2
 key3: value3,
 ...
 ]
 */

import Playgrounds

#Playground {
    print("----- DICTIONARIES -----")
    
    // String Values
    let studentInformation:[String:String] = [
        "firstName": "Aaron",
        "lastName": "Dominguez",
        "cohort": "15",
        "email": "aarondominguez@sdgku.edu"
    ]
    
    print(studentInformation)
    
    // Accessing values
    
    //print(studentInformation["firstName"])
    //optional = if the firstName doesnt exist, the program won't work
    
    print(studentInformation["firstName"]!) //quits the optional on the print, but it secures that it will have the firstName
    print(studentInformation["firstName"] ?? "Not found")// Its the best option, if the code doesnt have the firstName, it will say Not found
    
    // Example 2
    let courseInformation:[String:String] = [
        "courseName": "iOS Development",
        "courseCode": "MDI1-102",
        "schedule": "Mon-The 5 PM"
    ]
    print(courseInformation["courseName"] ?? "Not found")
    print(courseInformation["courseCode"]!)
    
    // Int values
    var servingsAvailable:[String:Int] = [
        "Pizza": 12,
        "Pasta": 7,
        "Salad": 8
    ]
    
    print(servingsAvailable)
    
    print("\n-- Add Item --")
    // Add an item
    servingsAvailable["Soup"] = 4
    print(servingsAvailable)
    
    print("\n-- Update Item")
    servingsAvailable["Pizza"] = 10
    print(servingsAvailable)
    
    print("\n-- Remove Item --")
    servingsAvailable["Soup"] = nil // nil = Null
    print(servingsAvailable) // The soup is eliminated
    
    // .count
    print("Today we have \(servingsAvailable.count) dishes in the stock") // String Interpolation
    
    // Get all keys .keys
    print(servingsAvailable.keys)
    
    // Get all values .values
    print(servingsAvailable.values)
    
    // forEach
    var total = 0
    servingsAvailable.forEach { key,value in
        total+=value
    }
    print(total)
    
    // Remove all items
    servingsAvailable.removeAll()
    print(servingsAvailable)
    
    
}





