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
                
                Section(header: Text("New Section")) {
                    
                }
            }
            .navigationTitle("Restaurant Information")
        }
    }
}

#Preview {
    RestaurantInfoView()
}
