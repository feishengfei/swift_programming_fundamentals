import Foundation

func divisibleByD(number: Int, divisor: Int) -> String {
    return 0 == (number % divisor) ? "😀 I am \(number) and I am divisible by \(divisor)" : "😂 I am \(number) and I am NOT divisible by \(divisor)"
}

func divisibleBy7(number: Int) -> String
{
    return 0 == (number % 7) ? "😀 I am \(number) and I am divisible by 7" : "😂 I am \(number) and I am NOT divisible by 7"
}

func rangeDivisibleByD(number: Int, min: Int, max: Int)
{
    guard (max >= min) else {
        return
    }

    for i in min...max {
        print(divisibleByD(number:number, divisor:i))
    }
}

// powerFunc(base:5, power:3) will return 5*5*5 = 125
func powerFunc(base: Int, power: Int) -> Int?
{
    var result = 1
    if 0 > power {
        return nil
    }
    if 0 == power {
        return 1
    }
    for _ in  0..<power {
        result *= base
    }
    return result
}

/*
* sumPowers(n: 5, power: 2)
 1^2 + 2^2 + 3^2 + 4^2 + 5^2
*/
func sumPowers(n: Int, power: Int) -> Int?
{
    var sum: Int = 0
    guard n >= 0 else {
        return nil
    }
    guard power >= 0 else {
        return nil
    }

    for i in 1...n {
        if let p = powerFunc(base: i, power: power) {
            sum += p
            print("sum = \(sum)")
        } else {
            return nil
        }
    }

    return  sum
}

let list_t:[Int] = [1001, 11, 10, -3, 11, -3]

func countOccurences(list:[Int], countMe:Int) -> (occurences:Int, msg:String)
{
    var sum:Int = 0
    for i in list {
        if i == countMe {
            sum += 1
        }
    }
    if 0 == sum {
        return (sum, "\(countMe) is not on the list.")
    } else {
        return (sum, "\(countMe) appears \(sum) time\(sum > 1 ? "s":"") on the list.")
    }

}

// repeat ch char for n times
func repChar(n:Int, ch:String) -> String
{
    var ret:String = ""
    var count:Int = n

    while(count > 0) {
        ret.append(ch)
        count -= 1
    }
    return ret
}

func rectCharStrokeBorder(n:Int) -> String
{
    var ret:String = ""
    guard n > 1 else {
        return ""
    }
    for y in 1...n {
        if y == 1 {
            ret += repChar(n:n, ch:"*")
        } else if y == n {
            ret += repChar(n:n, ch:"*")
        } else {
            ret += "*" + repChar(n:n-2, ch:" ") + "*"
        }
        ret += "\n"
    }
    return ret
}

func rectCharStroke(n:Int) -> String
{
    var ret:String = ""
    guard n > 0 else {
        return ""
    }
    for _ in 1...n {
        ret += repChar(n:n, ch:"*")
        ret += "\n"
    }
    return ret
}

func sumNPower(n:Int, power:Int) -> Double
{
    var result: Double = 0.0 

    for i in 0...n {
        result += pow(Double(i), Double(power))
    }
    return result
}

for i in -1...4 {
    // print(divisibleBy7(number: i))
    // print(divisibleByD(number: i, divisor: 7))
    print(powerFunc(base:3, power:i) ?? "invalid input")
    print(repChar(n:i, ch:"*"))
}
print("---------------")
rangeDivisibleByD(number: 6, min:1, max: 4)
print("---------------")
print(sumPowers(n: 7, power: 3) ?? "invalid input")
print(sumPowers(n: 5, power: 2) ?? "invalid input")
print("---------------")
print(countOccurences(list:list_t, countMe:1000))
print(countOccurences(list:list_t, countMe:11))
print(countOccurences(list:list_t, countMe:10))
print(countOccurences(list:list_t, countMe:-3))
for i in 0...4 {
    print("--------------- i = \(i)")
    print(rectCharStroke(n: i))
}
for i in 0...4 {
    print("--------------- i = \(i)")
    print(rectCharStrokeBorder(n: i))
}
print(sumNPower(n:2, power: 3))  // 1^3 + 2^3 = 9
print(sumNPower(n:10, power: 1))  // 1 + 2 + 3 ... 10 = 55
print(sumNPower(n:10, power: 0))  // 1^3 + 2^3 = 9
for i in 0...4 {
    print("--------------- i = \(i)")
}
