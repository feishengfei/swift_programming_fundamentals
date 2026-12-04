import Foundation

print("============= Functions")

func greet(name: String, greeting: String) -> String
{
    return "\(greeting), \(name)!"
}

func greet2(name: String, greeting: String, isQuestion: Bool = false) -> String
{
    return "\(greeting), \(name)\(isQuestion ? "?" :"!")"
}

print(greet(name:"Felix", greeting: "How are you"))

print(greet2(name:"Felix", greeting: "How are you"))
print(greet2(name:"Felix", greeting: "Where are you going", isQuestion:true))

print("============= Variadic 变参 ...")

func sum( numbers: Double...) -> Double {
    var sum = 0.0
    for n in numbers {
        sum += n
    }
    return sum
}

print(sum(numbers: 3, 4, 5, -7, 7))
print(sum(numbers: 3))
print(sum())

print("============= noreturn") 

func noReturn() {}
noReturn()


print("============= swap") 

func swap(a: inout Int, b: inout Int)
{
    let temp = a
    a = b
    b = temp
}

var a: Int = 3
var b: Int = 4

print("a = \(a), b = \(b)")
swap(a: &a, b: &b)
print("a = \(a), b = \(b)")

print("============= func can be assigned to a variable/const") 

typealias SwapFunc = (inout Int, inout Int) -> Void
let f: SwapFunc = swap
f(&a, &b)
print("a = \(a), b = \(b)")

print("============= function as variable") 
func sumF( _ numbers: Double..., fn:(Double) -> Double) -> Double
{
    var sum = 0.0
    for n in numbers {
        sum += fn(n)
    }
    return sum
}

func square(x: Double) -> Double {
    x*x
}

// 1*1 + 2*2 + 3*3 + 4*4 = 1 + 4 + 9 + 16 = 30
print(sumF(1, 2, 3, 4, fn: square))

// sqrt(1) + sqrt(2) + sqrt(3) + sqrt(4)
print(sumF(1, 2, 3, 4, fn: sqrt))
print(sumF(1, 2, 3, 4, fn: sqrtl))
print(sumF(1.1, 1.9, 1, fn: floor))
print(sumF(1.1, 1.9, 1, fn: ceil))

print("============= closure as variable") 
func run(action: () -> Void) {
        action()
}
run {
        print("trailing closure")
}

print("============= returning multiple results from a function") 

func sizeConvert(_ length: Float) -> (yards: Float, centimeters: Float, meters: Float) {
    let yards = length * 0.0277778
    let centimeters = length * 2.54
    let meters = length * 0.0254

    return (yards, centimeters, meters)
}

let lengthTuple = sizeConvert(20)
print("lengthTuple.yards:      \t\(lengthTuple.yards)")
print("lengthTuple.centimeters:\t\(lengthTuple.centimeters)")
print("lengthTuple.meters:     \t\(lengthTuple.meters)")

print("============= In-Out parameter") 

var myValue = 10

func doubleValue (_ value: inout Int) -> Int
{
    value += value
    return value
}

print("Before function call myValue = \(myValue)")
print("doubleValue call returns \(doubleValue(&myValue))")
print("After function call myValue = \(myValue)")

print("============= functions as parameter") 

func inchesToFeet (_ inches: Float) -> Float
{
    return inches * 0.0833333
}

let toFeet = inchesToFeet

let result = toFeet(10)
