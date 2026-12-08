//
//  Switch.swift
//  Aboutview
//
//  Created by Aaron Dominguez Lopez on 12/2/26.
//

/*
 ----- SWITCH -----
 lets you compare one value against multiple possible cases and run different
 code depending on which cases matches. Is's used when you want to check conditions in a clean, organized way.
 
 -- Syntax --
 switch value {
 case pattern1:
    // code to run if value matches pattern1
 case pattern2:
    // code to run if values matches pattern2
 default:
    //code to run if no cases match
 }
 */
import Playgrounds

#Playground {
    
    print("------SWITCH -----")
    
    print("\n-- Numbers (Int) ---")
    
    let number = 15
    
    switch number {
    case 1:
        print("One")
    case 2:
        print("Two")
    default:
        print("Other")
    }
    
    //Example 2
    
    let position = 2
    
    switch position {
    case 1:
        print("🥇 You came first")
    case 2:
        print("🥈 You came second")
    case 3:
        print("🥉 You came third")
    default:
        print("You placed \(position)") // \ means string interpolation
    }
        //Example 3
        print("\n-- Text (String), Matching multiple values --")
        //A, A+ -> Excellent
        //B, B+ -> Good Job
        //C -> You passed
        //default -> Try again
        
        let grade = "D-"
        
        switch grade{
        case "A", "A+":
            print("Excellent")
        case "B", "B+":
            print("Good Job")
        case "C":
            print("You passed")
        default:
            print("Try again")
        }
    
    //Example 4
    print("\n-- Number (Int), using range --")
    // 90-100 show -> "Grade A"
    //80-89 show -> "Grade B"
    //70-79 show -> "Grade C"
    //default show -> "Grade D"
    
    let score = 99
    
    switch score {
    case 90...100:
        print("Grade A")
    case 80...89:
        print("Grade B")
    case 79...79:
        print("Grade C")
    default:
        print("Grade D")
    }
    
}






