# Anthropic Rattle Explained: Contracts, Proofs and What They Really Prove

Source code for the ClynzVen course of the same name.
Channel: [youtube.com/@ClynzVen](https://www.youtube.com/@ClynzVen)

> **Research preview.** Rattle and AnTT are research previews by Anthropic. They are not maintained and not security audited. Don't deploy them, and don't use them to check code you don't trust.

> **What was checked.** Only the small mathematical models in `examples/antt` were checked, by AnTT. The Rattle program in `examples/rattle` was **never compiled and never verified**. A proof about a model is not a proof about a program.

## The course
[Rattle](https://github.com/anthropics/rattle) is a programming language that explores proving specific properties of code. AnTT is its proof assistant. The course reads a contract, checks small proofs in AnTT, breaks one on purpose, and shows how a correct proof can still accept a function that loses all your money.

## What is here
| Path | What it is | Status |
|---|---|---|
| [`examples/antt/accepted`](examples/antt/accepted/src/Lib.antt) | Models and five theorems | **Checked by AnTT:** all accepted |
| [`examples/antt/rejected`](examples/antt/rejected/src/Lib.antt) | Two claims that are false on purpose | **Checked by AnTT:** both refused, as intended |
| [`examples/rattle/wallet`](examples/rattle/wallet/src/main.rt) | The contract from the course: `requires`, `ensures`, `#[total]` | **Illustrative only:** not compiled, not verified |
| [`scripts/check-proofs.sh`](scripts/check-proofs.sh) | Repeats the AnTT checks | Tested |
| [`docs/verification-scope.md`](docs/verification-scope.md) | Each theorem, its result, and how it was checked | |
| [`docs/limitations.md`](docs/limitations.md) | What the results do not tell you | |

The examples are the same files that the course was made from.

## Read the examples
No tools needed. A good order:
1. [`main.rt`](examples/rattle/wallet/src/main.rt): a contract for taking money out of an account.
2. [`accepted/src/Lib.antt`](examples/antt/accepted/src/Lib.antt): the same idea as a model, `withdraw_exact`. Then `weak_claim`, a true statement about a terrible function.
3. [`rejected/src/Lib.antt`](examples/antt/rejected/src/Lib.antt): what happens without the precondition, and how a stronger claim catches the terrible function.

[`examples/antt/README.md`](examples/antt/README.md) has three short exercises.

## Run the AnTT checks
You need Linux, [rustup](https://rustup.rs/), a C compiler and Git. By the project's own numbers, building AnTT takes about 15 minutes and 9 GiB of memory. The project has only tested AnTT extensively on x86-64 Linux. We ran it on ARM64 Linux.

It is third-party research code, so use a container or a virtual machine.

```sh
git clone https://github.com/anthropics/rattle.git
git -C rattle checkout 3237c1496bb7566637d2bacf51c67d8c984d4e56
(cd rattle/antt && cargo build --release --locked -p antt -p antt-core)

git clone https://github.com/clynzven/rattle-contracts-and-proofs.git
ANTT_HOME="$PWD/rattle/antt" rattle-contracts-and-proofs/scripts/check-proofs.sh
```

The last line should be `All results are as the course shows them.`

There are no instructions for running the Rattle program, because we have not run it. See [`examples/rattle/README.md`](examples/rattle/README.md).

## Official sources
- Rattle: https://github.com/anthropics/rattle
- AnTT is part of the same repository: https://github.com/anthropics/rattle/tree/main/antt
- The version used here: [commit `3237c14`](https://github.com/anthropics/rattle/tree/3237c1496bb7566637d2bacf51c67d8c984d4e56), the initial release of 17 December 2026

## Attribution and license
- **From Anthropic:** the definition `larger` in `examples/antt/accepted/src/Lib.antt` comes from [`rattle/tests/programs/separate/a/specs/Lib.antt`](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle/tests/programs/separate/a/specs/Lib.antt), Copyright 2026 Anthropic PBC, Apache License 2.0. The license and notice are in [`third_party/rattle`](third_party/rattle). We placed it in a file with our own examples. No other Rattle or AnTT source code is included.
- **From ClynzVen:** everything else. **No open-source license has been chosen for these files yet**, so the usual copyright rules apply.

ClynzVen is not affiliated with or endorsed by Anthropic.

*Learn. Build. Understand.*
