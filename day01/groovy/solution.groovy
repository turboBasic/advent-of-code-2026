import dev.turbobasic.aoc.AdventDay

def day = new AdventDay(getClass(), args)

Long productOf(Collection items) {
    items.inject(1) { acc, item -> acc * item }
}

Map numbers = day.inputLines.countBy { it.toLong() }
List sortedNumbers = numbers.sort { a, b -> a.value <=> b.value }.keySet().toList()

print "answer 1: "
println productOf(sortedNumbers.take(3))

print "answer 2: "
println productOf(sortedNumbers.takeRight(3))
