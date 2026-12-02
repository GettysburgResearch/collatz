# A gap-one counted sibling on every odd-base quartic family

For **every positive integer \(b\)** let \(k=1+2\cdot3^{8b^4}\) and \(x_k=2^k-1\). The strictly smaller positive start \(x_k-1=2x_{k-1}\) meets \(x_k\) with the same odd count by raw date
\[
                    k+11+4v_2(b).
\]
Consequently \(x_{k-1}\) is a smaller Mersenne member of its ordinary component. Every \(k\) here is \(1\bmod6\). The candidate \(M=2^{k+1}-1=3q\) shares the component of \(x_k\) by the even-exponent crest merger, and \(x_{k-1}<q\). Thus none of these is PR205's least bad multiple. For every odd \(b\) the merger takes exactly eleven displayed ticks after the crest, while \(v_3(x_k-1)=1+8b^4\) is unbounded. The [all-ascent inverse budget](https://github.com/GettysburgResearch/collatz/blob/486b0421f34f332645c46a723033eda480718d69/research/lean-global-resolvent-20261121/overview/INVERSE_ODD_BUDGET.md) and its [ringwise optimization](OPTIMAL_ANCESTORS_THROUGH_THE_FULL_ASCENT.md) place genuinely growing odd-count obstacles on reaching any earlier ascent point from below \(x_k\).

The construction extends to **every odd base \(B\ge3\)**. There is a computable integer \(C_B\le112\) such that every \(k=1+2B^{C_B b^4}\), \(b\ge1\), has this same literal sibling. One can take \(C_B=8\) for every \(B\equiv3\) or \(-3\bmod32\). When \(3\mid B\), all the exponents belong to the selected \(1\bmod6\) class.

## The physical merger

Write
\[
 k=3+2^{H-2}c,\qquad
 A=(3^{k-3}-1)/2^H,\qquad c\text{ odd}.
\]
Suppose \(H\ge8\) is even, so \(A\) is an odd integer by \(v_2(3^{2^m}-1)=m+2\). At clock \(k\) the two physical states are \(3^k-1=26+27\cdot2^H A\) and \(3^{k-1}-1=8+9\cdot2^H A\), with \(k\) and \(k-1\) initial odd departures. During the next \(H\) ticks they follow the low representatives 26 and 8. The trajectory of 26 reaches 1 in eight ticks with two odd departures. The trajectory of 8 reaches 1 in three ticks with none. Therefore their respective low representatives at \(H\) are 1 and 2, and their extra odd counts are \(H/2-2\) and \(H/2-1\). Both the total grade and the coefficient of the high variable have equalized. The actual pair stands at
\[
       1+\Lambda,\quad 2+\Lambda,\qquad
       \Lambda=3^{1+H/2}A .
\]
If \(\Lambda\equiv3\bmod8\), their final three words are those of \(4\longmapsto2\longmapsto1\longmapsto2\) and \(5\longmapsto8\longmapsto4\longmapsto2\). Both use one odd departure, with equal affine slopes, so they meet on every lift. The full clock is \(k+H+3\), and the common odd count is \(k+H/2-1\).

## A whole set of exponents in \(k=1+2\cdot3^m\)

Put \(S=v_2(m)\) and \(v=m/2^S\). For \(S\ge3\), \(H=S+5\). The normalized \(A\) satisfies \(A\equiv v\bmod8\). To see this, \(U_t=(3^{2^t}-1)/2^{t+2}\) is \(5\bmod8\) for \(t\ge2\), since \(U_2=5\) and \(U_{t+1}=U_t(1+2^{t+1}U_t)\). Factoring each difference of powers into the first difference times an odd geometric sum gives \(c\equiv5v\bmod8\), then \(A\equiv5c\equiv v\bmod8\).

The three-tick merger applies on both rows below.

| Condition on \(S\) | Condition on \(v\) | Relative density among all positive \(m\) |
|---|---|---|
| \(S=3\bmod4\) | \(v=1\bmod8\) | \(1/60\) |
| \(S=1\bmod4,\ S\ge5\) | \(v=3\bmod8\) | \(1/240\) |

Indeed \(1+H/2\) is odd on the first row and even on the second. For each fixed \(S\) the displayed condition specifies exactly one residue modulo \(2^{S+3}\). The first sum is \(2^{-6}/(1-2^{-4})=1/60\); the second is \(2^{-8}/(1-2^{-4})=1/240\). The omitted tail after \(S\ge R\) has density at most \(2^{-R}\), justifying the infinite union. Thus this explicit sufficient set has density **\(1/48\)**. This does not count successes outside the two rows. Every \(m=8b^4\) is in the first row, since \(S=3+4v_2(b)\) and the odd part of any fourth power is 1 modulo 8.

## Choice of the coefficient at every odd base

For an odd \(B\ge3\), put \(a=v_2(B^2-1)-1\ge2\) and \(U_{B,S}=(B^{2^S}-1)/2^{S+a}\) for \(S\ge1\). This is odd. Its recurrence is \(U_{B,S+1}=U_{B,S}(1+2^{S+a-1}U_{B,S})\), so it is stable modulo eight once \(S+a\ge4\). Choose \(S_0\in\{1,2,3,4\}\) with \(H_0=S_0+a+3\equiv0\bmod4\). Necessarily \(H_0\ge8\). Pick \(c_B\in\{1,3,5,7\}\) with \(5U_{B,S_0}c_B\equiv1\bmod8\) and set \(C_B=2^{S_0}c_B\).

For \(m=C_Bb^4\), let \(S=v_2(m)=S_0+4v_2(b)\), \(v=m/2^S\). Now \(H=S+a+3=H_0+4v_2(b)\). The two geometric factorizations give
\[
      A\equiv 5U_{B,S}v\equiv5U_{B,S_0}c_B\equiv1\bmod8.
\]
As \(4\mid H\), the desired \(\Lambda\equiv3\bmod8\) follows. The merger deadline is \(k+H_0+4v_2(b)+3\). If \(B\equiv\pm3\bmod32\), then \(a=2\), \(S_0=3\), and \(U_{B,3}\equiv U_{3,3}=5\bmod8\) by factoring the difference of the eighth powers. This gives \(C_B=8\).

The [PR222 exponent-sampled tripling result](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/arithmetic/EXPONENT_SAMPLED_TRIPLING.md) uses the ordinary crest comparison, and [PR226's fixed-base power theorem](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/FIXED_BASE_DYADIC_POWERS_AND_FERMAT_COFACTORS.md) uses a normalized odd part and a positive standard-cycle shadow. The [2026-11-22 merger review](https://github.com/GettysburgResearch/collatz/blob/2eb1006fba0128006f09fa4279202334f61a233a/reports/2026-11-22-global-synthesis/MERGER_REVIEW.md) also uses the index \(1+2\cdot3^m\), there for the immediate power-of-four predecessor \((4^k-1)/3\). Here the two pilots synchronize their grades after unequal arrival times, the last three ticks work on a full low residue, and an explicit quartic in every odd base supplies that residue pointwise. Coverage of every exponent in the canonical family is open. [Exact integer replay](check_odd_base_quartics.py)
