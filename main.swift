import Foundation
//import UIKit  // <- iOS/iPadOS

import AppKit   // <- MacOS
let c = NSColor(red: 1, green: 0, blue: 0, alpha: 1)

// print("hello")

print("-------------variables & let constant")
let x1: Bool = true // <- let constant are immutable

var greeting: String = "Hello, play ground" // <- variables are mutable
print(greeting)

let like_hummus = "like hummus"
print(greeting)

var name = "Ron"

greeting = name + " " + like_hummus
print(greeting)

print("-------------String arrays and for loops")

let listOfPeople = ["Zhao", "Qian", "Sun"]

for name in listOfPeople {
    greeting = name + " " + like_hummus

    // same way to do above
    // aka. string interpolation
    greeting = "\(name) \(like_hummus) very much." 
    print(greeting)
}

greeting = "\(name) likes to skateboard"
print(greeting)

let names:[String] = ["Ron", "Elmo", "cookie", "big bird", "grover", "oscar"]

for name in names {
    print("\(name) likes to skateboard.")
}
