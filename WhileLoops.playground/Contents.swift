// `while` checks the condition first. This loop never runs, because 10 is not less than 10.
var number = 10
while number < 10 {
    print("while: \(number)")
    number += 1
}

// `repeat` checks the condition after each turn, so it runs at least once.
number = 10
repeat {
    print("repeat: \(number)")
    number += 1
} while number < 10

// Counting from 1 to 10.
number = 1
while number <= 10 {
    print(number)
    number += 1
}
