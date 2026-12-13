# Exact `k >= 8` Threshold for Pairwise Two-Term Zeckendorf-Sum Cliques Below `F_k` (`ZeckendorfTwoTermSumClique`)

Pure-kernel Lean 4 (`v4.35.0`, Mathlib `v4.35.0`) formalization establishing the exact threshold `k >= 8` for pairwise two-term Zeckendorf-sum cliques below `F_k`.

> **Disclosure:** Generated and machine-checked by AI systems. No human mathematician has yet refereed the proof.

## Scope and Context

A layer induction reduces the problem to a bound on the number of common neighbours of two elements of the top layer; this is routine in outline, and the work is in the exact constants and the finite base cases.

The contribution of this formalization is pinning down the **exact threshold `k >= 8`** (the bound fails at `k = 5, 6, 7`, where exhaustive computation gives maxima `5, 7, 7`), tightening the top-pair common-neighbour bound to `<= 10` (`<= 7` regular plus `<= 3` sporadic, forcing `|S| <= 12`), certifying the five finite base levels `8 <= k <= 12` by explicit proper `(k - 1)`-colourings in the Lean kernel, and delivering a complete pure-kernel Lean 4 proof.

## Results (3 of 3 Compared Theorems)

All 3 compared theorems are specified in `Challenge.lean` and proved unconditionally in `Solution.lean` / `ZeckendorfTwoTermSumClique` (`comparator.json`):

1. **`ZeckendorfTwoTermSumClique.zeckendorf_two_term_sum_clique_bound`:** For every integer `k >= 8` and every finite subset `S ⊆ {0, 1, ..., F_k - 1}` such that `zeckWeight (a + b) <= 2` for all distinct `a, b ∈ S`, `|S| <= k - 1`.
2. **`ZeckendorfTwoTermSumClique.fibSet_sharp`:** Universal sharpness for every `k >= 2`: there exists a finite subset `S ⊆ {0, 1, ..., F_k - 1}` satisfying `IsZeckTwoSumClique k S` with `|S| = k - 1` (witnessed in `Defs.lean` by `{0, F_2, F_3, ..., F_{k-1}}`).
3. **`ZeckendorfTwoTermSumClique.k7_exceeds_bound`:** Sharpness of the threshold `k >= 8`: at `k = 7` (`F_7 = 13`), there exists a clique of cardinality `7 > 6 = 7 - 1` (witnessed in `Defs.lean` by `{0, 1, 2, 4, 6, 7, 9}`).

## Proof Architecture

- **Weight-to-sum bridge (`M001`):** Every integer `n` with `zeckWeight n <= 2` equals `F_i + F_j` for some `i, j` (`F_0 = 0` allowed), converting `IsZeckTwoSumClique` into the additive `Fib + Fib` clique condition. (This equivalence is a known background observation noted in OEIS A007895 and Stoll 2010.)
- **Finite base levels `8 <= k <= 12` (`M002`, `M006`):** Explicit proper `(k - 1)`-colourings of the `Fib + Fib` sum graph on `[0, F_k)` verified in the kernel via `decide` and `decide +kernel`.
- **Universal induction `k >= 12` (`M003`, `M004`, `M005`, `Main`):** Splitting `S ⊆ [0, F_{k+1})` at `F_k`, either at most one element lies in `[F_k, F_{k+1})` (inductive step), or two top-layer elements `h₁ < h₂` share at most `10` common neighbours (`<= 7` regular via Fibonacci-difference constraints + `<= 3` sporadic), forcing `|S| <= 12 <= k`.

## Definition Totalization and Scope Notes

- `maxFibLe n := maxFibLoop n 1 1` computes the largest Fibonacci number `<= n` for all `n >= 1` (`maxFibLe_spec`); at `n = 0` it returns `1` as an unused totalization value because `zeckWeight 0 = 0` returns before calling `maxFibLe`.
- Natural-number subtractions `k - 1` in `zeckendorf_two_term_sum_clique_bound` and `fibSet_sharp` are guarded by `8 <= k` and `2 <= k`, respectively, and `n - maxFibLe n` in `zeckWeight` is evaluated only for `n != 0` where `1 <= maxFibLe n <= n`.

## Prior Work and Antecedents

The main `k >= 8` clique bound was not found in the searches logged (125 logged search rows across arXiv, OEIS, Google Scholar, CORE, zbMATH, Hexagon, MathOverflow, and Math.SE, 65 graded candidates, 0 same-claim; archived in the companion repository entry at [mathdiscoveries.org/results/zeckendorf-two-term-sum-clique](https://mathdiscoveries.org/results/zeckendorf-two-term-sum-clique)). Closely related prior work includes:

- **Weight-1 Fibonacci-sum graphs:** A. Arman, D. S. Gunderson, and P. C. Li, *Properties of the Fibonacci-sum graph*, [arXiv:1710.10303](https://arxiv.org/abs/1710.10303) (2017; full text read; Theorem 19 proves the graph joining `u, v` when `u + v` is a single Fibonacci number is bipartite, hence clique number `2`); K. Fox, W. B. Kinnersley, D. McDonald, N. Orlow, and G. J. Puleo, *Spanning paths in Fibonacci-sum graphs*, *Fibonacci Quart.* **52** (2014), 46–49 ([Zbl 1351.05215](https://zbmath.org/1351.05215); open-access PDF read in full; Hamiltonian paths); E. G. Mphako-Banda, J. Kok, and S. Naduvath, *Some Properties of Fibonacci-Sum Set-Graphs*, [arXiv:1802.02452](https://arxiv.org/abs/1802.02452) (2018; full text read; set-graph variant); K. Alladi, P. Erdős, and V. E. Hoggatt, *On additive partitions of integers*, *Discrete Math.* **22** (1978), 201–211, doi:`10.1016/0012-365X(78)90053-5` (paywalled original unread; Scholar abstract snippet only); K. Mahalingam and H. P. Rajendran, *On m-Bonacci-Sum Graphs*, CALDAM 2019, doi:`10.1007/978-3-030-11509-8_6` (Springer chapter unread; snippet only); and E. Berlekamp and R. K. Guy, *Fibonacci Plays Billiards*, [arXiv:2002.03705](https://arxiv.org/abs/2002.03705) (2020; abstract only).
- **Zeckendorf weight and two-Fibonacci sums:** **OEIS [A084176](https://oeis.org/A084176)** (sums of two Fibonacci numbers, allowing `0`, full entry read) enumerates the target sumset `{n : zeckWeight n <= 2}`; **OEIS [A007895](https://oeis.org/A007895)** (Zeckendorf Hamming weight, full entry read) includes A. Worley's 2015 comment noting that `a(n)` is also the minimum number of Fibonacci numbers summing to `n` regardless of adjacency or duplication; T. Stoll, *Extremal orders of the Zeckendorf sum of digits of powers*, [arXiv:1009.5360](https://arxiv.org/abs/1009.5360) (2010; Section 1 read) states the same minimal-summands characterization of `s_F(n)`; E. Hasanalizade, *Sums of Fibonacci numbers close to a power of 2*, [arXiv:2206.10356](https://arxiv.org/abs/2206.10356) (2022; abstract only); and I. Vukusic and V. Ziegler, *On sums of two Fibonacci numbers that are powers of numbers with limited Hamming weight*, [arXiv:2302.08303](https://arxiv.org/abs/2302.08303) (2023; abstract only).
- **Related pairwise-sum and exponential-difference problems:** Z.-W. Sun, *On permutations of {1,...,n} and related topics*, [arXiv:1811.10503](https://arxiv.org/abs/1811.10503) (2018; abstract only; matchings in power-of-2 sum graphs); W. van Doorn, *The cardinality of a set containing the pairwise sums of a fixed number of integers*, [arXiv:2605.00040](https://arxiv.org/abs/2605.00040) (2026; abstract only; dense-set Choi–Erdős–Szemerédi regime); W. van Doorn and J. Erlbacher, *The cardinality of a set containing the pairwise sums of four positive integers*, [arXiv:2609.39314](https://arxiv.org/abs/2609.39314) (2026; abstract only; dense-set regime); and M. Przybylski, *The Golden Quadruple: Four Reals Whose Differences Form a Geometric Progression, Rigidity of the Golden Ratio, and a Bohr Almost Periodic Cosine Sum*, [arXiv:2611.00973](https://arxiv.org/abs/2611.00973) (2026; abstract only; single-power golden-ratio differences over the reals).

## Verification

`Challenge.lean` contains intentional `sorry` specification placeholders for the Palomar Comparator interface, which is designed to check `Solution.lean` against `Challenge.lean` (`comparator.json`); no Palomar Comparator replay has been run for this package. All `3` compared theorem proofs in `Solution.lean`, `68` public library theorems in `ZeckendorfTwoTermSumClique/Verify.lean`, and `14` witness/definition tests in `ZeckendorfTwoTermSumClique/Sanity.lean` build with zero `sorry`, zero `native_decide`, and Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`) only. Generated and checked by AI systems. No human mathematician has yet refereed the proof.

### Replay commands

```
lake exe cache get
lake build
lake env lean ZeckendorfTwoTermSumClique/Verify.lean
lake env lean ZeckendorfTwoTermSumClique/Sanity.lean
lake comparator --inadvisably-no-sandbox --config comparator.json
```

The first four commands run from this `lean/` directory with only the pinned Mathlib dependency. The last needs the external Palomar `comparator` Lake tool for `leanprover/lean4:v4.35.0`, which `lakefile.toml` does not declare; where it is installed it compares `Challenge.lean` against `Solution.lean` for the three theorem names in `comparator.json`. `Verify.lean` prints the axioms of every public library theorem and `Sanity.lean` replays the witness and definition tests. `ZeckendorfTwoTermSumClique/receipt.json` records the kernel check, and `ZeckendorfTwoTermSumClique/fidelity.json` is the statement-fidelity record bound by the digest in that receipt. No independent Palomar Comparator replay has been run for this package.

Note: Checksums printed in the paper or companion dossier identify the audited source files as of that document's build. `READER_CHECKSUMS.json` maps each shipped file whose bytes differ from those digests to the copy supplied here: `reader_sha256` is the digest of the shipped file in this repository, `source_sha256` is the pre-export source digest before reader-copy edits, and `dossier_sha256` records the pre-edit dossier digest for Lean files whose comments changed after the dossier was built while their Lean code stayed identical. Verification receipts and fidelity manifests (`receipt.json`, `fidelity.json`) are reissued on recertification and do not carry `dossier_sha256` entries in `READER_CHECKSUMS.json` (and appear there only when reader-copy sanitization modifies them), so their digests can differ from the printed ones.
