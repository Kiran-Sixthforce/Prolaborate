
package prolaborate.utils;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;

public class GherkinFormatter {

    private static final Pattern STEP_PATTERN =
            Pattern.compile("^(\\s*)(Given|When|Then|And|But|\\*)\\s+(.*)$");

    private static final int KEYWORD_WIDTH = 5;

    public static void main(String[] args) throws IOException {

        if (args.length == 0) {
            System.out.println("Please provide a file or directory path.");
            return;
        }

        Path path = Path.of(args[0]);

        if (Files.isDirectory(path)) {
            formatDirectory(path);
        } else if (Files.isRegularFile(path) && path.toString().endsWith(".feature")) {
            formatFile(path);
        } else {
            System.out.println("Invalid feature file or directory: " + path);
        }
    }

    private static void formatDirectory(Path directory) throws IOException {

        try (Stream<Path> files = Files.walk(directory)) {

            files.filter(Files::isRegularFile)
                    .filter(file -> file.toString().endsWith(".feature"))
                    .forEach(file -> {
                        try {
                            formatFile(file);
                        } catch (IOException e) {
                            System.err.println("Failed to format: " + file);
                            e.printStackTrace();
                        }
                    });
        }

        System.out.println("All feature files formatted successfully!");
    }

    private static void formatFile(Path filePath) throws IOException {

        String content = Files.readString(filePath);
        String[] lines = content.split("\\R", -1);

        StringBuilder formatted = new StringBuilder();
        boolean insideDocString = false;

        for (int i = 0; i < lines.length; i++) {

            String line = lines[i];
            String trimmed = line.trim();

            if (trimmed.startsWith("\"\"\"") || trimmed.startsWith("```")) {
                insideDocString = !insideDocString;
            } else if (!insideDocString) {

                Matcher matcher = STEP_PATTERN.matcher(line);

                if (matcher.matches()) {

                    String indent = matcher.group(1);
                    String keyword = matcher.group(2);
                    String description = matcher.group(3);

                    line = indent
                            + String.format("%-" + KEYWORD_WIDTH + "s", keyword)
                            + " "
                            + description;
                }
            }

            formatted.append(line);

            if (i < lines.length - 1) {
                formatted.append(System.lineSeparator());
            }
        }

        Files.writeString(filePath, formatted.toString());

        System.out.println("Formatted: " + filePath.getFileName());
    }
}
