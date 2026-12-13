# Almost quadratic rank in the log of the floor

**PROPOSED written theorem.** Use $2^{a_i}x_{i+1}=3x_i+1$
on N positive odd states with $a_i\ge1$, $x_i\ge s$ and
$N\ge s^\epsilon$ for fixed $\epsilon>0$. Write
$H=\log_2 s$, take $s\to\infty$ and use binary logs.
Consider either of the following tests.

* $n_i=x_i$ where $x_i\le s^{2-\tau}$ for fixed $0<\tau<1$.
* $n_i=|f(x_i)|$ at $x_i\le s^C$, with f a fixed primitive
  irreducible integer polynomial of degree at least two
  and $C>1$ fixed.

There are no upper restrictions on the other dates.
In particular the first test includes every low date
$x_i<4s$ on a primitive cycle of minimum s, taking N its
least odd period by [G26 §1](../grid/SHORT_PERIODS.md).
All constants may depend on the fixed parameters.
Set
$$
                    R=\frac{H^2}{\log H},\qquad
                    R'=\frac{R}{\log\log H}.
$$

**A moving prime pool.** Take any set S of B primes.
For some $\delta,\xi>0$, at all but
$O(N(B/R+s^{-\xi}))$ tested dates, simultaneously for all
integers $k\ge2$,
$$
          \boxed{\displaystyle
        \prod_{\ell\notin S,\ k\nmid v_\ell(n_i)}\ell>s^\delta.}  \tag{1}
$$
Here and below valuation coordinates are at primes.
For example one can take all primes up to $o(H^2)$ and
still have $o(N)$ exceptions by Chebyshev.

**An arbitrary low-dimensional span.** Put
$G=\langle g_1,\ldots,g_B\rangle$ for positive rational
generators, and let b be any positive rational. Then
for each fixed integer $k\ge2$ uniformly,
$$
       \boxed{\displaystyle
   \#\{i\text{ tested}: n_i\in bG\,\mathbb Q_+^{\,k}\}
                         \ll N(B/R+s^{-\xi}).}                   \tag{2}
$$
For the union over all k, assume
$|v_\ell(g_j)|,|v_\ell(b)|\le H^{C_0}$ for fixed $C_0>0$.
Then
$$
       \boxed{\displaystyle
   \#\{i\text{ tested}: n_i\in bG\,\mathbb Q_+^{\,k}
                         \text{ for some }k\ge2\}
                         \ll N(B/R'+s^{-\xi}).}                  \tag{3}
$$
If the valuation bound is relaxed to $2^{H^{C_0}}$, (3)
holds with $R'$ replaced by $R/\log H$. Choices of
generators and primes can be made after seeing the path.

Thus from any set of at least $\eta N$ tested dates with
$\eta>0$ fixed, one can select $\gg_\eta R'$ **individual
values** generating a free direct summand of the valuation
lattice, even after deleting up to $c_\eta R'$ prime
coordinates. The rank over every fixed prime field is
$\gg_\eta R$ even after deleting $c_\eta R$ coordinates.
Without the simultaneous requirement on individual values,
the integer Smith form gives $\gg_\eta R$ unit factors.
These are near-quadratic bounds in H with a height range.
Compare [ORBIT](../fields/ORBIT.md), which permits
unbounded heights and works on arbitrary long distinct
paths without a floor restriction.

This uses [FIBRES (1)](FIBRES.md) and [SATURATION §2](SATURATION.md)
with their dependencies. The change from SATURATION is that
we need few **observed** projection patterns. Abstract vectors
of the same size in the prime pool can have many more patterns.
We control the observed ones with a version of the larger
sieve in [PRIVATE §1](PRIVATE.md) that charges both collisions
and single roots. We spend some extra information to name
a different prime pool at each date in the varying-modulus case.

## 1. Simultaneous tests on a list of small prime pools

Let $S_1,\ldots,S_M$ be sets of at most B primes each, with
$1\le M\le H^{C_1}$, $0\le B\le H^2$, $C_1$ fixed.
For any fixed $\alpha>0$ the number of tested dates with
$$
             \#\{\ell\in S_u:\ell\mid n_i\}
                    \ge \alpha H/\log H\quad\text{for some }u
$$
is bounded by
$$
        \boxed{\displaystyle
          O_\alpha\big(N(B\log(2M)/R+s^{-\xi})\big).}             \tag{4}
$$
For this estimate $\xi$ and constants may depend on $\alpha,C_1$.
We may omit primes below $\sqrt H$, reducing $\alpha$
by a factor two for large H.

Partition the path starting with the first tested date
into consecutive pieces of accumulated division clock
at most
$$
                    L=\left\lfloor cH/\log(2M)\right\rfloor
$$
within a piece, choosing c small enough below. Close
a piece just before a step that would exceed the budget,
starting the next piece at the next state. The sum
of the clocks from the first tested date is
$O_C(N+H)=O_C(N)$ by $a_i\le2+\log x_i-\log x_{i+1}$,
so there are $O_C(1+N/L)$ pieces. In each nonempty
tested piece use the first tested state X as origin.

Fix the word of exponents after that origin in its
piece. For a column j let $A_j$ be the cumulative
clock there and $x_{i+j}=(3^jX+C_j)/2^{A_j}$.
Represent the values by the primitive polynomials
$F_j(X)$ as in PRIVATE §§2,4. These are pairwise
coprime over the rationals, with degrees bounded by d
and log coefficient sizes $O_f(L)$ for a fixed d.
Their zeros modulo primes greater than three record
the desired divisibilities. For the raw states this is
the strict increase of $3^{-j}C_j$. In the second
test the rational affine changes preserve irreducibility
and the distinctness argument in PRIVATE §4 applies.

Choose a subset J of $b_0\ge1$ columns and assign to
each $j\in J$ one label $u_j\le M$. For $\ell\ge\sqrt H$
and residues z define $w(\ell,z)$ to count those
$j\in J$ with $\ell\in S_{u_j}$ and $F_j(z)=0\bmod\ell$.
Then
$$
          D_0=\sum_{\ell,z} w(\ell,z)^2\log H
                   \ll_f b_0 B\log H+b_0^2 L .                   \tag{5}
$$
The linear part counts at most d roots per prime per
column by primitivity. The remaining ordered pairs have
at most d common residues at any prime dividing their
nonzero resultant, which has log $O_f(L)$. Since
$\log H\le2\log\ell$, summing over these primes gives
the second term.

Let $\mathcal X$ be the set of distinct candidate
integers $1\le X\le s^{C_2}$ in this word for which
all the assigned tests hold, using $C_2=\max(2,C)$
or just 2 for raw states. For $Z=|\mathcal X|$ and
$r(\ell,z)=\#\{X\in\mathcal X:X=z\bmod\ell\}$,
$$
 \begin{split}
    (Z b_0\alpha H/2)^2
       &\le D_0\sum_{w>0} r(\ell,z)^2\log H\\
       &\le D_0(2 C_2 H Z^2+D_0 Z).
 \end{split}                                                       \tag{6}
$$
Indeed each pair of distinct X contributes only primes
dividing its difference, and there are at most
$D_0/\log H$ nonempty residue tests for the diagonal.
This is weighted Cauchy as in PRIVATE (6).

Choose c small enough depending on $\alpha,f,C_2$.
Then for $b_0>K_\alpha B\log H/H$ with $K_\alpha$
sufficiently large, (5) makes the first term on the
last line at most half the squared lower bound.
Consequently $Z\ll H^{O(1)}$. There are at most $2^{L+1}$
words and $(1+M)^{L+1}$ choices of J and its assignments
per word. Make c still smaller so these costs together
are $\le s^{a/2}$, where $0<a<\epsilon$ is small enough
that no state repeats in $s^a$ consecutive dates by
G26 §1. Each possible origin X occurs $O(Ns^{-a})$
times on the path. Thus the pieces with more than
$K_\alpha B\log H/H$ marked columns cost at most
$O(Ns^{-\xi})$ dates in total for some $\xi>0$, even
charging $L+1$ dates per piece. Summing that threshold
over all remaining pieces proves (4).

## 2. Few observed projections

Take $\xi_0>0$ from FIBRES (1), so that each fixed
power class costs $O(Ns^{-\xi_0})$ tested dates,
uniformly in the exponent. Every $n_i$ has log at most
$C_3H$ on these dates. At a date outside (4), the vector
of integer valuations restricted to any of the pools
has at most $\alpha H/\log H$ nonzero entries.
For one pool the count of such vectors is at most
$$
          (1+B(1+C_3H))^{1+\alpha H/\log H}
                               \le s^{\xi_0/8}                   \tag{7}
$$
by taking $\alpha$ sufficiently small once and for all.
This leaves room also for polynomially many pools and
power moduli.

For (1) take a single pool S, treating $B>H^2$ trivially.
It suffices to test prime exponents $p\le C_3H$ and
one prime greater than $C_3H$. Indeed every larger prime
gives the complete support, and for a prime divisor of k
each valuation nonzero modulo that prime is nonzero
modulo k. If (1) fails at one of these primes, the
outside support modulo p is encoded by a squarefree
integer at most $s^\delta$. There are at most $s^\delta$
choices. Each has at most $O(\delta H/\log H)$ prime
factors by the factorial bound, so recording their
valuation residues costs $O(\delta H)$ further bits,
since the original valuations are at most $C_3 H$.
Together with (7), for sufficiently small fixed $\delta$
this gives fewer than $s^{\xi_0/2}$ possible classes per p.
Apply FIBRES and (4) to obtain (1).

For (2) choose a prime divisor p of k. On the allowed
valuation coset modulo p some at most B pivot prime
coordinates suffice to recover the full vector modulo p.
Use those as the single pool. By (7) and FIBRES the
unmarked hits have total $O(Ns^{-\xi})$ for a fixed
$\xi>0$. This proves (2).

## 3. Several pivot tests and all moduli

Let A be the valuation matrix of the generators of G,
and $r_0\le B$ its rational rank. Take a nonzero minor
of order $r_0$, determinant D and rows I, allowing
$D=1$ at rank zero. We may suppose $B\le H^2$.
At primes $p\nmid D$ projection to I is injective
on the allowed coset. For $p\le C_3H$ these primes
are handled separately by (7) and FIBRES on unmarked
dates. For larger p apply [SATURATION §2](SATURATION.md)
with the list (7) on I. In detail, the integer projection
fixes a rational vector w from those minor columns and
the translate, with $D w$ integral of polynomially
bounded bit size in H. For any hit the full vector
agrees with w modulo p. If all entries of w are integers
between zero and $\lfloor C_3H\rfloor$, then the full
vector equals w for any such p, since p exceeds this
range. Otherwise take one coordinate j outside this set.
Every possible p divides one of the nonzero integers
$D(w_j-u)$ for $0\le u\le C_3H$ integral. This gives
polynomially many possibilities per projection, and
for each p the full vector of any hit is unique.
Thus only $s^{\xi_0/8+o(1)}$ values need be tested
here, which can be charged to their square classes.
This part works for either valuation bound.

The number of primes dividing D is polynomially bounded
in H under either bound by Hadamard. Under the larger
valuation bound simply take one pivot pool per prime,
plus I. This uses $M\le H^{O(1)}$ pools of size at most B.
Apply (4) and charge the unmarked hits at each such p
by (7) and FIBRES, obtaining the stated bound with
$R/\log H$.

Under the smaller bound $\log|D|\ll_{C_0} B\log H$ for
$B\ge1$. For each exceptional prime let $k_p$ be the
deficiency of the minor's rank modulo p. As in
[ORBIT §4](../fields/ORBIT.md), $p^{k_p}\mid D$ and
one can add at most $k_p$ prime coordinates to I
to obtain an injective projection on the whole coset.
We have $\sum k_p\ll B\log H$. Group the exceptional
primes into $O(1+\log H)$ groups of deficiency sum at
most $2B$ by closing a group when the sum first reaches
B, unless B is zero in which case there are none.
Use I and the union of the extra coordinates for
each group as one pool, and include I itself. Thus
the pools have size at most $3B$ and
$\log(2M)=O(\log\log H)$. We may take $3B\le H^2$
since the desired bound is trivial otherwise. Using
(4) for these pools, (7) with $3B$ there and FIBRES
gives (3).

To see the selection assertion, put the deleted primes
among the generators, take $b=1$ and choose successive
values avoiding (3) with all the previous choices as
additional generators. This works up to a sufficiently
small multiple of $R'$ depending on $\eta$, since the
valuations of all generators are $O(H)$. The selected
columns after the deletion remain independent over
every prime field and so generate a free direct summand
by integer Smith form. For any one prime field use
(2) instead. Every prime dividing one Smith invariant
factor divides all subsequent ones, giving the claim
about unit factors.
