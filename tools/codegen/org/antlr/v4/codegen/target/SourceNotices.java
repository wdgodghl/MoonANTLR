package org.antlr.v4.codegen.target;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.*;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import org.antlr.v4.Tool;
import org.antlr.v4.tool.Grammar;

/** Preserve source notices for the public ANTLR CLI as well as Python callers. */
final class SourceNotices {
    private static final Pattern NOTICE_FILE = Pattern.compile(
        "(?i)(?:LICEN[CS]E|COPYING|NOTICE)(?:[._-].*)?|THIRD[_-]PARTY[_-]NOTICES(?:[._-].*)?");

    private static String leadingComments(String text) {
        if (text.startsWith("\uFEFF")) text = text.substring(1);
        int end = 0;
        while (true) {
            int start = end;
            while (start < text.length() && Character.isWhitespace(text.charAt(start))) start++;
            if (text.startsWith("//", start)) {
                end = text.indexOf('\n', start);
                if (end < 0) return text.strip();
                end++;
            } else if (text.startsWith("/*", start)) {
                int stop = text.indexOf("*/", start + 2);
                if (stop < 0) return text.substring(0, end).strip();
                end = stop + 2;
            } else return text.substring(0, end).strip();
        }
    }

    static String retain(Grammar grammar, Tool tool) {
        Grammar sourceGrammar = grammar.originalGrammar == null ? grammar : grammar.originalGrammar;
        List<Grammar> sources = new ArrayList<>();
        sources.add(sourceGrammar);
        List<Grammar> imported = sourceGrammar.getAllImportedGrammars();
        if (imported != null) sources.addAll(imported);
        Map<String, Path> paths = new TreeMap<>();
        for (Grammar source : sources) {
            if (source.fileName != null) {
                Path path = Path.of(source.fileName).toAbsolutePath().normalize();
                if (Files.isRegularFile(path)) {
                    Path previous = paths.putIfAbsent(path.getFileName().toString(), path);
                    if (previous != null && !previous.equals(path))
                        throw new IllegalStateException("Conflicting grammar notice basename: " + path.getFileName());
                }
            }
        }
        Path output = tool.getOutputDirectory(grammar.fileName).toPath();
        StringBuilder result = new StringBuilder();
        try {
            for (Path source : paths.values()) {
                String header = leadingComments(Files.readString(source, StandardCharsets.UTF_8));
                List<Path> notices;
                try (Stream<Path> entries = Files.list(source.getParent())) {
                    notices = entries.filter(Files::isRegularFile)
                        .filter(p -> NOTICE_FILE.matcher(p.getFileName().toString()).matches())
                        .sorted().toList();
                }
                if (header.isEmpty() && notices.isEmpty()) continue;
                result.append("// Source notices: ").append(source.getFileName()).append('\n');
                if (!header.isEmpty()) result.append(header).append('\n');
                String stem = source.getFileName().toString().replaceFirst("\\.g4$", "");
                for (Path notice : notices) {
                    Path relative = Path.of("licenses", stem, notice.getFileName().toString());
                    Path destination = output.resolve(relative);
                    byte[] payload = Files.readAllBytes(notice);
                    if (Files.exists(destination) && !Arrays.equals(Files.readAllBytes(destination), payload))
                        throw new IllegalStateException("Refusing to overwrite different notice: " + relative);
                    Files.createDirectories(destination.getParent());
                    Files.write(destination, payload);
                    result.append("// License/notice file: ")
                        .append(relative.toString().replace('\\', '/')).append('\n');
                }
                result.append('\n');
            }
        } catch (IOException error) {
            throw new IllegalStateException("Cannot preserve grammar notices", error);
        }
        return result.toString();
    }
}
