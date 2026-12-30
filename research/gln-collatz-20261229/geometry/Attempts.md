# Further paths and failure modes

**Explore · working notes.** These ideas were tried or set aside
during the independent geometry pass. They are not additional
inputs to the proofs.

## A synchronous shortcut without a run of two even steps

The local replacement $100\to001$ in [Forecast](Forecast.md)
needs two consecutive even departures. Inverse odd words allow
longer replacements without this restriction. These two
gap words are read in inverse order from a common odd terminal $y$.

```text
A = (1,2,2,2,2,2,2,2,2,1,1,2,1,2,1,2,1,2,1,2,1,1)
B = (3,3,2,1,1,4,2,2,1,1,1,1,1,1,1,1,1,1,1,1,1,4)
```

Both have length 22 and total 35. From a legal terminal the
launches have the form $(2^{35}y-D)/3^{22}$, with
$$
           D_A=127025778097,\qquad D_B=189787897315,
                     \qquad D_B-D_A=2\cdot3^{22}.
$$
For a direct check start at $D=0,v=1$ and update
$(D,v)\gets(2^aD+v,3v)$ at each gap $a$.
If $A$ is legal then $B$ is legal too. Indeed divisibility
at depth 22 implies it at each earlier depth by undoing the
later powers of two modulo the smaller powers of three.
Each permitted inverse preserves positivity and oddness.
Thus the other launch is smaller by two, at equal odd and
shortcut clocks. No shortest-word assertion is intended.

A search state uses the difference $d$ of accumulated gap
sums (second minus first) and
$u=2^{\max(-d,0)}x'-2^{\max(d,0)}x$ for the two current
inverse values. After gaps $(a,b)$ set $d'=d+b-a$ and
$$
 u'=\frac{2^{b+\max(-d',0)-\max(-d,0)}u+
                2^{\max(d',0)}-2^{\max(-d',0)}}{3}.
$$
Keep integral transitions from $(0,0)$ and seek a negative
terminal $u$ at $d=0$. This finds candidate relations. Verify
them separately by the integer intercepts as above. One
relation cannot force occurrence in a putative orbit. In
particular positive entropy does not imply occurrence of any
prescribed word.

## Positivity that does not iterate

For $s>0$ the Hankel matrix $T(i+j)^{-s}$ on positive indices
is positive semidefinite, with $T$ the Collatz shortcut.
Use the integral for $n^{-s}$ on $t>0$ with common density
$t^{s-1}/\Gamma(s)$. The even input uses $e^{-nt/2}$,
the odd input uses $3^{-s}e^{-t/6}e^{-nt/2}$ by rescaling.
These are the moments of the two points $\pm e^{-t/2}$
with weights $(1\pm3^{-s}e^{-t/6})/2$ under that density.
At the second iterate the vector for $z-z^3$ gives the
quadratic form $2^{-s}-2+5^{-s}<0$, since
$T^2(2)=2,T^2(4)=1,T^2(6)=5$. Applying this positivity
inductively to the iterates fails.

## What the trit discrepancy bounds still leave open

* In [TritBoundary](TritBoundary.md) the allowed negative
  background in $3^m d_m$ is polynomial in the depth.
  Bounds for bounded densities miss ordinary atoms. In
  particular the finite linear programs there have flat
  early optima. An upper at the critical ordinary scale
  would have to eliminate those atoms while allowing the
  signed background.
* In [Green](Green.md) a fixed component with minimum $M$
  forces a positive mass of order at least $1/M$.
  The available cancellation on ordinary octaves above
  $M$ gives $O_A((\log M)^{-A})$ for every fixed $A$.
  This is compatible with the forced discrepancy. Increasing
  $A$ after seeing $M$ would require control of the constants.
* [Average](Average.md) uses a moving clock to make every
  inverse step transversely positive on average. Replacing
  that clock by $B_n$ changes the subtracted term in (67)
  into a single terminal gap, which can be arbitrarily large.
  [Raw](Raw.md) handles the original clock by paying for
  two adjacent trit columns. [Bands](Bands.md) uses a
  different weight on the escape side. It remains interesting
  to recover the single signed trit $\chi(x)/x$ in one
  raw clock without either modification on arbitrary escapes.
* For a possible approach to the last question take limiting
  clocks $B_{n+t}(x)-B_n(M)$ along selected dates. At fixed
  $t$ the least representatives in the finite labels have a
  summable reciprocal bound by the argument of [Phases §2](Phases.md).
  On cycles one can sum over all phases since the list is
  finite. On escapes the profiles could vary indefinitely.
  Passing to a stationary distribution by averaging dates does
  not give summability over all past dates, and boundedness
  at each date separately cannot replace the small operator
  norm required in Phases §4.
* For the signed transfer resolvent, positive $x^{-2}$-size
  affine errors may look small enough to iterate. At a
  single ordinary endpoint, however, a legitimate inverse
  word with a small source can retain a large part of the
  operator value. Estimates averaged over a full ternary
  period miss it. Shifting an endpoint to the sibling
  $64y+21$ while preserving a whole inverse word has an
  explicit cost already given in
  [PR 180, Universal Source](https://github.com/GettysburgResearch/collatz/blob/7cfd911d35382d9d3bc988060ba88ade78a4267e/research/central-step-20261122/UNIVERSAL_SOURCE.md).
  A useful comparison would have to change the word.

## Other quantitative directions

1. In [ReverseGaps](ReverseGaps.md), taking the actual
   conditional law for the residual part of a gap was
   important. Making it depend freely on data in other blocks
   would invalidate the product-reference chain rule.
   Conditioning the trit estimate on already-read residual
   letters can reveal further digits of the fresh uniform
   variable. The resulting information cost cannot be
   dropped from (51).
2. A possible extension of the block pressure method is to
   use a convolution norm as a starting cost in
   [PR 264, Cubes](https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Cubes.md).
   For a set of offsets $A$ and exponents $b<q$, write
   $p=1/b-1/q$. The candidate cost in bits is
   $p\log_2|A|+\log_2\|\mathbf1_A*\|_{b\to q}$, with
   counting norms modulo $3^m$ and multiplicity for
   collisions. It comes from the replacement calculation of
   ReverseGaps with a uniform reference on the offsets.
   The general recursion and optimal norm bounds have not
   been established here. For three choices of height, the
   bottom and top heights can first agree modulo 3, losing
   the two-point estimate. The other pass on
   [Calendar](../intersections/Calendar.md) makes progress
   by a different counting method.
3. For the small signed orbit in
   [PR 266, Semigroup](https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-cycles/Semigroup.md),
   the rounded map $u\mapsto\lfloor3u/2^g+1/2\rfloor$
   has average rounding error $2^{-g-1}$ over a full
   period. This positive average does not certify the
   average after many compositions. An initially complete
   binary residue interval can have strongly nonuniform
   images when later divisors are used.
4. The terminal word test [Bands](Bands.md) suggests using
   the exponential moments of the total clock. A power
   bound on those moments for every finite start can
   implicitly impose a bound on stopping times even in a
   world where all starts converge. The sign and the
   order of the Abel and time limits in [Raw](Raw.md)
   are therefore material.

## A possible comparison at the fixed witness in Bands

On an escaping odd launch $x\equiv2\pmod3$, put
$y=(2x-1)/3$. At any $n\ge1$ for which $g(S^{n-1}x)=1$,
the clocks of $x$ and $y$ agree at date $n$, since
$B_n(y)=1+B_{n-1}(x)$. If $x\equiv5\pmod9$, then
$y\equiv0\pmod3$ and the two terms have opposite signs.
In the limit $H(y)=2H(x)/3$, so the smaller launch has
larger absolute weight. Thus that pair alone eventually
contributes negatively to its common lower-band entry.
One can repeat this along runs of gap one. The frequency
of gap one on an escape has lower limit at least
$2-\log_2 3$ by its total-clock bound. This does not suffice
to negate the positive upper-density witness of
[Bands §3](Bands.md). The favorable dates could miss the
witness dates, its residue modulo 9 need not be 5, and
the same column may contain many other launches. A useful
comparison would have to address all three issues.
