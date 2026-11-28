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
    @State private var userName = "" //empty cause is a readable and printable value that can be modify, checks reservation details(everything I write in there, it will be displayed in the name section, but also i can modify the Name section to display another name
    @State private var guestCount = 1
    @State private var phoneNumber = ""
    @State private var previewText = ""
    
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
            }//Section
            //reservation details
            Section(header: Text("Reservation details")){
                TextField("Name", text: $userName) //$userName calls the state variable
                    .textInputAutocapitalization(.words)
                    .autocorrectionDisabled(true)
                
                Stepper("Guest \(guestCount)",value:$guestCount,in: 1...10) //Stepper is 
            }
            //Contact
            //1. create a contact section
            //2. Create a textfield for the phone number
            //3. Create the state variable for the phone number
            
            Section(header: Text("Contact details")){
                TextField("Phone",text: $phoneNumber)
            }
            //Printing info
            Section(header:Text("Actions")){
                Button("Preview reservation"){
                    previewText = """
                        Name:\(userName)
                        """
                }
            }
            Section{
                Text(previewText)
            }
        }
    }
}


#Preview {
    ReservationForm()
}
