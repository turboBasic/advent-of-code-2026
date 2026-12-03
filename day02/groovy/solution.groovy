import dev.turbobasic.aoc.AdventDay

class Robot {
    private static final String WAYPOINTS = 'roygbv' // cspell:disable-line

    final String program
    protected long currentPosition = 0

    Robot(String program) {
        this.program = program
    }

    long runProgram() {
        program.each {
            runStep(it as Character)
        }
        return currentPosition
    }

    protected void runStep(Character step) {
        currentPosition += getMoveLength(step)
    }

    protected final long getMoveLength(Character instruction) {
        getMoveLength(currentWaypointIndex(), instruction)
    }

    protected final long getMoveLength(long index, Character instruction) {
        long stepLength = waypointIndex(instruction) - index
        return stepLength > 0 ? stepLength : (WAYPOINTS.length() + stepLength)
    }

    protected final long currentWaypointIndex() {
        currentPosition % WAYPOINTS.length()
    }

    protected final long waypointIndex(Character waypoint) {
        int result = WAYPOINTS.indexOf(waypoint.toString())
        if (result < 0) {
            throw new IllegalArgumentException($/Waypoint "${waypoint}" not in "${WAYPOINTS}"/$)
        }
        return result
    }

    protected final List<Character> getLongestMoves(Character waypoint) {
        String waypointsLine = (WAYPOINTS * 2).reverse()
        long firstIndex = waypointsLine.indexOf(waypoint as String)
        (firstIndex..(firstIndex + WAYPOINTS.length() - 1)).collect {
            waypointsLine.charAt(it)
        }
    }

    protected final List<Character> getLongestMoves(String waypoint) {
        getLongestMoves(waypoint[0] as Character)
    }
}

final class MaxDistanceRobot extends Robot {
    private final Map<Character, Integer> instructionCounts = [:]

    MaxDistanceRobot(String program) {
        super(program)
        program.each { instruction ->
            Character color = instruction as Character
            instructionCounts[color] = (instructionCounts[color] ?: 0) + 1
        }
    }

    @Override
    long runProgram() {
        Map<Character, Integer> remainingInstructions = copyInstructionCounts()

        while (!remainingInstructions.isEmpty()) {
            Character nextInstruction = chooseFurthestInstruction(remainingInstructions.keySet())
            runStep(nextInstruction)
            consumeInstruction(remainingInstructions, nextInstruction)
        }

        return currentPosition
    }

    private Map<Character, Integer> copyInstructionCounts() {
        new LinkedHashMap<>(instructionCounts)
    }

    private Character chooseFurthestInstruction(Set<Character> availableInstructions) {
        Character furthestInstruction = availableInstructions.iterator().next()
        long furthestDistance = getMoveLength(furthestInstruction)

        for (Character candidate : availableInstructions) {
            long distance = getMoveLength(candidate)
            if (distance > furthestDistance) {
                furthestInstruction = candidate
                furthestDistance = distance
            }
        }

        return furthestInstruction
    }

    private void consumeInstruction(
        Map<Character, Integer> remainingInstructions,
        Character instruction
    ) {
        int remainingCount = remainingInstructions.get(instruction) - 1
        if (remainingCount == 0) {
            remainingInstructions.remove(instruction)
        } else {
            remainingInstructions.put(instruction, remainingCount)
        }
    }
}

final def day = new AdventDay(getClass(), args)
final String program = day.inputLines.join('')

println "answer 1: ${new Robot(program).runProgram()}"
println "answer 2: ${new MaxDistanceRobot(program).runProgram()}"
