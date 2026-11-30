import Foundation

print("Arithmetic Demo")

var x = 2
var y = 3
print("\(x) + \(y) = \(x+y)")

x = 5
y = 7
print("\(x) + \(y) = \(x+y)")

x = 10
y = 1204
print("\(x) + \(y) = \(x+y)")

func add( x: Int, y: Int) -> String
{
    return "\(x) + \(y) = \(x+y)"
}
print("--------------- func call version")
print(add(x:2, y:3))
print(add(x:5, y:7))
print(add(x:10, y:1204))

/*
print("2 + 3 = \(2+3)")
print("5 + 7 = \(5+7)")
*/
