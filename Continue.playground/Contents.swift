// `continue` skips the rest of this turn and goes on with the next one. This prints 1 to 10 without 5.

for number in 1...10 {
    if number == 5 {
        continue
    }
    print(number)
}

// A label says which loop to continue. Here the outer loop goes on, so "outer" is never printed.
outerLoop: for outer in 1...3 {
    for inner in 1...5 {
        if inner == 4 {
            continue outerLoop
        }
        print("inner = \(inner)")
    }
    print("outer = \(outer)")
}
