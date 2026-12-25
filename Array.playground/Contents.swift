// Arrays: adding, removing, sorting and filtering.

var marks = [80, 60, 70, 85, 75]
print(marks.count) // 5

// `first` is an optional, because an array can be empty.
if let first = marks.first {
    print(first) // 80
}

print(marks[2]) // The third element, because an index starts at 0: 70
marks.append(50)
marks.remove(at: 2)
print(marks) // [80, 60, 85, 75, 50]

marks.sort()
print(marks) // [50, 60, 75, 80, 85]

// `filter` returns a new array with the elements that match.
let birthYears = [1999, 2002, 2019, 2010, 1988]
print(birthYears.filter { $0 > 2000 }) // [2002, 2019, 2010]

let districts = ["Avcılar", "Beşiktaş", "Eyüp", "Kadıköy", "Beykoz", "Silivri"]
print(districts.contains("Beşiktaş")) // true
print(districts.contains("Esenyurt")) // false

for district in districts {
    print(district)
}

// `enumerated` gives the index too. A fixed range such as 0...5 crashes when the array gets shorter.
for (index, district) in districts.enumerated() {
    print(index, district)
}
