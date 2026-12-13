# Unwrapping the sum and isolating ordinary inverse words

**Proposed written theorem.** Use the stationary law $\mu$ of the
fair iterated maps $X\mapsto(3^bX+b)/2$ on
$G=\mathbb R\times\mathbb Z_3$, with the same bit in both places.
Use Lebesgue measure times ternary Haar probability. For independent
$U,V\sim\mu$ and $g\ge0$ an integer, write
$$
              H_g=\operatorname{density}(V+3^g U),\qquad
              h_g(D)=H_g(D,D).
$$
The densities exist, are continuous, vanish for nonpositive real
coordinate, and satisfy
$$
    \|H_g\|_\infty\ll (1+g)(2/3)^g,\qquad
    \sum_{D\ge1}h_g(D)=1+O((1+g)^{-1})\asymp1,\qquad
    h_0(D)\gg (1+D)^{-C}\quad(D\in\mathbb Z_{>0}).                 \tag{1}
$$
The exponent C in the last assertion is some finite constant.
For $g\ge1$, $1\le D\le3^g$ integral, the more precise identity is
$$
 \boxed{\displaystyle
      h_g(D)=
      \sum_{\substack{x\ge1\ {\rm odd},\ l\ge1\\
                    Q_l(x)=g,\ T^l x=D}} 2^{-l} B(x),\qquad
      h_0(x)\le B(x)\ll 1+\log x .}                                \tag{2}
$$
The function B defined below is independent of g and D.
All starts in this formula are ordinary positive integers, and
$T(2x)=x$, $T(2x+1)=3x+2$. In particular for every positive x,
including even starts, and every n,
$$
              h_{Q_n(x)}(T^n x)\ge 2^{-n}h_0(x)>0 .                \tag{3}
$$

The inputs are [TWO_PROFILE](TWO_PROFILE.md) and
[PAIR_BOUNDS](PAIR_BOUNDS.md), including their dependencies on
the Subspace Theorem and counted mergers. The lower bound uses
the [finite equal-count certificates](PAIRED_GRAPH.md). A compact
quotient alone identifies only the sum in (1). The identification
of each term, including at deterministic points, requires care.

## 1. Arbitrarily large periods

For $M=2^k$, use $S_M=G/M\Delta\mathbb Z$ with projection $\pi_M$,
where the diagonal consists of pairs of equal ordinary integers.
Use Haar mass M, locally the product measure above. Write
$\tau_M(r)=\pi_M(r,r)$ for a dyadic rational r. We claim that
the projected law has a continuous density $f_{g,M}$. For $M=1$
this is TWO_PROFILE at $a=-1,d=1$. We detail the changes needed
for arbitrary fixed M.

Take X Haar on $\mathbb Z_2$ and $Y=-3^e X+b$, b an integer.
For prescribed counts i,j with $g=e+j-i\ge0$, retain the event
$$
                        Y_n+3^g X_n=0\bmod M                        \tag{4}
$$
in addition to the counts. For $z\equiv-3^j b\bmod 2^n M$ the joint
probability equals
$$
 2^n\Pr\{Q=i,Q'=j,\ C'+3^g C\equiv z\bmod 2^n M\},                 \tag{5}
$$
using independent uniform words on the right. Indeed for the
corresponding words on the left
$2^n(Y_n+3^g X_n)=3^j b+C'+3^g C$. Each compatible pair occurs
for exactly one low n-bit class of X. Numerators use the convention
in PAIRED_GRAPH, reversing chronological parity.

In TWO_PROFILE §§1–4 insert (4) in the suffix probabilities F,
using the prescribed final g. The period in c is now $2^h M$.
The two estimates (4) there still hold. The first follows by
dropping the extra event. In the second, counted merger makes
both final states equal across the two copies, so the extra test
agrees exactly on success. On failure drop the extra test in the
upper bound. Thus the estimates are uniform in M.

Interpolate as before. In (5) of that note choose $q_r$ a multiple
of M congruent to the negative of the ternary coordinate modulo
$3^r$. This is possible by coprimality, and the ambiguity is
$M3^r$, giving exactly the required periodicity. Translation by
$M\Delta\mathbb Z$ preserves the expression. The estimates for (6)
through (8) there are unchanged because the extra event is imposed
only at the end. In particular $q_r=0$ is still allowed at the
specified dyadic representative with numerator $-3^j b$.
At central counts $i=j=\lfloor n/2\rfloor$ and $e=g$ the test
points now run through $\tau_M(z/2^n)$ for $z\bmod M2^n$.
The simultaneous real and ternary approximation in §4 there
works for this grid with the same error, by choosing an integer
near the prescribed real lift in the indicated ternary class.
This proves uniform convergence of its comparison functions to
a continuous function on $S_M$ for fixed g,M.

Assign mass $2^{-n}$ to each grid point. The resulting measures
tend weakly to Haar mass M. For instance after dividing both
coordinates by M these are M times the usual probability grids
at depth $n+k$. By (5) divided by the product of the two central
binomial probabilities the limiting function is the density of
the projected sum conditional in the limit on those counts.
The unprojected central-word convergence of TWO_PROFILE §5
identifies the limit as $\pi_M(V+3^g U)$. This proves the claim.

## 2. Removing the period

We first show that the projection to $S_1$ of the portion of the
law with real coordinate exceeding $3^g R$ has density bounded by
$C R^{-\eta}$ almost everywhere for $R\ge1$, uniformly in g,
for some $\eta>0$.

Prescribe counts i,j on the outer l letters of $U,V$ respectively.
The tail of $2^l(V+3^g U)$ after subtracting the two numerators
is $3^j V'+3^{g+i} U'$. Its projection has uniformly bounded
density by PAIR_BOUNDS §5, since multiplication by three is an
automorphism of $S_1$. For example its inverse subtracts an integer
matching the trit before dividing both coordinates by three.
For fixed tails, each lift under multiplication by $2^l$ has
unconditional prefix weight at most
$$
        4^{-l}\min\left(\binom li,\binom lj\right).
$$
Indeed the lift specifies $C'+3^g C$ modulo $2^l$ and each
numerator is distinct modulo $2^l$ at its fixed count. Summing
a nonnegative test function over all lifts and then integrating
against the projected tail law costs at most $C2^l$ times its Haar
integral. This bounds the density contribution by
$C\min(p_l(i),p_l(j))$ with the fair binomial probabilities.

The part where either arm has more than $.60l$ ones for any
$l\ge L$ therefore costs $O(e^{-cL})$ in projected density,
by summation over the counts and l. On the complement both real
coordinates are at most $C(3/2)^L$. Indeed bound the first L
terms of the series by the all-ones sum and the later terms by
the geometric series with ratio $3^{.60}/2<1$. Choosing L gives
the assertion. The same bound holds under any $\pi_M$ since the
projection from $S_M$ to $S_1$ is locally measure preserving.

On a compact strip $|x|\le R_0$ the continuous pullbacks of
$f_{g,M}$ and $f_{g,M'}$, for powers of two $M'>M>2R_0$, differ
by at most $C((M-R_0)/3^g)^{-\eta}$ for $M-R_0\ge3^g$.
Indeed the omitted lifts have positive real coordinate at least
$M-R_0$ or have zero mass. This bound holds first almost everywhere
and then everywhere by continuity. Their locally uniform limit
is continuous and represents the original law on G, by testing
on any compact strip as the period goes to infinity. Call it
$H_g$. It vanishes at real coordinate zero by continuity from
the negative side. The periodization identity
$$
      f_{g,1}(\pi_1(x,z))=\sum_{D\in\mathbb Z} H_g(x+D,z+D)          \tag{6}
$$
holds everywhere. Each finite partial sum of the far tail obeys
the same bound just proved, first almost everywhere, then
everywhere, giving locally uniform convergence. In particular
$\|H_g\|_\infty\ll1$ and (6) gives the sum in (1) by TWO_PROFILE
and PAIR_BOUNDS.

## 3. Positive values and stopping at a prescribed odd count

For a word w write $q(w)$ for its count and $C_w$ for its
numerator. A fixed prefix v for V and w for U, both of length l,
with $r=q(v)\le g+q(w)$, contributes to $H_g(P)$ exactly
$$
  2^{-l}\mathbf1_{\{2^lP-C_v-3^g C_w\in3^rG\}}\,
     H_{g+q(w)-r}\left(\frac{2^lP-C_v-3^g C_w}{3^r}\right).          \tag{7}
$$
Here scalars added to points are diagonal. The two prefixes have
probability $4^{-l}$ and multiplication by $3^r/2^l$ scales volume
by $2^{-l}$, including the ternary factor. Each expression is
continuous on G since the indicator uses a clopen condition.
If $r>g+q(w)$ one interchanges the two tails, scaling by the
smaller power instead. Hence every finite decomposition is
pointwise, and one summand gives a lower bound everywhere.

At $g=0$ an equal-count edge $D\to E$ from PAIRED_GRAPH thus gives
$h_0(E)\ge2^{-l}h_0(D)$. Some positive integer has positive value
by (6) and the lower bound on $f_{0,1}$. From this fixed integer
the certified graph reaches every positive integer with total
length $O(1+\log E)$. This proves the last assertion of (1).
For the ordinary length-n path from x, take its reversed parity
word for v and n zeros for w, with $g=Q_n(x)$. Applying (7)
at the endpoint gives (3).

For $g\ge1$ stop v on its g-th one in outermost-first order.
At each such prefix of length l and $P=(t,z)$ satisfying
$2^lz\equiv C_v\bmod3^g$, put $P_v=(2^lP-C_v)/3^g$. Its
contribution summed over all w is
$$
        2^{-l}\sum_{|w|=l}H_{q(w)}(P_v-C_w)
                 \le C(l+1)2^{-l}.                                \tag{8}
$$
For each count the $C_w$ are distinct integers, so this follows
from (6). For the remainder at depth L, fix v with $r<g$.
The same bound with l replaced by L applies using integer shifts
$3^{g-r}C_w$ in (7). Summed over such v this is
$O((L+1)\Pr(\mathrm{Bin}(L,1/2)<g))\to0$ for fixed g, uniformly
in P. Thus the stopped expansion is valid pointwise.

For a specified z, condition on the first one of v at position a,
starting at one. Its contribution to the normalized numerator
modulo three is $2^{-a}$. Hence the initial trit either rules out
all choices or prescribes the parity of a. The remaining target is
$(2^a z-1)/3$ modulo $3^{g-1}$, by the word formula.
At each stage the total permissible weight $\sum 2^{-a}$ is at
most $2/3$, and $\sum a2^{-a}\le2$. Iterating, the sum of
$(l+1)2^{-l}$ over the compatible v is at most
$(2/3)^g+2g(2/3)^{g-1}$. This proves the exponential bound in (1).
In particular $h_g(D)=0$ for $3\mid D$ and $g>0$.

## 4. Ordinary predecessors and the launch weights

At $P=(D,D)$ with D a positive integer each compatible v gives
the ordinary integer
$$
                        x=(2^l D-C_v)/3^g .
$$
Reading v backwards gives its actual parity word. Indeed the
last letter of v is forced by reducing $3^g x+C_v$ modulo two,
then divide by two after that affine step and repeat. The start
is odd because the stopped letter is one. It is positive since
nonpositive integers stay nonpositive. Conversely every pair
$(x,l)$ in (2) produces exactly this stopped v. Thus even with
the weights in (8) replaced by $2^{-l}$ the corresponding sum
over ordinary predecessors equals the ternary probability
$\Pr(V_3\equiv D\bmod3^g)$, where $V_3$ denotes the ternary
coordinate.

For any positive integer x define
$$
                 B_l(x)=\sum_{|w|=l}h_{q(w)}(x-C_w).
$$
These increase with l by prefixing zero to w. Once $2^l\ge x$
they stabilize at a value B(x), since the extra words of length
$l+1$ starting with one have $C_w\ge2^l$ and the densities vanish
at nonpositive real coordinates. The zero word and (6) give
$h_0(x)\le B(x)\le C(1+\log x)$. In the range of (2) one has
$x\le2^l D/3^g\le2^l$, so (8) gives exactly (2).
For arbitrary positive D keep $B_l(x)$ instead of B(x).

The B weights have a macroscopic normalization too. For any
continuous function F with compact support in $(0,1)$,
$$
      2^{-l}\sum_{x\ge1}B(x)F(x/2^l)
                \longrightarrow \mathbb E F(U_{\mathbb R}).        \tag{9}
$$
Indeed replace B by $B_l$ on the support. This gives the average
over w of
$\sum_{D\ge1}h_{q(w)}(D)F((C_w+D)/2^l)$.
For $q(w)\le .60l$, the part with $D>\epsilon2^l$ tends to
zero uniformly by the tail bound of §2. Larger counts have
exponentially small probability and bounded total mass.
Uniform continuity now permits removing $D/2^l$ and (1)
permits replacing the sum of the weights by one in the average.
The real normalized numerator converges in law to the indicated
stationary coordinate, as required.

## 5. What the estimate would have to resolve

For $g=Q_n(x)$ and $D=T^n x$, (3) gives
$$
       \frac{3^g}{D}h_g(D)\ \ge\
       \frac{h_0(x)}{x}
       \prod_{\substack{0\le j<n\\T^j x\ {\rm odd}}}
                           \frac{3T^j x}{3T^j x+1}.               \tag{10}
$$
On an escaping positive path this stays bounded away from
zero by the [simple-path reciprocal bound](../tensors/TRIT_RESIDUES.md#2-a-real-section-with-an-isolated-starting-integer).
The general upper estimate in (1) gives only $O((g+1)2^g/D)$.
An attempted improvement must address other inverse branches
in (2). Even if x belongs to the standard component its contribution
is strictly positive at every time. The estimate (10) does not
exclude escape or additional cycles.

For instance, for $g\ge1$ and $0<2D<3^g$, with
$Z_g(D)=3^g h_g(D)/D$, expanding one bit on each arm gives
$$
 Z_g(D)=Z_g(2D)+
    \mathbf1_{D\equiv2\bmod3}\left(1-\frac1{2D}\right)
                   Z_{g-1}((2D-1)/3),
$$
omitting the second term when the congruence fails. The scaled
arm must start with zero by real support. The two terms are the
ordinary even and odd inverse branches. Positive mass carried
by one trajectory is compatible with additional mass from the
other branch.
