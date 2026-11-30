# A finite exact optimizer over all inverse clocks

The [protected-source classification](../explorer_c/PROTECTED_DYADIC_TOWERS_CLASSIFY_ALL_POSITIVE_FATES.md) gives an equivalent positive covering target: every odd `x>1` should have a native odd depth `q` at which another actual inverse word to its endpoint has a larger real normalized offset. This note makes each fixed-depth query finite without a guessed inverse-clock truncation. It does not prove that every source eventually has an affirmative query.

For a positive odd terminal `z`, an outward inverse word `e_1,...,e_q` has total `E`, partial totals `E_i`, and

`beta = sum_(i=1)^q 3^(i-1)/2^(E_i)`.

Its actual source is `2^E(z-beta)/3^q`. Congruence of the full composite modulo `3^q` is equivalent to successive inverse integrality. At a positive odd terminal every such integral inverse has a positive odd source and the specified valuation. No real or ternary surrogate replaces the actual word.

## A cutoff proved for the maximum

For a unit terminal, a unit inverse with exponent at most four always exists: among the two admissible exponents of the required parity in `{1,2,3,4}`, at most one produces a multiple of three. Repeating unit inverses gives a word of every positive depth whose offset is at least `1/16`.

For any depth-`q` word starting with exponent `e`, the remaining exponents are at least one. Hence

`beta <= 2^(1-e) ((3/2)^q - 1)`.

If `e>=q+5`, this is strictly less than `1/16`, since `(3/2)^q<2^q`. Such a branch cannot maximize. Therefore a global maximizer has first exponent at most `q+4`. At each of those finitely many branches, optimize the remaining depth recursively. This proves existence as well as an exact finite search. At every position,

`e_i <= q-i+5`, and `E <= q(q+9)/2`.

The cutoff is applied afresh at each remaining depth, with its own unit terminal. A nonunit may occur only at the final outer source. A positive nonunit terminal has no positive-depth odd inverse word.

The maximum is unique. If two legal words have the same offset, their positive odd outer sources have ratio `2^(E-E')`. This forces equal totals and equal sources. Determinism of the odd map then forces the same word. The argument also shows why a finite computation need not resolve numerical ties: all scores are exact rational numbers.

## Ternary dynamic program and a physical certificate

The set of admissible depth-`q` words depends only on the terminal modulo `3^q`, and their scores depend only on their exponents. The recurrence is

`M_q(z) = max_e (1+3 M_(q-1)((2^e z-1)/3))/2^e`,

with `M_0=0`, `1<=e<=q+4`, and only integral, extendible branches retained. Residue representatives in the table may be even; each table entry stands for actual positive odd lifts of that ternary class. The returned word is replayed at the supplied odd terminal.

At a native endpoint `z=U^q x`, with total `E_x`, compare `M_q(z)` with `beta_x=z-3^q x/2^E_x`. If a maximizing word has outer source `v`, total `E_v`, and strictly larger offset, let `L=max(E_x,E_v)`. Then

`2^(L-E_v)v < 2^(L-E_x)x`.

The two displayed ordinary starts reach the same `z` at exactly `L` shortcut steps with exactly `q` odd departures. Initial powers of two provide the extra clocks. This is the finite witness from the classification, with its entire alignment and positivity checked. An equality of the two offsets at one depth means only that this depth has no witness; it does not establish protection at all depths.

The [implementation](normalized_offset.py) uses rational arithmetic and memoizes the exact residue recurrence. Its complexity is exponential in the odd depth; no claim of a practical uniform stopping bound is made. The [independent checker](check_normalized_offset.py) compares it with an ordinary positive inverse-tree enumeration on every unit residue through depth four, then replays each returned path forward.

## Greedy exponents do not solve this optimization

At the actual positive endpoint `19` and depth four, the unique maximum is attained by outward exponents `(4,1,2,1)`, with offset `85/256`. Its positive forward path is `59 -> 89 -> 67 -> 101 -> 19`. A smallest admissible initial inverse exponent is instead two. The best word beginning with that exponent is `(2,4,4,2)`, with offset `1279/4096 < 85/256`. Thus a greedy rule selecting the smallest first inverse exponent loses even at this depth.

The finite test covers 80 positive terminal classes, six standard protected prefixes at source one, and explicit strictly smaller counted witnesses for sources three, five and seven. It supports the finite algorithmic identities only. The universal positive witness assertion and the original ordinary edit-distance upper bound remain open.
