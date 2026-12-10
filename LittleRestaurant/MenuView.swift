// xcode: set sdk=iOS

//
//  MenuView.swift
//  
//
//  Created by Aaron Dominguez Lopez on 12/9/26.
//

import SwiftUI

struct MenuView: View {
    var body: some View {
        NavigationStack { // Enables to present additional views over the root view
            VStack {
                // Title
                Text("Lemon Restaurant")
                    .foregroundStyle(.green)
                    .font(.system(size: 50, weight: .heavy))
                    .multilineTextAlignment(.center)
                
                // Subtitle
                Text("Your favorite food")
                    .font(.system(size: 20, weight: .bold))
                
                // Icon
                Image(systemName: "fork.knife")
                    .font(.system(size:100))
                    .foregroundStyle(.green)
                
                // Buttons
                VStack (spacing: 20){
                    // Botton 1
                    NavigationLink {
                        DrinkSizeSwitcher()
                    } label: {
                        HStack {
                            Image(systemName: "cup.and.saucer.fill")
                                .font(.system(size:28))
                                .foregroundStyle(.white)
                            
                            Text("Show drink size")
                                .font(.system(size: 25))
                                .foregroundStyle(.white)
                            
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.green)
                        .clipShape(RoundedRectangle(cornerRadius: 12)) // Round the corners
                    }
                    //Button 2
                    NavigationLink {
                        DataListView()
                    } label: {
                        HStack {
                            Image(systemName: "list.bullet")
                                .font(.system(size: 28))
                                .foregroundStyle(.white)
                            
                            Text("Data List View")
                                .foregroundStyle(.white)
                                .font(.system(size: 25))
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.green)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    // Button 3
                    NavigationLink {
                        RestaurantInfoView()
                    } label: {
                        HStack {
                            Image(systemName: "fork.knife.circle.fill")
                                .font(.system(size: 28))
                                .foregroundStyle(.white)
                            
                            Text("Restaurant Info")
                                .foregroundStyle(.white)
                                .font(.system(size: 25))
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.green)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    // Button 4
                    NavigationLink {
                        BillCalculatorView()
                    } label: {
                        HStack {
                            Image(systemName: "wallet.bifold")
                                .font(.system(size: 28))
                                .foregroundStyle(.white)
                            
                            Text("Bill Calculator")
                                .foregroundStyle(.white)
                                .font(.system(size: 25))
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.green)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    // Button 5
                    NavigationLink {
                        ReservationForm()
                    } label: {
                        HStack {
                            Image(systemName: "calendar.circle")
                                .font(.system(size: 28))
                                .foregroundStyle(.white)
                            
                            Text("Reservations")
                                .foregroundStyle(.white)
                                .font(.system(size: 25))
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.green)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
                .padding(40)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.cyan.opacity(0.2))
        }//NavigationStack
    }
}

#Preview {
    MenuView()
}

