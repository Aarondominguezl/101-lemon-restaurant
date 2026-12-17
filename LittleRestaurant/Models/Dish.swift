//
//  Dish.swift
//  Aboutview
//
//  Created by Aaron Dominguez Lopez on 12/14/26.
//

import Foundation

struct Dish: Identifiable {
    var id = UUID() // Unique ID
    var name: String
    var category: String
    var price: Double
    var description: String
    var imageName: String
}
