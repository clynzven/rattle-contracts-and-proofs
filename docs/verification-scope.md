# What was checked, and what was not

## Checked by AnTT
| Theorem | Folder | In plain words | Result |
|---|---|---|---|
| `withdraw_exact` | `accepted` | If the amount is at most the balance, the result plus the amount equals the balance | Accepted |
| `fifty_minus_twenty` | `accepted` | `withdraw 50 20` is 30 | Accepted |
| `free_money` | `accepted` | Withdrawing 80 from 50 and adding 80 gives 80 | Accepted |
| `weak_claim` | `accepted` | A function that always answers 0 never answers more than the balance | Accepted |
| `larger_is` | `accepted` | The larger of two numbers is at least as big as both | Accepted. Not shown in the course; it is part of the file that was checked |
| `no_precondition` | `rejected` | The first claim, without its condition | **Refused:** fails at balance 0, amount 1 |
| `strong_claim` | `rejected` | The first claim, for the function that always answers 0 | **Refused:** fails at balance 1, amount 0 |

AnTT reported 8 declarations admitted and 0 rejected for `accepted`. That is the five theorems and three definitions. For `rejected` it reported 2 admitted, the definitions, and 2 rejected.

The five accepted theorems were checked again with `antt-core`, using both of AnTT's kernels. All passed, and none rests on an axiom.

## How
- AnTT was built from [commit `3237c14`](https://github.com/anthropics/rattle/tree/3237c1496bb7566637d2bacf51c67d8c984d4e56) of the official repository, in an isolated Linux container on ARM64 without network access during the checks.
- The build differed from the documented one to fit in memory: link-time optimization was off, with 16 codegen units.
- The proofs use AnTT's native extension for natural numbers, so that code is trusted as well.
- Checked on 26 December 2026.

## Not checked
| Item | Status |
|---|---|
| The Rattle compiler | Never built by us |
| `examples/rattle/wallet` | Never compiled, run or verified |
| A link between the AnTT models and the Rattle draft | None. They look alike, and nothing proves that they match |
| Any executable | Never made, so never verified |
| Official Rattle examples shown in the course | Not run by us, and not included here |
| Anthropic's performance goals and benchmarks | Not reproduced by us |
