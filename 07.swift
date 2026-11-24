import Foundation

var greeting = "Hello, playground"

var sangluan = """
丧乱帖  王羲之〔东晋〕\n
羲之顿首：丧乱之极，先墓再离荼毒，追惟酷甚，号慕摧绝，痛贯
心肝，痛当奈何奈何！
虽即修复，未获奔驰，哀毒益深，奈何奈何！
临纸感哽，不知何言！\n
羲之顿首顿首。
"""

print(sangluan)
print(greeting)

for i in -3...3 {
    print(i)
}

print("--------")

for i in -3..<3 {
    print(i)
}

print("--------")


func sum_for_version(i: Int) -> Int
{
    var sum: Int = 0
    for i in 0...i {
        sum += i
    }
    return sum
}

func sum_while_version(i: Int) -> Int
{
    var sum: Int = 0
    var j: Int = 0
    while j <= i {
        sum += j
        j += 1
    }
    return sum
}

func sum_repeat_version(i: Int) -> Int
{
    var sum: Int = 0
    var j: Int = 0
    repeat{
        sum += j
        j += 1
    }while j <= i
    return sum
}

print("sum to 100 = \(sum_for_version(i:100))")
print("sum to 100 = \(sum_while_version(i:100))")
print("sum to 100 = \(sum_repeat_version(i:100))")

let x1: Bool = true
let x2: Bool = false

func guardExample(expr: Bool, str: String) 
{
    guard (expr) else {
        //execute this closure
        print("We are here because the expression \(str) was false")
        return 
    }

    print("Have a nice day. \(str)")
}

guardExample(expr: x1, str: "x1")
guardExample(expr: x2, str: "x2")
guardExample(expr: 1 + 1 == 3, str: "1+1 == 3")
guardExample(expr: 1 + 1 == 2, str: "1+1 == 2")
