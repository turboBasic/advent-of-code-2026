package dev.turbobasic.aoc

import groovy.transform.TypeChecked

import java.nio.charset.StandardCharsets
import java.nio.file.Files
import java.nio.file.Path
import java.util.regex.Matcher

@TypeChecked
class AdventDay {
    private static final String DEFAULT_INPUT_FILE_NAME = 'inputs.txt'

    final Path scriptDir
    final Path dayDir
    final File inputFile
    final int number
    final List<String> inputLines

    AdventDay(Class solutionClass, String[] args) {
        scriptDir = Path.of(solutionClass.protectionDomain.codeSource.location.toURI()).parent
        dayDir = scriptDir.parent
        number = getDay(dayDir)

        String inputFileName = args ? args[0] : DEFAULT_INPUT_FILE_NAME
        Path inputFilePath = Path.of(inputFileName)
        Path resolvedInputPath = (inputFilePath.isAbsolute()
            ? inputFilePath
            : dayDir.resolve(inputFilePath)).normalize()
        inputFile = resolvedInputPath.toFile()
        inputLines = Files.readAllLines(inputFile.toPath(), StandardCharsets.UTF_8)
    }

    private static Integer getDay(Path dayDir) {
        Matcher dayMatcher = dayDir.fileName.toString() =~ /day(\d+)/
        if (!dayMatcher.find()) {
            throw new IllegalArgumentException("Not a day directory: ${dayDir.fileName}")
        }
        return Integer.parseInt(dayMatcher.group(1))
    }
}
