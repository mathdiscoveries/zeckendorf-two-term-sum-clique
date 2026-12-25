# Pairwise two-term Zeckendorf sums below a Fibonacci number

## Definitions

- The Fibonacci numbers are `F_0 = 0`, `F_1 = 1`, `F_{n+2} = F_n + F_{n+1}`. So
  `F_2 = 1`, `F_3 = 2`, `F_7 = 13` and `F_8 = 21`.
- By Zeckendorf's theorem every integer `n >= 0` is, in exactly one way, a sum of
  distinct Fibonacci numbers `F_i` with `i >= 2` in which no two indices are
  consecutive. The empty sum is 0. The *Zeckendorf weight* `w(n)` is the number of
  summands (OEIS A007895). It satisfies `w(0) = 0` and, for `n >= 1`,
  `w(n) = 1 + w(n - F)`, where `F` is the largest Fibonacci number `<= n`.
- For an integer `k >= 0`, a finite set `S` of non-negative integers is a
  *two-term sum clique at level k* when every `a` in `S` satisfies `a < F_k`, and
  `w(a + b) <= 2` for every two distinct elements `a, b` of `S`. Nothing is asked
  of the sums `a + a`.

## Statement

1. **Upper bound.** For every integer `k >= 8`, every two-term sum clique `S` at
   level `k` satisfies `|S| <= k - 1`.
2. **Sharpness.** For every integer `k >= 2` there is a two-term sum clique at level
   `k` with exactly `k - 1` elements. The set `{0, F_2, F_3, ..., F_{k-1}}` is one.
3. **The bound fails at k = 7.** There is a two-term sum clique at level 7, that is
   inside `{0, 1, ..., 12}`, with exactly 7 elements, one more than `k - 1 = 6`. The
   set `{0, 1, 2, 4, 6, 7, 9}` is one.

Together, 1 and 2 give the maximum size `k - 1` for every `k >= 8`, and 3 shows that
the range `k >= 8` in 1 cannot be extended down to `k = 7`.
