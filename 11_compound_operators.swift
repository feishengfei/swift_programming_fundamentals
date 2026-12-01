import Foundation

print("Compound operators")
/*
var x = 2
print(x)

x += 1
print(x)

x -= 1
print(x)
*/

// Examples:
// 1. Calculate the n-th element of an arithmetic progression
// 2. Calculate the n-th element of a geometric progression
// 3. Calculate the sum of the elements a1, ... , an of an arithmetic progression.
// 4. Calculate the sum of the elements a1, ... , an of an geometric progression.

/*
 Computes the n-th element in the sequence: a1, a1 + d, a1 + 2d, a1 + 3d, ...
 e.g. the third element in the sequence 1, 4, 7, 10, 13, ... is the number 7
 a1: base, the first element in the sequence/progression
 d: difference/distance
 n: the n-th element, index
 return the n-th element of the arithmetic progression
*/
func arithmeticProgression( a1: Double, d: Double, n: Int) -> Double 
{
    return a1 + Double((n-1)) * d
}

print(arithmeticProgression(a1: 1, d: 3, n: 1))
print(arithmeticProgression(a1: 1, d: 3, n: 2))
print("------------ loop ")
for n in 1...10 {
    print(arithmeticProgression(a1: 20, d: -2, n: n))
}

/* Calculate 1 + 4 + 7 +10 (if n=4, a1=1, d=3) 
* Sn = a1 + a2 + a3 + a4 + ... + an
*/
func sumArithmeticProgression( a1: Double, d: Double, n: Int) -> Double?
{
    guard n >= 0 else {
        return nil
    }
    return (a1 + (a1 + Double((n-1)) * d))*Double(n)/2.0
}

// demo on how to print Double?
if let sum_100 = sumArithmeticProgression(a1:1, d:1, n:100) {
    print("sum 1, 2, 3...100 = \(sum_100)")
}
else {
    print("参数非法")
}


/* 
* a1, a1*q, a1*q^2, a1*q3, ...
* 3, 3/2, 3/4, 3/8, 3/16
*/
func geometricProgression( a1: Double, d: Double, n: Int) -> Double 
{
    return 0
}

/* 
* a1, a1*q, a1*q^2, a1*q3, ...
* 3, 3/2, 3/4, 3/8, 3/16
*/
func sumGeometricProgression( a1: Double, d: Double, n: Int) -> Double 
{
    return 0
}
