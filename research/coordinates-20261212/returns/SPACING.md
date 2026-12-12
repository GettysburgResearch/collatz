# Disagreement counts for displaced valuation words

**PROPOSED.** Write $2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$, for a
positive ordinary odd trajectory. Let $\gamma=\log_2 3$,
$\beta=\gamma-1$, and put
\[
 K(d,N)=\#\{0\le i<N:a_i\ne a_{i+d}\},\quad
 B=\lceil\log_2(x_0+1)\rceil,\quad n=\max(B,d).
\]
Compare distinct states at equal dates on the two tracks, i.e.
$x_i\ne x_{i+d}$ throughout $0\le i<N$. For the asymptotic claims
require also that the $N$ pre-states on each track are distinct within
that track. Overlap across tracks is allowed. The claims apply to any
fixed nonrepeating positive orbit if one exists and to any proper shift
on a primitive cycle with $N$ no larger than the odd period.

1. If $4n2^k\le N$ then $K(d,N)\ge k$.
2. Uniformly as $N/n\to\infty$ one has
   \[
                 K(d,N)/\log(N/n)\longrightarrow\infty .             \tag{1}
   \]
   In particular, for a fixed simple orbit, (1) implies
   $K(d,N)/\log N\to\infty$ uniformly for $1\le d\le N^\theta$ at any
   fixed $0\le\theta<1$.
3. On any sequence of primitive cycles of odd periods $p\to\infty$,
   a proper shift $h$ with $K(h,p)=O(\log p)$ necessarily satisfies
   \[
    \boxed{\quad m\,\|mh\|_p\ge p^{1-o(1)}
           \quad\text{for every }m\ge1\text{ with }p\nmid mh,\quad}   \tag{2}
   \]
   where $\|u\|_p=\min_{z\in\mathbb Z}|u-zp|$.
   Moreover, **every** pair $(x_i,x_{i+h})$ includes a state of at
   least $p^{1-o(1)}$ bits. There is no assumed height bound or
   restriction on the total binary clock.

The superlogarithmic statements use the open-interval inequality (3)
in [PR 229, BINARY_BASES](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/BINARY_BASES.md#good-and-unrestricted-intervals),
which uses the [classical p-adic Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1).
For (2) we also need finiteness of the irrationality exponent of
$\gamma$, e.g. by [Fan, Queffélec and Queffélec, Theorem 2.1](https://ems.press/content/serial-article-files/47663#page=11)
and inversion. No specific upper bound on that exponent is needed.

## Finite bounds

The single-step inequality $x_{i+1}+1\le(3/2)(x_i+1)$ gives
\[
 \log_2(x_t+1)\le B+\beta t.
\]
Agreement of length $L$ starting at $t$ forces
$2^L\mid(x_t-x_{t+d})$ by subtracting the two recurrences, iterating
and using $\gcd(3,2)=1$. Thus there is a disagreement in $[4n,8n)$
when $8n\le N$. Otherwise $x_{4n}$ and $x_{4n+d}$ are distinct,
congruent modulo $2^{4n}$ and smaller than that modulus, since
$1+5\beta<4$ by $3^5<2^8$. Repeat with $n,2n,\ldots,2^{k-1}n$ to
obtain claim 1.

In fact an agreeing run at $t$ has length $L<B+\beta(t+d)$.
Count the agreeing runs with a slot for the first, each interposed
one and the last, allowing length zero. Start with $t_0=0$ and put
$t_{j+1}=t_j+L_j+1$ after each run including an artificial terminal
disagreement at $N$. With $K=K(d,N)$ one gets
\[
         N+1=t_{K+1}< (B+\beta d+1)(\gamma^{K+1}-1)/\beta
\]
by iterating $t_{j+1}<\gamma t_j+B+\beta d+1$.

## Fixed collections of intervals on a geometric scale

Fix $J\ge1$. Take any integer $U\ge n$ with $32U\le N$ and choose
at most $J$ disjoint intervals of agreement in $[U,32U)$. Let $G$
be their total length and $A$ the sum of the valuations there. With
$M=31U$, we have uniformly
\[
   A+\beta G\le 2\beta M+(2+3\beta)U+o(U)
               \qquad(U\to\infty).                                  \tag{3}
\]
This also holds if the condition $U\ge n$ is replaced by
\[
              U\ge H=\lceil\log_2(1+\max(x_0,x_d))\rceil .
\]
Indeed, in either case $X_t=x_{U+t}$ and $Y_t=x_{U+d+t}$ satisfy
$\log_2 X_0+\log_2 Y_0\le(2+3\beta)U$ by the growth bound. In the
second case one grows each track separately, saving $\beta U$.
All state bit lengths on this segment are $O(M)$. Telescoping the
clock gives
\[
 \sum_{i<M}a_{U+i}
 =\gamma M+\log_2 X_0-\log_2 X_M+O(\log M),
\]
since $\sum_{i<M}\log_2(1+1/(3X_i))$ is bounded by a constant times
the harmonic sum up to $M$ by distinctness. The same holds for $Y$,
so both clocks are $O(M)$.

Split the segment at the endpoints of the selected intervals, marking
these intervals good. There are at most $2J+1$ blocks and each good block
has equal carries and distinct initial states. Apply the cited open
inequality on scale $M$. In its notation each drop cost $d_i$ is bounded
by the sum of $a-1$ on that block divided by $M$ in the limit. It
charges both tracks except on good blocks, where only one is charged.
Overestimating to include the first block and both last departures
where applicable, the inequality gives
\[
 \gamma G\le
  \log_2 X_M+\log_2 Y_M+
  \sum_{i<M}(a_{U+i}+a_{U+d+i}-2) -(A-G)+o(M).
\]
Here one takes a subsequence attaining any putative positive normalized
excess, fixes the marked block pattern, and passes to limits as in the
source argument. This proves uniformity over the stated data with $J$
fixed. The two clock equations cancel the endpoint terms and give (3).

By $A\ge G$ we have
\[
 \limsup G/M\le 2\beta/\gamma+(2+3\beta)/(31\gamma)<0.82 .
\]
Consequently the disagreement count in $[U,32U)$ tends to infinity
uniformly, since a fixed bound would give a bounded number of agreeing
runs of total length $M-O(1)$. Even a fixed number of intervals of
total length $\le0.18M$ cannot contain all disagreements for large $U$,
by considering the complementary runs. Sum over disjoint annuli
$U=n32^j$, $32U\le N$. For any fixed target count, at most a bounded
number of initial annuli can fail it. This proves (1), also with $H$
in place of $n$ when $N/H\to\infty$. The latter form, started at an
arbitrary cyclic date with $N=p$, gives the bit assertion of claim 3.

## Transferring counts without dividing by the multiplier

For a periodic sequence of arbitrary symbols of period $p$ define
\[
 d=\|mh\|_p>0,\qquad D=\min(\{p\}\cup\{\|jh\|_p:1\le j<m\}).
\]
Then
\[
                   K(h,p)\ \ge\ K(d,D).                              \tag{4}
\]
If $mh\equiv d$ put $s=0$, and otherwise put $s=d$. Each disagreement at
shift $d$ and position $u<D$ gives a disagreement between the endpoints
of the chain of positions $u+s+jh$ for $0\le j\le m$. Hence some edge
disagrees. Mapping $u$ to the initial index modulo $p$ of such an edge
is injective. The cyclic intervals of length $D$ starting at $s+jh$ for
$0\le j<m$ are disjoint by definition.

To deduce (2), first rotate to the minimum. Then $B=O(\log p)$ since
\[
   0< p^{-C}\le p^{-1}\sum_{i<p}a_i-\gamma
         = p^{-1}\sum_{i<p}\log_2(1+1/(3x_i))\le 1/x_0
\]
for large $p$ and some fixed $C$, by the cited irrationality bound.
Suppose $m\|mh\|_p\le p^{1-\epsilon}$ for fixed $\epsilon>0$ infinitely
often, with nonzero residue. Reduce $m$ modulo the order of $h$
if necessary. Among $1\le j\le m$ take the first $m_0$ attaining
the smallest distance $d_0$. Write $r_j$ for signed residues of
smallest absolute value. For $1\le j<m_0$ the integer
$m_0r_j-jr_{m_0}$ is divisible by $p$ and is nonzero, since zero
would give $|r_j|<d_0$. Thus
\[
             p\le 2m_0 |r_j|,\qquad D_0\ge p/(2m)
\]
for the $D$ belonging to $m_0$, also when $m_0=1$. Consequently
\[
       D_0/\max(B,d_0)\ \ge\ p^\epsilon/(2B).
\]
Now (4) and (1) imply $K(h,p)/\log p\to\infty$ on this subsequence,
as required. In particular shifts with $\|h\|_p\le p^{1-\epsilon}$
cannot have $K(h,p)=O(\log p)$ along an unbounded sequence.

[Spacing.lean](Spacing.lean) checks claim 1 under separation at all
dates, the finite transfer (4), and their combination. The asymptotic
estimates are written proofs. [test_spacing.py](test_spacing.py) checks
finite controls only. The conclusions allow many scattered mismatches.
They exclude neither general primitive cycles nor a fixed escaping orbit.
