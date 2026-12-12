# How to read the one-date Lean argument

All orbits use the shortcut map. With \(\phi_j(x)=(-1)^{T^jx}\),
the target sign assertion is
\[
   \forall\epsilon>0\ \forall N\ \exists n\ge N,\quad
        \sum_{x=1}^{2^n}\frac{\phi_n(x)}{x}\ge -\epsilon n .
\]
It uses a single ordinary parity permutation at date n, including
only its first half. There is no time average in this assertion.
The proof below explains why meeting the sign bound would suffice.
The sign itself is open.

## The finite estimate

Let \(C\) be the set of positive integers missing one, and let
\(B(A,X)=\sum_{x\in A,\ x\le X}b(x)\) use the seed of HARDY.
Write \(D_x(n)=\sum_{j<n}\phi_j(x)\).
[ParityWindow](ParityWindow.lean) and [OneAverage](OneAverage.lean)
replace the displayed sum with
\[
          F(X,n)=\sum_{x\le X} b(x) D_x(n)
\]
up to \(O_X(1)+4\eta n\) for a cutoff X large enough for the
high-source tolerance \(\eta\). The error estimate holds for
**all** sufficiently large X, with an additive constant allowed
to depend on X.

In [Fate](Fate.lean) two starts have the same key when their
orbits intersect. Meeting is allowed at unequal times. The key
is the least natural number meeting the start, positive on
positive inputs. Replacing \(D_x(n)\) by its value at the key
costs \(O_x(1)\), by dropping finite prefixes of the two orbits.
For a key k reaching one the resulting sum is bounded. For a key
missing one it satisfies
\[
                  -n\le D_k(n)\le (8k-n)/7.
\]
Indeed \(16 T(x)^4\le 2^{7(x\bmod2)}x^4\) away from one,
and the endpoint is at least one. This proof works whether a
nonstandard component escapes or ends in an additional cycle.

The sign of the **individual** b terms is important. Let \(A_X\)
be the union of every key class for which the total signed
coefficient through X is negative. For all n,
\[
       F(X,n)\le O_X(1) -
           n\left(\tfrac17 B(C,X)+ B(A_X,X)\right).
\]
To see this, use the favorable upper sign bound for nonnegative
classes and use the trivial lower bound \(-n\) for a negative
class. The extra subtraction of its negative share in C only
weakens the bound. By [Charge](Charge.lean), positive lower
density and Tail give \(B(C,X)\ge d>0\) for all sufficiently
large X when C is nonempty. The same result applied to \(A_X\)
and two uses of Tail give \(B(A_X,X)\ge-2\eta\), including
the empty class. Here \(A_X\) changes with X. It is essential
that Tail allow arbitrary terminal subsets at the given tolerance.
Taking \(\eta=d/100\) leaves a strictly negative linear bound
in n. If C is empty, \(F(X,n)\) is bounded for every fixed X
and one may take \(\eta\) arbitrarily small.

This proof of the scalar reduction is independent of the
moving-window limit in [ONECLOCK](ONECLOCK.md).


## Exactly what the formal statements assume

[CertifiedReduction.lean](CertifiedReduction.lean) displays the full
finite sum and both quantifiers on the right of the equivalence.
Both its statements use the following **two explicit hypotheses**.
The derivations of these hypotheses here are written arguments using
earlier results. Neither hypothesis has been added as a Lean axiom.

1. [HighSources.Progression](HighSources.lean) is an unweighted
   comparison on each initial segment of an octave. Put \(L=2^j\).
   For \(1\le j\le 3n\), \(L\le m\le2L\), and any finite set S,
   \[
      \left|\sum_{L<x\le m}
        (3\mathbf1_{x\equiv 2\bmod 3}-1)\mathbf1_{T^n x\in S}\right|
         \le \frac{CL}{j(j+1)}.
   \]
   To deduce this from [PR225, local progression laws, (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md),
   write \(H=m-L\). For \(H<\sqrt L\), use the trivial \(2H\)
   estimate. Otherwise compare the population on the interval with
   the class 2 modulo 3, with exponent 2 in the logarithmic error.
   The date condition follows from
   \(\lfloor(\log_2 H)/4\rfloor\le j/4\le n\).
   Multiplying by H costs at most an additional two in the numerator
   because the number in the class differs from \(H/3\) by less than
   one, with \(|3\,\#\text{class}-H|\le 2\). Absorb bounded j in C.
   The formal proof uses the exact discrepancy at all intermediate m
   to perform partial summation. The estimate on the error in
   replacing \(2xb(x)\) by the trit test is \(3/L\).
   The resulting bound on twice the absolute signed mass on the
   segment is \((C+6)(1/j-1/(j+1))\). Telescoping and taking
   differences gives the full moving-cutoff estimate Tail.

2. [Visits.FloorInput](Visits.lean) asks that for each fixed positive
   odd \(y\) prime to three, at least \(d_y m\) starts through m
   reach y within m steps, for some \(d_y>0\) and all sufficiently
   large m. Only the unrestricted first-arrival input of
   [FLOOR §1](../arrival/FLOOR.md#1-the-problem-with-applying-a-qualitative-comparison-directly)
   is needed. For completeness take \(B=m/(2y)\), take every
   integer r within \(\sqrt{\log B}\) of \(\log B/\log(4/3)\),
   and for each r take the unique integer s with
   \(B\le 2^s/3^r<2B\). The clocks satisfy
   \(s=2r+O(\sqrt r)=O(\log m)\). This gives
   \(\gg B/\sqrt{\log B}\) starts per r strictly below m,
   with first arrival at y after s steps and r odd departures.
   The sets are disjoint because the first-arrival clock and the
   odd count are unique. Summing proves the claimed bound, including
   the time cutoff. Compare [RELATIVE §1](../ramanujan/RELATIVE.md).
   The formal proof finds an odd ternary unit in any nonempty
   invariant class and includes the visiting set in the class.

[OneClock.lean](OneClock.lean) proves the equivalence from Tail and
DensityInput, and the files above prove the two reductions to those
inputs. The coefficient version uses the same hypotheses. The
unproved sign assertion on the right remains the substantive missing
step even accepting both written inputs.

