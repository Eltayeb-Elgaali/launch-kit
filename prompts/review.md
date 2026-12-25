# Review checklist

Review the diff. Report only real problems, most severe first.

Check:
1. Correctness: does it do what the task says? Edge cases?
2. Tests: is each behavior change covered? Do tests fail without the change?
3. Security: secrets, input handling, permissions, injection.
4. Structure: files under 200 lines, one job per file, clear names.
5. Leftovers: debug code, TODOs, unused files.

Output format, one line per finding:
`[high|medium|low] path:line - problem - suggested fix`

End with one line: `Verdict: ready | needs changes`.
