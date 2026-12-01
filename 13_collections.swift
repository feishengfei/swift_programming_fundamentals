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
print("---------------")

for (index, value) in favoriteNumbers.enumerated() {
    print("fav[\(index)] = \(value)")
}

print("--------------- Sets")

var setOfNumbers = Set([1, 5, 5, 7, 3, 3])

print(setOfNumbers)     // <- order doesn't matter
                        // duplicated are moved

var fruits: Set<String> = ["apple", "kiwi", "banana", "apple"]
var A = Set([1, 3, 2])
var B = Set([2, 3, 4])

print("A:\(A) B:\(B) union: \(A.union(B))")
print("A:\(A) B:\(B) intersection: \(A.intersection(B))")
print("A:\(A) B:\(B) subtracting: \(A.subtracting(B))")
print("A:\(A) B:\(B) symmetricDifference: \(A.symmetricDifference(B))")

print("\(A.contains(Set([2])))")
print("\(A.contains(2))")
print("\(A.contains(4))")
print("\(A.isSubset(of: Set([1, 2, 3, 4])))")
print(A.sorted())
print(fruits)

// Int
// 在 32 位平台上，Int 与 Int32 大小相同，在 64 位平台上，Int 与 Int64 大小相同。
print("Int.zero:\(Int.zero)")
print("Int.max:\(Int.max)")
print("Int.min:\(Int.min)")

// Double 双精度（64 位）浮点值类型。
print("Double.random: \(Double.random(in: 10.0 ..< 20.0))")

var primes: Set = [2, 3, 5, 7]
var favoriteIntNumbers = [5, 7, 15, 21]
print(primes.intersection(favoriteIntNumbers))

let primesSum = primes.reduce(0, +)
print("primesSum = \(primesSum)")

let primeStrings = primes.sorted().map(String.init)
print("primeStrings: \(primeStrings)")
let primeDouble = primes.sorted().map(Double.init)
print("primeDouble: \(primeDouble)")

// 使用 for-in 循环遍历集合的无序元素。
for p in primes.sorted() {
    print(p)
}
