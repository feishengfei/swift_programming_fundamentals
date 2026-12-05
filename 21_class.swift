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
