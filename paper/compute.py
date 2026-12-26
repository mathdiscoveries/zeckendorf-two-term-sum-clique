"""Hermetic exact computation for the two-term Zeckendorf-sum clique note.

Independent of the Lean development: it recomputes the Zeckendorf weight,
the maximum clique size M(k) for small k, the common-neighbour counts that
the paper quotes, and it re-verifies the five base-level colourings and the
size-7 witness printed in the paper.
"""

import sys

from ouropen_emit import Emitter

KMIN, KMAX = 3, 13

# Proper colourings of the graph on [0, F_k) (a ~ b iff zw(a + b) <= 2)
# with k - 1 colours, for k = 8, ..., 12.
COLOURS = {
    8: [0, 6, 5, 4, 3, 2, 1, 2, 3, 4, 5, 6, 2, 1, 1, 5, 6, 0, 5, 1, 2],
    9: [
        0, 1, 2, 3, 4, 5, 6, 5, 4, 3, 2, 1, 5, 6, 6, 2, 1, 0, 2, 6, 5, 7, 3,
        2, 3, 7, 5, 6, 0, 1, 1, 0, 1, 0
    ],
    10: [
        0, 1, 2, 3, 4, 5, 6, 5, 4, 3, 2, 7, 0, 6, 6, 2, 3, 2, 1, 6, 5, 7, 3,
        2, 3, 5, 1, 1, 0, 3, 7, 0, 6, 0, 8, 6, 2, 3, 0, 5, 4, 4, 4, 3, 2, 3,
        4, 1, 1, 0, 0, 1, 1, 1, 5
    ],
    11: [
        0, 1, 2, 3, 4, 5, 6, 5, 4, 3, 2, 7, 0, 6, 6, 2, 8, 7, 1, 0, 5, 7, 3,
        4, 3, 5, 1, 1, 2, 3, 8, 0, 6, 0, 8, 6, 2, 3, 2, 2, 3, 4, 3, 3, 2, 3,
        4, 1, 1, 2, 7, 1, 0, 0, 0, 9, 3, 2, 3, 5, 2, 6, 0, 4, 3, 0, 6, 0, 2,
        1, 2, 3, 6, 2, 0, 4, 4, 3, 4, 3, 4, 1, 1, 2, 3, 1, 0, 1, 0
    ],
    12: [
        0, 1, 2, 3, 4, 5, 6, 5, 4, 3, 2, 7, 0, 6, 6, 2, 8, 7, 1, 0, 5, 7, 3,
        4, 3, 5, 1, 1, 2, 3, 8, 0, 6, 0, 8, 6, 2, 3, 2, 2, 3, 4, 3, 3, 2, 3,
        4, 1, 1, 2, 7, 1, 0, 0, 0, 9, 3, 2, 3, 5, 2, 6, 0, 4, 3, 0, 6, 0, 2,
        1, 2, 6, 6, 2, 0, 4, 3, 3, 4, 3, 4, 1, 1, 2, 3, 1, 0, 6, 0, 10, 6, 2,
        3, 2, 2, 3, 4, 3, 3, 2, 5, 0, 5, 6, 2, 6, 0, 1, 0, 0, 4, 1, 1, 3, 5,
        1, 1, 0, 4, 3, 0, 6, 0, 2, 6, 2, 3, 4, 2, 3, 4, 0, 1, 1, 3, 4, 1, 1,
        2, 0, 1, 0, 0, 0
    ],
}

WITNESS7 = [0, 1, 2, 4, 6, 7, 9]


def fibs(count):
    out = [0, 1]
    while len(out) < count:
        out.append(out[-1] + out[-2])
    return out


def zeck_weight(n, fib):
    """Number of summands of the greedy (Zeckendorf) representation."""
    w = 0
    i = len(fib) - 1
    while n > 0:
        while fib[i] > n:
            i -= 1
        n -= fib[i]
        w += 1
    return w


def adjacency(k, fib, wt):
    size = fib[k]
    adj = [0] * size
    for a in range(size):
        for b in range(a + 1, size):
            if wt[a + b] <= 2:
                adj[a] |= 1 << b
                adj[b] |= 1 << a
    return adj


def max_clique(adj):
    """Exact maximum clique size by bitset branch and bound."""
    best = 0

    def rec(cand, size):
        nonlocal best
        if size > best:
            best = size
        while cand:
            if size + bin(cand).count('1') <= best:
                return
            v = cand.bit_length() - 1
            cand &= ~(1 << v)
            rec(cand & adj[v], size + 1)

    rec((1 << len(adj)) - 1, 0)
    return best


def top_pair_common_max(k, fib, adj):
    """Largest common-neighbour count of two adjacent top-layer vertices."""
    top = [v for v in range(fib[k - 1], fib[k])]
    best = 0
    for i, a in enumerate(top):
        for b in top[i + 1:]:
            if adj[a] >> b & 1:
                best = max(best, bin(adj[a] & adj[b]).count('1'))
    return best


def colouring_ok(k, fib, adj, col):
    """Length F_k, colours in [0, k - 2], and proper on every edge."""
    if len(col) != fib[k] or min(col) < 0 or max(col) >= k - 1:
        return False
    for a in range(fib[k]):
        for b in range(a + 1, fib[k]):
            if adj[a] >> b & 1 and col[a] == col[b]:
                return False
    return True


def main(argv=None):
    args = sys.argv[1:] if argv is None else argv
    out_path = None
    i = 0
    while i < len(args):
        tok = args[i]
        if tok in ('-h', '--help'):
            print('usage: compute.py [-h] [-o OUT | --out OUT]')
            return
        if tok in ('-o', '--out') and i + 1 < len(args):
            out_path = args[i + 1]
            i += 2
            continue
        if tok.startswith('--out='):
            out_path = tok.split('=', 1)[1]
            i += 1
            continue
        raise SystemExit(f'unrecognized argument: {tok}')
    e = Emitter(out_path=out_path)
    fib = fibs(KMAX + 6)
    wt = [zeck_weight(n, fib) for n in range(2 * fib[KMAX] + 1)]
    maxima = {}
    commons = {}
    graphs = {}
    for k in range(KMIN, KMAX + 1):
        adj = adjacency(k, fib, wt)
        graphs[k] = adj
        maxima[k] = max_clique(adj)
        if k >= 9:
            commons[k] = top_pair_common_max(k, fib, adj)
    # weight <= 2 agrees with "zero or a sum of at most two Fibonacci numbers"
    pos = [f for f in fib[2:KMAX + 3]]
    sums = {0} | set(pos) | {x + y for x in pos for y in pos}
    limit = fib[KMAX]
    agree = all((wt[n] <= 2) == (n in sums) for n in range(limit))
    e.check('weight_two_matches_sumset', agree)
    e.check('bound_holds_k8_to_k13',
            all(maxima[k] == k - 1 for k in range(8, KMAX + 1)))
    e.check('bound_fails_k5_k6_k7', all(maxima[k] > k - 1 for k in (5, 6, 7)))
    for k in sorted(COLOURS):
        e.check(f'colouring_k{k}_proper',
                colouring_ok(k, fib, graphs[k], COLOURS[k]))
    # size-7 witness below F_7 = 13: all pairwise sums of weight <= 2
    pair_sums = sorted({a + b for a in WITNESS7 for b in WITNESS7 if a < b})
    e.check('witness7_clique', all(wt[s] <= 2 for s in pair_sums))
    e.check('witness7_range', max(WITNESS7) < fib[7] and len(WITNESS7) == 7)
    for k in (5, 6, 7):
        e.emit(f'maxclique_k{k}', maxima[k], note=f'M({k})')
    ks = range(KMIN, KMAX + 1)
    e.emit_table('mk_list', ', '.join(str(maxima[k]) for k in ks))
    for k in sorted(COLOURS):
        e.emit_table(f'col_k{k}', ', '.join(str(c) for c in COLOURS[k]))
    e.emit_table('wit7_sums', ', '.join(str(s) for s in pair_sums))
    e.emit('common_max_k9_to_k13', max(commons.values()),
           note='largest common-neighbour count of top-layer pairs')
    e.emit('kmax_checked', KMAX, note='largest k checked exhaustively')
    e.save()


if __name__ == '__main__':
    main()
