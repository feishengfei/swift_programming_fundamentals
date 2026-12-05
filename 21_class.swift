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
