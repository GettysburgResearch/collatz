# Independent review of the quarter test

**Review pin.** PR 267, **6d0db1bb1c3b8db2a51d13fdadf0c7678dc1c70c**,
`research/gln-collatz-20261229/cutoff/Quarters.md`,
blob `295cbadeade04bd9bbbbcb3a900518e3da55a91d`,
(1)–(5) and the two Pareto criteria. Verdict **VERIFIED** for
these statements. For the stationary-law extension the same
calculation works conditional on the stated density properties
and independence. No review of those prior density theorems or
of the required upper bound is implied here.

## Inversion at both ends

Use the notation in the pinned note. The new expansion after
removing the outer two bits is an independent fair-bit sequence
through its $k=m-e-h$ ones. Even when both removed bits are ones,
$k\ge1$. Write $A=3^j$, $B=3^h e+2h$, $j=e+h$. The event at
$y=q+n$ is then equivalent to the inner event at
$w=(4y-B)/A$ with width $4d/A$ since the outer map is
$(Au+B)/4$. The congruence implies $A\mid4y-B$ and the remaining
unit condition rules out $w=0$. Inner positivity and $4d/A\le1/2$
rule out negative integers. Each $w$ gives just one fractional
site for the fixed outer bits. The sites for a given residue
are disjoint at this width.

At each inverse gap $G$, the trit test implies the next value
$(2^G w-1)/3$ is integral, positive and odd. In forward order
all intermediate odd values require the full valuation, except
at the very last target $w$ which can be even. In particular
the unused halvings are $0\le r<g_{k-1}(v)$, strictly less
because $G$ is positive. This gives $w=2^r S^k v$ and the full
scale $3^j2^r\lambda_k(v)/4$. The probability of the combined
word is that scale divided by $3^m$. The normalized probability
integral thus has exactly the factor in (3).

The residues of $w=0,1,2,3\bmod4$ force $e=1,0,1,0$
respectively. The odd intermediate numerator $a=3^e w+e$ is
unchanged modulo four on replacing it by $3a+2$. Hence both
choices of $h$ give quarter $3/4$ precisely for $w=2,3\bmod4$.
When $r=0$, this selects $g_k=1$ with $k=m,m-1$. When $r>0$,
it selects only $r=1$ with $g_{k-1}\ge2$ and $k=m-1,m-2$.
This explains the four separate dates in (4). Omitting the
even sites would spoil the constant.

## Averaging and the Fourier sign

For each fixed odd $v$, escaping gives $\lambda_k\to\infty$
by simple-path reciprocal packing. Eventual periodicity gives
exponential decay of the product with rate $3/4$ on the standard
cycle and at least $27/28$ on any other. Hence at the chosen
widths the integrands average to $f(v)$ on the specified family
and zero off it. For the off-family conclusion the last valuation
is eventually bounded and the averaged integral on an interval
of length tending to infinity tends to zero. The number of
terms per $v$ through date $N$ is at most $2\sum_{i<N}g_i(v)$
even if $g_N/N$ has no limit. The multiplication formula bounds
the average by a constant times $1+\log v$, and each integral
is $O(v^{-2})$. This gives a summable majorant for taking the
limits, including the upper limit in (1). For (4), summing
each of the four bounded indicators over shifted ranges costs
only a bounded number of endpoint indicators. Smoothing by
the normalized bump changes neither limit nor these bounds.

Write $M=3^m$ and choose an integer representative $Y$ of
$Z_m\bmod M$. For an eligible quarter site,
$4(y-Y)=M b$ with $b\equiv 4q(-1)^m\bmod4$.
The two centers on the circle are thus $(-1)^m q$.
At frequency $k$, the phase of the difference is
$$
 e(-3(-1)^m k/4)-e(-(-1)^m k/4)=2i(-1)^m\chi_4(k).
$$
The positive-frequency term carries
$\Phi_m(k)\widehat\psi(kd_m/M)$. Adding its complex conjugate
therefore gives the factor $-4(-1)^m$ in (5). Quadratic decay
of the bump transform suffices at fixed $m$. It furnishes no
uniform control as $M/d_m$ grows.

## Bounded replay

At the same PR and head,
`research/gln-collatz-20261229/cutoff/check_quarters.py`,
blob `5df7ad0fdf67c97387748d7e01b47e9c4a8c35fe`,
functions `direct`, `split`, `check`, ran with `python3 -B`.
The comparison reported 313 quarter word matches through bit
15, together with the full-count and Pareto factor checks.
The all-length reasoning above is separate.
