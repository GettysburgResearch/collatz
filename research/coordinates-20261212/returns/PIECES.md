# Changing periods on the odd clock, with arbitrarily large valuations

**PROPOSED.** For positive odd integers $2^{a_i}x_{i+1}=3x_i+1$,
$a_i\ge1$, let $B=\lceil\log_2(x_0+1)\rceil$ and
$K(d,N)=\#\{0\le i<N:a_i\ne a_{i+d}\}$. Assume the first $N$
odd states are distinct. For $d\ge1$ put
\[
 J=\max(0,\lfloor\log_2 N\rfloor-\lceil\log_2(8\max(B,d))\rceil).
\]
Then for **every** integer $k\ge1$,
\[
 \boxed{\quad K(d,N)\ \ge\
     k\big(J-2^{480k}-13-2\lceil\log_2 k\rceil\big).\quad}           \tag{1}
\]
In particular if $J\ge 2^{960}$ then
$K(d,N)\ge J\log_2 J/3840$. This quantifies (1) in
[SPACING](SPACING.md), even with $d$ changing arbitrarily with $N$.
The same bound holds for $K(h,p)$ on a primitive cycle if
$d=\|mh\|_p>0$ and $N$ is the prior spacing $D>0$ in (4) there.
One can start counting at the minimum.

We use [SPANS (2)](../section/SPANS.md#1-the-arithmetic-statement)
and its quantitative Subspace Theorem input. The period argument in
[RUNS §2](../section/RUNS.md#2-changing-periods-on-the-shortcut-clock)
controls lengths on the shortcut clock. Even one odd departure can
have arbitrarily large shortcut length. Here short stretches in
**odd dates** pay for their excess halvings by a separate carry
charge. This permits a quantitative statement without bounding the
largest valuation.

## An obstruction for varying periods

Use base-two logarithms and write $\gamma=\log 3$. Fix $k\ge1$.
Outside a common set of at most $2^{480k}$ dyadic scales there is no
following configuration on that scale.

* The first $n$ pre-states are distinct and $\log(x_0+1)\le3n/4$.
* The first $n$ valuations split into $b\le k$ nonempty consecutive
  pieces. Inside piece i one has $a_{t+d_i}=a_t$ whenever both dates
  are in the piece, for some integer $d_i\ge1$. Moreover
  $\sum_i d_i\le n/(2^{16}k)$.

Here a scale j means $2^j\le n<2^{j+1}$. The exceptions are uniform
over all starts, periods, pieces and valuations allowed above.

**Proof.** Set $p=\sum_{i<n}a_i\le3n$ by $3x+1\le4x$ and the size
assumption. Take $R=1024k$. Each piece contains a maximal integer
number of complete copies of its period from the left. If this number
is at least R, keep the power as one segment and the residual tail,
when present, as a literal segment. Otherwise take the whole piece
as a literal. There are at most $2k$ segments and at most $k$ literals,
of total literal length
\[
                    L\le R\sum_i d_i\le n/64.
\]
For the root words of the kept powers write $A_w$ for the binary
clock of one copy. Then $\sum_w A_w\le p/R$ counting occurrences.

A segment with odd length $l$ and binary clock $A$ acts by
\[
  2^A y=3^l x+C,\qquad
  0<C=\sum_{j<l}3^{l-1-j}2^{E_j}\le 2^{A-l}(3^l-2^l),
\]
since its internal prefix clock $E_j\le j+A-l$. This applies also
to each root word w. Assign to each power the fixed point
$c=C_w/(2^{A_w}-3^{|w|})$ and to each literal the label $c=0$.
Take $D$ to be the product of the absolute denominators displayed for
the powers, or one for an empty product. Then $D$ is odd and $Dc$ is
integral for every label. Since each denominator and root carry is
at most $2^{2A_w}$,
\[
                  D,\ |Dc|\le 2^{2p/R}\le 2^{6n/R}.                 \tag{2}
\]

Let $s_i,t_i$ be the start and end of segment i, $c_i$ its label,
and $F(u)=\sum_{j<u}a_j$ the full prefix clock. Form a signed sum
by the following rules in chronological order.

* At the first start include $D(x_0-c_1)$.
* At each subsequent start include
  $D(c_{i-1}-c_i)\,2^{F(s_i)}3^{-s_i}$.
* For a literal include one more term before the next start, namely
  $D C_i\,2^{F(s_i)}3^{-t_i}$, using its own carry $C_i$.

The two lists of exponents, of two and of inverse three, are
nondecreasing, with the first binary exponent zero. At each start,
after the start contribution, the partial sum is
\[
             2^{F(s_i)}3^{-s_i}D(x_{s_i}-c_i).
\]
After the segment it is $2^{F(t_i)}3^{-t_i}D(x_{t_i}-c_i)$.
This follows by the segment identity for literals and by the common
fixed point for the copies in a power. A starting difference cannot
vanish. On a literal the state is positive, and on a power the first
copy would already repeat a state **within** the first n dates.
That difference stays nonzero on the power, and a literal has positive
terminal difference. Consequently deletion of zero terms leaves a
nonzero first term and no vanishing prefix. The final sum has
two-adic valuation at least $p$.

There are at most $3k$ terms. By (2), each coefficient, apart from
the powers of two and inverse three, costs at most $6n/R+1$ bits
plus $\log(x_0+1)$ at the first start or $\log C_i$ at a literal
carry. Literal carries together cost at most $p-n+\gamma L$ by
their displayed bound. The total cost is thus at most
\[
 3k(6n/R+1)+3n/4+p-n+\gamma n/64\le p-n/5,
\]
using $k\le n/2^{16}$, $R=1024k$ and $\gamma<2$. This is a signed
sample of size at most $3k$ in SPANS, proving the obstruction.

## Disjoint windows

In the J windows $[U,2U)$ with $U=2^j\ge8\max(B,d)$ and $2U\le N$,
the starting bit cost satisfies
\[
 \log(x_U+1)\le B+(\gamma-1)U\le 3U/4.
\]
Drop the first $13+2\lceil\log k\rceil$ windows if present, ensuring
$U\ge2^{16} k^2 d$. Outside the exceptional scales, each remaining
window must contain at least k disagreements. Otherwise cut immediately
after each disagreement in it. There would be at most k pieces, each
of period d, since two positions distance d apart inside the same
piece cannot have the first position immediately before a cut. Their
period sum would be at most $kd\le U/(2^{16} k)$, which is impossible.
Summation proves (1). For $J\ge2^{960}$ take
$k=\lfloor(\log J)/960\rfloor$, so $2^{480k}\le\sqrt J$ and the
dropped count is also at most $\sqrt J$. Then $k\ge(\log J)/1920$
and at least $J/2$ windows contribute.

The obstruction also permits **different** comparison shifts in all
the retained windows, provided $d_U\le U/(2^{16} k^2)$ there. The
large constants come from the scale count, and (1) says nothing
when the comparison shift and trajectory length are comparable.
No exclusion of all primitive cycles or of aperiodic escape follows.

[test_pieces.py](test_pieces.py) checks signed coefficients, prefixes,
ordered exponents and terminal divisibility on actual finite paths
with small repeat thresholds. It tests the decomposition identities
only. The scale count and asymptotic application are written proofs.
