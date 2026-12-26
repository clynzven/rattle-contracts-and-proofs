# Limitations

## Of the examples
- **They are models.** `ℕ` has no upper limit and its subtraction stops at zero. Rattle's `u32` has a limit, and there an underflow has to be ruled out by proof.
- **A proof is only as good as its statement.** `weak_claim` is proved, and its function still loses all the money.
- **The Rattle draft is untested.** See [`verification-scope.md`](verification-scope.md).
- **They fit one version.** Rattle and AnTT may change, and we do not promise updates.

## Of Rattle and AnTT
This is our summary of the project's own documents at commit `3237c14`. Read its [README](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/README.md) and [threat model](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle/docs/THREAT_MODEL.md) for the full picture.
- Both are research previews: not maintained, not security audited, not for deployment or for judging untrusted code.
- Rattle's proofs are about MIR, the compiler's internal form. The step from source code to MIR is trusted, and the project says it silently miscompiles some programs.
- AnTT, the build tools and the bootstrap are trusted. The compiler executable itself isn't verified.
- The proofs assume a processor and a Linux kernel that behave as modeled.
- AnTT is new. Stale files have made it accept false statements. The ways the project found are now refused or shown in the output, and there may be others.
