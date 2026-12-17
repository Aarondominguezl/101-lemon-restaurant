//
//  Structs.swift
//  Aboutview
//
//  Created by Aaron Dominguez Lopez on 12/12/26.
//
/*
  camelCase
  snake_case
  PascalCase
 */

/*
 ----- STRUCTS -----
 Custom data type that lets you group related values a behaviours together.
 - Struct is like a blueprint (defines the plan).
 - Structs define the shape of data, instances bring it to life.
 
 -- SYNTAX --
 struct StructureName {
 var/let propertyName1: ElementType
 var/let propertyName2: ElementType
 
    func fruncionName() {
        // function body
    }
 }
 */
import Playgrounds

#Playground {
    print("----- STRUCTS -----")
    // Example 1 - Basic Structure
    struct Dish {
        var name: String
        var price: Double
        var imageName: String
        func printDishDetails() {
            print("\(name), price $\(price), image name: \(imageName)")
        }
    }  //Scope problems = check the {}
    
    // Creating an instance
    var pizza = Dish(name: "Pizza", price: 12.0, imageName: "pizza.png")
    print(pizza)

    // Accesing properties
    print(pizza.name)
    print(pizza.price)
    print(pizza.imageName)
    pizza.printDishDetails()
    
    // Example 2
    var pasta = Dish(name: "pasta", price: 10.0, imageName: "pasta.png")
    print(pasta.name)
    print(pasta.price)
    print(pasta.imageName)
    pasta.printDishDetails()
    
    /*
     -- Mini-Challenge --
     
     1. Create a struct called "Book"
     - Properties: title (String), author (String), pages (Int)
     
     2. Add a function called "printDetails" that prints:
     "Title: title, Author: author, Pages: pages
     
     3. Create at least 2 instances of Book
     
     4. Call the function for each book
     */
    
    struct Book {
        var title: String
        var author: String
        var pages: Int
        
        func printDetails() {
            print("Books title: \(title), author: \(author), pages: \(pages)")
        }
    }
        var thefaultinourstars = Book(title: "TheFaultInOurStars", author: "John Green", pages: 280)
        
        print(thefaultinourstars.title)
        print(thefaultinourstars.author)
        print(thefaultinourstars.pages)
        thefaultinourstars.printDetails()
        
        var diaryofawimpykid = Book(title: "Diary of a Wimpy Kid", author: "Jeff Kinney", pages: 230)
        
        print(diaryofawimpykid.title)
        print(diaryofawimpykid.author)
        print(diaryofawimpykid.pages)
        diaryofawimpykid.printDetails()

    
    // ----- ARRAY OF STRUCTS -----
    /*
     -- Mini-challenge --
     
     1. Create a struct called "Movie"
        - properties: title, director, year, genre
     - add a function called "printDetails" that prints:
     "title": \(title), Author: \(author), Pages: \(pages)
     
     2. Create at least 3 instances of Movie
     
     3. Call the function for each Movie
     */
    
    struct Movie {
        var title: String
        var director: String
        var year: Int  // THE ? MAKE THE VARIABLE OPTIONAL
        var genre: String? // THE ? MAKE AN OPTIONAL PROPERTY
        
        func printDetails() {
            print("Movie title: \(title)","Director: \(director)","Year: \(year)", "Genre: \(genre!)")
        }
    }
    
    let endGame = Movie(title: "Avengers: EndGame", director: "Anthony Russo", year: 2019, genre: "Scince fiction")
    print(endGame.title)
    print(endGame.year)
    print(endGame.director)
    endGame.printDetails()
    
    let doomsday = Movie(title: "Avengers: Doomsday", director: "Anthony Russo", year: 2026, genre: "Science fiction")
    print(doomsday.title)
    print(doomsday.director)
    print(doomsday.year)
    print(doomsday.genre!)
    doomsday.printDetails()
    
    let theOdyssey = Movie(
        title: "The Odyssey",
        director: "Christopher Nolan",
        year: 2026,
        genre: "Action"
    )
    
    print(theOdyssey.title)
    print(theOdyssey.director)
    print(theOdyssey.year)
    print(theOdyssey.genre!)
    theOdyssey.printDetails()
    
    // ARRAY
    var movies = [endGame, doomsday, theOdyssey]
    
    // Loop through arrays
    /* SYNTAX
     array.forEach { Iterator in
        Condition {
            iterator.action
     }
     }
     */
    
    // Loop through movies array
    movies.forEach { movie in
        if movie.year > 2000 {
            movie.printDetails()
        }
    }
    
    // Loop through array (for-loop)
    /*
     -- Syntax --
     for iterator in array {
        iterator.action
     }
     */
    
    // Loop through movies array
    for movie in movies {
        if movie.year > 2000 {
            movie.printDetails()
        }
    }
    
}





