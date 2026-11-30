# Square compatibility forces full positive Collatz convergence

**Written theorem, with an exact finite arithmetic kernel and an earlier checked descent input.** Write \(T(n)=n/2\) for even \(n\) and \(T(n)=(3n+1)/2\) for odd \(n\). Write \(B_1=\{n>0:T^j n=1\text{ for some }j\}\). The following are equivalent:

1. Every positive integer reaches one.
2. For every positive integer \(n\), \(n\in B_1\) if and only if \(n^2\in B_1\).
3. For each positive \(n\) in the following three families, \(n\in B_1\) if and only if \(n^2\in B_1\):
\[
   n=243(2h+1),\qquad n=67+2^{20}h,\qquad n=3(67+2^{20}h),
                 \qquad h=0,1,2,\ldots .                              \tag{1}
\]

Equivalently, one may ask for eventual merging of \(n,n^2\) at independent clocks, on all inputs or just (1). Indeed merging implies equality of the basin-of-one indicators, and full convergence implies merging. The nontrivial implication is from square compatibility to convergence. The bounded-gap multiplicative configurations obtained earlier do not prove compatibility on (1).

## A polynomial identity on an entire progression

Let \(f\) be *any* function constant on positive shortcut edges, and put \(J(s)=f(1+s)\). The unconditional two-step identity \(T^2(1+4h)=1+3h\) gives \(J(4h)=J(3h)\). At the four bases below the displayed data are exact; clocks count shortcut steps and grades count odd departures.

| Base | Clock | Grade | Endpoint |
| ---: | ---: | ---: | ---: |
| \(67\) | 19 | 8 | 1 |
| \(201\) | 14 | 4 | 1 |
| \(4489=67^2\) | 13 | 7 | 1199 |
| \(40401=201^2\) | 13 | 5 | 1199 |

For \(z=67+2^{20}h\), its square differs from \(67^2\) by a multiple of \(2^{13}\). The standard prefix lift \(T^t(r+2^t b)=T^t r+3^{Q_t(r)}b\) gives
\[
  T^{13}(z^2)=1199+3^7\,{z^2-67^2\over2^{13}}
             =T^{13}((3z)^2),
\]
since the upper square's difference from \(201^2\) is nine times as large. The square assumptions at \(z,3z\) therefore imply \(f(z)=f(3z)\). On these same linear starts the two other lifts give
\[
 T^{19}(z)=1+2\cdot3^8h,\qquad
 T^{14}(3z)=1+2^6\cdot3^5h .
\]
Three uses of \(J(4h)=J(3h)\) change the second offset \(2^6 3^5h\) into \(3^8h\). Consequently
\[
                         J(2\cdot3^8h)=J(3^8h)\quad(h\ge0).           \tag{2}
\]

## The exact guarded tripling test

For every odd \(x\) divisible by \(3^7\), ordinary invariance gives \(f(x)=J(3x)\) and \(f(3x)=J(9x)\), since doubling preserves the mark. Applying (2) at \(3x\) and \(6x\), followed by the two-step identity at \(3x\), gives
\[
               J(3x)=J(6x)=J(12x)=J(9x).
\]
Thus \(f(x)=f(3x)\) for **all** these \(x\). If \(n\) is any odd multiple of \(243=3^5\), then \(n^2\) and \(3n^2\) are odd multiples of \(3^7\). The assumptions at \(n,3n\) are available from the first family of (1), and give
\[
       f(n)=f(n^2)=f(3n^2)=f(9n^2)=f((3n)^2)=f(3n).                 \tag{3}
\]
The old all-odd-multiples-of-243 tripling criterion now forces \(f\) constant on the positive integers. Its stabilized-label proof uses only equalities of labels, a CRT lift, and a finite affine descent. It therefore applies to the binary label \(1_{B_1}\) as well as to full component labels. For this binary label \(f(1)=1\), proving universal convergence. [PR146, stabilized core descent and exact verifier](https://github.com/GettysburgResearch/collatz/blob/6863d298187af8b2619efbf78cc4b0aa8e627393/research/upper-bit-mergers/STABILIZED_CORE_DESCENT.md)

[SquareCompatibility.lean](SquareCompatibility.lean) checks the four numeric segments, the symbolic square collision for every parameter, (2), and (3) for an arbitrary invariant label and exactly the three square-test hypotheses in (1). Local Lean 4.36.0 evaluation of the numeric lemma reports no axioms, and the final guarded-tripling theorem reports only propext, Classical.choice, and Quot.sound. The subsequent application of the previously checked PR146 descent is a written composition. The archived PR146 calculation covers 283 residue classes, with largest modulus 41,472 and a single boundary input, 1. The new finite data above are the four native segments and their symbolic lifts over the *entire* parameter family; they contain no numerical assertion about convergence beyond those four checked starts. The universal square-compatibility assumption is open. If any positive source misses one, (1) contains an actual \(n\) for which exactly one of \(n,n^2\) reaches one.
