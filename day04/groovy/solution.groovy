import dev.turbobasic.aoc.AdventDay
import groovy.transform.CompileStatic

@CompileStatic
final class Barcodes {
    private static final String UNKNOWN = '?'

    /** Smallest period p where every residue class mod p holds at most one known color. */
    static int minInstructions(String barcode) {
        (1..barcode.size()).find { int period -> isPeriodic(barcode, period) }
    }

    private static boolean isPeriodic(String barcode, int period) {
        (0..<barcode.size()).groupBy { int i -> i % period }.values().every { List<Integer> positions ->
            positions.collect { int i -> barcode[i] }.toSet().minus(UNKNOWN).size() <= 1
        }
    }
}

var day = new AdventDay(getClass(), args)

println "answer 1: ${day.inputLines.sum { String line -> Barcodes.minInstructions(line) }}"
println "answer 2: ${Barcodes.minInstructions(day.inputLines.join())}"
