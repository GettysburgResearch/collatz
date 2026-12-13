# Uniformly biased inverse paths from every ternary unit

**Proposed written theorem.** From $z\in\mathbb Z_3$ allow
an even inverse $z\mapsto2z$ and, when $z\equiv2\bmod3$, an odd
inverse $z\mapsto(2z-1)/3$. Call the number of odd steps minus the
number of even steps the excess.

There exists an absolute integer B such that from **every ternary
unit** there is a legal inverse path of length at most B ending at
a unit and having excess at least one. In particular there are legal
paths of arbitrarily large excess. By concatenation there is even
an infinite path of lower odd frequency at least
$1/2+1/(2B)$. There is no practical estimate of B here.

This supplies the inverse-path input for the
[algebraic independence argument](ALGEBRAIC.md). The proof below
and [the white-point lemma](WHITE_EPOCHS.md) are self-contained
apart from standard elementary probability and finite Fourier
calculation. We use the strategy of [Tao §§6–7](https://arxiv.org/pdf/1909.03562v7)
and [PR 237, TAO](https://github.com/GettysburgResearch/collatz/blob/c94fe436ec675082be44a27f914552f376fce88f/research/delayed-parity-20261212/harmonic/TAO.md)
and [VARIATION §2](https://github.com/GettysburgResearch/collatz/blob/c94fe436ec675082be44a27f914552f376fce88f/research/delayed-parity-20261212/harmonic/VARIATION.md).
In particular the extra trit, strict suffixes and positivity
argument come from that work. We give the steps here to make the
dependency on a renewal estimate explicit and use the independent
proof in WHITE_EPOCHS for that estimate.

## 1. The last trit with a fixed clock

Use $G_i,S_i,Z_i$ as in [WHITE_EPOCHS](WHITE_EPOCHS.md). For
$m\ge1$ set $M=3^m$, $Q=3M$ and let
$$
  p_s(a)=\Pr(S_m=s,\ [Z_m]_Q=a),\qquad
  \Delta p_s(a)=p_s(a)-\tfrac13\sum_{b\equiv a\bmod M}p_s(b)
$$
with residues modulo Q. We claim for each $A>0$ that
$$
                    \sum_s\sum_{a\bmod Q}|\Delta p_s(a)|
                                \ll_A (1+m)^{-A}.                   \tag{1}
$$
For some constants $C,D$ depending on A, outside probability
$O_A(m^{-A-2})$ we have
$$
 \max_{i\le m}G_i\le C\log_2 m,\quad
 S_i\ge1.9i-C\log_2 m\quad(1\le i\le m),\qquad S_m\le4m.
$$
These follow by the geometric tail and exponential moments. For
example $\mathbb E\exp(u(1.9-G_1))<1$ for small $u>0$, so a
geometric sum suffices for the lower bounds. They imply $Z_i\le m^D$
for all i since $3/2^{1.9}<1$. Also $S_{\lfloor0.9m\rfloor}>\log_2 Q$
for large m.

With $L>C+D+2$ fixed, stop at the first k with
$S_k\ge\log_2 Q-L\log_2 m$. Retain prefixes with
$$
           k\le0.9m,\quad l=S_k\le\log_2 Q-(L-C)\log_2 m,
                   \quad Z_k\le m^D .
$$
All these restrictions depend only on the prefix. The discarded
probability, together with that of total $s>4m$, costs
$O_A(m^{-A-2})$ in (1), up to a factor two from the subtraction.

For fixed k,l the retained prefix residues form a measure P with
each atom of weight $2^{-l}$. Indeed $2^l Z_k$ is an integer less
than Q and determines its prefix uniquely. From the sum
$\sum_{i=1}^k3^{i-1}2^{l-S_i}$ one recovers the terms from the
last backwards by using the 2-adic valuation and the known odd
coefficient, then subtracting. Thus $\sum_a P(a)^2\le2^{-l}$.

At fixed $s\le4m$ the remaining measure is the convolution of P
and the law of $3^k 2^{-l}Z_{m-k}$ on an independent set of gaps,
restricted to $S_{m-k}=s-l$ without renormalizing. At each character
of order Q the second factor has Fourier coefficient
$O_E(m^{-E})$ for every E by the estimate (1) in WHITE_EPOCHS at
depth $m-k+1$, with the total-time indicator as the bounded function.
Indeed the factor $3^k$ reduces the character order to $3^{m-k+1}$
and the dyadic multiplier preserves that order. The operation
$\Delta$ keeps exactly the characters of order Q. By Parseval and
Cauchy–Schwarz the sum norm of this part of the convolution is at most
$$
                   O_E(m^{-E})\sqrt{Q\sum_a P(a)^2}
                       \ll_E m^{-E+L/2}.
$$
Use the Fourier transform that sums the measure against a character.
Summing over the $O(m^3)$ possible k,l,s and taking E sufficiently
large proves (1).

## 2. An estimate for ordinary intervals

Write $T(2u)=u$, $T(2u+1)=3u+2$, and let $q_t$ count odd
departures in t steps. Write $d(x)=3\mathbf1_{x\equiv2\bmod3}-1$.
For an interval I of $2^l$ consecutive positive integers and
$|g|\le1$ we will use
$$
       \left|\sum_{x\in I}d(x)g(q_l(x),T^l x)\right|
                        \ll_A 2^l(1+l)^{-A} .                      \tag{2}
$$
It suffices to take l large. Put $m=\lfloor l/32\rfloor$.
Write $x=2^a u$ with u odd. Discard $a>m$ at cost $O(2^{l-m})$.
For each remaining a, u ranges over the odd points of an interval
of length $D=2^{l-a}$.

Use m odd-to-odd steps from u. Each has a gap b of shortcut steps
consisting of one odd departure and then $b-1$ halvings to the next
odd state. Their total s exceeds $4m$ on at most $O(D e^{-cm})$
inputs. Indeed on a full binary period the parity words of shortcut
steps are uniform. Adding $2^j$ preserves the first j parities and
flips the next one by the affine branch formula, proving this by
induction. Given the first odd state, the successive gaps thus have
the independent geometric law through the cutoff, and $D$ is a
multiple of $2^{4m+1}$. Use an exponential moment of $S_m$.
When $s\le4m$, the value of g is known from $a,s$ and the final odd
state y, since $a+s\le l$ and exactly m odd steps have been used.

List the gaps in reverse order. At fixed $s,y$ the original u is
$$
                        u=2^s(y-Z_m)/M,\qquad M=3^m .
$$
For positive odd y, integrality is equivalent to
$Z_m\equiv y\bmod M$. It guarantees every intermediate reverse
step is legal, since an introduced denominator of three could never
disappear. Each full inverse gap sends a positive odd value to a
positive odd value when integral. Conversely every such u determines
its word and y uniquely.

Replace the u-interval restriction by the same restriction on
$2^s y/M$. The change costs $O(2^{4m})$ in total, since
$0<Z_m<M$ and every affected u is within $2^{4m}$ of an endpoint,
with no repetitions by the uniqueness just noted. The new y
interval has length $M D/2^s$ and is independent of the gaps.
For $r\equiv 2^{1-a}\bmod3$ we have $d(x)=3\mathbf1_{u\equiv r}-1$.
The test $u\equiv r$ selects
$Z_m\equiv y-M2^{-s}r\bmod 3M$. Therefore at fixed $s,y$ the sum of
d over the gap words is
$$
                   3\cdot2^s \Delta p_s(y-M2^{-s}r).
$$
Each argument modulo $3M$ occurs at most $1+D/2^s$ times. By (1)
the total signed cost, allowing any bounded test of $s,y$, is
$O_A(D(1+m)^{-A})$. Summing over a and including all discarded
terms proves (2).

## 3. A nearly fair count of inverse steps

For a path starting at z and taken in the inverse direction, call
it strict if the score $11i-20q$ is positive at every nonempty
prefix, where i is the prefix length and q its odd count. Define
$$
   L_t(q;z)=\sum_{\substack{\text{strict legal inverse paths}\\
                    \text{of length }t\text{ with }q\text{ odd}}}
                      3^q 2^{-t},\qquad
   A_t(z)=\sum_q L_t(q;z).
$$
Include the empty path with weight one. Let
$(P b)(q)=(b(q)+b(q-1))/2$ on sequences indexed by integers.
We prove uniformly in $z\in\mathbb Z_3$ that
$$
            \|L_{t+1}(\,\cdot\,;z)-P L_t(\,\cdot\,;z)\|_1
                                   \ll_A (1+t)^{-A}.               \tag{3}
$$

For each t we can replace z by any positive integer y agreeing
modulo $3^{t+1}$. All required path tests through the next step
agree, since odd inverses consume one trit and doublings none.
At fixed t,q, reverse the path and write its ordinary start as x.
Then $T^t x=y$, and strictness means the forward score
$S_i'=11i-20q_i(x)$ has $S_i'<S_t'$ for every $i<t$.
Each start occurs at most once at this fixed t. Put $R=2^t/3^q$.
All these starts are in
$$
              [R(y-C_0),Ry],\qquad
              R\ge (2/3^{11/20})^t
$$
for an absolute $C_0$. In the forward affine composition each
odd correction is one half times the multiplier of the subsequent
suffix. A suffix of length u has multiplier at most
$(3^{11/20}/2)^u$ by strictness, giving the bound by a geometric
sum. Truncate the interval to positive inputs as necessary.

When $0<S_t'\le t/1000$, use $r=\lfloor t/100\rfloor$.
Strictness forces $q_r(x)>0.53r$ for large t. By the uniformity
of the r-bit parity word on full periods and a binomial tail bound,
there are at most $O(R e^{-c r}+2^r)$ such starts. Their total
weight at this q is exponentially small, since each weighs
$1/R$ and $2^r/R$ is exponentially small.

When $S_t'>t/1000$, use $l=\lfloor t/30000\rfloor$. All scores
through l are automatically less than $S_t'$. Hence membership
in this class at fixed $t,q,y$ is a test on $(q_l(x),T^l x)$,
since subsequent scores and the final state are determined by
these two values. Partition the enclosing interval into intervals
of length $2^l$ and a single remainder. Equation (2) gives
$$
      R^{-1}\left|\sum_{\text{these starts }x}d(x)\right|
                           \ll_A(1+t)^{-A}+2^l/R .
$$

Now extend the inverse paths by one step. The even contribution
from each row is exactly half its weight. The odd contribution is
three halves its weight when $x\equiv2\bmod3$ and $S_t'>9$, and
zero otherwise. Thus the difference from a fair odd extension
is the weighted d-sum divided by two, up to a deletion at scores
at most nine, which is covered by the low-score bound for large t.
Summing over at most $t+1$ grades and increasing A proves (3).

## 4. Positivity and the odd excess

By (3), $A_t$ converges uniformly to a continuous function A on
the ternary integers, as each finite row uses only finitely many
trits. Its mean over ternary residues tends to a positive number.
In fact a given word with q odd steps is legal on one class modulo
$3^q$ by the invertible doubling and the single trit needed at
each odd inverse. Hence the mean of $A_t$ is the probability that
a fair walk with increments $11,-9$ has strictly positive partial
sums through time t. This stays bounded below. Require a fixed
long run of initial positive steps, then use the union bound with
the exponential moment $(e^{-11u}+e^{9u})/2<1$ for small $u>0$.

On a multiple of three the only legal path is all even and the
limit vanishes. Consequently A has a fixed positive lower bound
on some ball $b\bmod 3^K$ of units. For any unit z we can reach
that ball by $e-1$ doublings followed by one odd inverse, with
$e\ge2$ bounded in terms of K alone. Indeed choose
$2^e z\equiv3b+1\bmod 3^{K+1}$. Two generates the units modulo
every power of three, as follows from $v_3(4^{3^i}-1)=i+1$ by
cubing. This prefix is strict. Concatenation therefore gives
$$
               A(z)\ge3\cdot2^{-e} A((2^e z-1)/3).
$$
In particular $A(z)\ge c_0>0$ on all units.

Fix a time s sufficiently large that $A_s(z)\ge3c_0/4$ on all
units and the tail in (3) from s onwards has sum less than
$c_0/8$. For $t>s$, the sum-norm difference between $L_t$ and
$P^{t-s}L_s$ is then less than $c_0/8$ because P is a contraction.
For any fixed H, the mass of the latter on $2q-t>H$ tends to
$A_s(z)/2$ uniformly in z. Indeed every starting grade between
zero and s undergoes the addition of a fair binomial variable,
and symmetry with the vanishing central mass gives the assertion.

Take $H=1$ and choose one sufficiently large t working for all
units. There is a legal path with excess at least two. If it ends
at a nonunit, remove its last odd step and all subsequent doublings.
This loses at most one unit of excess, and the state just before
the removed step is a unit by legality. We can take $B=t$.
Concatenating these bounded-length paths gives the stated lower
frequency since the excess of each completed block is at least one
and an unfinished block can lose at most B.
