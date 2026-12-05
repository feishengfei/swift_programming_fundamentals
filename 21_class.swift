import Foundation

class BankAccount {

    // stored properties
    let fees: Float = 25.00
    var accountBalance: Float = 0
    var accountNumber: Int = 0

    // computed properties
    var balanceLessFees: Float {
        get {
            accountBalance - fees
        }
    }

    // lazy
    lazy var lazyProperty: String = {
        print("init lazyProperty")
        return "xxx"
    }()

    // init
    init(number: Int, balance: Float)
    {
        accountNumber = number
        accountBalance = balance
        print("init") 
    }

    // deinit
    deinit {
       print("deinit") 
    }

    func displayBalance()
    {
        print("Number \(accountNumber)")
        print("Current balance is  \(accountBalance)")
    }

    class func getMaxBalance() -> Float {
        return 100000.00
    }
}

let ba = BankAccount(number:1000, balance:1000)
print("number:          \(ba.accountNumber)")
print("balance:         \(ba.accountBalance)")
print("balanceLessFees: \(ba.balanceLessFees)")

print("===============")
print("lazyProperty:    \(ba.lazyProperty)")


print("=============== PROTOCOLS")
/*
* Protocols
*/

class Animal {}
protocol Speakable { func say() }
protocol Runable { func run() }

class Dog: Animal, Speakable, Runable {
    func say()
    {
        print("woof")
    }

    func run()
    {
        print("run")
    }
}

let d = Dog()
d.say()
d.run()

/**********************/

protocol MessageBuilder {
    var name: String { get }
    func buildMessage() -> String
}

class MyClass: MessageBuilder {
    var name: String

    init(name: String)
    {
        self.name = name
    }

    func buildMessage() -> String
    {
        "Hello " + name
    }
}

let msg = MyClass(name: "felix")
print(msg.buildMessage())

/*
* Opaque Return Type 不透明返回类型
* `any P`、`some P` 都是写在协议 `P` 前面的修饰，用来描述“一个遵守协议的值”，但类型模型完全不一样：

- `any Shape`：**存在类型（existential type），类型盒子**
- `some Shape`：**不透明返回类型（opaque type），对外隐藏名字，但底层是确定的单一具体类型**
*/

protocol Shape {
    func area() -> Double
}

struct Circle: Shape {
    let radius: Double
    func area() -> Double
    {
        Double.pi * radius * radius
    }
}

struct Rectangle: Shape {
    let w: Double, h: Double
    func area() -> Double
    {
        w * h
    }
}

/*
* `any Shape` 的含义：这个类型是一个盒子，可以存放**任意一个遵守 Shape 的实例**。具体是什么类型，编译期不一定能确定，可以运行时变化。
* 
* 1. **动态分发**：调用 `shape.area()`，到运行时才去查这个盒子里面存的对象对应的实现。
* 2. **可以装不同类型**
*/

// any Shape **存在类型（existential type），类型盒子**
func makeAnyShape(flag: Bool) -> any Shape
{
    if flag {
        return Circle(radius: 10)
    } else {
        return Rectangle(w: 2, h: 3)
    }
}

print("=============== any Shape")

let a1 = makeAnyShape(flag: true)
let a0 = makeAnyShape(flag: false)
print("a0 area: \(a0.area())")
print("a1 area: \(a1.area())")

print("=============== any Shape in list")
// 3. 异构集合
let list: [any Shape] = [Circle(radius: 1), Rectangle(w: 1, h: 2)]
for l in list {
    print("area: \(l.area())")
}

// 4. `any Protocol` 有类型包装开销，丢失很多编译期类型信息。

/********************************************/

// some Shape: **不透明返回类型（opaque type），对外隐藏名字，但底层是确定的单一具体类型**

print("=============== some Shape")

func makeSomeShape() -> some Shape {
    Circle(radius: 10)
}

let b = makeSomeShape()
print("b area: \(b.area())")


// 同一个 `some` 位置，**所有返回分支必须是同一个底层具体类型**。

// 编译报错！
/*
func makeSomeShape(flag: Bool) -> some Shape {
    if flag {
        return Circle(radius: 5)
    } else {
        return Rectangle(w: 2, h: 3)
    }
}
*/

/*
Opaque return type 最出名的用途就是 SwiftUI 的 `body: some View`。SwiftUI 需要静态类型信息做视图差分、渲染优化，不能随便换成 `any View`。
*/
print("=============== Shape -> any Shape")

// 如果不写some或any，实际上是按any来处理的
func makeShape(flag: Bool) -> Shape {
    if flag {
        Circle(radius: 5)
    } else {
        Rectangle(w: 5, h:3)
    }
}

let A1 = makeShape(flag: true)
let A0 = makeShape(flag: false)
print("A0 area: \(A0.area())")
print("A1 area: \(A1.area())")

// 不写some，实际上是按any来处理的
func makeRandomShape() -> Shape {
    Bool.random() ? Circle(radius: 5) : Rectangle(w:5, h:3)
}

let c = makeRandomShape()
print("c area: \(c.area())")
