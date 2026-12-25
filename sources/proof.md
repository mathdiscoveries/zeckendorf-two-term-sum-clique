# Proof

Notation is that of `target.md`. Put `Φ = {0} ∪ {F_i : i >= 2}`, the Fibonacci numbers
as a set of values, and `Σ = Φ + Φ`. Let `G_K` be the graph on `{0, ..., F_K - 1}` in
which `a` and `b` are joined when `a ≠ b` and `a + b ∈ Σ`. For `n >= 1` let `τ(n)` be the
index `t >= 2` of the largest Fibonacci number `F_t <= n`.

## 1. Weight at most two

`w(n) <= 2` if and only if `n ∈ Σ`. This is known (OEIS A007895, comment of A. Worley,
2015; T. Stoll, arXiv:1009.5360, Section 1).

Weight 0, 1 or 2 means `n = 0`, `n = F_i` or `n = F_i + F_j`. Conversely let
`n = F_i + F_j` with `i >= j >= 2`. If `j <= i - 2`, this is the Zeckendorf form. If
`j = i - 1`, then `n = F_{i+1}`. If `j = i`, then `n = 2F_i = F_{i+1} + F_{i-2}`, which has
weight at most 2.

So a two-term sum clique at level `K` is the same as a clique of `G_K`. The upper bound
uses only the forward direction.

*Top indices.* For `n ∈ Σ`, `n >= 1`, let `T(n)` be the set of `t >= 2` with
`n - F_t ∈ Φ` and `n - F_t <= F_t`. The Zeckendorf form gives `τ(n) ∈ T(n)`. From
`F_t <= n <= 2F_t` we get `T(n) ⊆ {τ(n), τ(n) - 1}`. If `n = F_{τ(n)}` with `τ(n) >= 3`, then
`τ(n) - 1 ∈ T(n)`, because `n - F_{τ(n)-1} = F_{τ(n)-2}`.

## 2. Two Fibonacci numbers with a given difference

Let `d >= 1` and `F_p <= d < F_{p+1}` with `p >= 2`. If `X` is a positive Fibonacci number
with `X - d ∈ Φ`, then `X ∈ {F_p, F_{p+1}, F_{p+2}}`, and `X = F_p` only when `X = d`.

Indeed `X >= d >= F_p`, and `X = F_p` forces `X = d`. If `X = F_q` with `q >= p + 3`, then
`F_{q-1} = F_q - F_{q-2} <= F_q - F_{p+1} < X - d < F_q`, so `X - d` lies strictly between two
consecutive Fibonacci numbers and is not in `Φ`.

## 3. Two elements of the top layer have at most 10 common neighbours

Let `K >= 9`, `F_{K-1} <= h1 < h2 < F_K` and `d = h2 - h1`, so `1 <= d < F_{K-2}`. We count
the `v` in `{0, ..., F_K - 1}` for which `n1 = v + h1` and `n2 = v + h2` are both in `Σ`.
Both sums lie in `[F_{K-1}, 2F_K)`, and `2F_K < F_{K+2}`. So every top index of `n1` or `n2`
lies in `{K-2, K-1, K, K+1}`, and `τ(n1), τ(n2)` lie in `{K-1, K, K+1}`.

**Regular `v`: `T(n1)` and `T(n2)` share an index `t`.** Write `n1 = F_t + f1` and
`n2 = F_t + X` with `f1, X ∈ Φ`. Then `X - f1 = d`, so by Section 2 `X` takes one of three
values, and `v = F_t + X - h2` is determined by the pair `(t, X)`.

Fix `X`. The values of `v` for `t = K + 1` and `t = K - 1` differ by exactly `F_K`, and
those for `t = K + 1` and `t = K - 2` by more, so two such values are not both in
`{0, ..., F_K - 1}`. The indices that occur for this `X` therefore lie in `{K, K+1}` or in
`{K-2, K-1, K}`. If `t = K - 2` occurs, then `f1 = n1 - F_{K-2} >= F_{K-3}` and
`f1 < X <= F_{K-2}`, so `f1 = F_{K-3}` and `X = F_{K-2}`. So one value of `X` allows at most
3 indices, and each of the other two allows at most 2. There are at most `3 + 2 + 2 = 7`
regular `v`.

**Sporadic `v`: `T(n1)` and `T(n2)` are disjoint.** Then `τ(n1) ≠ τ(n2)`, so
`t = τ(n1) < τ(n2)`. If `τ(n2) >= t + 2`, then
`d > F_{t+2} - F_{t+1} = F_t >= F_{K-1}`, which is impossible. So `τ(n2) = t + 1` and
`t ∈ {K-1, K}`. Also `n2 ≠ F_{t+1}`, since otherwise `t ∈ T(n2)` by Section 1. The Zeckendorf
forms are `n1 = F_t + f1` with `f1 <= F_{t-2}` and `n2 = F_{t+1} + f2` with `f2 >= 1`, and
`d = F_{t-1} + f2 - f1`.

- `t = K`. From `d < F_{K-2}` we get `f1 - f2 > F_{K-1} - F_{K-2} = F_{K-3}`, so
  `f1 = F_{K-2}`. Then `n1 = F_K + F_{K-2}` is determined, and so is `v`: at most 1.
- `t = K - 1`. Put `e = f1 - f2 = F_{K-2} - d >= 1`, and let `F_q <= e < F_{q+1}`. Since
  `f1 - e = f2 >= 1`, Section 2 gives `f1 ∈ {F_{q+1}, F_{q+2}}`, and
  `v = F_{K-1} + f1 - h1`: at most 2.

There are at most 3 sporadic `v`, and at most `7 + 3 = 10` common neighbours.

## 4. The upper bound

Claim: for every `K >= 8`, a clique of `G_K` has at most `K - 1` elements.

**`8 <= K <= 12`.** The graph `G_K` has a proper colouring with `K - 1` colours, so a clique
has at most `K - 1` elements. The lists below give the colours of `0, 1, 2, ...` in order. To
check one, go through the pairs `a < b` with `a + b ∈ Σ` and see that the two colours differ.

- K = 8, vertices 0 to 20, 7 colours:

  `0 6 5 4 3 2 1 2 3 4 5 6 2 1 1 5 6 0 5 1 2`

- K = 9, vertices 0 to 33, 8 colours:

  `0 1 2 3 4 5 6 5 4 3 2 1 5 6 6 2 1 0 2 6 5 7 3 2 3 7 5 6 0 1 1 0 1 0`

- K = 10, vertices 0 to 54, 9 colours:

  `0 1 2 3 4 5 6 5 4 3 2 7 0 6 6 2 3 2 1 6 5 7 3 2 3 5 1 1 0 3 7 0 6 0 8 6 2 3 0 5 4 4 4 3 2 3 4 1 1 0 0 1 1 1 5`

- K = 11, vertices 0 to 88, 10 colours:

  `0 1 2 3 4 5 6 5 4 3 2 7 0 6 6 2 8 7 1 0 5 7 3 4 3 5 1 1 2 3 8 0 6 0 8 6 2 3 2 2 3 4 3 3 2 3 4 1 1 2 7 1 0 0 0 9 3 2 3 5 2 6 0 4 3 0 6 0 2 1 2 3 6 2 0 4 4 3 4 3 4 1 1 2 3 1 0 1 0`

- K = 12, vertices 0 to 143, 11 colours:

  `0 1 2 3 4 5 6 5 4 3 2 7 0 6 6 2 8 7 1 0 5 7 3 4 3 5 1 1 2 3 8 0 6 0 8 6 2 3 2 2 3 4 3 3 2 3 4 1 1 2 7 1 0 0 0 9 3 2 3 5 2 6 0 4 3 0 6 0 2 1 2 6 6 2 0 4 3 3 4 3 4 1 1 2 3 1 0 6 0 10 6 2 3 2 2 3 4 3 3 2 5 0 5 6 2 6 0 1 0 0 4 1 1 3 5 1 1 0 4 3 0 6 0 2 6 2 3 4 2 3 4 0 1 1 3 4 1 1 2 0 1 0 0 0`

**`K >= 13`, assuming the claim for `K - 1`.** Let `S` be a clique of `G_K` and
`L = S ∩ [F_{K-1}, F_K)`. If `|L| <= 1`, then `S \ L` is a clique of `G_{K-1}`, so
`|S| <= (K - 2) + 1`. If `|L| >= 2`, take `h1 < h2` in `L`. Every other element of `S` is a
common neighbour of both, so `|S| <= 2 + 10 = 12 <= K - 1`.

By Section 1 this proves statement 1.

## 5. Sharpness

Let `k >= 2` and `S = {0, F_2, ..., F_{k-1}}`. The numbers `0 < F_2 < ... < F_{k-1}` are
distinct and less than `F_k`, so `|S| = k - 1`. A sum of two elements of `S` lies in `Σ`, so
its weight is at most 2 by Section 1. This proves statement 2.

## 6. Level 7

The set `{0, 1, 2, 4, 6, 7, 9}` has 7 elements, all less than `F_7 = 13`. The sums of two
distinct elements are 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15 and 16. Each has weight at
most 2: `4 = 3 + 1`, `6 = 5 + 1`, `7 = 5 + 2`, `9 = 8 + 1`, `10 = 8 + 2`, `11 = 8 + 3`,
`15 = 13 + 2`, `16 = 13 + 3`, and 1, 2, 3, 5, 8 and 13 are Fibonacci numbers. This proves
statement 3.
