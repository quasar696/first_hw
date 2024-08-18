import UIKit
import Foundation


// MARK: - Easy tasks
// int-cmp
var a = 5
var b = 3

if (a > b) {
    print(1)
} else if (a == b) {
    print(0)
} else {
    print(-1)
}

// max-of-three

a = 13
b = 900
let c = 90

if (a > b && a > c) {
    print("max of three is \(a)")
} else if (b > a && b > c) {
    print("max of three is \(b)")
} else {
    print("max of three is \(c)")
}

// sqr-sum-1-n

var sqrSum = 0

var n = 3

if n <= 10860 {
    for i in 1...n {
        sqrSum += (i * i)
    }
    print("sqr sum of \(n) = \(sqrSum)")
} else {
    print("n must be equal to or less than 10860")
}

// print-even-a-b

a = 1
b = 16

for i in a...b {
    if i % 2 == 0 {
        print(i)
    }
}

// pow-a-b

a = 2
b = 6

if b > 0 {
    var res = 1
    let maxInt = Int.max
    
    for _ in 1...b {
        if res > maxInt / a {
            print("Result exceeds Int limits")
            break
        }
        res *= a
    }
    
    if res <= maxInt / a {
        print("\(a) to the power of \(b) = \(res)")
    }
} else {
    print("b must be greater than 0")
}

// calc-deposit

func overallBalance(month: Int, interestRate: Double, initialAmount: Double) -> String {
    guard initialAmount > 0, initialAmount <= 10000 else {
        return "The value of the variable initialAmount must be between 0 and 10,000 inclusive."
    }
    guard interestRate > 0, interestRate <= 100 else {
        return "The value of the variable interestRate must be between 0 and 100 inclusive."
    }
    guard month > 0 else {
        return "The value of the variable month must be greater than 0."
    }
    
    var balance = initialAmount
    
    guard balance >= 0, balance <= 10000 else {
            return "The balance must be between 0 and 10,000 inclusive."
    }
    
    for _ in 1...month {
        balance += (balance * interestRate / 100)
    }
    
    return "Overall balance is = \(balance)"
}

print(overallBalance(month: 1, interestRate: 5.0, initialAmount: 1000.0))


// Массивы

func min(array: [Int]) -> String {
    
    guard array.count <= 10_000 else {
        return "maximum length of the array should not exceed 10000"
    }
    
    guard !array.isEmpty else {
        return "0"
    }
    
    var minimum = array[0]
    
    for value in array {
        if value < minimum {
            minimum = value
        }
    }
    
    return "minimum is \(minimum)"
}

print(min(array: [7, 99, 5]))

// range

func range(n: Int) -> String {
    var array: [Int] = []
    
    if n > 0 && n <= 10_000 {
        for i in 1...n {
            array.append(i)
        }
    } else {
        return "The value of the variable n must be between 0 and 10,000 inclusive."
    }
    
    let stringArray = array.map { String($0) }
    let joinedString = "[\(stringArray.joined(separator: ", "))]"

    return joinedString
}

print(range(n: 15))


// sum

func sum(array: [Int]) -> String {
    var res = 0
    
    if array.count > 0 && array.count <= 10_000 {
        for i in array {
            res += i
        }
    } else {
        return "The length of the array must be between 0 and 10,000 inclusive."
    }
    return String(res)
}

print(sum(array: [1,2,3]))

// sort

func sort(array: [Int]) -> String {
    var arr: [Int] = array
    let n = arr.count
        
    if array.count > 0 && array.count <= 10_000 {
        for i in 0..<n {
            for j in 0..<(n - i - 1) {
                if arr[j] > arr[j + 1] {
                    var temp = arr[j]
                    arr[j] = arr[j+1]
                    arr[j+1] = temp
                }
            }
        }
    } else {
        return "The length of array must be between 0 and 10,000 inclusive."
    }
    
    let stringArray = arr.map { String($0) }
    let joinedString = "[\(stringArray.joined(separator: ", "))]"

    return joinedString
}

print(sort(array: [0,9,8,7,6,5,4,2]))


// MARK: - Medium tasks

// camelCase -> snake_case

func toCamelCase(_ input: String) -> String {
    let components = input.split(separator: "_")
    var camelCaseString = ""

    for (index, component) in components.enumerated() {
        if index == 0 {
            camelCaseString += component.lowercased()
        } else {
            camelCaseString += component.prefix(1).uppercased() + component.dropFirst().lowercased()
        }
    }
    
    return camelCaseString
}

func toSnakeCase(_ input: String) -> String {
    var snakeCaseString = ""

    for character in input {
        if character >= "A" && character <= "Z" {
            snakeCaseString += "_" + character.lowercased()
        } else {
            snakeCaseString += String(character)
        }
    }

    return snakeCaseString
}

print(toCamelCase ("hello_edabit"))
print(toSnakeCase ("helloEdabit"))

// LCM of More than three numbers

func gcd(_ a: Int, _ b: Int) -> Int {
    var a = a
    var b = b
    while b != 0 {
        let temp = b
        b = a % b
        a = temp
    }
    return a
}

func lcm(_ a: Int, _ b: Int) -> Int {
    return (a * b) / gcd(a, b)
}

func lcmOfArray(_ array: [Int]) -> Int {
    guard array.count > 3 else {
        return 0
    }
    
    var result = array[0]
    
    for number in array[1...] {
        result = lcm(result, number)
    }
    
    return result
}

print(lcmOfArray([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]))
print(lcmOfArray([13, 6, 17, 18, 19, 20, 37]))

// Return the Index of the First Vowel

func firstVowel(_ input: String) -> Int? {
    let vowels = "aeiouAEIOU"
    let characters = Array(input)
    
    for i in 0..<characters.count {
        if vowels.contains(characters[i]) {
            return i
        }
    }
    
    return nil
}

if let index = firstVowel("STRAWBERRY") {
    print(index)
} else {
    print("No vowel found")
}

// Numbers in Strings

func numInstr(_ inputArray: [String]) -> [String] {
    var result: [String] = []
    
    for element in inputArray {
        for character in element {
            if character.isNumber {
                result.append(element)
                break
            }
        }
    }
    
    return result
}

print(numInstr(["1a", "a", "2b", "b"]))

// MARK: - Complex tasks

// Roman Numerals

func romanNumeral(_ roman: String) -> Int {
    let romanValues: [Character: Int] = [
        "I": 1,
        "V": 5,
        "X": 10,
        "L": 50,
        "C": 100,
        "D": 500,
        "M": 1000
    ]
    
    var total = 0
    var previousValue = 0
    
    for character in roman {
        if let value = romanValues[character] {
            if value > previousValue {
                total += value - 2 * previousValue
            } else {
                total += value
            }
            previousValue = value
        }
    }
    
    return total
}

print(romanNumeral("VII"))
print(romanNumeral("MMMCMV"))

// Caesar's Cipher

func caesarCipher(_ s: String, _ k: Int) -> String {
    let alphabet = "abcdefghijklmnopqrstuvwxyz"
    let alphabetUppercase = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    
    func shiftCharacter(_ character: Character, shift: Int) -> Character {
        let shift = shift % 26
        
        if let index = alphabet.firstIndex(of: character) {
            let newIndex = (alphabet.distance(from: alphabet.startIndex, to: index) + shift) % 26
            return alphabet[alphabet.index(alphabet.startIndex, offsetBy: newIndex)]
        } else if let index = alphabetUppercase.firstIndex(of: character) {
            let newIndex = (alphabetUppercase.distance(from: alphabetUppercase.startIndex, to: index) + shift) % 26
            return alphabetUppercase[alphabet.index(alphabet.startIndex, offsetBy: newIndex)]
        } else {
            return character
        }
    }
    
    var result = ""
    
    for char in s {
        result += String(shiftCharacter(char, shift: k))
    }
    
    return result
}

print(caesarCipher("middle-Outz", 2))

// Sort the String

func sorting(_ s: String) -> String {
    func isLetter(_ char: Character) -> Bool {
        return char.isLetter
    }
    
    func isDigit(_ char: Character) -> Bool {
        return char.isNumber
    }
    
    var letters: [Character] = []
    var digits: [Character] = []
    
    for char in s {
        if isLetter(char) {
            letters.append(char)
        } else if isDigit(char) {
            digits.append(char)
        }
    }
    
    letters.sort { $0.lowercased() < $1.lowercased() }
    digits.sort()
    
    let sortedLetters = String(letters)
    let sortedDigits = String(digits)
    
    return sortedLetters + sortedDigits
}

print(sorting("eA2a1E"))
print(sorting("Re4r"))
print(sorting(" 6jnM31Q"))
print(sorting("846ZIbo"))

