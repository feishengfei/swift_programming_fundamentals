import AppKit

print("Structs and Arrays of Structs")

/* multiline
  comment
*/

struct PersonWithHobby {
    let name: String
    let hobby: String
}

let people: [PersonWithHobby]  = [
    PersonWithHobby(
        name: "ron",
        hobby: "skateboard"),
    PersonWithHobby(
        name: "Elmo",
        hobby: "program"),
    PersonWithHobby(
        name: "cookie",
        hobby: "bake"),
    PersonWithHobby(
        name: "big bird",
        hobby: "fly"),
    PersonWithHobby(
        name: "grover",
        hobby: "nothing"),
    PersonWithHobby(
        name: "oscar",
        hobby: "nothing"),
]

for p in people {
    print("\(p.name.capitalized) likes \(p.hobby)")
}
