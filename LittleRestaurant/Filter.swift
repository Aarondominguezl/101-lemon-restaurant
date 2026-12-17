//
//  Filter.swift
//  Aboutview
//
//  Created by Aaron Dominguez Lopez on 12/16/26.
//

/*
 ----- FILTER -----
 Array method that creates a new array containing only elements that satisfy the fiven condition.
 Filter keeps only the items that return true.
 It does not modify the original array, it returns a new one.
 
 -- Syntax --
 
 collection.filter { $0 condition }
 */

import Playgrounds

#Playground {
    print("----- FILTER -----")
    
    // Filter: Numbers (Greather than 5)
    let values = [2, 41, 16, 1, 35]
    
    let bigValues = values.filter { $0 > 5}
    print(bigValues)
    
    let students = [
        //key: value
        "Tim": 28,
        "Aaron": 36,
        "Cole": 19,
        "Mark": 17,
        "Leo": 68,
        "Michael": 22
    ]
    
    // $0.key -> the name
    // $0.value -> the age(number)
    
    let longNames = students.filter { $0.key.count  > 5 }
    
    print(longNames.isEmpty ? "No elements yet" : longNames) // Ternary operator
    
    // Mini-challenge
    //Filter: Students in Advanced level
    
    let studentLevels = [
        "Michael": "Beginner",
        "Dwight": "Beginner",
        "Jim": "Advanced",
        "Pam": "Intermediate",
        "Angela": "Intermediate",
        "Oscar": "Advanced"
    ]
    
    let advancedStudents = studentLevels.filter { $0.value == "Advanced"}
    print(advancedStudents)
    
}
