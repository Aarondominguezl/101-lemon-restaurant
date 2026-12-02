// xcode: set sdk=iOS

//
//  ReservationForm.swift
//  Aboutview
//
//  Created by Aaron Dominguez Lopez on 11/25/26.
//

import SwiftUI

struct ReservationForm: View {
    //constants
    let restaurantName = "Little Lemon"
    
    //state variables- if the value change, update the UI
    @State private var userName = "" /*empty cause is a readable and printable value that can be modify, checks reservation details(everything I write in there, it will be displayed in the name section, but also i can modify the Name section to display another name*/
    @State private var guestCount = 1
    @State private var phoneNumber = ""
    @State private var previewText = ""
    @State private var occasion = ""
    @State private var childrenCount = 0
    @State private var outdoorSeating = false
    
    //body-everything that is displayed to the user
    var body: some View {
        Form{
            //header
            Section{
                HStack{ //Horizontal stack
                    Image(systemName:"fork.knife")
                        .foregroundStyle(.green)
                        .font(.title2)
                    
                    VStack{  //Vertical stack
                        Text("\(restaurantName)")
                            .font(.title3) //letter size
                            .bold()
                        
                        Text("Reservation Form")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.vertical,4)//adds vertical space
            } //Section
            //reservation details
            Section(header: Text("Reservation details")){
                TextField("Name", text: $userName) //$userName calls the state variable
                    .textInputAutocapitalization(.words)
                    .autocorrectionDisabled(true)
                //Ask the user to write a Name for the reservation
                if userName.isEmpty {
                    Text("Please write a Name")
                        .font(.footnote)
                        .foregroundStyle(.red)
                }
                //Select the number of guests
                Stepper("Guest \(guestCount)",value:$guestCount,in: 1...10)
                //Show a warning message if there are 8 or more guests
                if guestCount > 8 {
                    Text("Large group, please call ahead")
                        .font(.footnote)
                        .foregroundStyle(.red)
                }
            }
            //Contact
            //1. create a contact section
            //2. Create a textfield for the phone number
            //3. Create the state variable for the phone number
            
            Section(header: Text("Contact details")){
                TextField("Phone",text: $phoneNumber)
                
                //Show a message to request a phone number and verifies that it has the 10 digits of a phone
                if phoneNumber.isEmpty {
                    Text("Phone number is required")
                        .font(.footnote)
                        .foregroundStyle(.red)
                } else if phoneNumber.count < 10 {
                    Text("Number too short - Keep typing")
                        .font(.footnote)
                        .foregroundStyle(.orange)
                } else {
                    Text("Looks good")
                        .font(.footnote)
                        .foregroundStyle(.green)
                }
            }
            
            
            Section(header: Text("Optional")){
                TextField("Occasion(Birthday,Anniversary,etc.)",text: $occasion)
                Stepper("Number of Children \(childrenCount)",value:$childrenCount,in: 0...5)
                
                //Show message only if there are children in the reservation
                if childrenCount > 0 {
                    Text("The table will be adjusted for the \(childrenCount) children")
                        .font(.footnote)
                        .foregroundStyle(.green)
                }
                
                Toggle("Outdoor seating", isOn: $outdoorSeating) //Turn outdoor seating to true
                
                if outdoorSeating {
                    Text("You will be seated in our outdoor area")
                        .font(.footnote)
                        .foregroundStyle(.green)
                }
            }
            .padding(.vertical, 0)
            
                //Printing info
                Section {
                    Button("Preview reservation"){
                        previewText = """
                        Name:\(userName)
                        Guest: \(guestCount)
                        Phone Number: \(phoneNumber)
                        Children: \(childrenCount)
                        Occasion: \(occasion)
                        Outdoor seating: \(outdoorSeating ? "Yes" : "No") 
                        """ //Ternary operator 
                    }
                }
            Section {
                Text(previewText)
            }
        } //Form
    }
}


#Preview {
    ReservationForm()
}
