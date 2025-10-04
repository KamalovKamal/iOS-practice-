import Foundation
// 1
//for number in 1...100 {
//    if number % 3 == 0 && number % 5 == 0 {
//        print("FizzBuzz")
//    } else if number % 3 == 0 {
//        print("Fizz")
//    } else if number % 5 == 0 {
//        print("Buzz")
//    } else {
//        print(number)
//    }
//}
//




//2
//func isPrime(_ number: Int) -> Bool {
//    if number < 2 {
//        return false
//    }
//    
//    let limit = Int(Double(number).squareRoot())
//    if limit < 2 {
//        return true
//    }
//    
//    for i in 2...limit {
//        if number % i == 0 {
//            return false
//        }
//    }
//    return true
//}
//
//for num in 1...100 {
//    if isPrime(num) {
//        print(num)
//    }
//}




// 3
//func celsiusToFahrenheit(_ c: Double) -> Double {
//    return (c * 9/5) + 32
//}
//
//func celsiusToKelvin(_ c: Double) -> Double {
//    return c + 273.15
//}
//
//func fahrenheitToCelsius(_ f: Double) -> Double {
//    return (f - 32) * 5/9
//}
//
//func fahrenheitToKelvin(_ f: Double) -> Double {
//    return (f - 32) * 5/9 + 273.15
//}
//
//func kelvinToCelsius(_ k: Double) -> Double {
//    return k - 273.15
//}
//
//func kelvinToFahrenheit(_ k: Double) -> Double {
//    return (k - 273.15) * 9/5 + 32
//}
//
//print("Введите температуру:")
//if let input = readLine(), let value = Double(input) {
//    
//    print("Укажите единицу измерения (C, F, K):")
//    if let unit = readLine()?.uppercased() {
//        
//        switch unit {
//        case "C":
//            print("\(value) °C = \(celsiusToFahrenheit(value)) °F")
//            print("\(value) °C = \(celsiusToKelvin(value)) K")
//            
//        case "F":
//            print("\(value) °F = \(fahrenheitToCelsius(value)) °C")
//            print("\(value) °F = \(fahrenheitToKelvin(value)) K")
//            
//        case "K":
//            print("\(value) K = \(kelvinToCelsius(value)) °C")
//            print("\(value) K = \(kelvinToFahrenheit(value)) °F")
//            
//        default:
//            print("Неверная единица измерения. Используйте C, F или K.")
//        }
//    }
//} else {
//    print("Ошибка ввода температуры.")
//}


//4
//var shoppingList: [String] = []
//
//func showMenu() {
//    print("""
//    
//    ===== Shopping List Manager =====
//    1. Add item
//    2. Remove item
//    3. Show shopping list
//    4. Exit
//    Enter your choice:
//    """)
//}
//
//var running = true
//
//while running {
//    showMenu()
//    
//    if let choice = readLine() {
//        switch choice {
//        case "1":
//            print("Enter item to add:")
//            if let item = readLine(), !item.isEmpty {
//                shoppingList.append(item)
//                print("'\(item)' added to the shopping list.")
//            }
//            
//        case "2":
//            print("Enter item to remove:")
//            if let item = readLine(), !item.isEmpty {
//                if let index = shoppingList.firstIndex(of: item) {
//                    shoppingList.remove(at: index)
//                    print("'\(item)' removed from the shopping list.")
//                } else {
//                    print("Item not found in the list.")
//                }
//            }
//            
//        case "3":
//            if shoppingList.isEmpty {
//                print("Shopping list is empty.")
//            } else {
//                print("Current Shopping List:")
//                for (index, item) in shoppingList.enumerated() {
//                    print("\(index + 1). \(item)")
//                }
//            }
//            
//        case "4":
//            print("Exiting Shopping List Manager. Goodbye!")
//            running = false
//            
//        default:
//            print("Invalid choice. Please try again.")
//        }
//    }
//}


//5
//print("Введите предложение:")
//
//if let input = readLine() {
//    
//    let lowercased = input.lowercased()
//    
//    let cleaned = lowercased.components(separatedBy: CharacterSet.punctuationCharacters).joined()
//    
//
//    let words = cleaned.split(separator: " ").map { String($0) }
//    
//    var frequency: [String: Int] = [:]
//    
//    for word in words {
//        frequency[word, default: 0] += 1
//    }
//    
//    print("\nЧастота слов:")
//    for (word, count) in frequency {
//        print("\(word): \(count)")
//    }
//}

//6
//func fibonacci(_ n: Int) -> [Int] {
//    if n <= 0 {
//        return []
//    }
//    if n == 1 {
//        return [0]
//    }
//    
//    var sequence = [0, 1]
//    for i in 2..<n {
//        let next = sequence[i - 1] + sequence[i - 2]
//        sequence.append(next)
//    }
//    return sequence
//}
//
//// --- Основная программа ---
//print("Введите число n:")
//
//if let input = readLine(), let n = Int(input) {
//    let result = fibonacci(n)
//    print("Последовательность Фибоначчи (\(n) чисел):")
//    for num in result {
//        print(num)
//    }
//} else {
//    print("Ошибка: введите целое число.")
//}
//



//7
//print("Введите количество студентов:")
//if let input = readLine(), let count = Int(input), count > 0 {
//    
//    var students: [String: Double] = [:]
//    
//    // Ввод данных студентов
//    for i in 1...count {
//        print("Введите имя студента №\(i):")
//        let name = readLine() ?? "Student\(i)"
//        
//        print("Введите балл для \(name):")
//        if let scoreInput = readLine(), let score = Double(scoreInput) {
//            students[name] = score
//        } else {
//            print("Некорректный ввод, балл будет равен 0.")
//            students[name] = 0
//        }
//    }
//    
//    // Считаем средний балл
//    let scores = Array(students.values)
//    let average = scores.reduce(0, +) / Double(scores.count)
//    
//    // Находим макс. и мин.
//    if let maxScore = scores.max(), let minScore = scores.min() {
//        print("Результаты:")
//        print("Средний балл: \(average)")
//        print("Максимальный балл: \(maxScore)")
//        print("Минимальный балл: \(minScore)")
//        
//        // Печатаем каждого студента
//        for (name, score) in students {
//            let status = score >= average ? "выше среднего" : "ниже среднего"
//            print("\(name): \(score) — \(status)")
//        }
//    }
//    
//} else {
//    print("Ошибка: введите корректное число студентов.")
//}


//8
//func isPalindrome(_ text: String) -> Bool {
//    let lower = text.lowercased()
//    let cleaned = lower.filter { $0.isLetter }
//    return cleaned == String(cleaned.reversed())
//}
//
//print("Введите текст:")
//if let input = readLine() {
//    if isPalindrome(input) {
//        print("'\(input)' — палиндром")
//    } else {
//        print("'\(input)' — не палиндром")
//    }
//}


//9
//func add(_ a: Double, _ b: Double) -> Double {
//    return a + b
//}
//
//func subtract(_ a: Double, _ b: Double) -> Double {
//    return a - b
//}
//
//func multiply(_ a: Double, _ b: Double) -> Double {
//    return a * b
//}
//
//func divide(_ a: Double, _ b: Double) -> Double? {
//    if b == 0 {
//        return nil
//    }
//    return a / b
//}
//
//while true {
//    print("\nВведите два числа (или 'exit' для выхода):")
//    
//    guard let input1 = readLine(), input1.lowercased() != "exit" else { break }
//    guard let input2 = readLine(), input2.lowercased() != "exit" else { break }
//    
//    if let num1 = Double(input1), let num2 = Double(input2) {
//        print("Выберите операцию (+, -, *, /):")
//        if let op = readLine() {
//            var result: Double?
//            
//            switch op {
//            case "+":
//                result = add(num1, num2)
//            case "-":
//                result = subtract(num1, num2)
//            case "*":
//                result = multiply(num1, num2)
//            case "/":
//                if let div = divide(num1, num2) {
//                    result = div
//                } else {
//                    print("Ошибка: деление на ноль!")
//                }
//            default:
//                print("Неизвестная операция")
//            }
//            
//            if let res = result {
//                print("Результат: \(res)")
//            }
//        }
//    } else {
//        print("Ошибка: введите корректные числа")
//    }
//}

//10
//func hasUniqueCharacters(_ text: String) -> Bool {
//    return Set(text).count == text.count
//}
//
//print("Введите текст:")
//if let input = readLine() {
//    if hasUniqueCharacters(input) {
//        print("Все символы уникальны")
//    } else {
//        print("Есть повторяющиеся символы")
//    }
//}
