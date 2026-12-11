package com.ousha.voiceaccess.engine;
public class RegistryMatcher {
    public static final class MatchResult {
        public MatchResult(String c, String f, int l) {}
        public String getCommand() { return null; }
        public String getMatchedForm() { return null; }
        public int getLength() { return 0; }
    }
    public MatchResult match(String raw) { return null; }
}
