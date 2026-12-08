// xcode: set sdk=iOS

//
//  BillCalculatorView.swift
//  
//
//  Created by Aaron Dominguez Lopez on 11/30/26.
//

import SwiftUI

struct BillCalculatorView: View {
    //constants
    let restaurantName:String = "Little Lemon"
    let adultPrice:Double = 15.00
    let childPrice:Double = 8.00
    let taxRate = 0.08
    
    //State variables
    @State private var adults = 2
    @State private var children = 0
    @State private var hasDiscount = false
    
    //functiones
    //1. base subtotal
    func calculateSubTotal(adults:Int,children:Int) -> Double{
        return Double(adults) * adultPrice + Double(children) * childPrice
    }
    //2.Calculate Discount
    func calculateDiscount(subtotal:Double, hasDiscount:Bool) -> Double{
        if !hasDiscount{
            return 0.0
        }
        if subtotal >= 100 {
            return subtotal * 0.20
        } else{
            return subtotal * 0.10
        }
    }
    func calculateTaxes(amount:Double) -> Double{
        return amount * taxRate
    }
    
    var body: some View {
        Form{
            //Header
            Section{
                HStack{
                    Image(systemName:"fork.knife")
                        .foregroundStyle(.green)
                        .font(.title)
                    VStack(alignment: .leading){
                        Text("Bill Calculator")
                            .font(.title2)
                            .bold()
                        Text(restaurantName)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            //Inputs
            Section("Your group"){
                Stepper("Adults \(adults)",value: $adults,in: 1...10)
                Stepper("Child \(children)",value: $children,in: 0...10)
                Toggle("Apply discount",isOn:$hasDiscount) //Switch to turn the discount on or off
            }
            //Breakdown
            Section("Breakdown"){
                let subtotal = calculateSubTotal(adults: adults, children: children)
                let discount = calculateDiscount(subtotal:subtotal,hasDiscount:hasDiscount)
                let afterDiscount = subtotal - discount
                let taxes = calculateTaxes(amount:afterDiscount)
                let total = afterDiscount + taxes //Formula to get the final price
                
                HStack{
                    Text("Subtotal: ")
                    Spacer() //Move the subtotal all the way to the right
                    Text("\(String(format:"%.2f",subtotal))") //format:"%.2f" tells the program to round to 2 decimal places
                }
                if hasDiscount{
                    HStack{
                        Text("Discount")
                        Spacer()
                        Text("\(String(format:"%.2f",discount))")
                    }
                }
                HStack{
                    Text("Taxes 8%")
                    Spacer()
                    Text("\(String(format:"%.2f",taxes))")
                }
                HStack{
                    Text("Total")
                        .bold()
                    Spacer()
                    Text("\(String(format:"%.2f",total))")
                        .bold()
                }
            } //Section
            //Per Person
            Section("Per Person"){
                /* Copy Paste all the constants of Breakdown section
                 */
                let subtotal = calculateSubTotal(adults: adults, children: children)
                let discount = calculateDiscount(subtotal:subtotal,hasDiscount:hasDiscount)
                let afterDiscount = subtotal - discount
                let taxes = calculateTaxes(amount:afterDiscount)
                let total = afterDiscount + taxes //Formula to get the final price
                
                let people = adults + children
                let perPerson = total / Double(people) //Since total is a double I convert people to doble so it can be divided
                
                HStack{
                    Text("People")
                        .bold()
                    Spacer()
                    Text("\(people)")
                        .bold()
                }
                HStack{
                    Text("Per Person")
                        .bold()
                    Spacer()
                    Text("\(String(format:"%.2f",perPerson))")
                        .bold()
                }
                
            }
        }//Form
    }
}

#Preview {
    BillCalculatorView()
}
