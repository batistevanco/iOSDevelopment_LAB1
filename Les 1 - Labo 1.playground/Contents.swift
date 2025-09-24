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
print(divide(input1: 6, input2: 0))

func calculate(numbers: Double...) -> (Double){
    //aanvullen
}

calculate(numbers: 10,0,5)
calculate(numbers: 4,5,6,-3)
calculate(numbers: -3)
calculate()








