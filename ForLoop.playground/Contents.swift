// Loops over ranges, arrays and dictionaries.

let last = 5
print(Array(0...last)) // A closed range includes the end: [0, 1, 2, 3, 4, 5]
print(Array(0..<last)) // A half-open range does not: [0, 1, 2, 3, 4]

let count = 10
var sum = 0
for number in 1...count {
    sum += number
}
print(sum) // 55

// Use _ when the value does not matter.
for _ in 1...3 {
    print("Swift")
}

// `where` filters the values.
for number in 1...count where number.isMultiple(of: 2) {
    print("\(number) is an even number.")
}

// Loops can be nested. There is no floor 13 and no room 13.
for floor in 12...15 where floor != 13 {
    for room in 11...14 where room != 13 {
        print("Clean room \(floor)-\(room)")
    }
}

let cities = ["Istanbul", "Ankara", "Izmir", "Bursa", "Sivas"]
for city in cities {
    print(city)
}

// A dictionary has no order, so sort it first.
let licensePlates = ["Istanbul": 34, "Ankara": 6, "Izmir": 35, "Bursa": 16, "Sivas": 58]
for (city, code) in licensePlates.sorted(by: { $0.value < $1.value }) {
    print("The license plate code of \(city) is \(code).")
}
