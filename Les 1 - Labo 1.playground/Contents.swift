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
    print(reversedString!)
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


print(calculate(numbers: 10,0,5)!)
print(calculate(numbers: 4,5,6,-3)!)
print(calculate(numbers: -3)!)
print(calculate()!)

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

func getUpperLowerCountException(input: String?) throws -> (uppercase: String, lowercase: String, charCount: Int) {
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
    try getUpperLowerCountException(input: nil)
    try getUpperLowerCountException(input: "")
    try getUpperLowerCountException(input: "iOS 26")
} catch StringConversionError.emptyParameter{
    print("Empty String paramter not allowed")
} catch StringConversionError.nilParameter{
    print("Nil value paramter not allowed")
}

//Deel 4: Structures and Classes
enum IphoneType {
    case iPhoneAir
    case iPhone17Pro
    case iPhone17ProMax
    case iPhone17
}

struct Iphone{
    let supplier = "Apple"
    var type: IphoneType?            // type is now optional enum
    var dimension: (height: Double, width: Double)

    // empty constructor: height/width = 0.0 and type = nil
    init() {
        self.type = nil
        self.dimension = (height: 0.0, width: 0.0)
    }

    // constructor with parameters for type and dimensions
    init(type: IphoneType, height: Double, width: Double) {
        self.type = type
        self.dimension = (height: height, width: width)
    }

    // Computed Property that returns a textual description based on enum value
    var description: String {
        let typeDescription: String
        switch type {
        case .iPhoneAir?:
            typeDescription = "iPhone Air"
        case .iPhone17Pro?:
            typeDescription = "iPhone 17 Pro"
        case .iPhone17ProMax?:
            typeDescription = "iPhone 17 Pro Max"
        case .iPhone17?:
            typeDescription = "iPhone 17"
        case nil:
            typeDescription = "(onbekend type)"
        }
        return "\(supplier) - \(typeDescription) – h: \(dimension.height), w: \(dimension.width)"
    }

    // Convenience method so you can call description() zoals in de opdracht
    func details() -> String { description }
}

class Constructor{
    var iphone = Iphone()

    init() {
        // Default initializer
    }

    init(type: IphoneType, height: Double, width: Double) {
        self.iphone = Iphone(type: type, height: height, width: width)
    }
}

// Maak objecten zoals gevraagd in de opdracht
let iPhoneAir = Iphone()  // empty constructor
let iPhoneAir2 = Iphone(type: .iPhoneAir, height: 15.62, width: 7.47)

print(iPhoneAir.details())
print(iPhoneAir2.details())



//deel 5 closures
// Deel 5: Closures
// 1) Maak de array met namen
let arr = ["Dirk", "Els", "Marc", "Eline", "Dominiek"]

// 2) Filter via inline closure – enkel namen die met "D" beginnen
let filtered1 = arr.filter { $0.hasPrefix("D") }
print("filtered1:", filtered1)

// 3) Zelfstandige predicate-functie die door filter gebruikt wordt
func filterArr(_ name: String) -> Bool {
    return name.hasPrefix("D")
}
let filtered2 = arr.filter(filterArr)
print("filtered2:", filtered2)

// 4) Uitbreiding: letter als parameter kunnen meegeven
//    Deze higher-order function geeft een closure (String) -> Bool terug
func filterArrayExtended(letter: Character) -> (String) -> Bool {
    return { name in
        guard let first = name.first else { return false }
        return first == letter
    }
}
let filtered3 = arr.filter(filterArrayExtended(letter: "E"))
print("filtered3 (letter=E):", filtered3)

// 5) Map-closure: geef array terug met alle elementen in hoofdletters
let uppercasedArray = arr.map { $0.uppercased() }
print("uppercasedArray:", uppercasedArray)

// 6) Maak een array met de lengte van elke string en sorteer van laag naar hoog
let lengthArraySorted = arr.map { $0.count }.sorted()
print("lengthArraySorted:", lengthArraySorted)




















