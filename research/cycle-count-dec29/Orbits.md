# Consequences for a positive orbit

**PROPOSED, written proof.** For the ordinary positive shortcut
$T(2x)=x$, $T(2x+1)=3x+2$, let $b_i=T^ix\bmod 2$. Logs are binary.
We apply [Scales](Scales.md) to the periodic pieces of
[PR 250, Orbit][orbit]. The deduction is given here to specify
the precise quantifiers. The external arithmetic input for cycles
is a fixed logarithmic form estimate, specified in §3.

* A positive cycle of **least** shortcut period $P$ with $m$ local
  minima satisfies
  $$
                 m\gg(\log P)^{15/14},
          \qquad P\le \exp(O(m^{14/15})).
  $$
* On any fixed positive trajectory escaping to infinity, for each fixed
  $0<\delta<1$ and all sufficiently large $F$,
  $$
     \min_{1\le p\le F^{1-\delta}}
       \#\{0\le i<F-p: b_i\ne b_{i+p}\}
                          \gg(\delta\log F)^{15/14}.
  $$
  The threshold can depend on $x,\delta$, and the implied constant
  is absolute.
* More generally, the lower bound in §2 holds for a finite **simple**
  trajectory, with the dependence on the input length given there.
  A decomposition into short-period pieces can change both the period
  and the repeated word between pieces.

These bounds are consistent with both nontrivial cycles and escape.
In particular they do not show that a finite prescribed set of
launches contains every possible cycle.

## 1. A single dyadic interval

Take $d$ sufficiently large and $M$ a power of two. We claim that if

* $1\le y\le 2^{3M/4}$ and $y,Ty,\ldots,T^M y$ are distinct,
* the first $M$ parities split into at most $d$ nonempty pieces
  each having a period at most $M/(10^6d^3)$,

then $M$ is one of the $O(d^{14})$ exceptional powers in Scales.
Here a period is at most the length of the piece and compares all
internal pairs at that distance. The conclusion holds for the
**union** over starts and decompositions.

A piece meets the last tenth of the interval in at least $M/(16d)$
positions by averaging. Truncate at the end of that piece at date
$n$, so $9M/10\le n\le M$. Keep the pieces $w_1,\ldots,w_l$ up to
that date. Write $t_i$ for the end date of $w_i$, $Q_i$ for the
number of ones through $w_i$, and $q=Q_l$.

For a word $w$ write $F_w$ for the composition of its specified
rational affine branches, whether or not physically followed from
another input. For a nonempty initial period $u_i$ of length $p_i$
of $w_i$, let $a_i$ be its unique rational fixed point and $e_i$ the
image of $a_i$ under the terminal partial copy of $u_i$.
Thus $F_{w_i}(a_i)=e_i$. The fixed point exists as
$2^{p_i}-3^{\#1(u_i)}\ne0$. All reduced numerators and denominators
of $a_i,e_i$ have magnitudes at most $2^{10p_i}$. Indeed the
integer coefficients of $2^{|u|}F_u$ are bounded by $4^{|u|}$ by
induction, giving this bound from the fixed point formula and one
more partial copy.

Let $D$ be the product of the positive denominators. Propagating
differences from these reference points gives the integer identity
$$
 2^n D(T^n y-e_l)
  =3^q D(y-a_1)
     +\sum_{i=1}^{l-1}2^{t_i}3^{q-Q_i}D(e_i-a_{i+1}).             \tag{1}
$$
If the left side vanished, injectivity of $F_{w_l}$ would force
entry to that piece at $a_l$, so its first $p_l$ physical steps
would be a return. This contradicts distinctness.

With $p_*=\max_i p_i$, the internal coefficients in (1) have absolute
value at most $2^{100d p_*}$, and the first at most
$2^{3M/4+100d p_*}$. All $t_i$ in the sum are at most
$n-M/(16d)$. Pad with zero coefficients to exactly $d$ terms using
$t_i=b_i'=0$ for any dummy exponents. The hypotheses of Gap (1)
follow, since $100d p_*\le M/(10^4d^2)$. Include the few small sizes
below $2^{d^2}$ in the exceptional count, as in Scales.

## 2. Many disjoint intervals

Suppose $x,Tx,\ldots,T^{2^J}x$ are distinct. Let $p\ge1$ be integral and
$$
  j_0=\left\lceil\max\{\log(10^6d^3p),\ \log(8\log(x+1))\}\right\rceil .
$$
For $j_0\le j<J$, take $M=2^j$. The launch $y=T^M x$ satisfies
$$
        \log(y+1)\le \log(x+1)+M\log(3/2)<3M/4.
$$
Each dyadic interval $[M,2M)$ outside the exceptional set requires more
than $d$ pieces in any decomposition of its parities into pieces of
period at most $p$. In particular there are at least $d$ internal
disagreements at shift $p$. Otherwise cut immediately before the later
bit of each disagreeing pair, giving at most $d$ pieces each of period
$p$ or its own length if shorter. The intervals are disjoint. We get
$$
 \#\{0\le i<2^J-p:b_i\ne b_{i+p}\}
                 \ge d\big(J-j_0-Cd^{14}\big) .                  \tag{2}
$$
The same count on the right lower bounds the necessary **internal cuts**
of any decomposition into pieces of period at most $p$ over the whole
tape of length $2^J$, by intersecting with each dyadic interval.

For an escape take $J=\lfloor\log F\rfloor$ and
$d=\lfloor c(\delta J)^{1/14}\rfloor$ for a sufficiently small absolute
$c>0$. For $p\le F^{1-\delta}$, $j_0\le(1-\delta)J+O_x(\log J)$.
This gives the second assertion. It also implies that for every fixed
launch with an infinite simple trajectory, such decompositions of
a tape of length $F$ require at least order $(\delta\log F)^{15/14}$
cuts, allowing different periods in different pieces.

## 3. Cycle minimum and clock

Launch at the minimum $x$ on the cycle. Write $q$ for the number
of odd departures in the period. Taking natural logs of the product of
the physical ratios gives
$$
   0<P\ln 2-q\ln 3
     =\sum_{\text{odd }v}\ln(1+1/(3v))
     \le q/(3x).
$$
For a nontrivial cycle the lower bound of Rhin as quoted in
[Simons–de Weger, Lemma 12][rhin] is
$P\ln 2-q\ln 3>\exp(-13.3(0.46057+\ln q))$ in its stated range.
We need only $\log(x+1)=O(\log P)$, also an immediate consequence
of the usual lower bound for a nonzero linear form in two logarithms
of fixed positive rationals. Here $q\to\infty$ if $P\to\infty$, by
the same product formula.

Use $J=\lfloor\log(P-1)\rfloor$, $p=1$ and
$d=\lfloor c J^{1/14}\rfloor$ in (2). All required states are distinct
and $j_0=O(\log J)$. There are $2m$ cyclic parity switches, since
an even step decreases and an odd step increases. This gives the
claimed bound.

By inversion there is a deterministic enumeration of all cycles up
to rotation with at most $m$ minima in $\exp(O(m^{14/15}))$ bit
operations, given an absolute constant from the bound. Indeed the
minimum is at most polynomial in the period and the height in bits
through one lap is $O(P+\log(x+1))$. Try each possible minimum and
stop at its first return or the time bound. The constants here have
not been evaluated for practical enumeration.

[orbit]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/scales/ORBIT.md
[rhin]: https://doi.org/10.4064/aa117-1-3

