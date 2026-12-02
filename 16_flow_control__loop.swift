import Foundation

print("------------ loop range")
for i in 0..<5 {
    print(i)
}

print("------------ loop array")
let data = ["tree", "house", "dinner"]

for item in data {
   print(item) 
} 

print("------------ loop print hello for 10 times")
for _ in 0..<10 { // underscore for no care
    print("Hello")
}

print("------------ 懒序列 StrideSequence")
let minuteInterval = 5
let minutes = 60
for tickMark in stride(from:0, to:minutes, by: minuteInterval) {
    print(tickMark)
}

for tickMark in stride(from:0, through:minutes, by: minuteInterval) {
    print(tickMark)
}

let ticks1 = Array(stride(from:0, to:minutes, by:minuteInterval))
print(ticks1) // [0,5,10,...,55]
let ticks2 = Array(stride(from:0, through:minutes, by:minuteInterval))
print(ticks2) // [0,5,10,...,55]

print("------------ while loop to sum")

let n = 100
var i = 0
var sum = 0
while(i <= n) {
    sum += i
    i += 1
}
print("The sum of the values from 0 to\(n) equals \(sum)")

print("------------ repeat while to sum")
i = 0
sum = 0
repeat {
    sum += i
    i += 1
}while(i <= n) 
print("The sum of the values from 0 to\(n) equals \(sum)")
