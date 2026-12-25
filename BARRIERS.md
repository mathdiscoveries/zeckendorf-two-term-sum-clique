# Formalization Status (`ZeckendorfTwoTermSumClique`)

**Remaining barriers: 0 of 3 compared theorems. External hypotheses: 0.**

All 3 compared theorems in `Challenge.lean` / `Solution.lean` / `comparator.json` are proved
unconditionally in pure-kernel Lean 4: `0 sorry` outside `Challenge.lean`, `0 native_decide`,
and only the standard axioms `propext`, `Classical.choice` and `Quot.sound`.
`ZeckendorfTwoTermSumClique/Verify.lean` prints the axioms of the public library theorems.

| # | Compared theorem | Status | Modules |
|---|---|---|---|
| 1 | `zeckendorf_two_term_sum_clique_bound` | proved (unconditional) | `M001`–`M006`, `Main` |
| 2 | `fibSet_sharp` | proved (unconditional) | `Defs` |
| 3 | `k7_exceeds_bound` | proved (unconditional) | `Defs` |

## Outside the compared theorems

The maximum sizes `5` and `7` at `k = 5` and `k = 6`, and the maximality of `7` at `k = 7`,
come from exhaustive computation and are not stated in Lean. `k7_exceeds_bound` proves
only that a clique of size `7` exists at `k = 7`.
