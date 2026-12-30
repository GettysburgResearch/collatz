# Testing ordinary convergence on short segments of powers of two

**Explore · PROPOSED · source-qualified.** We apply
[Ordinary (O2)](Ordinary.md) to **ordinary integer inputs**
given by representatives. There is no division by the
ternary modulus before taking Collatz steps here.

## 1. Arbitrary segments and initial units

Let $Q=3^d$, $3\nmid A$, and $p_s=[2^s A]_d\in(0,Q)$.
Average over any interval of $H\ge Q^\delta$ consecutive
exponents s, for **any fixed** $\delta>0$. Take T as
in Ordinary. Uniformly in the segment and A,

* The distribution of the component of $p_s$ converges
  in total variation to the ordinary component law.
* The proportion visiting 1 by date $\lfloor5\log_2 Q\rfloor$
  tends to the ordinary density $d_1$ of the basin of 1.

Thus it would suffice to check convergence by this explicit
date for a proportion tending to one along **one sequence**
of such segments with $d\to\infty$. Conversely if any
ordinary start fails, every sufficiently large such segment
has a fixed positive fraction of actual failures, uniformly.
Neither conclusion gives a value for $d_1$. The assertion
uses the component density inputs of [Components](Components.md)
and the grade estimate [PR 246, Diagonal (8)][diag].

There is a finite comparison underlying both assertions.
Choose a nonnegative integer B, possibly changing with d,
and use the input $x=B+p_s$. For some fixed $\kappa>0$
depending on $\delta$, at the date $t_*$ of Ordinary with
$N=Q$, the law of **both** grade and state differs from
that for x uniform in $(B,B+Q]$ by $O_\delta(d^{-1/2})$
in sum norm. This also compares the entire later trajectory.

## 2. Removing a low conductor

With s sampled as above, the maximal additive character
discrepancy of $p_s$ from uniform **units** is $O(Q^{-c})$
for some $c=c_\delta>0$, by [PowerGrid §2](PowerGrid.md)
without conditioning. For precision, reduce $\delta$ below
one. At conductor $3^q$ with $q\ge\delta d/2$ use (G2),
where the uniform-unit average vanishes for $q\ge2$.
At smaller conductors remove complete periods of length
$2\cdot3^{q-1}$, and use their length divided by H for
the remaining discrepancy up to a factor two.

Add an independent uniform shift in $\{0,1,2\}$ modulo
Q using representatives in $[1,Q]$. This takes uniform
units to uniform residues and cannot increase the discrepancy
at any frequency. Hence (O1) holds for these shifted
representatives plus B, with some fixed $\kappa>0$.
Choose $\kappa<\min(1/10,c/2)$. Apply (O2).

For the unshifted samples, the probability of the top two
residues is $O(Q^{-c}+1/Q)$ by Fourier inversion of their
indicators. Off them we need only compare an integer with its
translate by one or two. The law of $B+p_s\bmod2^l$ is
within $O(2^l((1+d)Q^{-c}+1/Q))$ of uniform in sum norm.
Indeed uniform units in the interval have residue error
$O(1/Q)$ per binary class by counting. Each binary character
restricted to this interval has Fourier absolute sum $O(1+d)$
on the Q-group, by the geometric sum. Invert on the binary
group. Take $l=\lfloor\kappa\log_2 Q\rfloor$.

By [PR 248, Pair (P)][pair], for each of these two translations
the states and grades agree by time l except on an event
of probability $O_\delta(d^{-1/2})$. This uses only the
initial l bits, because a change by $k2^l$ preserves both
grade paths and translates both final states by the same
amount when their grades agree. Equal states and grades
persist. This proves the finite comparison, including its
uniformity in B. In particular one cannot infer it merely
from the number of distinct exponents used.

## 3. Returning to the standard basin

Take $B=0$. Any component indicator is invariant under
the common future, so the first conclusion follows by
the existence of component densities summing to one.
For the second conclusion it suffices to see
that the uniform probability of a first hit by
$\lfloor5\log_2 Q\rfloor-1$ tends to $d_1$.
Indeed the desired test at date $\lfloor5\log_2 Q\rfloor$
is bounded below by cycle membership at the preceding date
and above by cycle membership at the given date, both
after $t_*$.

Every start above four that reaches one first passes
through four. In a band $[X,4X)$ almost all such successes,
in the sense of excluding $o(X)$ integers in total, first
visit four at grade
$q=(1/(2\lambda)+o(1))\log_2 X$ by Diagonal (8).
Here $\lambda=1-\tfrac12\log_2 3$. The elapsed time t
to that visit satisfies
$$
              t=\log_2 x+q\log_2 3+O(1)
$$
by the simple-path correction bound of
[Third](../critique/Third.md), so $t/\log_2 X\to1/\lambda<5$
in the same sense. Two more steps suffice. Exhaust $[1,Q]$
by a fixed number of such bands followed by a remainder
of arbitrarily small relative size. This proves the assertion.
The number 5 can be replaced by any fixed number above
$1/\lambda$. There is no asserted rate of convergence to
$d_1$ here.

For a possible way to remove the choice of samples, see
[Separation](Separation.md).

[diag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
