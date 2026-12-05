import Foundation

print("============== **struct 和 enum 全部是值类型；只有 class 是引用类型**。")

struct User {
    var name: String
    var age: Int

    func sayHi() {
        print("Hi, I'm \(name), \(age) years old")
    }

    // mutating：修改自身存储属性，必须加 mutating
    /*
### mutating 的本质

    因为 struct 是值类型，实例是可以被直接拷贝的栈上数据；方法想要修改这块内存，必须显式 `mutating` 声明。
    */
    mutating func birthday() {
        age += 1
    }
}

var u1 = User(name: "Brad", age:20)
u1.sayHi()
u1.birthday()
u1.sayHi()

var s1 = User(name: "Mark", age:30)
var s2 = s1 //  发生拷贝，s2是全新副本
s2.name = "David"

s1.sayHi()
s2.sayHi()

/*
✅支持：

- 存储属性、计算属性、属性观察器 `willSet/didSet`、`lazy`延迟属性
- 实例方法、静态方法 `static func`
- 自定义构造器（自动生成**成员初始化器**）
- `extension`扩展，遵守协议
- 可以作为 SwiftUI View

❌不支持：

1. **不能继承别的 struct，没有子类化(subclassing)**
2. 没有 `deinit` 析构器（class才有）
3. 运行时动态识别类型能力弱于 class

> 选型原则：优先用 struct；只有你需要继承、共享可变实例、析构清理资源，才用 class。

*/

struct SampleStruct {
    var name: String

    init(name: String) {
        self.name = name
    }

    func buildHelloMsg() -> String{
        "Hello " + name
    }
}

class SampleClass {
    var name: String

    init(name: String) {
        self.name = name
    }

    func buildHelloMsg() -> String{
        "Hello " + name
    }
}

print("=========")
let myStruct = SampleStruct(name: "SampleStruct")
print(myStruct.buildHelloMsg())

var yourStruct: SampleStruct = myStruct
yourStruct.name = "Your SampleStruct"
print(yourStruct.buildHelloMsg())
print(myStruct.buildHelloMsg())

print("=========")
let myClass  = SampleClass (name: "SampleClass")
print(myClass.buildHelloMsg())

var yourClass: SampleClass = myClass
yourClass.name = "Your SampleClass"
print(yourClass.buildHelloMsg())
print(myClass.buildHelloMsg())
print("=========")


print("")
/*
`enum`：定义一组固定的状态/选项。**enum 也是值类型**。
Swift 的 enum 远超C语言的枚举，分两种形态：

1. **原始值枚举 raw‑value**：每个case绑定一个底层固定值（Int/String等）
2. **关联值枚举 associated‑value**：每个case可以随身携带任意自定义数据（最强大的特性，C/C++没有）
*/
print("========= Enum 基础普通枚举（无原始值、无关联值，表达状态）")
enum Weather {
    case sunny
    case rainy
    case cloudy
}
extension Weather {
    func tip() -> String {
        switch self {
            case .sunny: return "戴帽子"
            case .rainy: return "带雨伞"
            case .cloudy: return "舒适"
        }
    }
}

let today:Weather = .rainy

func weatherReport(today:Weather) -> String
{
    switch today {
        case .sunny:
            return "大太阳"
        case .rainy:
            return "下雨"
        case .cloudy:
            return "阴天"
    }
}

print("\(weatherReport(today: today)) \ttip:\(today.tip())")
let week:[Weather] = [.sunny, .rainy, .cloudy, .cloudy, .sunny, .sunny, .rainy]
for (idx, day) in week.enumerated() {
    print("\(idx) \(weatherReport(today: day)) tip:\(day.tip())")
}


print("========= Raw Value 原始值枚举 Raw Value")

enum Status: Int {
    case pending = 0
    case success = 1
    case fail    = 2
}

let st = Status.success
print("\(st): rawValue:\(st.rawValue)")

func outputStatus(value: Int) {
    if let st = Status(rawValue: value) {
        print("\(st): rawValue:\(st.rawValue)")
    } else {
        print("无效状态")
    }
}

for i in -1...4 {
    outputStatus(value: i)
}

print("========= 关联值 Associated Value（Swift枚举灵魂）")
print("每个case可以**携带不一样的数据**，每个实例case的附带数据可以动态变化。")
enum Temperature {
    case hot
    case warm
    case cold(Int) // cold这个case附带一个Int温度
}

let t1: Temperature = .cold(-10)

func checkTemp(t1: Temperature) {
    // switch 中把关联值绑定到变量
    switch t1 {
        case .hot:
            print("很热")
        case .warm:
            print("温暖")
        case .cold(let degree) where degree <= 0:
            print("结冰警告！\(degree)℃")
        case .cold(let degree):
            print("寒冷 \(degree)℃")
    }
    // 输出：结冰警告！‑10℃
}

let tempList:[Temperature] = [.hot, .warm, .cold(-10), .cold(-5), .cold(-1), .cold(0), .cold(1), .cold(2), .cold(3)]

checkTemp(t1: t1)
print()
for t in tempList {
    checkTemp(t1:t)
}

print("========= 如果枚举方法要修改自身case，同样要加 `mutating`。")

enum Light {
    case on, off
    mutating func toggle() {
        self = self == .on ? .off : .on
    }
}

var lamp = Light.off
print(lamp)
lamp.toggle()
print(lamp)
