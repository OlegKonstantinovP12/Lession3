//
//  main.swift
//  Lession3
//
//  Created by Oleg Konstantinov on 09.09.2025.
//

import Foundation


//MARK: -  Легкий уровень
 

//1. Создай массив из 5 любых чисел. Выведи каждое число на экран с помощью for-in.
var someNumbers: [Int] = [1, 5, 9, 4, 6]

//Первый вариант вывода
for number in someNumbers {
    print(number)
}

//Второй вариант вывода
someNumbers.forEach { print($0) }

//2. Добавь элемент в конец массива и в начало массива. Выведи результат.
someNumbers.append(3)
someNumbers.insert(2, at: 0)

print(someNumbers)

//3. Удаление элементов: Удали последний элемент массива и выведи его.

//let removingLastNumber = someNumbers.removeLast()
let removingLastNumber = someNumbers.remove(at: someNumbers.count - 1)

print("Was removing last number in array: \(removingLastNumber)")

//4. Доступ по индексу: Выведи первый и последний элемент массива.


//Это более опасный способ удаления элементов, так как если придет пустой массив, то программа крашнется
//print("First number in array: \(someNumbers[0])")
//print("Last number in array: \(someNumbers[someNumbers.count - 1])")

let firstElementOfSomeNumbers = someNumbers.first

if let firstElementOfSomeNumbers {
    print("First number in array: \(firstElementOfSomeNumbers)")
}

let lastElementOfSomeNumbers = someNumbers.last

if let lastElementOfSomeNumbers {
    print("Last number in array: \(lastElementOfSomeNumbers)")
}

//5. Сумма элементов: Посчитай сумму всех чисел массива и выведи результат.

print("Sum of all numbers of array: \(someNumbers), is \(someNumbers.reduce(0, +))")

//6. Поиск элемента: Проверь, содержит ли массив число 10, и выведи соответствующее сообщение. Используйте следущий метод
//let isContains = users.contains("Petr") // возвращает true/false в зависимости от наличии указанного значения в массиве
someNumbers.contains(10) ? print("Массив \(someNumbers) содержит число 10") : print("Массив \(someNumbers) не содержит число 10")

let numberOfSearch = 10
let isContains = someNumbers.contains(numberOfSearch)

if isContains {
    print("Массив \(someNumbers) содержит число \(numberOfSearch)")
} else {
    print("Массив \(someNumbers) не содержит число \(numberOfSearch)")
}

//7. Длина массива: Выведи количество элементов в массиве.

print("В массиве содержится \(someNumbers.count) элементов")

//8. Замена элемента: Замени третий элемент массива на другое значение

someNumbers[2] = 10



//MARK: - Чуть сложнее
 

// 1. Проверить, есть ли слово "apple" в массиве
let fruits = ["banana", "orange", "apple", "kiwi"]
let fruit = "apple"

fruits.contains(fruit) ? print("Массив содержит \(fruit)") : print("\(fruit) не найден")

// 2. Отсортировать массив по алфавиту. найти и прочитать про метод sorted

let sortedFruits = fruits.sorted()
// Как я понял, метод sorted() сознает новый массив с отсортированными данными, не меняя исходного массива
//А вот мметод sort() подразумевает изменение исходного массива, что в данном примере не возможно, так как fruits является константой
// Также, по умолчанию сортировка происходит от меньшего к большему. Если требуется сортировка в обратном порядке,
// то можно использовать sorted(by: >)
print(sortedFruits)


/*
 3. Создать массив String и вывести все значениея, длина которых больше 5
 let fruits = ["banana", "orange", "apple", "kiwi"]
 //из этого массива выведется только banana и orange
 */

// Первый вариант
let fruitsWordLenghtFive = fruits.filter { $0.count > 5 }


//Второй вариант
/*
var fruitsWordLenghtFive: [String] = []
for fruit in fruits {
    if fruit.count > 5 {
        fruitsWordLenghtFive.append(fruit)
    }
}
*/
print(fruitsWordLenghtFive)

//4. Проверить любую строку на палиндром


let polindrom = "Яд Ефрему, а умер Федя"
var polindromWithoutSymbols: [Character] = []
var reversedPolindrom: [Character] = []

for char in polindrom.lowercased() {
    if char != " ", char != "," {
        polindromWithoutSymbols.append(char)
    }
}
//Вариант 1
//Для отработки и понимания работы циклов
for char in stride(from: polindromWithoutSymbols.count - 1, through: 0, by: -1) {
    reversedPolindrom.append(polindromWithoutSymbols[char])
}

polindromWithoutSymbols == reversedPolindrom ? print("Это палиндром") : print("К сожалению, это не является палиндромом")

//Вариант 2

polindromWithoutSymbols == polindromWithoutSymbols.reversed() ? print("Это палиндром") : print("К сожалению, это не является палиндромом")

// 5. Создай массив чисел и подсчитай, сколько раз встречается число 3 в массиве.
var numbers: [Int] = [19, 3, 6, 20, 17, 2, 3, 15, 11, 3, 1, 2, 17, 15, 11, 10, 18, 17, 4, 5, 12, 5, 4, 17, 8, 12, 15, 6, 20, 8, 4, 3, 20, 12, 4, 14, 14, 16, 14, 18, 19, 17, 4, 8, 10, 20, 9, 14, 20, 5, 5, 8, 2, 7, 18, 2, 10, 12, 17, 4, 10, 8, 12, 9, 7, 16, 8, 8, 5, 18, 19, 15, 20, 7, 14, 12, 11, 15, 2, 14, 9, 16, 11, 3, 19, 15, 18, 20, 16, 20, 19, 9, 13, 19, 11, 9, 9, 2, 11, 12]
let searchingNumber = 3
var count = 0

//for _ in 1...100 {
//    numbers.append(.random(in: 1...20))
//}
for number in numbers {
    if number == searchingNumber {
        count += 1
    }
}


print("В массиве numbers число \(searchingNumber) встречается \(count) раз")


// 6. Удали все элементы массива, которые меньше 5.
//Вариант 1
var newNumbers: [Int] = []

for number in numbers {
    if number > 5 {
        newNumbers.append(number)
    }
}

//Вариант 2
// var newNumbers = numbers.filter { $0 > 5 }

//7. Создай массив из чисел и выведи сумму всех его элементов


var anotherNumbers: [Int] = [18, 6, 12, 10, 13, 18, 4, 10, 14, 20, 3, 20, 8, 8, 15, 11, 17, 7, 12, 4, 8, 13, 18, 19, 18, 11, 17, 10, 17, 7, 12, 17, 11, 2, 19, 10, 6, 4, 2, 3, 3, 13, 12, 16, 1, 15, 11, 18, 11, 14, 7, 2, 17, 4, 9, 15, 4, 14, 18, 3, 15, 17, 15, 20, 16, 11, 10, 13, 7, 16, 20, 20, 11, 12, 13, 1, 17, 6, 15, 6, 8, 10, 17, 8, 18, 16, 15, 17, 11, 13, 2, 4, 16, 13, 15, 7, 13, 18, 20, 7]

let sumOfAnotherNumbers = anotherNumbers.reduce(0, +)

print("Сумма всех элементов массива равна: \(sumOfAnotherNumbers)")

