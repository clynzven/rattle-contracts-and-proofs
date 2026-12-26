# Rattle draft: not compiled, not verified

`wallet` is the contract that the course reads. It is **illustrative only**.

- We never built the Rattle compiler, so this program was never compiled, run or verified.
- It was written from the official guide at commit `3237c14`. It may contain mistakes that a compiler would find.
- The value 30 in `main` is what we expect, not a result we saw.
- The Bazel files are untested too. `MODULE.bazel` expects a checkout of Rattle, with its compiler already built, in `../rattle-upstream`.
- `withdraw` in `examples/antt` is a separate model on natural numbers. AnTT accepting it says nothing about this file.

By the project's own numbers, building the compiler takes x86-64 Linux and 4 to 6 hours on 12 cores with 32 GiB of memory. If you have such a machine, start with the [official repository](https://github.com/anthropics/rattle).
