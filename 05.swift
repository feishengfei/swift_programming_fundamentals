import Foundation

print("Let's talk about data types")
print("TOPICS: Int, Double, Float, \"Type of\"")

var a: Int = 6
a += 100
var b: Double = 6.0

print("a = \(a)")


print("b = \(b)")

b = b / 0.0000000000000000000000000000000001
print("b = \(b)")

print("The variable 'b' is of type \(type(of: b)).")
print("The variable 'a' is of type \(type(of: a)).")

print("Largest integer is \(Int.max).")
print("Smallest integer is \(Int.min).")

print("Largest Double is \(Double.greatestFiniteMagnitude).")
print("Smallest Double is \(-Double.greatestFiniteMagnitude).")

print("Largest Float is \(Float.greatestFiniteMagnitude).")
print("Smallest Float is \(-Float.greatestFiniteMagnitude).")
