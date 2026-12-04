import AppKit

print("optionals, if, if let")

var x: Int = 7
var y: Int? = 10        // here question mark(?) means optional
                        // so that y can be assigned as nil

x = 2026
y = 12345
y = -18
y = nil
//x = nil               // nil is not allowed to be assigned to x

struct PersonWithOptHobby {
    let name: String
    let hobby: String?
}

let people: [PersonWithOptHobby]  = [
    PersonWithOptHobby(
        name: "ron",
        hobby: "skateboard"),
    PersonWithOptHobby(
        name: "Elmo",
        hobby: "program"),
    PersonWithOptHobby(
        name: "cookie",
        hobby: "bake"),
    PersonWithOptHobby(
        name: "big bird",
        hobby: "fly"),
    PersonWithOptHobby(
        name: "grover",
        hobby: nil),
    PersonWithOptHobby(
        name: "oscar",
        hobby: nil),
]

for p in people {
    if let hobby = p.hobby {
        print("\(p.name.capitalized) likes \(hobby)")
    }
    else {
        print("\(p.name.capitalized) has no hobby.")
    }
}

print("=================== unwrap optional")

var index: Int?

index = 3

var treeArray = ["Oak", "Pine", "Yew", "Birch"]

if index != nil {
    print(treeArray[index!])
}
else {
    print("index does not contain a value")
}
print("=================== 1. forced unwrapping")

if let myvalue = index {
    print(treeArray[myvalue])
} else {
    print("index does not contain a value")
}
print("=================== 2. shadow temporary")

if let index = index {
    print(treeArray[index])
} else {
    print("index does not contain a value")
}
print("=================== 3. shadow temporary with same name")

if let index {
    print(treeArray[index])
} else {
    print("index does not contain a value")
}
print("=================== 4. another variant for short")

var index0: Int? = 0
var index1: Int? = 1
var index2: Int? = 2
var index3: Int? = 3

print("=================== unwrap multiple optionals 1")

if let index0, let index1, let index2, let index3 {
    print(treeArray[index0]) 
    print(treeArray[index1]) 
    print(treeArray[index2]) 
    print(treeArray[index3]) 
}

// only optional types are able to have no value or a value of nil assigned to them
// following declarations will all result in errors

// var myInt = nil
// var myString:String = nil
// let myConstant = nil
