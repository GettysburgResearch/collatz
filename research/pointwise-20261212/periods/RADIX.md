# Digits at the first break in a repeated parity pattern

**PROPOSED elementary theorem and written proof.** Let
\(T(x)=(3^{x\bmod 2}x+(x\bmod 2))/2\). Suppose n consecutive
parities of a positive orbit agree with a periodic word of period p,
and the next parity disagrees. Let z be the state with that first
disagreeing parity and let N be the number of ones in the n matching
letters.

For any fixed \(0<\theta<1\), if \(p\le N^\theta\) and N is large,
the N low **base-six digits of z** cannot be partitioned into fewer than
\[
                         c_\theta(\log N)^2                          \tag{1}
\]
intervals with periods at most \(N^\theta\). The periods and words
can be chosen afresh on each interval. A final partial period is allowed.
There is no condition on the size of the state entering the pattern.
For example, if a string of N odd steps ends at an even z, (1) holds.
This gives the same lower bound on both digit changes and nonzero
digits up to absolute factors, by using constant runs or splitting
off nonzero digits individually.

We give the arithmetic argument first. We use the simultaneous
sampling idea of
[SAMPLES §3](https://github.com/GettysburgResearch/collatz/blob/86977125469c44fcb86f37608e452000ebcfc41f/research/coordinates-20261212/horizon/SAMPLES.md).
The new step uses an auxiliary polynomial in the block base and the
value of the digit series. A factor of the denominator forces the
highest row of this polynomial to vanish one coefficient at a time.
It works with signed coefficients of subexponential size.

## 1. Two unequal factors in the base

Write \(b=qr\), with **coprime integers \(q>r>1\)**. Fix a prime
\(\ell\mid r\), and \(0<\delta<1\). Use base-two logarithms. Suppose
integers \(a_0,\ldots,a_{N-1}\) and z satisfy
\[
 \begin{split}
 q^N\mid z,\qquad &v_\ell(z)\le N^\delta,\qquad
 z\equiv\sum_{i=0}^{N-1} a_i b^i\pmod {b^N},\\
 &|a_i|\le 2^{N^\delta}.
 \end{split}                                                       \tag{2}
\]
Then
\[
                \#\{i:a_i\ne0\}\gg_{b,\delta}(\log N)^2.            \tag{3}
\]
This includes, for example, the nonzero decimal digits of \(5^N\).
The asymmetry matters. The choice \(q=2,r=5\) for \(2^N\) in base
ten does not satisfy the condition.

Choose constants as follows, in the indicated order.

1. Write \(u=\log r/\log q<1\), choose \(u<\alpha<1\), and fix
   an integer H so large that
   \[
        (1+u)\alpha+Hu<\chi<(H+1)\alpha                              \tag{4}
   \]
   for some fixed \(\chi\). This is possible since \(\alpha>u\).
2. Set \(\lambda=1/2\). Take \(\kappa>0\) so small that \(3\kappa<1\)
   and
   \[
      (\lambda+4\kappa H\log b)\chi<\lambda(H+1)\alpha.
   \]
   Fix \(C>4(1+\chi)\).
3. Choose \(\delta<\beta<1\) and \(0<\tau<1/3\) with
   \(\beta(1-\tau)>\delta\). All subsequent estimates are uniform
   for \(N^\beta\le S\le N/C\).

We claim that each interval \([S/2,CS)\) contains at least
\(c\log S\) nonzero coefficient positions, for a sufficiently small
fixed \(c>0\). Suppose otherwise.

### A simultaneous block length

There is an integer L with
\[
 S^{1-\tau}\le L\le S^{1-\tau/4},\qquad
                 \|i/L\|<\kappa/2                                 \tag{5}
\]
at all the indicated nonzero positions. Indeed, with \(k<c\log S\)
such positions, apply Dirichlet pigeonholing to the k numbers
\(i/S^{1-\tau/3}\) with fixed integer grid size \(J>4/\kappa\).
Take \(1\le m\le J^k\le S^{\tau/3}\) making their multiples within
\(1/J\) of integers. Take L to be the floor of \(S^{1-\tau/3}/m\).
The rounding error in a phase is \(O_C(S^{-1+2\tau})=o(1)\).
The same choice works with no positions by taking \(m=1\).

Put
\[
 s=\lceil S/L\rceil L-\lfloor\kappa L\rfloor,\quad
 B=b^L,\quad d=\lfloor\alpha s/L\rfloor,\quad M=\lfloor\chi s/L\rfloor .
\]
Here \(s\sim S\), \(s/L\to\infty\),
\(N^\delta+\log N=o(L)\), and \([s,s+ML)\subset[S/2,CS)\).
By (5), in every L-block starting at \(s+jL\), \(0\le j<M\),
nonzero positions occur only at offsets less than \(3\kappa L\).
Define
\[
   f_j=\sum_{i=0}^{L-1} a_{s+jL+i} b^i,\qquad
   F(X)=\sum_{j=0}^{M-1}f_j X^j .
\]
Consequently \(|f_j|\le 2^{(3\kappa\log b+o(1))L}\).

### Two constraints on the same rational number

Set \(A=\sum_{i<s}a_i b^i\). By (2), \(q^s\mid A\) and
\(v_\ell(A)=v_\ell(z)\le N^\delta\) since \(s>N^\delta\).
Write the rational \(-A/b^s=U/V\) in lowest terms with \(V>0\).
Then
\[
 \begin{gathered}
 V\mid r^s,\qquad
 \max(|U|,V)\le 2^{N^\delta+1}r^s,\qquad
                   U\equiv V F(B)\pmod {q^{LM}},                    \tag{6}\\
       W^d\mid V,\qquad W=\ell^{L v_\ell(r)} .
 \end{gathered}
\]
Indeed \(q^{s+LM}\) divides \(A+b^s F(B)\), and the common
factor removed after division by \(q^s\) is coprime to q. Moreover
\(v_\ell(V)\ge s v_\ell(r)-N^\delta\ge Ld v_\ell(r)\)
because \(\alpha<1\).

### A polynomial with too many vanishing coefficients

There is a nonzero
\[
    P(X,Y)=\sum_{j=0}^{h} P_j(X)Y^j,\qquad
    h\le H,\quad P_h\ne0,\quad \deg P_j<d
\]
with integer coefficients of absolute value less than \(2^{\lambda L}\)
such that \(X^M\) divides \(P(X,F(X))\). To see this, assign to all
\(d(H+1)\) possible monomials coefficients from 0 through
\(2^{\lfloor\lambda L\rfloor}-1\). Keep only the first M coefficients
after substitution. Each is bounded in absolute value by
\[
        d(H+1) 2^{\lambda L}(1+\textstyle\sum_j |f_j|)^H
                \le 2^{(\lambda+4\kappa H\log b+o(1))L}.
\]
Thus the logarithm of the number of lists is at most
\((\lambda+4\kappa H\log b+o(1))LM\), strictly smaller than
\(\lfloor\lambda L\rfloor d(H+1)\) by the choice of \(\kappa\).
Subtract two assignments producing the same list.

By (6), the integer
\[
                      E=\sum_{j=0}^h P_j(B)U^j V^{h-j}
\]
is divisible by \(q^{LM}\). On the other hand
\[
     |E|\le 2^{(\alpha\log b+H\log r+o(1))s}<q^{LM}
\]
by (4). Hence \(E=0\). Reducing modulo V and using coprimality
gives \(W^d\mid V\mid P_h(B)\). This is impossible. Each coefficient
of \(P_h\) has magnitude less than \(2^{\lambda L}<W\). Reducing
modulo W kills its constant coefficient. Cancel B from the remaining
polynomial, losing only one factor W because \(\gcd(W,B/W)=1\).
Repeating forces all d coefficients to vanish.

This proves the interval claim. Taking S in a geometric progression
of ratio \(4C\) gives \(\gg_{b,\delta}\log N\) disjoint intervals
with \(\log S\ge\beta\log N\), proving (3).

[Radix.lean](Radix.lean) checks the last obstruction. Its inputs
include the congruence and denominator conditions in (6),
divisibility of the evaluated polynomial, the height inequality
\(|E|<q^{LM}\), and the coefficient hypotheses.
It includes homogenization, the rational-root divisibility and
the repeated coefficient elimination. The sampling, pigeonhole
construction and asymptotic inequalities are written arguments.

## 2. From sparse sums to changes of period

Suppose \(q^N\mid Dz-C_0\), \(v_\ell(Dz-C_0)\le N^\theta\) and
\(|D|,|C_0|\le 2^{O(N^\theta)}\) with \(0<\theta<1\).
Write the N low base-b digits of z in increasing place order,
including all leading zeros. Suppose they are partitioned into
k intervals, each of period \(p_j\le N^\theta\). We may assume
\(k\le(\log N)^2\). Put \(G(X)=\prod_j(1-X^{p_j})\). For a single
interval \([a,e)\) of period p its digit polynomial times \(1-X^p\)
has the form
\[
                       X^a U_0(X)-X^e U_1(X)
\]
where both polynomials have degree less than p and coefficients
in \([0,b-1]\). This follows by cancellation, including for intervals
shorter than p by padding with zeros.

It follows that \(G(b)(Dz-C_0)\) modulo \(b^N\) has a signed
expansion supported at the interval boundaries, including position
zero. The coefficients have absolute value at most
\(2^{O((k+1)N^\theta+\log(k+1))}\), by retaining each boundary
polynomial evaluated at b as one coefficient. The multiplier
\(G(b)\) is coprime to b. Apply (2)–(3) with any fixed
\(\theta<\delta<1\) to see that \(k\gg(\log N)^2\).
Reversing the order of the digits preserves periods and the count.

## 3. The break in a Collatz word

Take \(q=3,r=\ell=2\) and the pattern in (1).
The repetition defines a unique periodic rational of odd denominator
at each phase, as in [PERIODS §2](PERIODS.md). At the disagreeing
date the periodic point is \(C_0/D\), with
\(D=2^p-3^u\) for u the number of ones in one period and
\(0\le C_0\le3^p\). The same D clears the rational at the start
of the matching interval, say \(C_1/D\). If its initial integer
is x, subtraction across the n coincident branches gives
\[
                       2^n(Dz-C_0)=3^N(Dx-C_1).
\]
Thus \(3^N\mid Dz-C_0\), and \(Dz-C_0\) is **odd** by the first
parity disagreement. Section 2 gives (1).

In the other direction, at the entrance \(2^n\mid Dx-C_1\).
When \(v_3(Dx-C_1)\le n^\theta\) and \(p\le n^\theta\), using
\(q=4,r=\ell=3\) in §2 gives the same lower bound for the first
\(\lfloor n/2\rfloor\) **base-twelve** digits of x, with \(\log n\)
in place of \(\log N\). Increase \(\theta\) slightly when applying
§2 to absorb the fixed change of length scale. No automatic
smallness of this three-adic valuation is asserted.

**Limits.** A highly irregular digit expansion at a pattern break
is allowed on a positive trajectory. These bounds give neither an
upper bound on that irregularity nor a contradiction for an
unbounded orbit. An exactly periodic trajectory need never break.

**Related work.** [Radcliffe, aiXiv 2612.02954](https://aixiv.online/abs/2612.02954)
reports a bound of order \(\log N\log\log N/\log\log\log N\)
for nonzero digits in a more general setting. The proof here does
not use that proposal or the Subspace Theorem. We make no priority
claim.
