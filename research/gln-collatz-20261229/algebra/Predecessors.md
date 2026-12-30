# A positive inverse family using the odd-step clock

**Explore · PROPOSED.** This is an odd-state version of the record
argument in [PR 237, TAO][P]. We spell out a proof from the marked
primitive-character estimate [Colours (1)](Colours.md), so the chain
of arguments can be read here. The conclusion is a known target in
this repository. It concerns predecessors of a fixed y, and is
compatible with several components.

Use $T(2u)=u$, $T(2u+1)=3u+2$. On positive odd inputs write
$S(x)=(3x+1)/2^g$ for the next odd state, $g=v_2(3x+1)$.
For every fixed odd $y\ge3$ coprime to three we prove
$$
 \liminf_{X\to\infty}\frac{1}{\log X}
       \sum_{\substack{x\le X\ {\rm odd}\\
                    S^m x=y\ {\rm for\ some}\ m\ge0}}\frac1x
                            \ge\frac{c}{y}                         \tag{1}
$$
for an absolute $c>0$. This does not claim a uniform onset in y.

## 1. One extra trit with the total time fixed

For independent gaps $g_i$ with probabilities $2^{-g_i}$, put
$s_j=\sum_{i\le j}g_i$ and $Z_j=\sum_{i\le j}3^{i-1}2^{-s_i}$.
Take $Q=3^{m+1}$ and let $p_s$ be the subprobability law modulo Q
of $Z_m$ restricted to $s_m=s$. Let $p_s^*$ average it over the
three lifts of each residue modulo $3^m$. For every $A>0$,
$$
                      \sum_s\|p_s-p_s^*\|_1\ll_A m^{-A},          \tag{2}
$$
where $\|\cdot\|_1$ is the sum of absolute masses.

Here are the details of the stopping and smoothing argument. With
failure probability $O_A(m^{-A-3})$, all gaps through m are bounded
by $C\log_2 m$, every $s_j\ge1.9j-C\log_2 m$, and $s_m\le4m$.
This follows from exponential moments and a union bound for large C.
For example $\mathbb E\exp(v(1.9-g_1))<1$ for small positive v.
On this event $Z_j\le m^{C'}$ for all j, for a fixed $C'$,
because $3/2^{1.9}<1$.

Stop at the first k with $s_k\ge\log_2 Q-L\log_2 m$, where
$L>C+C'+2$. Keep only $k\le0.9m$, $l=s_k\le\log_2 Q-(L-C)\log_2 m$
and $Z_k\le m^{C'}$. These are conditions on the prefix alone and
lose at most the exceptional probability above for large m.
Separately discard final totals $s_m>4m$.

For each k,l the retained prefix subprobability law P on residues
of $Z_k$ has atoms at most $2^{-l}$. Indeed $2^l Z_k$ is an
integer below Q. Its expansion with summands $3^{i-1}2^{l-s_i}$
determines the word by successive valuations at two and subtraction
from the last summand to the first. The final residue law for this
k,l,s is P convolved with the independent tail
$3^k2^{-l}Z'_{m-k}$ restricted to $s'_{m-k}=s-l$. On every primitive
character modulo Q the Fourier transform of the tail is
$O_B(m^{-B})$ for every B, by Colours (1) with the total-time
indicator and modulus $3^{m-k+1}$. Subtracting the lift average
retains just the primitive characters. By Cauchy–Schwarz and
Plancherel, the resulting sum norm is at most
$$
                O_B(m^{-B})\sqrt{Q\sum_a |P(a)|^2}
                    \le O_B(m^{-B})\sqrt{Q 2^{-l}} .
$$
The square root is polynomial in m, and there are only polynomially
many retained triples k,l,s. Taking B large gives (2).

## 2. A trit test on ordinary odd inputs

Put $d(x)=1_{x\equiv2\ (3)}-1_{x\equiv0\ (3)}$. For the first m
odd steps of x write $s(x)$ for total time and $y(x)=S^m x$.
On any real interval I of positive inputs of length D, we have
for arbitrary $|F|\le1$,
$$
 \left|\sum_{x\in I\ {\rm odd}} d(x) F(s(x),y(x))\right|
                            \ll_A D m^{-A}+2^{4m}.                \tag{3}
$$
Endpoint conventions can change this by at most two. The portion
with $s(x)>4m$ costs $O(D e^{-cm}+2^{4m})$ by the parity bijection
on full periods modulo $2^{4m+1}$. Conditioned on an odd first bit,
the subsequent waiting times to ones are geometric through the
available cutoff. The incomplete boundary costs at most the period.

Read the gap word backwards, so the outermost inverse gap is
$g_1$. At fixed $s=s_m$ and positive odd y the unique possible
source is
$$
                     x=R(y-Z_m),\qquad R=2^s/3^m .                 \tag{4}
$$
This is a legal positive odd source exactly when
$y\equiv Z_m\pmod{3^m}$. Reducing first modulo three forces
$(2^{g_1}y-1)/3$ integral. That integer is odd and positive.
Iterating the congruence proves all the remaining assertions.
Forward gaps and endpoint are unique for each x.

At $s\le4m$ replace $x\in I$ by $Ry\in I$. The shift is
$R Z_m<2^s$ since $Z_m<3^m$, so the changed positive inputs cost
$O(2^{4m})$ in all, by uniqueness. For an ideal y in the interval
the signed contribution at s,y is
$$
        2^s\left[p_s(y-2\cdot3^m 2^{-s})-p_s(y)\right].
$$
The two lift averages agree and can be subtracted. Each residue
modulo $3^{m+1}$ occurs at most $1+D/(3\cdot2^s)$ times among
the eligible y. Summing via (2) proves (3).

## 3. Uniform convergence of a restricted inverse sum

Set $\beta=9/5$. For a positive odd y let
$$
 A_m(y)=\sum 3^m 2^{-s_m},
$$
summing over all legal m-gap inverse words from y satisfying
$s_j\ge\beta j$ for every $1\le j\le m$. Include $A_0=1$. This
defines periodic functions on trit residues, of period dividing
$3^m$, since legality is the congruence in §2. At fixed s every
contributing x lies in the interval
$$
                R(y-C_0)\le x\le R y,\qquad
          C_0=\sum_{i\ge1}3^{i-1}2^{-\beta i}<\infty,            \tag{5}
$$
restricted to the positive half-line. Also
$R\ge(2^\beta/3)^m$ grows exponentially.

For every $A>0$,
$$
                \sup_y |A_{m+1}(y)-A_m(y)|\ll_A (1+m)^{-A}.        \tag{6}
$$
To check this, append an innermost gap g. Without the new barrier
its mean multiplier is
$$
               \sum_{g\ge1} 3\cdot2^{-g}
                    1_{2^g x\equiv1\ (3)}=1+d(x).
$$
The new barrier can delete contributions only if
$s_m-\beta m<\beta-1$. We give uniform estimates including this loss.

First the entire mass with $s_m>16m$ is exponentially small by
$3^m\Pr(s_m>16m)$, using, for example,
$\mathbb E 2^{g/2}=1+\sqrt2$. For the remaining $O(m)$ possible
s, take $r=\lfloor m/100\rfloor$. When
$0\le s-\beta m\le m/2000$, the first r odd steps from x in the
forward order have total time at most $\beta r+m/2000<1.9r$ for
all large m, by the barrier at $m-r$. By the parity bijection and
the binomial tail, their number among all the odd integers in
(5) is $O(R e^{-cr}+2^{2r+1})$. Multiplication by $1/R$ and the
sum over s still give an exponentially small cost, since
$2r/m<\beta-\log_2 3$. This includes the last-barrier deletion.

For $s-\beta m>m/2000$ put $h=\lfloor m/20000\rfloor$. Discard
inputs whose first h odd steps use more than $4h$ time, at the same
kind of exponential cost. For all remaining x these h steps need no
internal barrier test. Indeed every partial forward total through
h is at most $4h<m/2000$. Thus at fixed s,y the entire membership
test inside (5) is a function of just the total time through h and
the resulting odd state. The remaining orbit, the time s and the
barriers for outer prefixes can all be tested from that information.
The time cutoff through h is included in the function. Apply (3)
with m there replaced by h. After multiplication by $1/R$ the
signed sum is $O_B(m^{-B}+2^{4h}/R)$ per s, and B is arbitrary.
This proves (6).

## 4. Positive mass and disjoint arrivals

The functions $A_m$ have a uniform limit. Their mean over the full
trit period equals the probability of $s_j\ge\beta j$ through m,
since each gap word selects exactly one residue. This probability
is bounded below uniformly. Start with a sufficiently long fixed
string of gaps equal to three, then bound any later crossing by
a union bound using $\mathbb E\exp(v(\beta-g))<1$ at a small
positive v. Consequently the limit is bounded below by a positive
constant on some full residue class modulo a fixed $3^K$, by
uniform approximation by one finite row. This class may be taken
among units since positive-length words never reach a multiple
of three.

For every unit y there is a bounded $e\ge2$ such that $(2^e y-1)/3$
belongs to that class, because two generates the units modulo
$3^{K+1}$ as in [Labels §3](Labels.md). The single gap e respects
the barrier. Prepending this gap to every retained word yields a
uniform positive lower bound for the limit on **all** unit y.

Finally fix odd $y\ge3$. No x can occur in two retained rows. If
it did, the outer part of the longer word would return y to itself
in j positive odd steps with total time at least $\beta j$. The
return would avoid 1, so every odd source would be at least three.
Each multiplier before dividing out the twos is at most $10/3$,
contradicting $\log_2(10/3)<\beta$. In each row discard the
exponentially small mass with $s_m>16m$ as above. Every retained
x is at most $2^{16m}y$, and $1/x\ge 1/(Ry)$. Summing the disjoint
positive lower bounds through $m\le(\log_2(X/y))/16$ proves (1).

[P]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md

## 5. The signed tails in Binary

The same input proves the specific [Binary (12)](../counts/Binary.md)
with the pair $(Q_t(x),T^t x)$ retained. Indeed (3) holds for any
mean-zero trit test bounded by two. In the proof there one subtracts
the lift average in each of the three terms and sums their absolute
bounds.

Let $d_0(x)=3\mathbf1_{x\equiv2\ (3)}-1$. On any interval I of
length H among positive integers, put $m=\lfloor(\log_2 H)/32\rfloor$.
Separate $x=2^a u$ with u odd, discarding $a>m$ at cost
$O(H2^{-m}+1)$. For $a\le m$ use (3) at length $H/2^a$
with test $d_0(2^a u)$. Apart from an exponentially small error
in m relative to H after summation over a, the total shortcut
time $a+s(u)$ through the first m odd steps is at most $5m$.
This uses the same binary period estimate as §2. For every
$t\ge5m$ the pair $(Q_t(x),T^t x)$ is then determined from
$a,s(u),y(u)$ and m. The count contributed before $y(u)$ is
exactly m. Therefore
$$
             \sup_{|F|\le1}\left|\sum_{x\in I}d_0(x)
                       F(Q_t(x),T^t x)\right|\ll_A H(\log H)^{-A}
$$
for large H, uniformly in the interval and t in that range.
For $U\le2^t$, each subinterval of $[U,2U)$ of length above
$\sqrt U$ satisfies the time condition, and shorter intervals
admit the trivial bound. Partial summation against $1/x$ and
summation over octaves, increasing A first, give the claimed
signed tail through $2^t$ uniformly in t. This recovers just the
fixed-trit test needed there. See [PR 237, Progressions][G] for
stronger and more general source statements.

[G]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/local/PROGRESSIONS.md
