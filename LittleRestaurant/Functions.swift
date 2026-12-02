// xcode: set sdk=iOS

//
//  Functions.swift
//  
//
//  Created by Aaron Dominguez Lopez on 11/30/26.
//

import Playgrounds

//Function
/*Syntax
 
 func functionName(parameter1: Type,parameter2: Type)
 Return Type{
    //function body
    //logic goes here
 }
    
 */
#Playground {
    //Example 1 - no param, no return
    
    func printWelcome(){
        print("Hello Cohort 15")
    }
    printWelcome()
    
    //Example 2 - 1 parameter
    func greet(person:String) -> String{
        let greeting = "Hello" + person + "!"
        return greeting
    }
    
    let msg = greet(person: "Mark")
    print(msg)
    
    //Example 3 - 2 parameter
    
    func add(number1:Int,number2:Int) -> Int {
        return number1 + number2
    }
    var result = add(number1: -2,number2: -6)
    print(result)
    
    // Example 4 - unnamed parameters
    
    func mult(_ number1: Int, _ number2: Int) -> Int {
        return number1 * number2
    }
    
    result = mult(2,3)
    print(result)
    
    /* MiniChallenge 1
     1.  Define a function called welcomeStudent.
     2.  The function should take one parameter: name of type String.
     3.  The function should return a String.
     4.  Inside the function, build a message like: "Welcome, [name]! Ready to learn Swift?".
     5.  Call the function with a sample name and print the result.
     */
    
    func welcomeStudent(student:String) -> String{
        return "Welcome, \(student)! Ready to learn Swift?"
    }
    let message = welcomeStudent(student: "Aaron")
    print(message)
    // Mini-Challenge 2
    // A restaurant needs a smarter delivery message.
    // The app should tell the customer:
    //   - If minutes == 0:  "Your order is ready!"
    //   - If minutes <= 15: "Almost there — ready in X minutes."
    //   - If minutes <= 45: "On its way — ready in X minutes."
    //   - If minutes > 45:  "Running late. Estimated time: X minutes."
    //
    // 1. Create a function called deliveryStatus(minutes: Int) -> String
    // 2. Use if / else if / else to return the right message
    // 3. Test it with: 0, 10, 30, 60
    
    var minutes:Int = 25
    if minutes == 0{
        print("Your order is ready!")
    } else if minutes <= 15{
        print("Almost there — ready in \(minutes) minutes.")
    } else if minutes <= 45{
        print("On its way — ready in \(minutes) minutes.")
    } else{
        print("Running late. Estimated time: \(minutes) minutes.")
    }
    
}
