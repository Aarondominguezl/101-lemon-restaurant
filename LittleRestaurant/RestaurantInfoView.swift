// xcode: set sdk=iOS

//
//  RestaurantInfoView.swift
//  
//
//  Created by Aaron Dominguez Lopez on 12/7/26.
//

import SwiftUI

struct RestaurantInfoView: View {
    // Logic here
    let socialMedia:[String:String] = [
        "Instagram": "@lemon",
        "Facebook": "facebook.com/lemon",
        "TikTok": "@lemon.restaurant"
    ]
    let services:[String:String] = [
        "Wi-fi": "Free",
        "Reservations": "Yes",
        "Takeout": "Available",
        "Catering": "Available",
        "Delivery": "Available",
        "Parking": "Yes"
    ]
    
    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Social Media")){
                    ForEach(Array(socialMedia), id: \.key) { key,value in  // To use ForEach we need to make the dictionary to an Array

                        HStack {
                            Text(key)
                                .font(.headline)
                            
                            Spacer()
                            
                            Text(value)
                                .foregroundStyle(.gray)
                        }
                    }
                    
                }
                
                Section(header: Text("Services")) {
                    ForEach(Array(services), id: \.key) { key,value in
                        HStack {
                            Text(key)
                                .font(.headline)
                            
                            Spacer()
                            
                            Text(value)
                                .foregroundStyle(.gray)
                        }
                    }
                }
            }
            .navigationTitle("Restaurant Information")
        }
    }
}

#Preview {
    RestaurantInfoView()
}
