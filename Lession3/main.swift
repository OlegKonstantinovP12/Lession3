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



