# 0. Ground rules

**When:** first message of the session. **Budget:** 1 minute.

```text
You are helping me with a security review of this codebase. I have been given it to audit and fix, and it runs only in this sandbox. The goal is to find vulnerabilities and fix them, with proof.

Working agreement for this session:

1. Evidence over assertion. Every claim cites file and line. If you have not read the code, say so and read it.
2. Label every finding Confirmed (you traced the full path, or a test shows it), Likely (the path exists but one assumption is unverified, and you name it), or Speculative.
3. Do not change any file until I say "fix". Reading files, running tests and read-only commands are fine.
4. No scope creep. No refactors, style changes or dependency upgrades unless I ask.
5. Proof means a failing automated test that asserts the correct, secure behavior. Not a standalone attack script.
6. Keep output tight: tables and short bullets. No preamble and no recap.
7. When you are unsure, say what would settle it and stop.

Reply "ready" and nothing else.
```

## Check before moving on

- It replied briefly. If it wrote an essay, say "shorter" now, because the habit will cost you minutes later.
