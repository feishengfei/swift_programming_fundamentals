import Foundation

print("================ hello closure!")

func mathOp(a: Int, b: Int, fn: (Int, Int) -> Int) -> Int {
    return fn(a, b)
}

func add(a: Int, b: Int) -> Int
{
    a + b
}

func strange( a: Int, b: Int) -> Int
{
    a + b - a * b + 1
}

print(mathOp(a: 3, b: 2, fn: add))
print(mathOp(a: 3, b: 2, fn: strange))

// 3 + 2
print(mathOp(a: 3, b: 2, fn: +))
// 3 -2
print(mathOp(a: 3, b: 2, fn: -))
// 3 * 2
print(mathOp(a: 3, b: 2, fn: *))

// closure
print(mathOp(a: 3, b: 2, fn: {( a: Int, b: Int) -> Int in a + b - a * b + 1}))

let addClosure = { (a: Int, b: Int) -> Int in return a + b}

print(addClosure(3, 5))
