import Foundation

/* 
它的思路不是只给最底层的控制流（for、if），而是在 `Sequence`、`Collection`、`Optional`、`String` 这些基础协议上，批量提供一套统一、可组合的高阶原语：`map` / `filter` / `reduce` / `compactMap` / `flatMap` / `sorted` / `prefix` / `drop` 等等。

别的语言不是没有，有的要导入工具库、自己封装工具函数、写循环；Swift 直接钉在基础类型和协议上，原生可用。好处就是：业务逻辑经常不需要手写循环，用几个算子链式拼起来就能表达清楚。
*/

func filterExample() {
    let numbers = [1, 2, 3, 4, 5, 6]
    let even = numbers.filter { $0.isMultiple(of: 2) }
    let even2 = numbers.filter { item in item % 2 == 0 }


    // 完整版
    let evenA = numbers.filter({ item in item % 2 == 0 })

    // 尾随闭包，去掉外层括号
    let evenB = numbers.filter { item in item % 2 == 0 }

    // 省略参数声明，用 $0
    let evenC = numbers.filter { $0 % 2 == 0 }
    print(even)
    print(even2)
    print(evenA)
    print(evenB)
    print(evenC)
    print("====================")
}

func mapExample() {
    let numbers = [1, 2, 3, 4, 5]
    let squareNumbers = numbers.map { $0 * $0 }

    print(numbers)
    print(squareNumbers)

    var squareNumbers2: [Int] = []
    for n in numbers {
        squareNumbers2.append(n * n)
    }
    print(squareNumbers2)
    print("====================")
}

func sortedExample() {
    let sesameStreetCharacters = ["big bird", "elmo", "cookie monster", "oscar the grouch", "bert", "ernie"]

    let sortedCharacters = sesameStreetCharacters.sorted(by: <)
    let sortedCharacters2 = sesameStreetCharacters.sorted(by: {$0 > $1})
    let sortedCharacters3 = sesameStreetCharacters.sorted(by: {$0.lowercased() > $1.lowercased()})
    let sortedCharacters4 = sesameStreetCharacters.sorted(by: <).map {
        $0.uppercased().replacingOccurrences(of: " ", with: "-")}

    let sortedCharacters5 = sesameStreetCharacters.sorted(by: <)
        .map { $0.uppercased().replacingOccurrences(of: " ", with: "-") }
        .map { $0.count > 10 ? String($0.reversed()) : $0 } 

    print(sortedCharacters)
    print(sortedCharacters2)
    print(sortedCharacters3)
    print(sortedCharacters4)
    print(sortedCharacters5)
    print("====================")
}

func reduceExample() {
    let numbers = [1, 2, 3, 4, 5]
    let words = ["Hello", " ", "world", "!"]
    // 初始值 + 累加闭包。
    // func reduce<Result>(_ initialResult: Result, _ nextPartialResult: (Result, Self.Element) throws -> Result) rethrows -> Result
    let sum = numbers.reduce(0) { total, item in total + item }
    let sum1 = numbers.reduce(0, +)
    let product = numbers.reduce(1, *)

    let concatString = words.reduce("", {result, word in return result + word })
    let concatString1 = words.reduce("", +)
    let concatString2 = words.reduce("", {return $0 + $1})
    let concatStringWordCount = words.reduce(0, {return $0 + $1.count})

    print("sum = \(sum)")
    print("sum = \(sum1)")
    print("product = \(product)")
    print("concatString = \(concatString)")
    print("concatString1 = \(concatString1)")
    print("concatString2 = \(concatString2)")
    print("concatStringWordCount = \(concatStringWordCount)")
    print("====================")
}

func compactMapExample() {
    let textList = ["10", "abc", "20", nil, "30"]
    let strings = ["10", "abc", "20", "30"]
    let nums = textList.compactMap { $0.flatMap(Int.init) }
    let numbers = strings.compactMap { Int($0) }

    print("nums:\(nums)")
    print("numbers:\(numbers)")
    print("====================")
}

func joinExample() {
    let words = ["Hello", " ", "world", "!"]
    print(words.joined())
    print(words.joined(separator: "😀"))
    print("====================")

}

func flatMapExample() {
    let numbers0 = [[1,2,3], [4,5,6]]
    let numbers1 = [[1,2,3], [4,5,6], nil]
    print(numbers0.flatMap {$0})

    //1. `compactMap`：剔除 `nil`，拿到里面合法的 `[Int]`
    //2. `flatMap`（序列版）：把这些数组展平成一维 `[Int]`
    print(numbers1.compactMap { $0 }.flatMap { $0 })
    print(numbers1.compactMap { $0 }.flatMap { $0 }.filter {$0 % 2 == 0})

    print("====================")
}

func splitExample() {
    let hi = "Hello World!"
    print(hi.split(separator: ""))
    print(hi.split(separator: " "))
    print(hi.split(separator: "!"))
    print("====================")
}

func myRemoveOccurence( str: String, remove: String) -> String {
    str.split(separator: remove).joined()
    //str.split(separator: remove).joined(separator: remove)
}

func enumeratedExample() {
    let sesameStreetNames = ["big bird", "elmo", "cookie monster", "oscar the grouch", "bert", "ernie"]

    for (index, value) in sesameStreetNames.enumerated() {
        print("index: \(index), value: \(value.capitalized)")
    }
    print("====================")
}

filterExample()
mapExample()
sortedExample()
reduceExample()
compactMapExample()
joinExample()
flatMapExample()
splitExample()
enumeratedExample()
print(myRemoveOccurence(str: "Hello Worlds!", remove: "l"))
print((1...10).map{$0*2})
