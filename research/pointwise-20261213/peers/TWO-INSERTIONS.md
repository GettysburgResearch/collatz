# Arbitrary initial words with one, two or three extra odd steps

**PROPOSED.** Use the shortcut $T$ and bit convention of
[DISJOINT.md](DISJOINT.md). Let $B=110$, $A=1$ and fix any finite
parity prefix $P$. Fix finitely many disjoint nonempty open intervals
in $(0,1)$. For all sufficiently large $k$ suppose a positive integer
$x$ starts with $P$ and continues forever as an arbitrary concatenation
of
$$
                  B,\qquad B^k A,\qquad B^k AA,\qquad B^k AAA.
$$
Then $x$ escapes, and **each** prescribed interval contains $y/x$
for a smaller positive escaping start $y$ with the same initial parity
prefix $P$. All these orbits, including the original, are pairwise disjoint.

The threshold depends on $P$ and the intervals. For empty $P$ and
just one smaller disjoint orbit without a specified ratio, $k\ge12$
suffices, or $k\ge5$ with the last block type omitted. The statement
is conditional on the infinite word at an ordinary positive start.

## A common integer coefficient

Put $Q_k=2^{3k+2}$. At each boundary after $P$ the state $z$ agrees
with the negative cycle $-5$ through $B^k11$, so $z=Q_k u-5$ with
$u$ a positive integer. The parameter changes by
$$
 B:\quad u'=9u/8,\qquad
 B^k A^a:\quad u'=\frac{3^{2k+a}u-(3^a-2^a)}{2^{3k+a}}.
$$
Indeed $T_B(z)+5=9(z+5)/8$ and $T_A(z)+5=3(z+5)/2-2$.
The integer parameter strictly increases. As the block lengths are
bounded for this fixed $k$, the orbit escapes.

Seek an integer $c$ and words $W_a$ for the allowed $a$, of length
$3k+a$ and odd count $2k+a$, with the formal affine evaluations
$$
 2^{3k+a}(T_{W_a}(-5)+5)=-(3^a-2^a)c.                     \tag{1}
$$
The companion $z'=cu-5$ now takes $W_a$ to $cu'-5$ on $B^k A^a$
and takes $B$ to $cu'-5$ on $B$. Integrality of each endpoint forces
the actual parities by the elementary argument in DISJOINT.md.
Whenever $z'$ starts positive it therefore escapes.

[check_insertions.py](check_insertions.py) supplies explicit words and
checks two starting identities.

* At $k=5$, $c=115484$ works for $a=1,2$. To raise $k$ by one,
  append $110$ to both words, or $101$ to $W_1$ and $011$ to $W_2$.
  In coordinates $z+5$ the three triples have slope $9/8$ and offsets
  $0,2/8,5/8$ respectively. Thus (1) persists with
  $c'=9c-eQ_k$, $e\in\{0,1\}$.
* At $k=12$, $c=191629695460$ works for $a=1,2,3$. For each of
  24 digits $d$ in the script there are three words $V_a$ of length
  39 with 26 ones and
  $8^{13}(T_{V_a}(-5)+5)=m_a d$, where $(m_1,m_2,m_3)=(4,10,19)$.
  The script reconstructs each word from its affine numerator,
  then checks it in the forward direction. Appending $V_a$ to $W_a$
  raises $k$ by 13 with
  $c'=9^{13}c-2Q_k d$, since $2^a m_a=8(3^a-2^a)$.

The identities allow arbitrary intermediate $c$. Only the final
coefficient will be used for an actual companion. In either family,
prepending $B$ to all partner words raises $k$ by one and multiplies
$c$ by eight, preserving $\mu=c/Q_k$. The two starting slopes are
strictly between zero and one and have a prime factor greater than
three in the reduced numerator. This gives the stated small thresholds
for empty $P$, by the disjointness argument below.

## Steering the slope

Take a rational $b>1$ and a finite integer digit set $D$ of minimum
zero, maximum $M$ and largest consecutive gap $g$. Suppose its digits
are distinct modulo the reduced denominator of $b$ and
$$
             |D|>b^2,\qquad (b^2-1)g\le M.
$$
Starting with $0<t<M/(b-1)$, the updates $t\mapsto bt-d$ for $d\in D$
can reach any open real interval at every sufficiently large length.

Indeed after $n$ updates the results are
$b^n t-\sum_{j=0}^{n-1}d_j b^j$. Fix a target $t_*$ in the interval
and a small $\delta>0$. Reserve finitely many disjoint sets of **odd**
positions as follows. Arbitrarily far out, there are two digit sums
on a finite string of odd positions whose positive difference is
less than $\delta$. For $m$ positions beginning at $j$ and spaced by
two, the $|D|^m$ sums are distinct by clearing denominators at the
highest difference. Their span is $O(b^j(b^2)^m)$. Use pigeonhole
with $j$ fixed, then shift the whole string up by an even number of
positions until the difference belongs to $[\delta/b^2,\delta]$.
Repeat beyond the last used position until the differences sum to
at least $g$. By switching from the smaller to the larger option in
each pair successively, the reserved sums begin at some fixed $s$,
reach at least $s+g$ and have gaps at most $\delta$ along this sequence.

For $n$ sufficiently large all remaining weights include every even
position. They start at one and have consecutive ratios at most $b^2$.
Their digit sums have gaps at most $g$. Indeed for each weight $w$,
$g(w-1)\le M\sum_{v<w}v$ by telescoping the consecutive weight gaps.
Thus translating the preceding sums by successive digits times $w$
preserves the gap bound. The maximum remaining sum is
$M(b^n-1)/(b-1)-O_\delta(1)$. We can now approximate
$b^n t-t_*-s$ from below to within $g$, by the strict bounds on $t$.
The reserved positions fill that residual to within $\delta$.

Apply this assertion to the respective updates as follows.

| Allowed lengths | $b$ | $t$ | $D$ |
|---|---|---|---|
| $1,2$ | $9/8$ | $8\mu$ | $\{0,1\}$ |
| $1,2,3$ | $(9/8)^{13}$ | $8^{13}\mu/2$ | the 24 digits |

The script checks the hypotheses by exact integers. All updates
preserve $v_2(c)=2$.

## Imposing the prefix congruence

Write $\beta=9/8$ and $\ell_a=(3/2)^a$. We need the final slope to
be one modulo $3^q$, where $q$ counts the ones in $P$. Choose a fixed
$r\ge1$ with $2r\ge q$. For two lengths, finish with $r$ successive
choices $e=1$. This sends $\mu$ to $1+\beta^r(\mu-1)$.

For all three lengths, use the three words $R_a$ in the script.
Each has length $36-a$, odd count $24-a$ and satisfies, for
$D_*=3016578537$,
$$
 2^{36-a}(T_{R_a}(-5)+5)=h_a D_*,\qquad (h_1,h_2,h_3)=(36,30,19).
$$
Append $R_a B^r A^a$ to $W_a$. This raises $k$ by $12+r$. Indeed (1)
says $T_{W_a}(-5)+5=-4(\ell_a-1)\mu$. The $R_a$ have slopes
$\beta^{12}/\ell_a$ and offsets in the shifted coordinate equal to
$216D_*(\ell_a-1)/(8^{12}\ell_a)$. The final $A^a$ multiplies by
$\ell_a$ and subtracts $4(\ell_a-1)$. Thus (1) holds with
$$
 \mu'=1+\beta^r(\beta^{12}\mu-54D_*/8^{12}).
$$
The new coefficient $Q_{k+12+r}+9^{12+r}c-54D_*9^r Q_k$ still
has two-adic valuation two.

Both finishing rules give a slope congruent to one modulo $3^{2r}$.
Each target interval has an open preimage, so steering still works.
For three lengths, use the padding by $B$ only **after** finishing,
equally for all targets, to cover the other 12 classes of $k$. This
leaves all slopes unchanged.

## From the initial prefix to ordinary starts

Write $z=T_P(x)=(3^q x+J)/2^L$ with $q$ ones in $L$ bits. Since
$z\ge Q_k-5$, $x$ tends uniformly to infinity with $k$. For each
target interval choose a smaller interval with closure inside it and
obtain a final slope $\mu$ there. Then $z'=\mu(z+5)-5\equiv z$
modulo $3^q$. Use the same prefix to reach $z'$ from the integer
$$
 y=x+2^L(z'-z)/3^q=\mu x+(\mu-1)(J+5\cdot2^L)/3^q.
$$
Thus $y/x$ is in the target for large $k$, and $0<y<x$.

At aligned boundaries the limiting ratios to the original tail are
$\mu$, and between companions $\mu/\mu'$. Before the common padding,
each $c$ has two-adic valuation two, is coprime to three and grows
without bound since the chosen positive slopes are bounded away from
zero. No ratio is a product of integer powers of two and three.
The fixed-time-shift argument in DISJOINT.md now proves disjointness.

**Open.** The proof gives no linear threshold in $q$ for these joint
choices, and does not treat general parity sequences.
