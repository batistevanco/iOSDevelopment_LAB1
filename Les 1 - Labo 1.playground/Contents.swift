import UIKit

var text = "SWIFT"
let constante = 10
var average: Double = 0

for character in text{
    print(character)
}

//Tupel
let persoon = (Voornaam: "Batiste", Familienaam: "Vancoillie")

print(persoon.Voornaam)
print(persoon.Familienaam)

//boolean
var reversedString: String? = nil
if let result = reversedString{
    print(reversedString)
}else{
    print("no result")
}

//Deel 2 functions
func reverseString(string: String?) -> String {
    if let string = string {
        return String(string.reversed())
    } else {
        return ""
    }
}
print(reverseString(string: "Vives"))

func getUpperLowerCount(input: String) -> (uppercase: String, lowercase: String, charCount: Int) {
    let uppercase = input.uppercased()
    let lowercase = input.lowercased()
    let charCount = input.count
    return (uppercase, lowercase, charCount)
}

print(getUpperLowerCount(input: "iOS 26").charCount)
print(getUpperLowerCount(input: "iOS 26").lowercase)
print(getUpperLowerCount(input: "iOS 26").uppercase)

func divide(input1: Int, input2: Int) -> Double{
    return Double(input1/input2)
}
print(divide(input1: 5, input2: 6))
//print(divide(input1: 6, input2: 0))

func calculate(numbers: Double...) -> (avg: Double, min: Double, max: Double, count: Int)? {
    guard !numbers.isEmpty else {
        return nil
    }

    let sum = numbers.reduce(0, +)
    let avg = sum / Double(numbers.count)
    let minValue = numbers.min()!
    let maxValue = numbers.max()!
    let count = numbers.count

    return (avg, minValue, maxValue, count)
}


print(calculate(numbers: 10,0,5));<#default value#>
print(calculate(numbers: 4,5,6,-3))
print(calculate(numbers: -3))
print(calculate())

var x: Double = 10.0
var y: Int = 3

func increment(x: inout Double, y: inout Int) {
    x += 1
    y += 1
}

increment(x: &x, y: &y)
print(x, y)

//Deel 3 Error handeling
enum StringConversionError: Error {
    case nilParameter
    case emptyParameter
}

func getUpperLowerCount(input: String?) throws -> (uppercase: String, lowercase: String, charCount: Int) {
    guard let input = input else {
        throw StringConversionError.nilParameter
    }
    
    guard !input.isEmpty else {
        throw StringConversionError.emptyParameter
    }

    let uppercase = input.uppercased()
    let lowercase = input.lowercased()
    let charCount = input.count

    return (uppercase, lowercase, charCount)
}

do {
    let result = try getUpperLowerCount(input: nil)
    print("Uppercase: \(result.uppercase), Lowercase: \(result.lowercase), Count: \(result.charCount)")
} catch StringConversionError.nilParameter {
    print("Nil value parameter not allowed")
} catch StringConversionError.emptyParameter {
    print("Empty String parameter not allowed")
} catch {
    print("Unexpected error: \(error)")
}

do {
    let result = try getUpperLowerCount(input: "")
    print("Uppercase: \(result.uppercase), Lowercase: \(result.lowercase), Count: \(result.charCount)")
} catch StringConversionError.nilParameter {
    print("Nil value parameter not allowed")
} catch StringConversionError.emptyParameter {
    print("Empty String parameter not allowed")
} catch {
    print("Unexpected error: \(error)")
}

do {
    let result = try getUpperLowerCount(input: "iOS 26")
    print("Uppercase: \(result.uppercase), Lowercase: \(result.lowercase), Count: \(result.charCount)")
} catch {
    print("Error: \(error)")
}

//Deel 4: Structures and Classes
struct Iphone{
    
}










