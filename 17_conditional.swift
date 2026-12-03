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
