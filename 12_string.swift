import Foundation

print("String Topic")
print("-------------")

let quote = "Learn from\nyesterday,\n\nLive for today,\n\nHope for tomorrow"

print(quote)
print("-------------")

let multilineQuote = """
Learn from
yesterday,

Live for today,

Hope for
tomorrow
"""
print(multilineQuote)
print("-------------")

let einsteinQuote = "\"Learn from yesterday, Live for today, Hope for tomorrow.\" -Albert Einstein"

print(einsteinQuote)

let einsteinQuoteRaw = #"\"Learn from yesterday, Live for today, Hope for tomorrow.\" -Albert Einstein"#
print(einsteinQuoteRaw)

let einsteinQuoteRaw2 = #""Learn from yesterday, Live for today, Hope for tomorrow." -Albert Einstein"#
print(einsteinQuoteRaw2)
print(einsteinQuoteRaw2 == einsteinQuote)

// var
var myString = ""
myString += "hello"

// Empty string
let emptyString = ""
let emptyString2 = String()

func checkEmpty(str: String) {
    if str.isEmpty {
        print("The given string is empty")
    }
    else {
        print(#"The given string "\#(str.lowercased())" is NOT empty"#)
    }
}

func countingStr(str: String) {
    if str.count > 1 {
        print("The string '\(str)' has \(str.count) characters")
    } else {
        print("The string '\(str)' has \(str.count) character")
    }
}

print("------------- check empty")
checkEmpty(str: emptyString)
checkEmpty(str: emptyString2)
checkEmpty(str: "Hello")

print("------------- count characters")
countingStr(str: emptyString)
countingStr(str: "Hello")
countingStr(str: "h")

func loopStr(str: String) {
    for ch in str {
        print(ch)
    }
}

loopStr(str: emptyString)
loopStr(str: "Hello")

// remove fist
print("Hello".dropFirst())
print("Hello".dropFirst(100))
print("Hello".dropFirst(3))
print("Hello".dropLast())
print("Hello".dropLast(3))
