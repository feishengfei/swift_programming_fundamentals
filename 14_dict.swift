import Foundation

print("----------- empty dict")
var emptyDict1: [Int: String] = [:]
var emptyDict2 = Dictionary<Int, String>()

print("emptyDict1: \(emptyDict1)")
print("emptyDict2: \(emptyDict2)")

print("----------- 3 ways to print optional by dict")
// `dict[key]` 返回 Optional，直接拿会带Optional，必须解包；优先用 `dict[key, default:x]`
var responseMessages = [200: "OK",
    403: "Access forbidden",
    404: "File not found",
    500: "Internal server error"]

print(responseMessages)

//  "Optional("OK")"

// 1. if let
if let msg_200_str1 = responseMessages[200] {
    print(msg_200_str1)
}
else {
    print("oops")
}

// 2. ??
let msg_200_str2 = responseMessages[200] ?? "invalid"
print(msg_200_str2)

// 3. dict[key, default:]
let msg_200_str3 = responseMessages[200, default:"invalid"]
print(msg_200_str3)

// Init
print("----------- init dict from pair array")
let dict1 = Dictionary<String, Int>()
let pairs: [(String, Int)] = [("cat", 2), ("dog", 4)]
let animalDict = Dictionary(pairs, uniquingKeysWith: {old, new in new})

print(animalDict)
print(animalDict["cat", default:0])
print(animalDict["dog", default:0])

print("----------- RUD ")

var fruits = ["apple":5, "banana":3]

// key存在 → 修改值
fruits["apple"] = 10
// key不存在 → 新增
fruits["pear"] = 7

print(fruits)

print("----------- 删除元素 ")

// 
fruits["pear"] = nil        // 方式1：下标赋值nil
print(fruits)
fruits["pear"] = 8          // 方式2 removeValue(forKey:)，返回被删除的值?
print(fruits)
let removed = fruits.removeValue(forKey: "pear")
print(fruits)
print(removed ?? 0)

fruits.removeAll()
print(fruits)

print("----------- 遍历字典 ")

fruits = ["apple":5, "banana":3, "orange":8]

// ① 遍历 (key,value)元组
for (fruitName, count) in fruits {
        print("\(fruitName): \(count)")
}

// ② 只遍历keys
for k in fruits.keys {
        print("key: \(k)")
}

// ③ 只遍历values
for v in fruits.values {
        print("value: \(v)")
}

// keys / values 转成数组
let keyArr = Array(fruits.keys)
let valArr = Array(fruits.values)
print("keyArr: \(keyArr)")
print("valArr: \(valArr)")
print("keyArr.sorted(): \(keyArr.sorted())")
print("valArr.sorted(): \(valArr.sorted())")

let imagePaths = ["star": "/glyphs/star.png",
    "portrait": "/images/content/portrait.jpg",
    "spacer": "/images/shared/spacer.gif"]


for (name, path) in imagePaths {
    print("The path to '\(name)' is '\(path)'.")
}


print("----------- filter ")
fruits = ["apple":5, "banana":3, "orange":8]
// 过滤：数量大于4的元素，得到元组数组
let filtered = fruits.filter { key, value in
    value > 4
}
print(fruits)
print(filtered)

print("----------- map ")
//把value全部*2，得到元组数组
print(fruits)
let mappedTuples = fruits.map { (k, v) in
    (k, v * 2)
}
print(mappedTuples) 
let mappedDict = Dictionary(mappedTuples, uniquingKeysWith: {old, new in new})
print(mappedDict) // ["apple":10, "banana":6, "orange":16]

print("----------- reduce ")
print(fruits)
let total = fruits.values.reduce(0, +)
print(total) // 5+3+8 =16


print("----------- 常用属性与方法速查 ")

fruits = ["apple":5, "banana":3, "orange":8]
print("fruits.count: \(fruits.count)")
print("fruits.isEmpty: \(fruits.isEmpty)")
print("fruits.keys: \(fruits.keys)")
print("fruits.values: \(fruits.values)")
print("fruits.removeAll: \(fruits.removeAll())")
print(fruits)

print("----------- 字典合并 merge()")

var dictA = ["a": 1, "b": 2]
let dictB = ["b": 99, "c": 3]
print(dictA)
print(dictB)

// unique closure 去重闭包
dictA.merge(dictB) { oldVal, newVal in newVal}
print(dictA)

print("----------- 统计")
var wordCount: [String: Int] = [:]
let words = ["dog", "cat", "dog", "bird", "dog"]

for word in words {
    wordCount[word, default:0] += 1
}

print(wordCount)
