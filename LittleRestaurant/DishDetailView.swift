//
//  DishDetailView.swift
//  Aboutview
//
//  Created by Aaron Dominguez Lopez on 12/12/26.
//

import SwiftUI

struct DishDetailView: View {
    // Logic section
    let dish = Dish(
        name: "Greek Salad",
        category: "SALADS",
        price: 11.00,
        description: "A classic Caesar salad featuring crisp Romaine lettuce leaves tossed with crunchy croutons and creamy dressing.",
        imageName: "greek-salad"
    )
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Image(dish.imageName)
                    .resizable() //Change dimensions
                    .scaledToFill()
                    .frame(height: 250) // Size of the image
                    .clipped() // Make the image an element and not a background
                
                Text(dish.name)
                    .bold()
                    .font(.system(size: 40))
                    .foregroundStyle(.black)
                    .padding(.leading)
                
                Text(dish.category)
                    .font(.system(size: 18))
                    .foregroundStyle(.gray)
                    .bold()
                    .padding(.leading)
                
                Text("\(dish.price, specifier: "%.2f")")
                    .bold()
                    .foregroundStyle(.green)
                    .font(.system(size: 20))
                    .padding(.leading)
                
                Text(dish.description)
                    .foregroundStyle(.gray)
                    .font(.system(size: 18))
                    .padding(.leading)
            }
        }
        .navigationTitle(dish.name)
        
    }
}

#Preview {
    DishDetailView()
}
