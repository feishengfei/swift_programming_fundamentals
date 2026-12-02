import Foundation

let good_closed_range = 5...5   // <- ok
// let bad_closed_range = 5...4 // <- crash // 运行时crash，断言失败

let emptyRange = 5..<5
print(emptyRange)
print(emptyRange.isEmpty)
print(emptyRange.contains(5))

print("----------- range contains()")
let cr: ClosedRange<Int> = 1...5
print(cr.contains(5)) // true

let r: Range<Int> = 1..<5
print(r.contains(5)) // false

// 适用场景
print("----------- range for random")
print("Double.random: \(Double.random(in: 0.0 ... 1.0))")


print("----------- range for for-loop")
for i in 1...5 {
    print(i)
}


print("----------- 数组切片（只接受 Range，不接受 ClosedRange）")
let arr = ["A","B","C","D"]
let slice = arr[1..<3] // 取下标1、2，不包含3
print(slice) // ["B", "C"]


print("----------- Bound 约束：Comparable")
let strRange: ClosedRange<String> = "a"..."z"
print(strRange.contains("m")) // true


