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
