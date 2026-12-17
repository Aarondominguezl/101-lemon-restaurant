//
//  DishListView.swift
//  Aboutview
//
//  Created by Aaron Dominguez Lopez on 12/14/26.
//

import SwiftUI

struct DishListView: View {
    // Logic
    
    @State private var dishes:[Dish] = [ // Dish is a custom datatype because it has strings and doubles
        Dish(
            name: "Pancake",
             category: "Breakfast",
             price: 7.25,
             description: "Fluffy pancakes topped with butter and maple syrup.",
             imageName: "pancake"
            ),

        
        Dish(
            name: "Greek Salad",
             category: "Salads",
             price: 11.00,
             description: "A classic Caesar salad featuring crisp Romaine lettuce leaves tossed with crunchy croutons and creamy dressing.",
             imageName: "greek-salad"
            ),
        
        Dish(
            name: "Horchata",
             category: "Drinks",
             price: 3.00,
             description: "A traditional Mexican drink made from sweetened rice milk and cinnamon.",
             imageName: "agua-de-horchata"
            ),
        
        Dish(
            name: "Caesar salad",
             category: "Salads",
             price: 9.50,
             description: "Crisp romaine lettuce tossed with creamy Caesar dressing, Parmesan cheese, and croutons.",
             imageName: "Caesar-Salad"
            ),
        
        Dish(
            name: "Adobada Tacos",
             category: "Main Courses",
             price: 2.75,
             description: "Tacos of pork marinated in a red adobo sauce made from dried chilies and spices, served on corn tortillas.",
             imageName: "Tacos-de-Adobada"
            ),
        
        Dish(
            name: "Pozole",
             category: "Main Courses",
             price: 16.50,
             description: "Traditional Mexican soup made with large, tender hominy and meat simmered in a rich red chili broth.",
             imageName: "Pozole"
            ),
        
        Dish(
            name: "Chilaquiles",
             category: "Breakfast",
             price: 15.00,
             description: "Freshly cut, house-fried corn tortillas bathed in your choice of salsa verde or salsa roja, finished with crema and queso fresco. Choose shredded chicken or a fried egg on top.",
             imageName: "Chilaquiles"
            ),
        
        Dish(
            name: "Lotus Cheesecake",
             category: "Desserts",
             price: 5.75,
             description: "Creamy cheesecake on a crunchy caramelized Lotus cookie crust, topped with Lotus spread and whipped cream.",
             imageName: "Lotus-Cheesecake"
            ),
        
    ]
    
    var categories = ["All", "Breakfast", "Salads", "Main Courses", "Desserts", "Drinks"]
    
    @State private var selectedCategory: String = "All"
    
    // Computed property
    var filteredDishes:[Dish] {
        if selectedCategory == "All" {
            return dishes
        } else {
            return dishes.filter { $0.category == selectedCategory }
        }
    }
    
    
    var body: some View {
        NavigationStack {
            ZStack {
                VStack (alignment: .leading){
                    // Title
                    Text("Find the Best Food Around You")
                        .bold()
                        .font(.system(size: 40))
                        .padding(.leading)
                    
                    // Subtitle
                    Text("Discover Food")
                        .font(.system(size: 20, weight: .bold))
                    
                    // Categories Menu
                    ScrollView(.horizontal, showsIndicators: false) { // showsIndicators: false to remove the line indicator
                        HStack{
                            ForEach(categories, id:\.self) { category in
                            Text(category)
                                    .bold()
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background(
                                        selectedCategory == category
                                        ? .black
                                        : .gray.opacity(0.45)
                                    ) // Ternary operator
                                    .foregroundStyle(
                                        selectedCategory == category
                                        ? .white
                                        : .black
                                    )
                                    .onTapGesture { // What you want to do when the option category is clicked
                                        selectedCategory = category
                                    }
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                            }
                        }
                    }
                        
                        
                    // Grid(cuadriculas)
                    ScrollView {
                        LazyVGrid(columns: [GridItem(spacing: 1), GridItem()],spacing: 5) {
                            ForEach(filteredDishes) { dish in  //Before: ForEach(dishes, id:\.name) { dish in
                                // id:\(name) and not id\.self because is a custom id(its in the dish file)
                                VStack (alignment: .leading) {
                                    Image(dish.imageName)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 100)
                                        .clipped()
                                    
                                    Text(dish.name)
                                        .bold()
                                        .font(.title3)
                                    
                                    Text(dish.description).lineLimit(2)
                                        .foregroundStyle(.black.opacity(0.6))
                                    
                                    Text("$\(dish.price, specifier: "%.2f")")
                                        .bold()

                                }
                                .background(.gray.opacity(0.09))
                                .padding(13)
                            }
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    DishListView()
}
