import Foundation

print("------------------ 问题来源：没有包装器时代的重复")

struct Address {
    private var _city: String = ""
    var city: String {
        get { _city }
        set { _city = newValue.uppercased() }
    }
}

var addr = Address()
addr.city = "london"
print(addr.city)
print("------------------ 基础实现：@propertyWrapper + wrappedValue")

//如果我在 `Contact`、`User`、`Shop` 都需要“赋值自动转大写”，上面这套 get‑set 逻辑要复制多份。改规则就要改每一处，违反 DRY 原则

@propertyWrapper
struct FixCase {
    private(set) var value: String = ""

    //对外访问的包装值，所有读写会走到这里
    var wrappedValue: String {
        get { value }
        set { value = newValue.uppercased() }
    }

    // init(wrappedValue:) 接收外部传入的初始值
    init(wrappedValue initial: String) {
        self.wrappedValue = initial
    }
}

struct Contact {
    @FixCase var name: String
    @FixCase var city: String
}

/* 底层编译器会做的事情（语法糖）：-> 

// @FixCase var city: String
// 等价于编译器自动生成：
var _city: FixCase   // 下划线开头存储包装器实例
    var city: String {
    get { _city.wrappedValue }
    set { _city.wrappedValue = newValue }
}
*/

var c = Contact(name: "john smith", city: "london")
print(c.name)
print(c.city)

c.city = "paris"
print(c.city)
print("------------------ 带自定义参数的属性包装器")
/* 有些包装器需要配置参数，比如：数值限制在 min~max 区间。
调用语法：`@MinMaxVal(min:10, max:200)`，括号传参数。
*/

@propertyWrapper
struct MinMaxVal<V: Comparable> {
    var value: V
    let min: V
    let max: V

    // wrappedValue是第一个参数；min、max是外部传入配置
    init(wrappedValue initVal: V, min: V, max: V) {
        self.value = initVal
        self.min = min
        self.max = max
    }

    var wrappedValue: V {
        get { value }
        set {
            if newValue > max {
                value = max
            } else if newValue < min {
                value = min
            } else {
                value = newValue
            }
        }
    }
}

struct Demo {
    @MinMaxVal(min: 10, max: 200) var count: Int = 100
}

var d = Demo()
print("d.count = \(d.count)")
d.count = 300
print("d.count = \(d.count)")
d.count = 0
print("d.count = \(d.count)")

struct TextDemo {
    @MinMaxVal(min: "Apple", max: "Orange") var word: String = ""
}
var t = TextDemo()
print("t.word = \(t.word)")
t.word = "Pear"
print("t.word = \(t.word)")
t.word = "Cat"
print("t.word = \(t.word)")
t.word = "Oran"
print("t.word = \(t.word)")
t.word = "Orao"
print("t.word = \(t.word)")
