// xcode: set sdk=iOS

//
//  DrinkSizeSwitcher.swift
//  Aboutview
//
//  Created by Aaron Dominguez Lopez on 12/2/26.
//

import SwiftUI

struct DrinkSizeSwitcher: View {
    
    //State variables
    @State private var size = 2
    
    var body: some View {
        VStack {
            ZStack { //Layer Stack
                switch size {
                case 1:
                    Text("🥤")
                        .font(.system(size: 100))
                case 2:
                    Text("🥤")
                        .font(.system(size: 140))
                case 3:
                    Text("🥤")
                        .font(.system(size: 170))
                default:
                    Text("🥤")
                        .font(.system(size: 100))
                }
            }
            .animation(.easeInOut(duration: 0.6), value: size)
            
            //Labels (Small,Medium, Large)
            switch size {
            case 1:
                Text("Small Drink")
                    .font(.title)
            case 2:
                Text("Medium Drink")
                    .font(.title)
            case 3:
                Text("Large Drink")
                    .font(.title)
            default:
                Text("Small Drink")
                    .font(.title)
            }
            //Buttons
            HStack {
                Button("Small"){
                    //Purpose of the button
                    size = 1
                }
                Button("Medium"){
                    size = 2
                }
                Button("Large"){
                    size = 3
                }
            }
            .buttonStyle(.borderedProminent)
            
        }//VStack
        .frame(maxWidth: .infinity, maxHeight: .infinity) //Define width and high
        .background(.cyan.opacity(0.3))
    }
}

#Preview {
    DrinkSizeSwitcher()
}
