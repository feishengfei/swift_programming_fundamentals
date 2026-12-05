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
