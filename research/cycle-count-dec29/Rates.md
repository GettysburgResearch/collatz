# Refined scale and orbit exponents

**PROPOSED, written proof.** Combine the block lemma of
[Variance](Variance.md) with the arguments in this folder.
The following table records both versions so that the refinement
can be checked separately. All estimates are asymptotic with the
same quantifiers as in the linked notes.

| Quantity | Baseline | With Variance |
|---|---|---|
| [Scales](Scales.md) exceptional count | $O(d^{14})$ | $O(d^{11})$ |
| [Positive](Positive.md) and [Signed](Signed.md) exceptional count | $O(d^{12})$ | $O(d^9)$ |
| [Orbits](Orbits.md) arbitrary-period piece count on escape | $\gg (\delta\log F)^{15/14}$ | $\gg (\delta\log F)^{12/11}$ |
| Positive cycle local minima, least period $P$ | $\gg(\log P)^{13/12}$ | $\gg(\log P)^{10/9}$ |
| Period upper bound at $m$ local minima | $\exp(O(m^{12/13}))$ | $\exp(O(m^{9/10}))$ |
| Parity switches on escape | $\gg(\log F)^{13/12}$ | $\gg(\log F)^{10/9}$ |
| [Fourier](Fourier.md) exponent on $\log n$, with cited analytic inputs | $2+1/12$ | $2+1/9$ |

## Parameter changes

Write $d$ for the common dimension bound and $l_h$ for the actual
dimension in block $h$. The inequality $Q_h\ge100l_h^3N_h^2$
still holds. By Variance the per-block variance is at most
$C d^4 L^2$ also when $l_h<d$. All other features used by
[Polynomial §§2–3](Polynomial.md) are unchanged.
Hence the Chebyshev charge at each place is now $O(d^4/(g^2t))$.
Use $t=\lceil C_3 d^4/g^2\rceil$ blocks with $C_3$ a sufficiently
large constant. In Scales this gives $t\ll d^{10}$ and in Positive
and Signed it gives $t\ll_\delta d^8$. The grid inequality (3)
still needs only
$\log M_1 > C(d+t\log(t/\epsilon))$ with the old
$\epsilon=g/(10^6d2^d)$. Its cost and the greedy selection both
give $O(dt)$ dyadic positions. This proves the new exceptional counts.

In Orbits take $d$ a small constant times $(\delta J)^{1/11}$.
In Positive §4 use $d$ a small constant times $(\log P)^{1/9}$
for cycles or $(\log F)^{1/9}$ for escapes.
Finally in Fourier §2 use $K$ a small constant times
$(\log n)^{1/9}$, keeping $B=c_4K$. All auxiliary conditions there
compare a positive power of $n$ with powers of $\log n$ and
continue to hold. These substitutions give the remaining estimates.
No numerical constants or claims of optimality are intended.
