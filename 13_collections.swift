import Foundation

print("Collections")

// must be same data set
// var favoriteNumbers: [Int] = [7, 2]
var favoriteNumbers: [Double] = [7, sqrt(2), Double.pi]
var favoriteNumbers_int: [Int] = [7, Int(sqrt(2)), Int(Double.pi)]
favoriteNumbers.append(12.345)

print("--------------- fav numbers double")
for f in favoriteNumbers {
    print("\(f)")
}
print("--------------- fav numbers int")
for f in favoriteNumbers_int {
    print("\(f)")
}

var manyZeros = Array(repeating: 0, count: 7)
var lotsOfHummus = Array(repeating: "Hummus", count: 10)

print("\(manyZeros)")
print("\(lotsOfHummus)")

print(lotsOfHummus.isEmpty)

print(favoriteNumbers[0...1])   // <- index overwrite, caution
print(favoriteNumbers[0..<1])   // <- index overwrite, caution
// print(favoriteNumbers[0...10])   // <- overwrite, crashed by index out of range!

// insert
favoriteNumbers.insert(91.3, at: 1)

// safe index
print(favoriteNumbers[0...])   // from 0 to end

// safe loop
for i in 0..<favoriteNumbers.count {
    print("One of my favorite nubers is \(favoriteNumbers[i])")
}

for (index, value) in favoriteNumbers.enumerated() {
    print("fav[\(index)] = \(value)")
}
