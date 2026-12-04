import Foundation

func binary8(_ n: UInt8) ->String {
    let s = String(n, radix: 2)
    let padCount = max(0, 8 - s.count)
    return String(repeating: "0", count: padCount) + s + " | \(n)"
}

print("============== Bitwise NOT")
let y: UInt8 = 3
let x: UInt8 = 171
var z = ~y

print("y: \(binary8(y))")
print("z: \(binary8(z))")

print("============== Bitwise NOT")
z = x & y
print("x: \(binary8(x))")
print("y: \(binary8(y))")
print("z: \(binary8(z))")

print("============== Bitwise OR")
z = x | y
print("x: \(binary8(x))")
print("y: \(binary8(y))")
print("z: \(binary8(z))")

print("============== Bitwise XOR")
z = x ^ y
print("x: \(binary8(x))")
print("y: \(binary8(y))")
print("z: \(binary8(z))")


print("============== Bitwise Left Shift")
z = x << 1
print("x: \(binary8(x))")
print("z: \(binary8(z))")

print("============== Bitwise Right Shift")
z = x >> 1
print("x: \(binary8(x))")
print("z: \(binary8(z))")
