import Foundation

print("================ hello closure!")

func mathOp(a: Int, b: Int, fn: (Int, Int) -> Int) -> Int {
    return fn(a, b)
}

func add(a: Int, b: Int) -> Int
{
    a + b
}

func strange( a: Int, b: Int) -> Int
{
    a + b - a * b + 1
}

print(mathOp(a: 3, b: 2, fn: add))
print(mathOp(a: 3, b: 2, fn: strange))

// 3 + 2
print(mathOp(a: 3, b: 2, fn: +))
// 3 -2
print(mathOp(a: 3, b: 2, fn: -))
// 3 * 2
print(mathOp(a: 3, b: 2, fn: *))

// closure
print(mathOp(a: 3, b: 2, fn: {( a: Int, b: Int) -> Int in a + b - a * b + 1}))

let addClosure = { (a: Int, b: Int) -> Int in return a + b}

print(addClosure(3, 5))

print("================ chaining trailing closures")

struct TaskScheduler {
    let prepare: () -> Void
    let execute: () -> Void
    let cleanUp: () -> Void
    let finish: () -> Void

    func start() {
        prepare()
        execute()
        cleanUp()
        finish()
    }
}

let scheduler = TaskScheduler (
    prepare: {},
    execute: {},
    cleanUp: {},
    finish: {}
)
scheduler.start()

let scheduler2 = TaskScheduler {
    print("Preparing resources...")
} execute: {
    print("Executing ...")
} cleanUp: {
    print("Cleaning up ...")
} finish: {
    print("finish ...")
}

scheduler2.start()

struct NewTaskScheduler {
    let prepare: () -> Void
    let x: Int
    let execute: () -> Void
    let cleanUp: () -> Void
    let finish: () -> Void

    func start() {
        prepare()
        execute()
        cleanUp()
        finish()
    }
}

print("================ chaining trailing closures with x break definition")

let newScheduler = NewTaskScheduler (
prepare: {
    print("Preparing resources===")
},
x:3,
execute: {
    print("Executing ===")
},
cleanUp: {
    print("Cleaning up ===")
},
finish: {
    print("finish ===")
}
)

newScheduler.start()

let newScheduler2 = NewTaskScheduler (prepare: {print("Prepare +++")}, x: 3) {
    print("Executing +++")
} cleanUp: {
    print("Cleaning up +++ ")
} finish: {
    print("finish +++ ")
}

newScheduler2.start()

print("================ shortand argument names")

let join = { (string1: String, string2: String) -> String in string1 + string2 }

let join2: (String, String) -> String = {
    $0 + $1
}

print(join("hello", ", world"))
print(join2("hello", ", world"))
