// xcode: set sdk=iOS

//
//  Arrays.swift
//  
//
//  Created by Aaron Dominguez Lopez on 12/5/26.
//

/*
 ----- ARRAYS -----
 Ordered collection that stores multiple values of the same type in a single variable
 Each value has an index starting at 0.
 
 -- Syntax --
 
 var/let arrayName:[dataType] = [values1, value2, value3]
 
 */
import Playgrounds

#Playground {
    print("----- ARRAYS -----")
    
    //Basic array (String)
    
    var dishes:[String] = ["Pizza", "Pasta", "Soup"]
    print(dishes)
    print(dishes[0])
    print(dishes[1])
    print(dishes[2])
    // print(dishes[7]) ERROR
    
    // Counting items in an Array
    print(dishes.count)

    // C.R.U.D Create Read Update Delete

    // Adding a new dish in the Array (append)
    dishes.append("Salad")
    print(dishes)
    
    // Adding a new dish by position
    dishes.insert("Coffee", at: 1)
    print(dishes)
    
    // Update by position
    dishes[1] = "Soda"
    print(dishes)
    
    // Remove a dish by position
    dishes.remove(at:3) //Removing Soup
    print(dishes)
    
    /*
     Mini-Challenge
     
     Create an array with your top 3 favorite desserts and print them
     */
    print ("\n-- Mini-challenge: favorite desserts")
    
    var desserts:[String] = ["Oreo ice cream", "Flan", "Oreo Cheesecake"]
    print(desserts)
    
    // Array - Hobbies
    var hobbies:[String] = ["Drawing", "Running", "Photography"]
    
    // Array - a new hobby to the end
    hobbies.append("Gaming")
    print(hobbies)
    
    // Remove the second hobby
    hobbies.remove(at: 1)
    print(hobbies)
    // Print how many hobbies you have
    print(hobbies.count)
    // Add a new hobby at position 1
    hobbies.insert("Bowling", at: 0)
    print(hobbies)
    
    /*
     ----- forEach -----
     Modern way to loop, this method is like for-loop
     
     -- Syntax --
     
     collection.forEach { loopvariable in  // loopVariable = iterator variable
        // Do something with the element
     }
     
     */
    
    hobbies.forEach{ hobby in
        print(hobby)
    }
    
    //For loop
    for hobby in hobbies {
        print(hobby)
    }
}
