import Foundation

print("============ subclassing")

class Animal {
    func speak() {
        print("animal sound")
    }
}

class Dog: Animal {
    // 重写父类方法必须写 override
    override func speak() {
        print("dog------")
        super.speak()
        print("woof")
        print("dog------")
    }
}

let dog = Dog()
dog.speak()

final class Cat: Animal {
}

// class BossCat: Cat {} // <- error: final class can't be inherited !!!

let cat = Cat()
cat.speak()

print("============ extensions to Int")

// `extension`：给已经存在的类型增加新方法、计算属性、初始化器、协议实现。
// **不会生成新子类，不修改原类型源码。**
// 支持：`class`、`struct`、`enum`、`protocol`。
extension Int {
    var squared: Int { self * self }
    func doubled() -> Int { self * 2 }
}

print(5.squared)
print(5.doubled())

// 给已有类新增功能，包括系统自带类型（`String`、`Array`）
extension String {
    func shout() -> String {
        self.uppercased() + "!!!"
    }
}

print("hello".shout())

/*
extension Animal {
    func speak() { print("extension version") }
}
*/ // <- ambiguous on speak()

extension Cat {
    func run() { print("run by extension") }
}
cat.run()

print("============ **协议 + extension 组合 > 庞大的继承树**。")

protocol Speakable {
        func speak()
}
extension Speakable {
    func speak() {
        print("default voice")
    }
}

struct Bird: Speakable {}
class Chicken: Speakable {}
let b = Bird()
b.speak()
let c = Chicken()
c.speak()

/* 
## 选型口诀

- 如果你要表达「XX 是一种 XX」，并且要修改原有类的行为：用 subclass 继承。
- 如果你只是给一个已有类型“外挂一点辅助方法、工具能力”：用 extension。
- 如果多个无关类型需要共享同一套行为：协议 + extension 默认实现。


*/
print("============ SavingsAccount -> BankAccount Demo")

class BankAccount {
    var accountBalance: Float
    var accountNumber: Int
    init(number: Int, balance: Float)
    {
        accountNumber = number
        accountBalance = balance
    }
    func displayBalance()
    {
        print("Number \(accountNumber)")
    }
}

class SavingsAccount: BankAccount {
    var interestRate: Float = 0.0
    func calculateInterest() -> Float
    {
        return interestRate * accountBalance
    }

    init(number: Int, balance: Float, rate: Float)
    {
        interestRate = rate
        super.init(number:number, balance:balance)
    }

    override func displayBalance()
    {
        print("Number \(accountNumber)")
        print("Current balance is \(accountBalance)")
        print("Prevailing interest rate is \(interestRate)")
    }
}

let savings1 = SavingsAccount(number: 12345, balance: 800.00, rate: 0.07)
print(savings1.calculateInterest())
savings1.displayBalance()

/**************/
print("============ Extension")

extension Double {
    var squared: Double {
        return self * self
    }
    var cubed: Double {
        return self * self * self
    }
}

let d: Double = 3
print("d        = \(d)")
print("d.squred = \(d.squared)")
print("d.cubed  = \(d.cubed)")
