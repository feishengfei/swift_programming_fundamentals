import Foundation

print("============== Conditionals")

let hourSlept = 7
/*
if hourSlept <= 6 {
    print("I'm NOT happy")
} else if hourSlept > 6 && hourSlept <= 10 {
    print("I feel great")
} else {
    print("sleeping too much")
}
*/

func checkSleep(_ hourSlept: Int) -> String {
    if hourSlept <= 6 {
        return "I'm NOT happy"
    } else if hourSlept <= 10 {
        return "I feel great"
    } else {
        return "sleeping too much"
    }
}
_ = checkSleep(8)

for sleepHour in [3, 8, 11] {
    print("after slept \(sleepHour) hours, \(checkSleep(sleepHour))")
}

let x = if hourSlept > 0 {
    0.0
} else {
    7.3
}

print(x)

print("==============  Unwrapped Optional")

let validSleep: String? = if hourSlept >= 0 {
    "Sleep is valid"
}else {
    nil
}

// 1. 空合运算符 `??`（你现在用的，最适合给默认值）
// The nil coalescing operator (??) allows a default value to be used in the event that an optional has a nil value.
print(validSleep ?? "oops")

// 2. if let 可选绑定（最推荐，安全解包，分分支处理）
if let text = validSleep {
        print(text)
} else {
        print("oops")
}

// 3. guard let（适合函数内部，提前退出）
func demo(_ validSleep: String?) {
    guard let text = validSleep else {
        print("oops")
        return
    }
    print(text)
}
demo(validSleep)

// 4. 强制解包 `!`（⚠️危险！nil 的时候直接崩溃，练习慎用）
print(validSleep!)      // crash when hourSlept < 0


print("==============  Implicitly Unwrapped Optional(IUO) Type!")

var normalOpt: String? = "hi"
var implicitOpt: String! = "hello"

// normalOpt 直接调用方法 → 编译报错，必须手动解包
// normalOpt.uppercased()

// implicitOpt 直接调用 ✅ 编译器自动帮你解开
print(implicitOpt.uppercased()) // HELLO

implicitOpt = nil
//print(implicitOpt.uppercased()) // ❌ 运行时崩溃！

print("============== Switch statement and expression")

let dayOfWeek = "Wednesday"

func switchOnDay(_ dayOfWeek: String) -> String
{
    switch dayOfWeek {
        case "Monday":
            return "It's the start of the work week"
        case "Tuesday":
            return "It's still early in the week"
        case "Wednesday":
            return "The week is halfway through"
        case "Thursday":
            return "The weekend is approaching 😄"
        case "Friday":
            return "It's the end of the week"
        case "Saturday", "Sunday":
            return "Yes! It is the weekend"
        default:
            return #""\#(dayOfWeek)" is an invalid day of the week !"#

    }
}

func switchOnDayNoReturnIfOnlyOneSwitchInFunBody(_ dayOfWeek: String) -> String
{
    // print("test") //❌ 不行，有别的语句隔开
    switch dayOfWeek {
        case "Monday":
            "It's the start of the work week"
        case "Tuesday":
            "It's still early in the week"
        case "Wednesday":
            "The week is halfway through"
        case "Thursday":
            "The weekend is approaching 😄"
        case "Friday":
            "It's the end of the week"
        case "Saturday", "Sunday":
            "Yes! It is the weekend"
        default:
            #""\#(dayOfWeek)" is an invalid day of the week !"#

    }
}

let dayArray:[String] = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday", "bird" ].sorted()

for day in dayArray
{
print("- \(day.uppercased().prefix(3)): \(switchOnDay(day))")
}
print("============== If switch statement is the only expression in func, then return can be omitted")
for day in dayArray
{
print("- \(day.uppercased().prefix(3)): \(switchOnDayNoReturnIfOnlyOneSwitchInFunBody(day))")
}
print("============== ")

func positionDescription(point: (x: Int, y: Int)) -> String
{
    switch point {
        case (0, 0):
            "\(point) is at the origin"
        case (_, 0):
            "\(point) is on the x-axis"
        case (0, _):
            "\(point) is at the y-axis"
        case (0..., 0...):
            "\(point) is in the 1st quadrant"
        case (..<0, 0...):
            "\(point) is in the 2nd quadrant"
        case (..<0, ..<0):
            "\(point) is in the 3rd quadrant"
        case (0..., ..<0):
            "\(point) is in the 4th quadrant"
        default:
            "\(point) is at unknown position"
    }
}

for x in -1...1 {
    for y in -1...1 {
        let p = (x, y)
        print("\(p): \t \(positionDescription(point: p))")
    }
}
print("============== ")

func onSineOrCosine( point: (x: Double, y:Double)) -> String
{
    let threshold = 0.001
    return switch point {
        case let (x, y) where abs(y - sin(x)) < threshold || abs(y - cos(x)) < threshold:
            "\(point) is on sine, cosine or both"
        default:
            "\(point) is not on sine or cosine"
    }
}

print(onSineOrCosine(point: (5, sin(5))))
print(onSineOrCosine(point: (71, cos(71))))
print(onSineOrCosine(point: (71, -0.3090227281660707)))
print(onSineOrCosine(point: (71, -0.309022728166070)))


print("============== nil coalescing operator 空合并运行符")

var customerName: String? = nil
print("Welcome back, \(customerName ?? "customer")")

customerName = "Smith"
print("Welcome back, \(customerName ?? "customer")")


print("============== range matching")
var temperature = 83

func checkTemp(temperature: Int) {
    switch (temperature)
    {
        case 0...49:
            print("Cold")
        case 50...79:
            print("Warm")
        case 80...110:
            print("Hot")
        default:
            print("Temperature out of range")
    }
}

func checkTempWhere(temperature: Int) {
    switch (temperature)
    {
        case 0...49 where temperature % 2 == 0:
            print("Cold and even")
        case 50...79 where temperature % 2 == 0:
            print("Warm and even")
        case 80...110 where temperature % 2 == 0:
            print("Hot and even")
        default:
            print("Temperature out of range")
    }
}

func checkTempWhereFallThrough(temperature: Int) {
    switch (temperature)
    {
        case 0...49 where temperature % 2 == 0:
            print("Cold and even")
            fallthrough

        case 50...79 where temperature % 2 == 0:
            print("Warm and even")
            fallthrough

        case 80...110 where temperature % 2 == 0:
            print("Hot and even")
            fallthrough

        default:
            print("Temperature out of range")
    }
}

print("============== checkTemp")
checkTemp(temperature: temperature)

print("============== checkTempWhere")
checkTempWhere(temperature: temperature)
temperature = 54
checkTempWhere(temperature: temperature)

print("============== checkTempWhereFallThrough")
checkTempWhereFallThrough(temperature: temperature)
