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
        print("woof")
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
