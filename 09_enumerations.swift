import Foundation

func printXY( x:Double, y:Double) {
    print("(\(x), \(y))")
}

printXY(x:12.5, y:15.0)

// CGPoint
func printXY( point: CGPoint) {
    let x = point.x
    let y = point.y
    print("(\(x), \(y))")
}

enum Direction {
    case north, south, east, west
}

var x = 0.0
var y = 0.0
let delta = 5.0

var direction1 = Direction.east
printDirection(direction1)

var direction2: Direction = Direction.north
printDirection(direction2)

var direction3: Direction = .west
printDirection(direction3)
direction3 = .south
printDirection(direction3)

func printDirection(_ direction: Direction) {
    switch direction {
        case .north:
            print("北")
        case .south:
            print("南")
        case .west:
            print("西")
        case .east:
            print("东")
    }
}

var dirs: [Direction] = [
    .north, .north, .east, .west, .east
]
print("----------- loop dirs")
for d in dirs  {
    printDirection(d)
}

for d in dirs  {
    printDirection(d)
}

func updatePosition( direction: Direction, point: CGPoint) -> CGPoint {
    var x = point.x
    var y = point.y
    let delta = 5.0

    switch (direction) {
        case .north:
            y += delta
        case .south:
            y -= delta
        case .west:
            x -= delta
        case .east:
            x += delta
    }

    return CGPoint(x:x, y:y)
}

print("Let's follow some directions.")
var thePoint: CGPoint = CGPoint(x: 0, y: 0)
printXY(point: thePoint)

for d in dirs  {
    thePoint = updatePosition(direction: d, point: thePoint)
    printXY(point: thePoint)
}

// enum and its rawValue
enum photoNames: String, CaseIterable {
    case dog1 = "pexel-puppy-chevanon.png"
    case dog2 = "pixabay12-puppy.jpg"
    case dog3 = "pexels-3-charles-dog.png"
}

print("The filename for \(photoNames.dog1) is \(photoNames.dog1.rawValue)")
print("---------- iter enum cases")

for p in photoNames.allCases {
    print("The filename for \(p) is \(p.rawValue)")
}
