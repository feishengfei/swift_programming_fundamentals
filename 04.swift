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
