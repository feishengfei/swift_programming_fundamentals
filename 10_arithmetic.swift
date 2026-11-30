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

func add( x: Int,  y: Int) -> String
{
    return "\(x) + \(y) = \(x+y)"
}
func subtract( x: Int,  y: Int) -> String
{
    return "\(x) - \(y) = \(x-y)"
}
func multiply( x: Int,  y: Int) -> String
{
    return "\(x) * \(y) = \(x*y)"
}
func divide( x: Int,  y: Int) -> String
{
    guard (y != 0) else {
        return "divided by 0 is not allowed"
    }
    return "\(x) / \(y) = \(x/y)"
}
func modulo( x: Int,  y: Int) -> String
{
    return "\(x) modulo \(y) = \(x%y)"
}
print("--------------- func call version")
print(add(x:2, y:3))
print(add(x:5, y:7))
print(add(x:10, y:1204))


print(subtract(x:10, y:3))
print(multiply(x:10, y:3))
print(divide(x:10, y:3))
print(modulo(x:10, y:3))
print(divide(x:10, y:0))

func division( x: Int, y: Int) -> String {
    guard (y != 0) else {
        //execute this closure
        return "division on 0 is not allowed"
    }
    return "\(x) = \(x/y) * \(y) + \(x%y)"
}
print(division(x:10, y:3))
print(division(x:10, y:0))

/*
print("2 + 3 = \(2+3)")
print("5 + 7 = \(5+7)")
*/
