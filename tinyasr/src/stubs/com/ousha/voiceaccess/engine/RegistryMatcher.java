package com.ousha.voiceaccess.engine;

// Compile-time stub only (never packaged). Signatures mirror the real
// smali in tree-1.0.12: RegistryMatcher.match + MatchResult accessors.
public class RegistryMatcher {
    public static final class MatchResult {
        private final String command;
        private final String matchedForm;
        private final int length;

        public MatchResult(String command, String matchedForm, int length) {
            this.command = command;
            this.matchedForm = matchedForm;
            this.length = length;
        }

        public final String getCommand() {
            return command;
        }

        public final String getMatchedForm() {
            return matchedForm;
        }

        public final int getLength() {
            return length;
        }
    }

    public final MatchResult match(String rawText) {
        return null;
    }
}
