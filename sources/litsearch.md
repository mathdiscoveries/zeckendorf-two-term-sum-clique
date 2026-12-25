# Search log

> This package omits the external scripts described here.

Claim: For every k >= 8 and every set S of integers in {0, ..., F_k - 1} (F_k the k-th Fibonacci number, F_2 = 1, F_3 = 2) such that a + b has Zeckendorf weight at most 2 (a + b is 0, a Fibonacci number or a sum of two Fibonacci numbers; Zeckendorf weight = OEIS A007895) for all distinct a, b in S, one has |S| <= k - 1; the bound is attained by {0, F_2, ..., F_{k-1}}, and fails for k = 5, 6, 7 (maximum sizes 5, 7, 7). Proof: explicit proper (k - 1)-colourings settle 8 <= k <= 12; for larger k, induction on k, where two elements of S in [F_{k-1}, F_k) have at most 10 common neighbours below F_k, so |S| <= 12.
Pod: zr-zr01; role: scout-advisor.
Written with the external script (the literature-search skill).

## Searches

The searches of 2026-12-24 added four rows and two candidates (C66 and C67) after the paper was written. The counts printed in the paper (125 search rows, 65 graded candidates) are those of the search of 2026-12-10, whose ledger is copied in the paper's own README.

| time_utc | engine | pod | role | query | total | returned | out |
|---|---|---|---|---|---|---|---|
| 2026-12-10T10:25:01Z | arxiv |  |  | abs:Zeckendorf AND abs:sumset | 0 | 0 | records/20261210T102501Z-arxiv-abs-zeckendorf-and-abs-sumset.json |
| 2026-12-10T10:25:02Z | arxiv |  |  | abs:Zeckendorf AND abs:"pairwise sums" | 1 | 1 | records/20261210T102502Z-arxiv-abs-zeckendorf-and-abs-pairwise-sums.json |
| 2026-12-10T10:25:08Z | arxiv |  |  | abs:"Fibonacci-sum graph" | 2 | 2 | records/20261210T102508Z-arxiv-abs-fibonacci-sum-graph.json |
| 2026-12-10T10:25:15Z | arxiv |  |  | abs:"Fibonacci sum graph" | 2 | 2 | records/20261210T102515Z-arxiv-abs-fibonacci-sum-graph.json |
| 2026-12-10T10:25:21Z | arxiv |  |  | abs:"sum of two Fibonacci numbers" | 3 | 3 | records/20261210T102521Z-arxiv-abs-sum-of-two-fibonacci-numbers.json |
| 2026-12-10T10:25:29Z | arxiv |  |  | abs:"sums of two Fibonacci numbers" | 3 | 3 | records/20261210T102529Z-arxiv-abs-sums-of-two-fibonacci-numbers.json |
| 2026-12-10T10:25:34Z | arxiv |  |  | abs:Fibonacci AND abs:"pairwise sums" | 1 | 1 | records/20261210T102534Z-arxiv-abs-fibonacci-and-abs-pairwise-sums.json |
| 2026-12-10T10:25:41Z | arxiv |  |  | abs:Zeckendorf AND abs:clique | 0 | 0 | records/20261210T102541Z-arxiv-abs-zeckendorf-and-abs-clique.json |
| 2026-12-10T10:25:48Z | arxiv |  |  | abs:Zeckendorf AND abs:Sidon | 0 | 0 | records/20261210T102548Z-arxiv-abs-zeckendorf-and-abs-sidon.json |
| 2026-12-10T10:25:54Z | arxiv |  |  | abs:Fibonacci AND abs:Sidon | 1 | 1 | records/20261210T102554Z-arxiv-abs-fibonacci-and-abs-sidon.json |
| 2026-12-10T10:26:02Z | arxiv |  |  | abs:Fibonacci AND abs:"sum-free" | 0 | 0 | records/20261210T102602Z-arxiv-abs-fibonacci-and-abs-sum-free.json |
| 2026-12-10T10:26:15Z | arxiv |  |  | abs:Zeckendorf AND abs:"sum of digits" AND abs:addition | 0 | 0 | records/20261210T102615Z-arxiv-abs-zeckendorf-and-abs-sum-of-digits-and.json |
| 2026-12-10T10:26:19Z | arxiv |  |  | abs:Zeckendorf AND abs:extremal | 1 | 1 | records/20261210T102619Z-arxiv-abs-zeckendorf-and-abs-extremal.json |
| 2026-12-10T10:26:22Z | arxiv |  |  | abs:Zeckendorf AND abs:"additive combinatorics" | 0 | 0 | records/20261210T102622Z-arxiv-abs-zeckendorf-and-abs-additive-combinat.json |
| 2026-12-10T10:26:28Z | arxiv |  |  | abs:Zeckendorf AND submittedDate:[202606010000 TO 202612102359] | 6 | 6 | records/20261210T102628Z-arxiv-abs-zeckendorf-and-submitteddate-2026060.json |
| 2026-12-10T10:26:36Z | arxiv |  |  | abs:"pairwise sums" AND abs:"powers of 2" | 0 | 0 | records/20261210T102636Z-arxiv-abs-pairwise-sums-and-abs-powers-of-2.json |
| 2026-12-10T10:26:42Z | arxiv |  |  | abs:"pairwise sums" AND abs:"powers of two" | 0 | 0 | records/20261210T102642Z-arxiv-abs-pairwise-sums-and-abs-powers-of-two.json |
| 2026-12-10T10:26:48Z | arxiv |  |  | abs:"sum of two powers of 2" | 1 | 1 | records/20261210T102648Z-arxiv-abs-sum-of-two-powers-of-2.json |
| 2026-12-10T10:26:55Z | arxiv |  |  | abs:"sums of two powers of two" | 0 | 0 | records/20261210T102655Z-arxiv-abs-sums-of-two-powers-of-two.json |
| 2026-12-10T10:27:01Z | arxiv |  |  | abs:"non-adjacent form" AND abs:sumset | 0 | 0 | records/20261210T102701Z-arxiv-abs-non-adjacent-form-and-abs-sumset.json |
| 2026-12-10T10:27:07Z | arxiv |  |  | abs:"sum of digits" AND abs:sumset | 0 | 0 | records/20261210T102707Z-arxiv-abs-sum-of-digits-and-abs-sumset.json |
| 2026-12-10T10:27:14Z | arxiv |  |  | abs:"few digits" AND abs:sumset | 0 | 0 | records/20261210T102714Z-arxiv-abs-few-digits-and-abs-sumset.json |
| 2026-12-10T10:27:21Z | arxiv |  |  | abs:"Hamming weight" AND abs:"pairwise sums" | 0 | 0 | records/20261210T102721Z-arxiv-abs-hamming-weight-and-abs-pairwise-sums.json |
| 2026-12-10T10:27:28Z | arxiv |  |  | abs:"binary digits" AND abs:"A+A" | 0 | 0 | records/20261210T102728Z-arxiv-abs-binary-digits-and-abs-a-a.json |
| 2026-12-10T10:27:34Z | hexagon |  |  | Zeckendorf | 1 | 1 | records/20261210T102734Z-hexagon-zeckendorf.json |
| 2026-12-10T10:27:35Z | hexagon |  |  | abs:Zeckendorf | 1 | 1 | records/20261210T102735Z-hexagon-abs-zeckendorf.json |
| 2026-12-10T10:27:46Z | hexagon |  |  | abs:Fibonacci AND abs:sums | 2 | 2 | records/20261210T102746Z-hexagon-abs-fibonacci-and-abs-sums.json |
| 2026-12-10T10:28:06Z | hexagon |  |  | Fibonacci sumset pairwise sums | 0 | 0 | records/20261210T102806Z-hexagon-fibonacci-sumset-pairwise-sums.json |
| 2026-12-10T10:28:38Z | hexagon |  |  | pairwise sums powers of two | 1 | 1 | records/20261210T102838Z-hexagon-pairwise-sums-powers-of-two.json |
| 2026-12-10T10:28:48Z | zbmath |  |  | Zeckendorf sumset |  | 0 | error: HTTP 404: {'result': None, 'status': {'execution': 'Entry not found!...', 'execution_bool': False, 'internal_code': 'successful access. No results found.', 'last_id': None, 'nr_total_results': None, 'nr_request |
| 2026-12-10T10:28:49Z | zbmath |  |  | Fibonacci-sum graph | 2 | 2 | records/20261210T102849Z-zbmath-fibonacci-sum-graph.json |
| 2026-12-10T10:28:52Z | zbmath |  |  | sum of two Fibonacci numbers set pairwise sums |  | 0 | error: HTTP 404: {'result': None, 'status': {'execution': 'Entry not found!...', 'execution_bool': False, 'internal_code': 'successful access. No results found.', 'last_id': None, 'nr_total_results': None, 'nr_request |
| 2026-12-10T10:28:56Z | zbmath |  |  | Zeckendorf Sidon |  | 0 | error: HTTP 404: {'result': None, 'status': {'execution': 'Entry not found!...', 'execution_bool': False, 'internal_code': 'successful access. No results found.', 'last_id': None, 'nr_total_results': None, 'nr_request |
| 2026-12-10T10:28:58Z | zbmath |  |  | additive partitions Fibonacci numbers | 19 | 10 | records/20261210T102858Z-zbmath-additive-partitions-fibonacci-numbers.json |
| 2026-12-10T10:29:00Z | zbmath |  |  | Zeckendorf sum of digits addition | 1 | 1 | records/20261210T102900Z-zbmath-zeckendorf-sum-of-digits-addition.json |
| 2026-12-10T10:29:02Z | zbmath |  |  | pairwise sums powers of two | 11 | 10 | records/20261210T102902Z-zbmath-pairwise-sums-powers-of-two.json |
| 2026-12-10T10:29:05Z | openalex |  |  | Fibonacci-sum graph |  | 0 | error: api.openalex.org stopped until 2026-12-11T00:00:00Z: HTTP 429, Retry-After: 75122; nothing sent |
| 2026-12-10T10:29:06Z | openalex |  |  | Zeckendorf sumset pairwise sums two Fibonacci numbers |  | 0 | error: api.openalex.org stopped until 2026-12-11T00:00:00Z: HTTP 429, Retry-After: 75122; nothing sent |
| 2026-12-10T10:29:07Z | openalex |  |  | set of integers pairwise sums sums of two powers of 2 |  | 0 | error: api.openalex.org stopped until 2026-12-11T00:00:00Z: HTTP 429, Retry-After: 75122; nothing sent |
| 2026-12-10T10:29:09Z | s2 |  |  | Fibonacci-sum graph |  | 0 | error: api.semanticscholar.org stopped until 2026-12-10T12:23:25Z: HTTP 429 stating no period: 14808 s (strike 6); nothing sent |
| 2026-12-10T10:29:10Z | s2 |  |  | Zeckendorf representation sumset pairwise sums |  | 0 | error: api.semanticscholar.org stopped until 2026-12-10T12:23:25Z: HTTP 429 stating no period: 14808 s (strike 6); nothing sent |
| 2026-12-10T10:29:11Z | se/mathoverflow |  |  | Zeckendorf pairwise sums | 0 | 0 | records/20261210T102911Z-se/mathoverflow-zeckendorf-pairwise-sums.json |
| 2026-12-10T10:29:13Z | se/mathoverflow |  |  | set pairwise sums Fibonacci numbers | 0 | 0 | records/20261210T102913Z-se/mathoverflow-set-pairwise-sums-fibonacci-numbers.json |
| 2026-12-10T10:29:14Z | se/mathoverflow |  |  | pairwise sums sum of two powers of 2 | 6 | 6 | records/20261210T102914Z-se/mathoverflow-pairwise-sums-sum-of-two-powers-of-2.json |
| 2026-12-10T10:29:15Z | se/mathoverflow |  |  | Zeckendorf sumset | 0 | 0 | records/20261210T102915Z-se/mathoverflow-zeckendorf-sumset.json |
| 2026-12-10T10:29:17Z | se/math |  |  | Zeckendorf pairwise sums | 2 | 2 | records/20261210T102917Z-se/math-zeckendorf-pairwise-sums.json |
| 2026-12-10T10:29:19Z | se/math |  |  | set pairwise sums Fibonacci numbers | 0 | 0 | records/20261210T102919Z-se/math-set-pairwise-sums-fibonacci-numbers.json |
| 2026-12-10T10:29:20Z | se/math |  |  | largest set pairwise sums powers of 2 | 2 | 2 | records/20261210T102920Z-se/math-largest-set-pairwise-sums-powers-of-2.json |
| 2026-12-10T10:29:22Z | se/math |  |  | sum of two Fibonacci numbers Zeckendorf two terms | 3 | 3 | records/20261210T102922Z-se/math-sum-of-two-fibonacci-numbers-zeckendorf.json |
| 2026-12-10T10:29:23Z | oeis |  |  | Zeckendorf "pairwise sums" | 0 | 0 | records/20261210T102923Z-oeis-zeckendorf-pairwise-sums.json |
| 2026-12-10T10:29:25Z | oeis |  |  | Fibonacci "pairwise sums" | 10+ | 10 | records/20261210T102925Z-oeis-fibonacci-pairwise-sums.json |
| 2026-12-10T10:29:37Z | oeis |  |  | "sum of two Fibonacci numbers" | 10+ | 10 | records/20261210T102937Z-oeis-sum-of-two-fibonacci-numbers.json |
| 2026-12-10T10:29:46Z | oeis |  |  | A007895 "at most 2" | 0 | 0 | records/20261210T102946Z-oeis-a007895-at-most-2.json |
| 2026-12-10T10:29:56Z | oeis |  |  | "powers of 2" "pairwise sums" maximum | 2 | 2 | records/20261210T102956Z-oeis-powers-of-2-pairwise-sums-maximum.json |
| 2026-12-10T10:35:58Z | scholar | zr-zr01 | scout-advisor | Zeckendorf "pairwise sums" set "two Fibonacci numbers" |  | 0 | records/20261210T103558Z-scholar-zeckendorf-pairwise-sums-set-two-fibonac.json |
| 2026-12-10T10:36:00Z | scholar | zr-zr01 | scout-advisor | "Fibonacci-sum graph" |  | 10 | records/20261210T103600Z-scholar-fibonacci-sum-graph.json |
| 2026-12-10T10:36:05Z | scholar | zr-zr01 | scout-advisor | set of integers "pairwise sums" "sum of two Fibonacci numbers" OR "sums of two Fibonacci numbers" |  | 0 | records/20261210T103605Z-scholar-set-of-integers-pairwise-sums-sum-of-two.json |
| 2026-12-10T10:36:10Z | scholar | zr-zr01 | scout-advisor | Zeckendorf sumset "sum of digits" OR "number of summands" "A+A" additive combinatorics |  | 4 | records/20261210T103610Z-scholar-zeckendorf-sumset-sum-of-digits-or-numbe.json |
| 2026-12-10T10:36:14Z | scholar | zr-zr01 | scout-advisor | Sidon set Fibonacci numbers Zeckendorf representation "sum of two" |  | 2 | records/20261210T103614Z-scholar-sidon-set-fibonacci-numbers-zeckendorf-r.json |
| 2026-12-10T10:36:17Z | scholar | zr-zr01 | scout-advisor | "pairwise sums" "sum of two powers of 2" OR "sums of two powers of two" set maximum size |  | 0 | records/20261210T103617Z-scholar-pairwise-sums-sum-of-two-powers-of-2-or.json |
| 2026-12-10T10:36:22Z | scholar | zr-zr01 | scout-advisor | set integers "all pairwise sums" "powers of two" OR "powers of 2" maximum cardinality graph clique |  | 4 | records/20261210T103622Z-scholar-set-integers-all-pairwise-sums-powers-of.json |
| 2026-12-10T10:36:24Z | scholar | zr-zr01 | scout-advisor | Zeckendorf "Hamming weight" OR "number of terms" sum "a+b" clique graph integers |  | 3 | records/20261210T103624Z-scholar-zeckendorf-hamming-weight-or-number-of-t.json |
| 2026-12-10T10:36:26Z | scholar | zr-zr01 | scout-advisor | "non-adjacent form" "pairwise sums" OR sumset weight two |  | 5 | records/20261210T103626Z-scholar-non-adjacent-form-pairwise-sums-or-sumse.json |
| 2026-12-10T10:36:29Z | scholar | zr-zr01 | scout-advisor | Kimberling Zeckendorf "sums of two Fibonacci numbers" OR "sum of two Fibonacci numbers" |  | 2 | records/20261210T103629Z-scholar-kimberling-zeckendorf-sums-of-two-fibona.json |
| 2026-12-10T10:36:31Z | scholar | zr-zr01 | scout-advisor | Chung Graham Fibonacci "sum-free" OR sumset partition Zeckendorf |  | 1 | records/20261210T103631Z-scholar-chung-graham-fibonacci-sum-free-or-sumse.json |
| 2026-12-10T10:36:34Z | scholar | zr-zr01 | scout-advisor | Alladi Erdos Hoggatt "additive partitions" Fibonacci "sum of two" |  | 1 | records/20261210T103634Z-scholar-alladi-erdos-hoggatt-additive-partitions.json |
| 2026-12-10T10:36:36Z | core | zr-zr01 | scout-advisor | abstract:(Fibonacci-sum AND graph) | 132 | 10 | records/20261210T103635Z-core-fibonacci-sum-graph.json |
| 2026-12-10T10:36:39Z | core | zr-zr01 | scout-advisor | title:(Fibonacci-sum) | 70028 | 10 | records/20261210T103638Z-core-title-fibonacci-sum.json |
| 2026-12-10T10:36:41Z | core | zr-zr01 | scout-advisor | Zeckendorf AND sumset | 0 | 0 | records/20261210T103641Z-core-zeckendorf-and-sumset.json |
| 2026-12-10T10:36:43Z | core | zr-zr01 | scout-advisor | title:Zeckendorf AND abstract:(pairwise AND sums) | 0 | 0 | records/20261210T103643Z-core-title-zeckendorf-and-pairwise-sums.json |
| 2026-12-10T10:36:50Z | core | zr-zr01 | scout-advisor | abstract:(sum AND of AND two AND Fibonacci AND numbers) | 272 | 10 | records/20261210T103650Z-core-sum-of-two-fibonacci-numbers.json |
| 2026-12-10T10:36:58Z | oeis |  |  | 2,3,5,7,7,7,8,9,10,11,12,13 | 0 | 0 | records/20261210T103658Z-oeis-2-3-5-7-7-7-8-9-10-11-12-13.json |
| 2026-12-10T10:36:59Z | oeis |  |  | 1,2,3,4,5,6,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,8,8,8 | 0 | 0 | records/20261210T103659Z-oeis-1-2-3-4-5-6-7-7-7-7-7-7-7-7-7-7-7-7-7-7.json |
| 2026-12-10T10:37:10Z | oeis |  |  | 0,1,2,3,4,5,6,7,8,9,10,11,13,14,15,16,18,21,22,23,24,26,29,34 | 1 | 1 | records/20261210T103710Z-oeis-0-1-2-3-4-5-6-7-8-9-10-11-13-14-15-16-18.json |
| 2026-12-10T10:37:20Z | oeis |  |  | 12,17,19,20,25,27,28,30,31,32,33,38,40,41 | 1 | 1 | records/20261210T103720Z-oeis-12-17-19-20-25-27-28-30-31-32-33-38-40-4.json |
| 2026-12-10T10:37:30Z | oeis |  |  | 4,6,7,9,10,11,14,15,16,18,22,23,24,26,29,35,36,37,39,42,47 | 1 | 1 | records/20261210T103730Z-oeis-4-6-7-9-10-11-14-15-16-18-22-23-24-26-29.json |
| 2026-12-10T10:37:40Z | oeis |  |  | 1,3,10,27,63,135,272,525,988,1819,3297,5907 | 0 | 0 | records/20261210T103740Z-oeis-1-3-10-27-63-135-272-525-988-1819-3297-5.json |
| 2026-12-10T10:37:51Z | oeis |  |  | 1,1,1,2,8,12,1,1,1,1 | 0 | 0 | records/20261210T103751Z-oeis-1-1-1-2-8-12-1-1-1-1.json |
| 2026-12-10T10:38:01Z | oeis |  |  | A007895 | 10+ | 10 | records/20261210T103801Z-oeis-a007895.json |
| 2026-12-10T10:38:11Z | oeis |  |  | A352178 | 4 | 4 | records/20261210T103811Z-oeis-a352178.json |
| 2026-12-10T10:38:43Z | core | zr-zr01 | scout-advisor | abstract:(pairwise AND sums) AND abstract:(powers AND of AND 2) AND clique | 0 | 0 | records/20261210T103843Z-core-pairwise-sums-and-powers-of-2-and-clique.json |
| 2026-12-10T10:38:44Z | core | zr-zr01 | scout-advisor | abstract:(additive AND partitions) AND Fibonacci | 0 | 0 | records/20261210T103844Z-core-additive-partitions-and-fibonacci.json |
| 2026-12-10T10:38:46Z | core | zr-zr01 | scout-advisor | title:(Lucas-sum AND graph) | 5 | 5 | records/20261210T103846Z-core-title-lucas-sum-graph.json |
| 2026-12-10T10:38:48Z | core | zr-zr01 | scout-advisor | abstract:(additive AND graph) AND Fibonacci AND abstract:(natural AND numbers) | 64 | 10 | records/20261210T103848Z-core-additive-graph-and-fibonacci-and-natural.json |
| 2026-12-10T10:38:52Z | core | zr-zr01 | scout-advisor | Zeckendorf AND clique | 0 | 0 | records/20261210T103851Z-core-zeckendorf-and-clique.json |
| 2026-12-10T10:38:55Z | scholar | zr-zr01 | scout-advisor | "additive graph generated by a subset of the natural numbers" |  | 4 | records/20261210T103855Z-scholar-additive-graph-generated-by-a-subset-of.json |
| 2026-12-10T10:39:00Z | scholar | zr-zr01 | scout-advisor | "Fibonacci-sum graph" clique OR "complete subgraph" OR triangle "sum of two Fibonacci" |  | 0 | records/20261210T103859Z-scholar-fibonacci-sum-graph-clique-or-complete-s.json |
| 2026-12-10T10:39:04Z | scholar | zr-zr01 | scout-advisor | graph on integers edge "sum is a sum of two Fibonacci numbers" OR "sum has at most two" Zeckendorf |  | 0 | records/20261210T103903Z-scholar-graph-on-integers-edge-sum-is-a-sum-of-t.json |
| 2026-12-10T10:39:09Z | scholar | zr-zr01 | scout-advisor | "sum graph" integers edge if sum "power of 2" OR "power of two" clique OR cycle "pairwise sums" |  | 0 | records/20261210T103908Z-scholar-sum-graph-integers-edge-if-sum-power-of.json |
| 2026-12-10T10:39:14Z | arxiv |  |  | "Lucas-sum graph" | 0 | 0 | records/20261210T103914Z-arxiv-lucas-sum-graph.json |
| 2026-12-10T10:39:16Z | arxiv |  |  | abs:"sum graph" AND abs:Fibonacci | 4 | 4 | records/20261210T103916Z-arxiv-abs-sum-graph-and-abs-fibonacci.json |
| 2026-12-10T10:39:23Z | arxiv |  |  | "additive graph" Fibonacci | 1 | 1 | records/20261210T103923Z-arxiv-additive-graph-fibonacci.json |
| 2026-12-10T10:39:29Z | arxiv |  |  | abs:"pairwise sums" AND abs:clique | 0 | 0 | records/20261210T103929Z-arxiv-abs-pairwise-sums-and-abs-clique.json |
| 2026-12-10T10:39:40Z | arxiv |  |  | abs:"pairwise sums" AND abs:"powers of two" | 0 | 0 | records/20261210T103940Z-arxiv-abs-pairwise-sums-and-abs-powers-of-two.json |
| 2026-12-10T10:39:45Z | arxiv |  |  | abs:"pairwise sums" AND abs:"powers of 2" | 0 | 0 | records/20261210T103945Z-arxiv-abs-pairwise-sums-and-abs-powers-of-2.json |
| 2026-12-10T10:39:50Z | arxiv |  |  | abs:Zeckendorf AND abs:"sum of digits" AND abs:addition | 0 | 0 | records/20261210T103950Z-arxiv-abs-zeckendorf-and-abs-sum-of-digits-and.json |
| 2026-12-10T10:39:57Z | arxiv |  |  | abs:Zeckendorf AND abs:"additive combinatorics" | 0 | 0 | records/20261210T103957Z-arxiv-abs-zeckendorf-and-abs-additive-combinat.json |
| 2026-12-10T10:40:05Z | arxiv |  |  | abs:"all pairwise sums" AND abs:Fibonacci | 0 | 0 | records/20261210T104005Z-arxiv-abs-all-pairwise-sums-and-abs-fibonacci.json |
| 2026-12-10T10:40:12Z | arxiv |  |  | abs:"m-bonacci" AND abs:graph | 0 | 0 | records/20261210T104012Z-arxiv-abs-m-bonacci-and-abs-graph.json |
| 2026-12-10T10:40:17Z | arxiv |  |  | abs:"sums of two" AND abs:"Fibonacci numbers" AND cat:math.CO | 3 | 3 | records/20261210T104017Z-arxiv-abs-sums-of-two-and-abs-fibonacci-number.json |
| 2026-12-10T10:40:23Z | hexagon |  |  | abs:"pairwise sums" | 0 | 0 | records/20261210T104023Z-hexagon-abs-pairwise-sums.json |
| 2026-12-10T10:40:26Z | hexagon |  |  | abs:Fibonacci AND abs:clique | 0 | 0 | records/20261210T104026Z-hexagon-abs-fibonacci-and-abs-clique.json |
| 2026-12-10T10:40:37Z | hexagon |  |  | abs:"sum graph" | 1 | 1 | records/20261210T104037Z-hexagon-abs-sum-graph.json |
| 2026-12-10T10:40:46Z | zbmath |  |  | Lucas-sum graph |  | 0 | error: HTTP 404: {'result': None, 'status': {'execution': 'Entry not found!...', 'execution_bool': False, 'internal_code': 'successful access. No results found.', 'last_id': None, 'nr_total_results': None, 'nr_request |
| 2026-12-10T10:40:50Z | zbmath |  |  | additive graph generated by a subset of the natural numbers | 2 | 2 | records/20261210T104050Z-zbmath-additive-graph-generated-by-a-subset-of.json |
| 2026-12-10T10:40:53Z | zbmath |  |  | Zeckendorf sum of digits addition | 1 | 1 | records/20261210T104053Z-zbmath-zeckendorf-sum-of-digits-addition.json |
| 2026-12-10T10:40:56Z | zbmath |  |  | pairwise sums powers of two | 11 | 10 | records/20261210T104056Z-zbmath-pairwise-sums-powers-of-two.json |
| 2026-12-10T10:41:01Z | zbmath |  |  | additive partitions of integers Fibonacci | 21 | 10 | records/20261210T104101Z-zbmath-additive-partitions-of-integers-fibonacc.json |
| 2026-12-10T10:41:04Z | se/math |  |  | graph sum is a Fibonacci number | 10+ | 10 | records/20261210T104104Z-se/math-graph-sum-is-a-fibonacci-number.json |
| 2026-12-10T10:41:06Z | se/mathoverflow |  |  | graph sum is a Fibonacci number | 6 | 6 | records/20261210T104106Z-se/mathoverflow-graph-sum-is-a-fibonacci-number.json |
| 2026-12-10T10:41:08Z | se/mathoverflow |  |  | pairwise sums powers of two largest set | 2 | 2 | records/20261210T104108Z-se/mathoverflow-pairwise-sums-powers-of-two-largest-set.json |
| 2026-12-10T10:41:10Z | se/math |  |  | Zeckendorf representation of a sum number of terms | 3 | 3 | records/20261210T104110Z-se/math-zeckendorf-representation-of-a-sum-numbe.json |
| 2026-12-10T10:41:12Z | se/mathoverflow |  |  | Zeckendorf number of summands of a sum | 1 | 1 | records/20261210T104112Z-se/mathoverflow-zeckendorf-number-of-summands-of-a-sum.json |
| 2026-12-10T10:41:14Z | oeis |  |  | 2,4,4,5,6,7,8,9,10 | 1 | 1 | records/20261210T104114Z-oeis-2-4-4-5-6-7-8-9-10.json |
| 2026-12-10T10:41:16Z | oeis |  |  | 2,4,6,7,7,7,8,9,10 | 0 | 0 | records/20261210T104116Z-oeis-2-4-6-7-7-7-8-9-10.json |
| 2026-12-10T10:41:27Z | oeis |  |  | A084176 | 10+ | 10 | records/20261210T104127Z-oeis-a084176.json |
| 2026-12-10T10:41:37Z | oeis |  |  | A078642 | 9 | 9 | records/20261210T104137Z-oeis-a078642.json |
| 2026-12-10T10:41:47Z | oeis |  |  | Zeckendorf "at most two" | 1 | 1 | records/20261210T104147Z-oeis-zeckendorf-at-most-two.json |
| 2026-12-10T10:41:58Z | oeis |  |  | Fibonacci clique "sum of two" | 3 | 3 | records/20261210T104158Z-oeis-fibonacci-clique-sum-of-two.json |
| 2026-12-10T10:45:24Z | core | zr-zr01 | scout-advisor | title:(additive AND graph AND generated AND by AND a AND subset AND of AND the AND natural AND numbers) | 1 | 1 | records/20261210T104523Z-core-title-additive-graph-generated-by-a-subs.json |
| 2026-12-10T10:56:34Z | arxiv |  |  | ti:"On permutations of" AND ti:"related topics" | 2 | 2 | records/20261210T105634Z-arxiv-ti-on-permutations-of-and-ti-related-top.json |
| 2026-12-10T11:01:09Z | zbmath |  |  | arithmetic structure of the integers whose sum of digits is fixed | 1 | 1 | records/20261210T110109Z-zbmath-arithmetic-structure-of-the-integers-who.json |
| 2026-12-10T11:01:11Z | zbmath |  |  | sumsets sum of digits | 5 | 5 | records/20261210T110111Z-zbmath-sumsets-sum-of-digits.json |
| 2026-12-10T11:01:19Z | scholar | zr-zr01 | scout-advisor | Mauduit Sárközy "sum of digits" sumset "A+B" OR "a+b" set of integers all sums "sum of digits" small OR fixed OR bounded |  | 7 | records/20261210T110117Z-scholar-mauduit-s-rk-zy-sum-of-digits-sumset-a-b.json |
| 2026-12-10T11:03:45Z | arxiv |  |  | id:2002.03705 OR id:2611.00973 | 2 | 2 | records/20261210T110345Z-arxiv-id-2002-03705-or-id-2611-00973.json |
| 2026-12-24T17:04:05Z | openalex |  |  | Fibonacci-sum graph | 13389 | 10 | records/20261224T170405Z-openalex-fibonacci-sum-graph.json |
| 2026-12-24T17:04:09Z | openalex |  |  | Zeckendorf sumset pairwise sums two Fibonacci numbers | 4 | 4 | records/20261224T170409Z-openalex-zeckendorf-sumset-pairwise-sums-two-fibo.json |
| 2026-12-24T17:04:12Z | openalex |  |  | set of integers pairwise sums sums of two powers of 2 | 28997 | 10 | records/20261224T170412Z-openalex-set-of-integers-pairwise-sums-sums-of-tw.json |
| 2026-12-24T17:07:10Z | arxiv |  |  | ti:"pairs summing to powers of 2" | 1 | 1 | records/20261224T170710Z-arxiv-ti-pairs-summing-to-powers-of-2.json |

## Candidates

| id | engine | source | title | verdict | passage |
|---|---|---|---|---|---|
| C1 | arxiv | arXiv:1710.10303 | Properties of the Fibonacci-sum graph (Arman, Gunderson, Li) | relative | "By Theorem 19, Gn is bipartite and so contains no triangles" (full text read. The graph joins u, v when u + v is ONE Fibonacci number: the weight-1 subgraph of the zr-zr01 graph. Automorphisms, degrees, treewidth, outerplanarity; nothing on sums of two Fibonacci numbers, Zeckendorf weight or cliques. Its closing remark: "This work may be seen as a starting point for other graphs formed by sums in any set given by a linear recurrence of order 2.") |
| C2 | arxiv | arXiv:1802.02452 | Some Properties of Fibonacci-Sum Set-Graphs | relative | "We know that a Fibonacci-sum graph GFn , n ≥ 2 is bipartite and hence χ(GFn ) = 2" (full text read; set-graph variants of the weight-1 graph; no two-Fibonacci sums) |
| C3 | scholar | Zbl 1351.05215 | Spanning paths in Fibonacci-sum graphs (Fox, Kinnersley, McDonald, Orlow, Puleo; Fibonacci Quart. 52 (2014) 46-49) | relative | "the Fibonacci-sum graph on [n], denoted Gn, is the graph with vertex set [n] and edge set {uv : u + v = Fi for some i}" (open-access PDF read in full; Hamiltonian paths in the weight-1 graph, after a problem of Barwell; no clique, triangle or two-Fibonacci content) |
| C4 | scholar | doi:10.1016/0012-365X(78)90053-5 | On additive partitions of integers (Alladi, Erdős, Hoggatt; Discrete Math. 22 (1978) 201-211) | relative | "we prove that the set of positive integers can be partitioned uniquely into two disjoint subsets such that the sum of any two distinct members from any one set can never be in U" (Scholar snippet of the abstract only; the ScienceDirect page answered HTTP 403, paper not read. This is the bipartiteness of the weight-1 graph: it says nothing about sets whose pairwise sums ARE in U or in U + U) |
| C5 | zbmath | Zbl 0964.05008 | A complete categorization of when generalized Tribonacci sequences can be avoided by additive partitions (2000) | relative | "For example the Fibonacci sequence is avoidable as Alladi, Erdős and Hoggatt proved." (zbMATH review; avoidance, the opposite condition to the claim) |
| C6 | zbmath | Zbl 0937.11029 | Continued fractions and unique additive partitions (1999) | relative | "a partition of the positive integers into sets \(A\) and \(B\) \textit{avoids} \(S\), when no two distinct elements in the same part have a sum in \(S\)" (zbMATH review; avoidance again) |
| C7 | core | https://core.ac.uk/works/24447920 | On the additive graph generated by a subset of the natural numbers (Costain; master thesis, McGill, 2008) | relative | "Given a subset $S$ of $\{3,4,\ldots,2n-1\}$, the additive graph generated by $S$ has vertex set $V=[n]$ and edge set $E$, with $(i,j) \in E$ if and only if $i+j \in S$." (first 1,000 characters of the abstract through the CORE API; thesis not read: its repository refuses Claude agents in robots.txt and the CORE page answered HTTP 403. The general framework: the zr-zr01 graph is the additive graph generated by A084176 with the vertex 0 added. The abstract names the primes and the practical numbers as generating sets and Hamilton cycles and closure as the properties; arXiv:1710.10303 cites its p. 26 for connectedness of the Fibonacci-sum graph) |
| C8 | scholar | https://josa.ro (J. Sci. Arts 20 (2020) 313-316) | Properties of Lucas-sum graph (Tasci, Buyukkose, Ozkan Kizilirmak, Sevgi) | relative | "In this paper, Lucas-sum graph was defined and some properties of this graph were examined." (open-access PDF read in full; the sum is ONE Lucas number; Hamiltonian paths; no clique content) |
| C9 | core | https://core.ac.uk/works/413834847 | The bounds for the largest eigenvalues of Fibonacci-sum and Lucas-sum graphs (TWMS J. App. Eng. Math. 12 (2022) 367-371) | relative | "we obtain lower and upper bounds for the largest eigenvalues lambda and mu of the adjacency matrices of Fibonacci-sum and Lucas-sum graphs" (open-access PDF read in full; weight-1 graphs only) |
| C10 | scholar | doi:10.1007/978-3-030-11509-8_6 | On m-Bonacci-Sum Graphs (CALDAM 2019) | relative | "In this paper we extended the notion of Fibonacci-sum graph to m-bonacci- sum graph. We also, considered a generalization of the question posed by Barwell and found the answer" (Scholar snippet only; Springer chapter not read; the sum is ONE m-bonacci number) |
| C11 | scholar | https://www.preprints.org/manuscript/202211.0152 | Lower and Upper Bounds for Some Degree-Based Indices of Graphs (also Fundam. J. Math. Appl., dergipark article 1366063) | irrelevant | degree-based indices applied to the weight-1 Fibonacci-sum graph (snippet only) |
| C12 | scholar | ProQuest f71a0f95ae67c77228fca9e725f4c5b0 | Bounds of Fibonacci-sum graph for some distance-based topological indices and an application on BFS algorithm (2023) | irrelevant | topological indices of the weight-1 graph (snippet only; ProQuest copy not read) |
| C13 | se | mathoverflow:513340 | Is the determinant of this "Fibonacci sum" indicator matrix always -1, 0, or 1? (MathOverflow, 2026) | relative | "Theorem. Every $M_n$ is totally unimodular." (answers read through the API; M_n is the 0/1 matrix of i + j being ONE Fibonacci number, and one answer embeds the Fibonacci sum graph outerplanarly; weight-1 graph only) |
| C14 | oeis | A084176 | Sums of two Fibonacci numbers (allowing 0 as a summand) | relative | "Sums of two Fibonacci numbers (allowing 0 as a summand)." (the set of numbers of Zeckendorf weight <= 2; agreement with weight <= 2 checked by my own code for 0..1976. The entry has no comment on sets whose pairwise sums lie in the sequence) |
| C15 | oeis | A059390 | Numbers that are not the sum of two nonzero Fibonacci numbers | relative | "That is, aside from the first term, numbers n such that A007895(n) > 2." (the complement; no pairwise-sum comment) |
| C16 | oeis | A179242 | Numbers that have two terms in their Zeckendorf representation | relative | "A007895(a(n)) = 2." (weight exactly 2; no pairwise-sum comment) |
| C17 | oeis | A078642 | Numbers with two representations as the sum of two Fibonacci numbers | relative | "A positive integer n has exactly two representations as the sum of two Fibonacci numbers if and only if n is twice a Fibonacci number and n >= 4." (near-uniqueness of the representation; it is why a Sidon-type route does not apply directly) |
| C18 | oeis | A059389 | Sums of two nonzero Fibonacci numbers | relative | "The sums of two distinct nonzero Fibonacci numbers is essentially the same sequence" (comment; no pairwise-sum content) |
| C19 | oeis | A007895 | Number of terms in the Zeckendorf representation of n | relative | "Number of terms in the Zeckendorf representation of n (write n as a sum of non-consecutive distinct Fibonacci numbers)." (the weight function of the claim; the entry and the ten entries listed for the query A007895 hold nothing on sums of two elements of a set) |
| C20 | arxiv | arXiv:2206.10356 | Sums of Fibonacci numbers close to a power of 2 | relative | "we find all sums of two Fibonacci numbers which are close to a power of 2" (abstract; Diophantine, linear forms in logarithms; no sets with pairwise sums) |
| C21 | arxiv | arXiv:2302.08303 | On sums of two Fibonacci numbers that are powers of numbers with limited Hamming weight | relative | "In 2018, Luca and Patel conjectured that the largest perfect power representable as the sum of two Fibonacci numbers is $3864^2 = F_{36} + F_{12}$." (abstract; Diophantine; the Hamming weight is of y, not of a sum) |
| C22 | arxiv | arXiv:1009.5360 | Extremal orders of the Zeckendorf sum of digits of powers (2010) | relative | "Denote by s_F(n) the minimal number of Fibonacci numbers needed to write n as a sum of Fibonacci numbers." (abstract; the same weight function, studied under powers n^h, not under sums a + b within a set) |
| C23 | se | mathoverflow:481316 | APs in sumsets of exponential growing sequences (MathOverflow, 2024) | relative | "So all terms in the progression should have Zeckendorf representations with at most $k$ summands." (answer read through the API: an arithmetic progression inside the numbers of Zeckendorf weight <= k has bounded length, by pigeonholing on the largest Zeckendorf term and subtracting it. Same target sets and the same top-term device as the certified proof, for progressions and not for sets with all pairwise sums in the target) |
| C24 | zbmath | Zbl 1521.11010 | Sumsets and fixed points of substitutions (2022) | relative | "In this paper the author determines the sumset \(A + A\), where \(A\) is the indicator function of the \(0\)'s occurring in a fixed point of a substitution over the alphabet \(\{0, 1\}\)." (zbMATH review; sumsets of Fibonacci-word position sets, a different object) |
| C25 | oeis | A352178 | Maximum number of pairwise sums of n distinct integers that are powers of 2 | relative | "Theorem: G contains no 4-cycles." (entry read: the graph with an edge when t_i + t_j is a power of 2, and a theorem credited there to M. S. Smith whose proof uses that the powers of 2 form a Sidon set. Weight-1 binary analogue; it counts edges and has no weight <= 2 statement) |
| C26 | oeis | A347301 | Maximum number of pairwise sums that are powers of 2, for n distinct integers in -n-3..n+3 | relative | "For a given set S, we count pairs (s,t) with s in S, t in S, s < t, and s+t equal to a power of 2." (companion of A352178) |
| C27 | arxiv | arXiv:2605.00040 | The cardinality of a set containing the pairwise sums of a fixed number of integers | relative | "Revisiting a $50$-year-old estimate of Choi, Erdős and Szemerédi, we show that if $A \subseteq \{1, 2, \ldots, 2n\}$ satisfies $\|A\| \ge n + 1.2 \cdot 10^8$, then there exist five distinct integers" (alphaXiv listing, first lines of the abstract: pairwise sums of a few integers forced into a DENSE set A; the target here has about k^2/2 members below F_k) |
| C28 | arxiv | arXiv:2609.39314 | The cardinality of a set containing the pairwise sums of four positive integers | relative | "Choi, Erdős and Szemerédi showed that there exists an absolute constant $C$ such that for all subsets $A \subseteq \{1, 2, \ldots, 2n\}$ with at least $n+C$ elements, there exist four distinct" (alphaXiv listing, first lines of the abstract; density regime) |
| C29 | se | math:4893048 | Is the sequence $1,2,3,5,8,13,21 ...$ (Fib starting with 1,2) a Sidon/$B_2$ sequence (Math.SE, 2024) | relative | "A B_2 or a Sidon sequence is a sequence such that all pairwise sums are distinct." (question read through the API; pairwise sums of Fibonacci-like sequences being distinct, not sets with pairwise sums of small Zeckendorf weight; also the one relative in the upstream falsifier log) |
| C30 | arxiv | arXiv:1406.3558 | Combinatorial and Additive Number Theory Problem Sessions: 09-24 (2014) | irrelevant | full text searched for Zeckendorf: four mentions (gaps, Gaussian behaviour of the number of summands, the Zeckendorf game, normalization constants); no problem on Zeckendorf weight of pairwise sums or of sumsets |
| C31 | arxiv | arXiv:1809.05829 | Gaussian Behavior in Zeckendorf Decompositions From Lattices | irrelevant | abstract: distribution of the number of summands in lattice decompositions |
| C32 | arxiv | arXiv:2610.04842 | Proofs of some OEIS conjectures on Wythoff sums, Fibonacci and Lucas words | irrelevant | abstract: representation counts n = floor(h phi) + floor(k phi^2) and gaps in Wythoff-type sumsets; no Zeckendorf weight of pairwise sums |
| C33 | arxiv | arXiv:2608.30069 | Matrix representations and arithmetic properties of Jacobsthal numbers via binary 3x3 matrices | irrelevant | abstract: matrix identities |
| C34 | arxiv | arXiv:2608.04445 | Powers as Fibonacci Sums | irrelevant | abstract: Diophantine equations for perfect powers |
| C35 | arxiv | arXiv:2311.17751 | On Sum Graphs over Some Magmas | irrelevant | abstract: algebraic sum graphs over magmas, not integer sums in a number-theoretic target set |
| C36 | arxiv | arXiv:2508.20222 | Zeckendorf game papers returned by alphaXiv (2508.20222, 1809.04881, 2309.12748, 1809.04883) | irrelevant | alphaXiv abstracts: the two-player Zeckendorf game; no pairwise sums |
| C37 | arxiv | arXiv:2506.03631 | Primes plus Fibonacci numbers (alphaXiv hits 2506.03631, 2608.18197) | irrelevant | alphaXiv abstracts: integers of the form p + F_n |
| C38 | hexagon | hexagon:2610.00478v1 | The Number of Terms in Greedy Fibonacci-Lucas Representations | irrelevant | abstract: number of terms of a greedy mixed representation of one integer; no sets, no pairwise sums |
| C39 | hexagon | hexagon:2612.00884v1 | Sum-product bounds \|A+AA\|, \|A(A+A)\| >= \|A\|^(2-eps) in number fields (the record title is a full sentence; shortened here) | irrelevant | abstract: sum-product estimates in number fields; matched on the words sum graph only |
| C40 | scholar | https://math.colgate.edu/~integers/r54/r54.pdf | INTEGERS 17 (2017) paper r54, returned for the query Zeckendorf sumset (the record title is an address block, not copied) | irrelevant | Scholar snippet only: it defines the sumset A + A of a set in an abelian group and speaks of the number of summands converging to a Gaussian; no statement on the weight of pairwise sums in the snippet; PDF not read |
| C41 | scholar | ProQuest 04bfb20cbafa930c16dcefd6993ab818 | Applications of Ergodic Theory to Number Theory and Additive Combinatorics (thesis, 2021) | irrelevant | Scholar snippet only (cites Gaussian distribution of the number of summands); ProQuest copy not read |
| C42 | scholar | https://www.researchgate.net/publication/414024258 | The Pulickal Conjecture: Finite-Range Extremal Complexity of Signed Pure Prime-Power Representations (2026; also academia.edu and philpapers copies) | irrelevant | Scholar snippet only ("the minimal Hamming weight has order", "A non-adjacent form gives a cleaner constant"): representation complexity of single integers by signed prime powers, not a set with pairwise sums of weight <= 2. ResearchGate and academia.edu not read |
| C43 | scholar | https://books.google.com/books?id=AWS5EAAAQBAJ | Fibonacci cubes with applications and variations (book, 2023) | irrelevant | Scholar snippet only; Fibonacci cubes are graphs on Zeckendorf strings joined at Hamming distance 1, not by sums; book in print, not read |
| C44 | scholar | https://www.ams.org/journals/notices/199801/vertesi.pdf | The Mathematics of Paul Erdős (Notices review) and the three other hits of the pairwise-sums powers-of-two query | irrelevant | Scholar snippets only; matched on general words (Sidon sets, spectral partitioning) |
| C45 | se | mathoverflow:178143 | How many integers divide a number that involves just three non-zero digits? (MathOverflow) | irrelevant | post read through the API: divisors of numbers with three non-zero digits; the two other hits of that query (mathoverflow:453758, mathoverflow:380241) are on rational fourth powers and Veronese varieties |
| C46 | arxiv | arXiv:1811.10503 | On permutations of {1,...,n} and related topics (Zbl 1478.05006) | relative | "we prove that there is a unique permutation $π$ of $\{1,\ldots,n\}$ such that all the numbers $k+π(k)$ ($k=1,\ldots,n$) are powers of two" (arXiv abstract; the zbMATH review text is unavailable. A perfect matching in the power-of-2 sum graph with loops: weight-1 binary, a matching and not a clique) |
| C47 | oeis | A214880 | 5-adic valuation of A007185 | irrelevant | the only OEIS match for the binary-analogue terms 2,4,4,5,6,7,8,9,10; a coincidence of terms |
| C48 | oeis | A342089 | Numbers that have two representations as the sum of distinct non-consecutive Lucas numbers | irrelevant | the only OEIS match for Zeckendorf "at most two"; about Lucas representations |
| C49 | zenodo | zenodo:25040474 | The eight most recent Zenodo records for the query Zeckendorf (ids 25040474, 25033568, 25033065, 25031891, 24943040, 23385265, 20017161, 19831351) | irrelevant | titles and descriptions read through the API; none on pairwise sums or sumsets of small Zeckendorf weight |
| C50 | zbmath | Zbl 1439.11028 | On the digits of sumsets (Canad. J. Math., 2017) | relative | "Let \(\mathcal A\) and \(\mathcal B\) be large subsets of \(\{1,\ldots,N\}\). We study the number of pairs \((a,b)\in\mathcal A\times\mathcal B\) such that the sum of binary digits of \(a+b\) is fixed." (zbMATH summary; paper not read. The binary digit sum of sums a + b for LARGE sets A, B: a counting statement in the dense regime. It gives no bound on a set all of whose pairwise sums have digit sum <= 2, and such a set has only about log N elements) |
| C51 | zbmath | Zbl 1472.11047 | On the distribution of the sum of digits of sums a+b (Ramanujan J., 2019) | relative | "The authors investigate the distribution of \(s(a+b)\) for \((a,b)\in \mathcal{A}\times \mathcal{B}\)." (zbMATH review: a central limit statement for the binary digit sum of a + b, with an error term that is useful only when \|A\|\|B\| is close to N^2; dense regime again) |
| C52 | zbmath | Zbl 0887.11008 | On the arithmetic structure of the integers whose sum of digits is fixed (1997) | relative | "The aim of the paper under review is to obtain similar results for the sets of integers whose sum of digits is fixed, although these sets have a much smaller cardinality." (zbMATH review: distribution in residue classes of the integers with digit sum k; the target sets of the binary analogue, studied for their own arithmetic and not as targets of pairwise sums) |
| C53 | zbmath | Zbl 1548.11024 | Additive properties of the evil and odious numbers and similar sequences (2024) | irrelevant | zbMATH review: representations of n as sums of evil or odious numbers (parity of the binary digit sum); no bounded-weight target |
| C54 | zbmath | Zbl 1496.11014 | Additive bases and Niven numbers (2021); Properties of generalized Cantor sets (1997, Zbl 0922.28001) | irrelevant | zbMATH reviews: additive bases of Niven numbers; sums and differences of Cantor-type sets of reals |
| C55 | scholar | doi:10.1007/s10474-014-0436-y | On arithmetic properties of sumsets (Acta Math. Hungar., 2014) | irrelevant | Scholar snippet only: prime divisors of sums a + b; cites the sum-of-digits papers; article not read |
| C56 | scholar | https://www.cambridge.org/core/journals/compositio-mathematica/article/warings-problem-with-restricted-digits/B420E32837C357E2D5D31D69EBB77DFD | Waring's problem with restricted digits (2025), with the 2025 thesis Digitally restricted integers and related problems | irrelevant | Scholar snippets only: Waring-type representation by integers with restricted digits; article and ProQuest thesis not read |
| C57 | scholar | https://content.ems.press/assets/public/full-texts/serials/owr/1/1/723/online/10.4171-owr-2004-13.pdf | Discrepancy theory and its applications (Oberwolfach report, 2004), with Prime divisors in Beatty sequences (2007) | irrelevant | Scholar snippets only; matched on sum-of-digits and sumset as general words |
| C58 | scholar | ProQuest f5691d139d8cb4e03016e662e1df2086 | Sidon sets and Beatty sequences (thesis, 2002) | irrelevant | Scholar snippets only (returned for the Chung-Graham query and the Sidon query): density of finite Sidon sets; ProQuest copy not read |
| C59 | scholar | doi:10.1080/00029890.2023.2176667 | An upper bound on the size of Sidon sets (Amer. Math. Monthly, 2023) | irrelevant | Scholar snippet only: "of powers of 2, ie, 1 , 2 , 4 , 8 , … is an infinite Sidon set"; upper bound for Sidon sets in [n], the opposite condition (all pairwise sums distinct) to pairwise sums in a fixed target |
| C60 | scholar | doi:10.1007/978-1-4612-1180-8_4 | Continued Fractions (book chapter, 2000), with Cloud-edge data encryption in the internet of vehicles using Zeckendorf representation (2023) | irrelevant | Scholar snippets only: the two results of the Kimberling query; a textbook chapter stating the Zeckendorf theorem and an encryption paper |
| C61 | scholar | https://jmua.fmipa.unand.ac.id/index.php/jmua/article/view/910 | Sebuah Generalisasi Graf Tak Berarah Pada Himpunan Bagian Terbatas Dari Bilangan Asli (2022), with Sifat Fundamental Pada Granum Eulerian (2024) | irrelevant | Scholar snippets only: a generalisation of undirected graphs on finite subsets of the natural numbers, citing the additive-graph thesis; no Fibonacci or digit content in the snippets; articles not read |
| C62 | scholar | https://ir.canterbury.ac.nz/bitstreams/5968b5a6-83fe-411d-a372-107d0865200b/download | Redundant Number Systems for Optimising Digital Signal Processing Performance in Field Programmable Gate Array (thesis, 2010), with the other hits of the non-adjacent-form query | irrelevant | Scholar snippets only: NAF as a minimum-weight signed-digit form in hardware arithmetic; nothing on sets with pairwise sums of small NAF weight |
| C63 | scholar | https://books.google.com/books?id=yR8tq_YznMwC | On the performance of spectral graph partitioning methods (1995), with Exploring the Structural and Traversal Properties of Total Graphs over Finite Rings (2025) | irrelevant | Scholar snippets only; matched on general words (pairwise sums, clique) |
| C64 | arxiv | arXiv:2002.03705 | Fibonacci Plays Billiards (2020) | relative | "A chain is an ordering of the integers 1 to n such that adjacent pairs have sums of a particular form, such as squares, cubes, triangular numbers, pentagonal numbers, or Fibonacci numbers." (abstract; Hamiltonian paths in sum graphs with ONE Fibonacci number as target) |
| C65 | arxiv | arXiv:2611.00973 | The Golden Quadruple: Four Reals Whose Differences Form a Geometric Progression, Rigidity of the Golden Ratio, and a Bohr Almost Periodic Cosine Sum (2026) | relative | "No five distinct reals have all their positive differences in $\{u\varphi^n:n\in\mathbb{Z}\}$; this follows from a result of Lenstra (1977), and we give a self-contained proof." (abstract; an extremal statement for sets whose pairwise DIFFERENCES are single powers of the golden ratio, over the reals: bounded size 4. Differences and weight 1, against sums and weight <= 2 over the integers here, where the maximum grows like k.) |
| C66 | openalex | arXiv:2303.02872 | Maximizing the number of integer pairs summing to powers of 2 via graph labeling and solving restricted systems of linear (in)equations (Alekseyev, 2023; J. Comput. System Sci. 2025; its LNCS 2024 conference version is W4399888972) | relative | "We address the problem of finding sets of integers of a given size with a maximum number of pairs summing to powers of $2$." (arXiv abstract read, paper not read; pairs whose sum is ONE power of 2, counted; not sets whose pairwise sums all have at most two terms, and not Fibonacci) |
| C67 | openalex | W3209548828 | A study on clique number of popped fibonacci-sum set-graphs (Seles, Mary, 2018) | relative | "In this paper we study the Popped Fibonacci-sum set-graphs, its clique number and the chromatic number." (OpenAlex abstract read, paper not read; the vertices are sets of integers and the sums are ONE Fibonacci number, as in C2; a different graph) |

## Unavailable

- core: the external script exit 4 at 2026-12-10T10:36:56Z: "request failed: HTTP 429 (X-RateLimit-Retry-After: 2026-12-10T10:37:56+0000)"
- core: the external script exit 4 at 2026-12-10T10:36:58Z: "request failed: HTTP 429 (X-RateLimit-Retry-After: 2026-12-10T10:37:58+0000)"

## alphaXiv (api.alphaxiv.org, read by hand through `litsearch get`)

Endpoint `https://api.alphaxiv.org/search/v2/paper/fast` with `includePrivate=false`. Each reply holds at most 8 papers (title and a snippet). Files: `byhand/alphaxiv-1.json` to `byhand/alphaxiv-12.json` (not committed); times and URLs in `byhand/index.tsv`.

| time_utc | query | returned | what came back |
|---|---|---|---|
| 2026-12-10T10:26:05Z | Zeckendorf sumset pairwise sums | 8 | the Zeckendorf game papers (2508.20222, 2309.12748, 1809.04881; candidate C36, irrelevant); 2606.24006 On Zeckendorf-Niven numbers and arithmetic progressions (divisibility by the number of summands; no sumset condition); 2601.11490, 2308.10404, 2611.05725 (sumset sizes of real or fractal sets, string algorithms); 1 unrelated |
| 2026-12-10T10:26:06Z | Fibonacci-sum graph | 8 | 1802.02452 Some Properties of Fibonacci-Sum Set-Graphs (candidate C2, relative); 1305.2647 Fibonacci Graphs and their Expressions and 2104.10074 Fibonacci identities and Fibonacci pairs (other objects); 5 unrelated machine-learning papers |
| 2026-12-10T10:26:19Z | set of integers whose pairwise sums are sums of two Fibonacci numbers | 8 | 2605.00040 and 2609.39314 (candidates C27, C28, relative: the least size of a set containing all pairwise sums of n integers); 2608.18197 and 2109.04068 (primes and Fibonacci sums; C37, irrelevant); 1409.8514 Powers of two as sums of two k-Fibonacci numbers (Diophantine; same family as C20, C21); 2104.12262; 2 unrelated |
| 2026-12-10T10:26:30Z | Zeckendorf representation Hamming weight of a sum extremal set | 8 | 2608.25899 Sharp extremal asymptotics for Cusick's sum-of-digits bias at fixed Hamming weight (binary digit sum of n + t for one fixed t; no set with all pairwise sums light); 1906.10962 The Fibonacci Sequence and Schreier-Zeckendorf Sets (counts of Schreier sets; no sums); Zeckendorf game papers; 4 unrelated |
| 2026-12-10T10:26:42Z | largest set whose pairwise sums are powers of two | 8 | 2605.00040 again (C27); 2610.09300, math/9801110, 1607.05420, 2101.09390 (other objects); 3 unrelated |
| 2026-12-10T10:26:52Z | Sidon set Fibonacci numbers Zeckendorf | 8 | 2111.08076 Sidon-Ramsey and B_h-Ramsey numbers, 1802.10511 Sidon set systems, 2101.01034 Sidon sets for linear forms (general Sidon theory; no Fibonacci base); 2606.24006, 1906.10962 and the Zeckendorf game papers again; 1 unrelated |
| 2026-12-10T10:27:03Z | sumset integers with few binary digits | 8 | 2509.02835 Integers with small digits in multiple bases (one integer in several bases; no sumset); 1810.02673, 2505.07415, 2412.16154 (direct and inverse sumset theorems on sizes); 2601.11490, 2611.05725; 2 unrelated |
| 2026-12-10T10:27:13Z | additive partitions Fibonacci numbers sum graph | 8 | 1802.02452 again (C2); 2611.04869, 2312.07404, 1910.09482, 2503.19696, 1705.09991 (integer partitions into Fibonacci parts; a different meaning of "partition"); 2407.04409; 1 unrelated |
| 2026-12-10T10:41:04Z | clique number of the graph on integers where the sum is a sum of two Fibonacci numbers | 8 | 1802.02452 again (C2); 2506.03631 and 2608.18197 (C37, irrelevant); 1703.05380, 1007.2021 (other objects); 3 unrelated |
| 2026-12-10T10:41:07Z | Lucas-sum graph m-bonacci-sum graph | 8 | sum graphs of algebraic structures (1609.00955, 1702.08245, 2111.05748, 2310.00251, 2306.04200), 1710.07546 Sum-perfect graphs, 2611.39776, 2610.38184; none on integers with Fibonacci-type sums |
| 2026-12-10T10:41:17Z | set A with all pairwise sums in B+B for a lacunary sequence B | 8 | 2609.22498 and 2509.24971 (lacunary series; no sumset condition); 6 unrelated |
| 2026-12-10T10:41:28Z | Zeckendorf weight two sumset extremal k-1 | 8 | the Zeckendorf game papers again (C36) with 1809.04883 The Generalized Zeckendorf Game; 2308.10404; 3 unrelated |

No paper returned states the claim, or bounds a set of integers all of whose pairwise sums have at most two Zeckendorf digits.

## Zenodo, DataCite and the HAL API (search APIs, read by hand through `litsearch get`)

Zenodo `https://zenodo.org/api/records` (25 per page), DataCite `https://api.datacite.org/dois`, HAL `https://api.archives-ouvertes.fr/search/` (metadata only). hal.science itself was never fetched. Files `byhand/zenodo-*.json`, `byhand/datacite-*.json`, `byhand/hal-*.json` (not committed); times and URLs in `byhand/index.tsv`.

| time_utc | source | query | total | what came back |
|---|---|---|---|---|
| 2026-12-10T10:27:24Z | Zenodo | `Zeckendorf AND sumset` | 0 | nothing |
| 2026-12-10T10:27:29Z | Zenodo | `Zeckendorf AND "pairwise sums"` | error | the request timed out; sent again at 10:40:38Z: 0 results |
| 2026-12-10T10:28:39Z | Zenodo | `"Fibonacci-sum graph"` | 0 | nothing |
| 2026-12-10T10:28:51Z | Zenodo | `"sum of two Fibonacci numbers"` | 0 | nothing |
| 2026-12-10T10:29:02Z | Zenodo | `Zeckendorf AND clique` | 0 | nothing |
| 2026-12-10T10:29:13Z | Zenodo | `Zeckendorf`, most recent first | 120 | the first 8 records read (ids 25040474, 25033568, 25033065, 25031891, 24943040, 23385265, 20017161, 19831351; candidate C49, irrelevant): none on sums of two elements of a set. Records 9 to 120 not read |
| 2026-12-10T10:40:41Z | Zenodo | `Fibonacci AND "pairwise sums" AND clique` | 0 | nothing |
| 2026-12-10T10:40:52Z | Zenodo | `"Zeckendorf weight"` | 0 | nothing |
| 2026-12-10T10:29:27Z | DataCite | `Zeckendorf AND sumset` | 0 | nothing |
| 2026-12-10T10:29:30Z | DataCite | `"Fibonacci-sum graph"` | 1 | arXiv:1710.10303 (candidate C1) |
| 2026-12-10T10:29:36Z | DataCite | `Zeckendorf AND "pairwise sums"` | 0 | nothing |
| 2026-12-10T10:29:39Z | DataCite | `"sums of two Fibonacci numbers"` | 6 | arXiv:2206.10356 and arXiv:2302.08303 (candidates C20, C21), two Zenodo copies (10709963, 10709962) of one of them, arXiv:1409.8514 and arXiv:1706.10294 (Diophantine equations in sums of two Fibonacci or k-Fibonacci numbers); none about a set |
| 2026-12-10T10:29:44Z | HAL API | `Zeckendorf sumset` | 0 | nothing |
| 2026-12-10T10:29:46Z | HAL API | `"Fibonacci-sum graph"` | 0 | nothing |
| 2026-12-10T10:29:58Z | HAL API | `Zeckendorf "pairwise sums"` | 0 | nothing |

## Full texts read by hand (PDFs fetched through `litsearch get`, converted to text and read; not committed)

| fetched_utc | source | what was read | what it says about the claim |
|---|---|---|---|
| 2026-12-10T10:37:25Z | arXiv:1710.10303 Properties of the Fibonacci-sum graph (C1) | the whole text (1,260 lines) | the graph on 1..n with an edge when the sum is ONE Fibonacci number. "By Theorem 19, Gn is bipartite and so contains no triangles", so its cliques have at most 2 vertices; the word "clique" occurs 7 times, all in a treewidth argument about chordal supergraphs of clique number 3. The phrases "sum of two Fibonacci" and "sums of two Fibonacci" occur 0 times; "Zeckendorf" occurs twice, as a tool. Closing remark: "This work may be seen as a starting point for other graphs formed by sums in any set given by a linear recurrence of order 2. Some properties for such graphs are known or conjectured (see [6] and [8] for references)." The weight-2 graph is not defined |
| 2026-12-10T10:37:25Z | arXiv:1802.02452 Some Properties of Fibonacci-Sum Set-Graphs (C2) | the whole text (418 lines) | the vertices are subsets of {1..n}, not integers. "An important invariant for further investigations and understanding of colouring is the clique number ω(G). Determining this invariant for Fibonacci-sum set-graphs is still open." A different graph; its open clique question is not this one |
| 2026-12-10T10:37:25Z | arXiv:1406.3558 Combinatorial and Additive Number Theory Problem Sessions (C30) | the 4 passages naming Zeckendorf and the Fibonacci passages (3,127 lines searched) | problems on gaps between Zeckendorf summands and on the Zeckendorf game; no problem on a set whose pairwise sums have few summands |
| 2026-12-10T10:39:26Z | Fibonacci Quart. 52 (2014) 46-49, Spanning paths in Fibonacci-sum graphs (C3) | the whole text (181 lines) | "We prove that such an ordering exists if and only if n is 9, 11, a Fibonacci number, or one less than a Fibonacci number." Hamiltonian paths of the weight-1 graph; no cliques, no sums of two Fibonacci numbers |
| 2026-12-10T10:39:28Z | J. Sci. Arts 20 (2020) 313-316, Properties of Lucas-sum graph (C8) | the whole text (181 lines) | the same construction with Lucas numbers; degrees and connectedness; "clique" 0 times |
| 2026-12-10T10:39:32Z | The bounds for the largest eigenvalues of Fibonacci-sum and Lucas-sum graphs (C9) | the whole text (242 lines) | spectral bounds for the weight-1 graphs; "clique" 0 times |
| 2026-12-10T10:39:37Z | ScienceDirect page of doi:10.1016/0012-365X(78)90053-5 (C4) | nothing | HTTP 403; not routed around. C4 is judged from its Scholar snippet; the paper itself was not read |
| about 2026-12-10T10:46Z | the thesis "On the additive graph generated by a subset of the natural numbers" (C7) | the first 1,000 characters of the abstract (CORE API record) | `litsearch robots` refused the repository page (mcgill.scholaris.ca robots.txt line 290 "Disallow: /", in the group for ClaudeBot); the core.ac.uk page was allowed by robots.txt and answered HTTP 403. Not routed around; full text not read |

## GitHub: google-deepmind/formal-conjectures and teorth/erdosproblems (cloned and read by hand)

erdosproblems.com was never fetched. Clones in `dl/github/` (not committed).

| cloned_utc | repository | commit | what was searched | what came back |
|---|---|---|---|---|
| 2026-12-10T10:26:31Z | google-deepmind/formal-conjectures | d83ce1c2a3ec30f6f1cfe9cafd0d7ae39c90cc9f | `Zeckendorf`, `Nat.fib`, "sum of two Fibonacci" in every `.lean` file | 0 files mention Zeckendorf; 7 files use `Nat.fib`, none with a condition on the pairwise sums of a set |
| 2026-12-10T10:26:37Z | teorth/erdosproblems | 032c4275d2390f3d7cbe2e7a56cd1d7b232bb8d4 | `Zeckendorf`, `Fibonacci` | no hit |

## Not searched

- Books in print: Guy's Unsolved Problems in Number Theory, problem collections and olympiad compendia (the binary and non-adjacent-form analogues that the target's docstring mentions, with maxima I computed as k + 1, may be a contest problem; contest archives were searched only through the Scholar, Stack Exchange and OEIS queries logged above)
- Paywalled originals, judged from snippets, abstracts or zbMATH reviews only: Discrete Math. 22 (1978) "On additive partitions of integers" (ScienceDirect answered HTTP 403); the Springer chapter "On m-Bonacci-Sum Graphs" (CALDAM 2019) and "Properties of m-bonacci-sum graphs" (2022, title only); Canad. J. Math. 2017 "On the digits of sumsets" and Ramanujan J. 2019 "On the distribution of the sum of digits of sums a+b"; the Ramanujan J. 32 (2013) paper that the OEIS A007895 entry cites for subadditivity of the Zeckendorf weight; "Some Properties of the Fibonacci-difference Graph and Bounds for its Energy" (2023, title only); J. Recreational Math. problems
- The full text of the thesis "On the additive graph generated by a subset of the natural numbers": mcgill.scholaris.ca disallows ClaudeBot in robots.txt (refused, not fetched); the core.ac.uk page answered HTTP 403; only the first 1,000 characters of the abstract were read
- MathSciNet (subscription)
- OpenAlex: stopped on 2026-12-10 (HTTP 429), 3 error rows; the same 3 queries were answered on 2026-12-24 (24 works returned, none states the claim; two are logged as candidates C66 and C67). Semantic Scholar: stopped until 2026-12-10T12:23:25Z (HTTP 429), 2 error rows, no query answered. Citation chasing is therefore limited to Google Scholar listings and zbMATH
- OSF Preprints: osf.io and api.osf.io are not fetched (robots.txt), and the OpenAlex route was stopped
- hal.science and erdosproblems.com: never fetched (robots.txt names automated AI system agents); HAL was searched through its API (metadata only), Erdős problems through the two GitHub repositories
- ResearchGate and academia.edu: not read (one ResearchGate hit judged from its Scholar snippet); ProQuest theses: not read beyond Scholar snippets
- Zenodo: records 9 to 120 of the query `Zeckendorf` not read
- zbMATH: 4 queries answered HTTP 404 (its no-result reply for those strings), counted as error rows
- CORE: 2 queries hit the per-minute limit at 2026-12-10T10:36:56Z and 10:36:58Z (Unavailable lines above); both were sent again later and returned 0 results
- Stack Exchange comment text: unsearched by keyword (site search and the API index posts only; is:comment is a post search)
