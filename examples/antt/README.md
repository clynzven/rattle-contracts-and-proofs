# AnTT models

These are statements about natural numbers. They are **not compiled Rattle code**, and they verify no program. In these models subtraction stops at zero: `50 - 80` is `0`.

Both folders were checked by AnTT on 26 December 2026. Details: [`docs/verification-scope.md`](../../docs/verification-scope.md).

- `accepted`: AnTT accepts all of it.
- `rejected`: AnTT **must refuse** `no_precondition` and `strong_claim`. An error here is the right result.

`antt-project.json` names AnTT's library at `/work/antt/lib`, where it was in our container. `scripts/check-proofs.sh` puts in your own path, in a temporary copy.

## Exercises
Try to answer before you look. The answers use only theorems that were checked.

**1. Why is `no_precondition` refused?**
<details><summary>Answer</summary>

It claims something for every balance and amount, even when there isn't enough money. AnTT's counterexample is balance 0, amount 1: `0 - 1` stops at 0, and adding 1 gives 1, not 0. `withdraw_exact` in `accepted` is the same claim with `amount ≤ balance` added.
</details>

**2. `free_money` is accepted. Is that a bug?**
<details><summary>Answer</summary>

No. It says that withdrawing 80 from 50 and adding 80 back gives 80, which is true in this model. It shows why the precondition matters.
</details>

**3. `lose_everything` always returns 0, and AnTT accepts `weak_claim` about it. What should the claim have said?**
<details><summary>Answer</summary>

`weak_claim` only says that the result is never more than the balance. `strong_claim` in `rejected` also asks that the result plus the amount equals the balance, and AnTT refuses it for this function. The checker compares a function with its claim. Whether the claim says what you want is up to you.
</details>
