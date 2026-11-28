// xcode: set sdk=iOS

//
//  AboutView.swift
//  Aboutview
//
//  Created by Aaron Dominguez Lopez on 11/23/26.
//

import SwiftUI

struct AboutView: View {
    var body: some View {
        
        VStack{
        
        Text("About Little Lemon")
            .font(.title)
            .bold()
            .foregroundStyle(.green)
        
        Text("Little Lemon is a cozy Mediterranean restaurant serving fresh and healthy dishes. Our goal is to bring people together through great food and warm hospitality.")
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .bold()
            .padding()
        }
        
        HStack{
        Image(systemName: "fork.knife.circle")
                .foregroundStyle(.yellow)
                .padding(.horizontal,4)
                .font(.largeTitle)
        Image(systemName: "pizza.slice.fill")
                .foregroundStyle(.yellow)
                .padding(.horizontal,4)
                .font(.largeTitle)
        Image(systemName: "map")
                .foregroundStyle(.yellow)
                .padding(.horizontal,4)
                .font(.largeTitle)
        }
    }
}

#Preview {
    AboutView()
}
