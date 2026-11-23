import Foundation

print("division demos")

print( 7 / 2 )
print(7.0 / 2)
print(7 / 2.0)
print(7 / Double(2))

let x = 112
let d = 112 / 5
let remainder = 112 % 5

print("d = \(d)")
print("remainder = \(remainder)")

print("\(x) = 5 * \(d) + \(remainder)")

for d in 1..<10 {
    let remainder  = x % d
    let quotient = x / d
    if remainder == 0 {
        print("\(x) = \(quotient) * \(d)")
    } else {
        print("\(x) = \(quotient) * \(d) + \(remainder)")
    }
}

func divisionAlgorithm(x: Int, d: Int) -> String {
    let result: String
    let remainder  = x % d
    let quotient = x / d
    if remainder == 0 {
        result = "\(x) = \(quotient) * \(d)"
    } else {
        result = "\(x) = \(quotient) * \(d) + \(remainder)"
    }

    return result
}

print("--------------- function call version")

for d in 1...10 {
    print(divisionAlgorithm(x: 112, d: d))

}
