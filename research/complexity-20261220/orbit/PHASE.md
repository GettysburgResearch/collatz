# How much of a merger clock can be predicted?

**PROPOSED, conditional on pinned analytic inputs.** Use the shortcut
$T(2a)=a$, $T(2a+1)=3a+2$ and count odd departures by $Q_t$. We
study ordinary positive integers. The estimates below do not assume
the existence of an escape. Two test cases use respectively a first
arrival and the undetermined possibility of an escaping component.

* For any target $y$, let $C$ consist of starts that ever visit $y$.
  Put $(l(x),g(x))=(t,Q_t(x))$ at the **first** visit. The target
  can itself be periodic. In particular this applies to $y=1$.
* For one escaping component with reference $z$, let $C$ consist of
  starts meeting the orbit of $z$. Whenever $T^t x=T^s z$, put
  $(l(x),g(x))=(t-s,Q_t(x)-Q_s(z))$. The two differences are
  independent of the meeting by nonrepetition. The phase of
  [PR 249, Clocks §1][clocks] with reference zero is $-g(x)$.

A missing label is kept as a separate outcome. Write
$\lambda=\log_2 3$, $B=2-\lambda$. Here are consequences for a uniform
integer $X$ in $[2^n,2^{n+1})$.

1. **A list needs order $\sqrt n$ entries.** Each possible value of
   either $l$ or $g$ has probability $O(1/\sqrt n)$, uniformly in
   the target, component and value. This is joint probability with
   $X\in C$. For a fixed $C$ of positive density, $O_\epsilon(\sqrt n)$
   **pairs** suffice to cover all but $\epsilon$ of the conditional
   probability for large $n$.
2. **Both clocks modulo $m$.** For every fixed $m$, conditional on
   such a $C$, $(l,g)\bmod m$ tends in total variation to the uniform
   law on $m^2$ symbols. If $R$ is any sufficiently large continued
   fraction denominator of $\lambda$, the error is
   $O_C(m(R/\sqrt n+1/R))$. In particular along $n=R^4$ this works
   for every $m=o(n^{1/4})$. In the other direction if
   $m/n^{1/4}\to\infty$ the distance tends to one, on **all** bit
   lengths. Section 5 gives the transition scale $D_n$ on **all**
   lengths and the order of the optimal list size in every modulus.
3. **Revealed bits.** With the further input [PR 225, Local progression
   laws (1)][prog], both conclusions persist when the lowest
   $t\le c n$ input bits are shown, for some absolute $c>0$.
   Bounds hold separately for **each** revealed word. A variable
   target for the first-arrival upper bound in this version must lie
   below $2^{n-t}$, to exclude an immediate readout before the end of
   the revealed tape. The covering list can depend on that tape.

In particular an algorithm predicting the exact odd clock on uniform
inputs from the fixed class, with success bounded below, still needs
$\frac12\log_2 n-O_C(1)$ further bit queries in the worst case even
with those low digits for free. Indeed a deterministic depth-$d$
binary decision tree has at most $2^d$ candidate outputs on each such
word. The same success bound holds after averaging over random coins.
The constant also depends on the desired success. This is a classical
output-list argument. It gives no quantum lower bound and does not
require a finite deadline.

**Comparison.** [PR 215, smooth clock groups][groups] already
studied the escape case and the quarter-power obstruction.
[PR 237, Target][target] gives a necessary and sufficient
condition via the scaled dual lattice for fixed first visits,
including varying quotients and a sufficient result with polynomial
phase tests. We are not claiming priority for either the quarter
power or the lattice criterion. Here the focus is the uniform
atom bound, the number of guesses in **all** regimes, and the
conditional versions on escaping components and on each prescribed
low word. Section 6 below extends the list calculation beyond
rectangular moduli and explains how the older criterion enters.

The inputs are [PR 246, Transfer (9)][transfer], its finite-threshold
comparison as in [Gauge §1][gauge] for the fixed-component density
and concentration directions, and the indicated optional progression
estimate. These are proposed research results, including their
Fourier or renewal estimates. We isolate the deductions. An exact
translation of both labels by a near relation between powers of 2
and 3 is useful even though neither label has a stationary law on
the integers.

## 1. A comparison in total variation

For $J=[N,N+H)\subset[1,\infty)$ of real length $1\ll H\le N$ put
$w=\log_2 H$, $\Delta=H/N$. Let $F(J)$ be the subprobability of
$(l,g)$ for the uniform integers of $J$, with mass outside $C$
discarded. Write $\tau_v$ for translation by $v\in\mathbb Z^2$ and
use the sum norm. Except possibly at the one first-arrival target,
membership is invariant and
$$
          (l(x),g(x))=(1,x\bmod2)+(l(Tx),g(Tx)).
$$
For any $A>0$,
$$
 F(J)=\tfrac12 \tau_{(1,0)}F(J/2)+
       \tfrac12 \tau_{(1,1)}F(3J/2)+O_A(w^{-A}).                \tag{1}
$$
The even branch gives the first interval exactly up to weights.
The odd branch gives one class modulo 3 in the second interval,
up to bounded endpoint errors. To remove the class, run both laws
there for $h=\lfloor w/10\rfloor$ steps. Partition into intervals
of length $2^{4h}$, dropping relative mass $O(2^{4h}/H)$ for
remainders and rounding. By [Transfer (9)][transfer] the laws of
$(Q_h,T^h)$ differ in sum norm by $O_A(w^{-A})$. These data determine
the label by propagation for fixed $h$, unless the path crosses a
defective edge earlier. At most $\sum_{i<h}2^i$ integers do so since
every state has at most two predecessors. Their mass on either
population is $O(2^h/H)$, regardless of $y$. This proves (1).

Iterating (1) for $k\le w/3$ costs $O_A(w^{-A})$ after raising the
input exponent. At every date the length is at least $H^{2/3}$.
Average over integers $w/8\le k\le w/4$ and let $p(k,q)$ be the law
of this uniform $k$ followed by $q\sim\operatorname{Bin}(k,1/2)$.
We obtain
$$
 F(J)=\sum_{k,q} p(k,q)\tau_{(k,q)}F(3^q2^{-k}J)+O_A(w^{-A}).
                                                                    \tag{2}
$$
The same range of $k$ can be used for fixed-factor dilations of $J$.

## 2. Uniform atoms

At any specified value of $g$, consider the summand for a given
remaining integer $v$ in (2). Its label $g(v)$ fixes $q$. The
requirement $v\in 3^q2^{-k}J$ then leaves at most two possible $k$
since $1+\Delta\le2$. If specifying $l$ instead, it fixes $k$ and
leaves at most two $q$. Every such pair has probability $O(w^{-3/2})$
by the maximum binomial atom. The conditional weight of $v$ is
$O(1/(\Delta v))$ by the interval length. All remaining integers
are in $[N2^{-w/4},2N(3/2)^{w/4}]$, with reciprocal sum $O(w)$.
Consequently
$$
   \max\{\sup_a\Pr(X\in C,l=a),\sup_b\Pr(X\in C,g=b)\}
                                       \ll 1/(\Delta\sqrt w)       \tag{3}
$$
for $X$ uniform on $J$. In particular a prediction list of
$o(\sqrt n)$ arbitrary values has vanishing success on whole octaves.
The argument works also for a label with an arbitrary additive
offset chosen separately on **every** escaping component, using
their union as $C$. There is no defective edge in that case.

## 3. Two independent small shifts

Translating $p$ by $d=(u,v)$ changes it in sum norm by
$O((|u|+|v|)/\sqrt w)$. A unit shift of $q$ costs twice the
maximum binomial atom after conditioning on $k$, by unimodality.
A unit shift in $k$ costs $O(1/w)$ at the ends and $O(1/\sqrt w)$
in the interior by the one-Bernoulli coupling and the same bound.
Iterate the unit shifts. For $r=3^v2^{-u}$ with $|\log_2 r|\le1$,
apply (2) to $J$ and $rJ$. Reindex the latter by $(k+u,q+v)$,
so the two remaining intervals agree exactly. This gives
$$
 \|F(rJ)-\tau_{-d} F(J)\|_1\ll
             (|u|+|v|)/\sqrt w+O_A(w^{-A}).
$$
On the other hand the two initial uniform laws differ by
$O(|\log_2 r|/\Delta+1/H)$ in sum norm. It follows that
$$
 \|F(J)-\tau_d F(J)\|_1
 \ll (|u|+|v|)/\sqrt w+ |v\lambda-u|/\Delta+w^{-2}.               \tag{4}
$$

Take consecutive continued fraction convergents $P'/R',P/R$ to
$\lambda$. Both $(P',R')$ and $(P,R)$ satisfy $|v\lambda-u|<1/R$
and have coordinates $O(R)$. Their determinant $\pm1$ makes them
a basis modulo **every** $m$. Push (4) down to $(\mathbb Z/m)^2$,
translate at most $2(m-1)$ times and average over all translations.
For the uniform probability $U_m$ on this quotient,
$$
 \|F(J)\bmod m-\Pr(X\in C)U_m\|_1
                       \ll m(R/\sqrt w+1/(\Delta R)).             \tag{5}
$$
No lower bound on the size of the previous denominator is needed.
Fixed $m,\Delta$ give convergence by sending $w$ to infinity and
then $R$ to infinity. For example, one may first reveal any fixed
number of most significant digits as well.

## 4. The matching list and the low digits

Fix one target or escaping component of positive density. The
density input used here is [Gauge §1][gauge] and its real-line
version for arrivals in [Order §1][order]. For clarity, in the
arrival case an edge can be defective only at the target. A fixed
target divisible by three can have zero density. Any escaping
component, and the first-visit class of 1, have positive density
under the stated inputs.

Here is the short stopping argument for the list. In a whole octave
$J=[2^n,2^{n+1})$, iterate (1) until the current interval's left
endpoint in log base two first falls below a fixed large $D$.
This is a comparison of **laws**, without requiring independence
of parities on the original integer. In the comparison process the
log decrement is $1-\lambda e$ for independent fair bits $e$, of mean
$B/2>0$. The expected visits to each unit strip before stopping
are uniformly bounded. Indeed after first entry, return $i$ steps
later requires a sum of $i$ decrements at most one, at exponentially
small probability for large $i$ by the binomial tail. Thus the
accumulated sum norm error is $O_A(\sum_{j\ge D-1}j^{-A})$. One
can first stop also at a finite time and then send that cutoff to
infinity by the positive drift.

The comparison stopping time lies in $2n/B+O_\epsilon(\sqrt n)$
except with probability $<\epsilon$, for fixed $D$ and large $n$.
For example use the maximal second-moment inequality on the
centered sums through $\lceil 3n/B\rceil$ and the fact that the
overshoot is at most one. If the time is $k$, the odd count $q$
satisfies $k-\lambda q\in[n-D,n-D+1]$. There are at most two
choices per $k$. The remaining interval contains only integers
below $2^{D+1}$, so all remaining label pairs belong to a fixed
finite set after discarding missing labels. Choose $D$ large to
make the comparison error small. We obtain the claimed list size
and also
$$
            l=2n/B+O_\epsilon(\sqrt n),\qquad
            g=n/B+O_\epsilon(\sqrt n)                             \tag{6}
$$
with arbitrarily large fixed conditional probability. The argument
also applies to $[N,2N)$ with $n$ replaced by $\log_2 N$. Reducing
the list modulo $m$ proves the distance-to-uniform assertion for
$m\gg n^{1/4}$ with ratio tending to infinity.

Now fix the bottom $t\le cn$ bits, say $X=2^t V+a$. The first $t$
parities depend only on $a$. With $q=Q_t(a)$,
$$
             T^t X=3^q V+T^t a,\qquad 2^{n-t}\le V<2^{n+1-t}.
$$
Here $T(0)=0$ may be used on the residue. Since
$0\le T^t a\le 3^q+(3/2)^q$, this is a uniform progression in
$[N,2N)$, $N=3^q2^{n-t}$, up to a bounded number of points.
The labels differ by the fixed pair $(t,q)$ if there is no first
arrival before $t$. For $y<2^{n-t}$ this exclusion is automatic,
and it is unnecessary for escapes. Apply [Local progression laws
(1)][prog] with modulus $3^q\le N^{c_3}$ by choosing $c$ sufficiently
small, using its exponent for error $O((\log N)^{-3})$. As in §1
we recover the entire label law from the output and count. In the
arrival case at most $2^{\lfloor(\log_2 N)/4\rfloor}$ starting
integers can cross the defective edge during this comparison, a
negligible fraction even in our progression on reducing $c$. Hence
we may apply (3), (5) and the list argument on the full octave
$[N,2N)$, then translate. For fixed $C$ its membership probability
tends uniformly to the original positive density, so conditioning
does not affect the orders of these bounds.

## 5. The effective number of residues on every scale

Let $P_-/R_-$ and $P_+/R_+$ be the consecutive convergents of
$\lambda$ with
$$
                R_-\le n^{1/4}<R_+ .
$$
Put
$$
          D_n=R_-+\sqrt n/R_+,\qquad
          A(n,m)=\min(m,D_n)\min(m,\sqrt n/D_n).
$$
We claim that for each fixed class $C$ as in §4 the smallest list
of residue pairs covering **half** its conditional probability has
size
$$
                     \asymp_C A(n,m).                            \tag{7}
$$
One may replace half by any fixed fraction in $(0,1)$, changing
the constants. This applies uniformly after the low bits in §4
are given, with the list allowed to use them. Furthermore, in
conditional total variation from uniform on $m^2$ pairs,
$$
 \begin{array}{ll}
       m/D_n\to0       &\Longrightarrow\quad d_{\rm TV}\to0,\\
       m/D_n\to\infty  &\Longrightarrow\quad d_{\rm TV}\to1.
 \end{array}                                                       \tag{8}
$$
Thus the transition for the **two** clocks can be described even
inside a large gap of the continued fraction. The assertions make
no prediction about whether such gaps are unbounded. No distribution
law for the continued fraction digits is needed.

For the first line of (8), take the better of (5) with $R_-$ or
$R_+$. The two errors are $O(m/R_-)$ and $O(mR_+/\sqrt n)$,
respectively. The minimum is $O(m/D_n)$. The same reasoning works
with $w\asymp n$ and fixed $\Delta$.

For (7), every label in the fixed class obeys
$$
                    l-\lambda g=\log_2 X+O_C(1).                 \tag{9}
$$
Indeed on a simple positive shortcut path the sum of reciprocal
states is bounded by an absolute constant. One proof treats
$[2^j,2^{j+1})$ and sets aside the last $j$ dates of a finite
segment. The starts with at least $3j/5$ odd departures in the
next $j$ steps number $O(2^j e^{-cj})$ by the parity bijection
and binomial tail. All others have distinct images after those
steps, bounded by $2^{j+1}(3^{3/5}/2)^j+(3/2)^j$, using the
affine formula. The reciprocal costs sum over $j$, including the
discarded dates. First-arrival paths are simple even for a periodic
target. Multiplying the factors $1+1/(3T^i X)$ on odd departures
gives (9), in the escape case after dividing by the corresponding
formula for the reference path at their meeting.

Use the central region of (6), retaining all but an arbitrarily
small fixed mass. There $R_-l-P_-g$ lies in an interval of length
$O_{C,\epsilon}(D_n)$ by (9) and $|R_-\lambda-P_-|<1/R_+$.
Take a second row either from the convergent immediately before
$P_-/R_-$ or from $P_+/R_+$. The first choice gives an interval
of length $O_{C,\epsilon}(\sqrt n/R_-)$ since its denominator
is at most $R_-$ and its error is $<1/R_-$. The second gives
$O_{C,\epsilon}(R_+)$ by the same calculation. Use the shorter,
of length $O_{C,\epsilon}(\sqrt n/D_n)$. The two integer rows
have determinant $\pm1$. They preserve the number of label pairs
over the integers and the number of residue pairs modulo every
$m$. All arguments use **lengths** of intervals, so deterministic
translations and replacing $n$ by a comparable log size in (6)
do not change the bounds. This also proves the required uniformity
when low digits are revealed.

The rectangle just constructed meets $O_{C,\epsilon}(A(n,m))$
residue pairs and contains at most
$$
 O_{C,\epsilon}\big((1+D_n/m)(1+\sqrt n/(mD_n))\big)
                   =O_{C,\epsilon}(\sqrt n/A(n,m))
$$
points of any one residue pair. Since (3) bounds every integer
pair's conditional mass by $O_C(1/\sqrt n)$, the matching lower
bound for a list follows by taking the discarded mass smaller
than half the desired fraction. The second line of (8) follows
because $A(n,m)/m^2\le D_n/m$, then letting the discarded mass
decrease to zero.

The upper bound (9) expresses a real dependence of the clocks.
For example, at $n=R^4$ the two residues can look uniform below
modulus $R$, although the full pair needs only order $R^2$ guesses
for fixed success and nearly all pairs in the natural product
of two $R^2$-length windows are absent. These facts restrict
how a single escaping component could be labelled. They do not
force one to exist or to be absent.

## 6. Optimal lists for any finite quotient

For a finite-index sublattice $\Lambda\subset\mathbb Z^2$ let
$$
    D(l,g)=(l-\lambda g,g/\sqrt n),\quad
    L=D\Lambda,\quad b=\#\{u\in L: \|u\|_2\le1\}.
$$
Allow $\Lambda$ to change with $n$. In the setting of (7), the
smallest list of cosets of $\Lambda$ covering a fixed fraction
in $(0,1)$ of the conditional law has size
$$
                            \asymp_C\sqrt n/b .                  \tag{10}
$$
As before the constants may depend on the fraction. Indeed, in
the scaled coordinates, the part retained by (6) and (9) lies in
a translate of a bounded disk. Each coset contains $O(b)$ points
in that disk by covering with boundedly many sets of diameter one
and subtracting one point inside each occupied set. Apply (3) for
the lower bound. Conversely, select one point from each coset in
the disk and add the $b$ vectors from the unit ball. All these sums
are distinct. The enlarged disk contains $O(\sqrt n)$ points of
$D\mathbb Z^2$ since there are $O(\sqrt n)$ choices of $g$ and
$O(1)$ choices of $l$ for each. This proves (10), including the
low-word version.

Here is the corresponding uniformity test, adapting
[Target][target]. Write $s$ for the shortest nonzero vector length
in the Euclidean dual $L^*$. The distance from uniform in sum norm
is $O_C(1/s+n^{-2})$ when $s$ is large. Moreover it tends to zero
**only if** $s\to\infty$ under the additional singularity input
[Gauge (2)][gauge]. The two choices of diffusive coordinate
$g/\sqrt n$ here and $l/\sqrt n$ in Target make equivalent bounded
linear changes of the plane and its dual.

For sufficiency take a shortest vector $v$ in $L$ and complete it
to a lattice basis $v,w$, possible by primitivity. Reduce $w$
along $v$ so the parallel component has length at most $|v|/2$.
Its perpendicular component has length $h\ge\sqrt3|v|/2$ by
minimality. The dual contains a vector of length $1/h$ normal to
$v$, so $|v|+|w|\ll1/s$. Reduce any coset representative in the
plane into this basis parallelogram. Its preimage $(u,v')\in
\mathbb Z^2$ still represents that coset and has
$|u-\lambda v'|+(|u|+|v'|)/\sqrt n\ll1/s$. Use (4) **once**
for each such representative and average over cosets. This also
works at the comparable log size and after the fixed translation
of §4.

For clarity, the necessary direction uses the following joint limit
on a fixed positive-density class in $[2^n,2^{n+1})$:
$$
   (l-\lambda g-n,\ (g-n/B)/\sqrt n)
                    \ \Rightarrow\ (U+\Theta,Z).                 \tag{11}
$$
Here $U$ is the log base two of a uniform real on $[1,2)$,
$\Theta$ has the ordinary limiting law of $l-\lambda g-\log_2 X$
conditional on membership, and $Z$ is centered normal of variance
$2/B^3$. The three variables on the right are independent. Existence
of the ordinary limit is the real-line statement of [Order §1][order].
Independence of $U$ at an ordinary octave follows by subtracting
the natural means at any fixed pair of relative endpoints.

To verify the Gaussian and its independence, run (1) for the fixed
number $k=\lfloor2(n-n^{3/4})/B\rfloor$ of steps, abandoning
comparisons on paths whose remaining log size first falls below
$n^{3/4}/2$. Such paths in the fair comparison have probability
$o(1)$ by a maximal inequality for centered sums, and errors on
all other paths total $o(1)$. With $q$ the binomial count, the
remaining log size is
$n'=n-k+\lambda q=n^{3/4}+O_{\rm prob}(\sqrt n)$.
The remaining law comes from a fresh ordinary octave there.
The first coordinate of (11) equals the residual clocks' first
coordinate centered at $n'$. Its law converges to that of
$U+\Theta$ uniformly for $n'\ge n^{3/4}/2$, and the membership
probability tends to the same positive constant. Thus conditioning
does not bias the binomial limit. By (6) the residual odd clock
is $n'/B+O_{\rm prob}(\sqrt{n'})$. After adding $q$ and centering,
the diffusive coordinate is $2(q-k/2)/(B\sqrt n)+o_{\rm prob}(1)$.
The binomial central limit theorem proves (11). The argument uses
ordinary log sizes, so also applies with real $n$.

Suppose $s$ stays bounded along a subsequence, and choose a
shortest nonzero $w_n=(u_n,v_n)\in L^*$ there. Its character on
$D\mathbb Z^2/L$ is nontrivial for large $n$. Otherwise
$u_n\in\mathbb Z$ and $-\lambda u_n+v_n/\sqrt n\in\mathbb Z$,
impossible by boundedness and irrationality unless both are zero.
The same applies to each fixed nonzero multiple. Pass to a limit
$(u,v)$ of the vectors. The uncentered character differs from the
one in (11) only by a deterministic phase. Its limiting absolute
expectation at any fixed integer multiple $a$ is the product of
the absolute characteristic functions of $U,\Theta,Z$ at
$au,au,av$, in cycles per unit. The factors for $U$ and $Z$ have
no real zeros, the first by integrating $2^t\ln2$ on $[0,1]$.
If $u=0$, take $a=1$. Otherwise the law of $u\Theta$ modulo one
is singular by [Gauge (2)][gauge], since the real correction is
bounded and a singular circle projection implies singularity on
the line. Thus some nonzero integer coefficient survives by Fourier
uniqueness. This contradicts convergence to uniform. For prescribed
low words use the translated fresh octave of §4 and pass also to
a limit of the ratio of its log size to $n$, bounded away from
zero and infinity. This rescales the Gaussian coordinate by a
fixed positive factor after deterministic centering.

[Check](check_phase.py) replays the finite label identities and the
random-clock anti-concentration count. Infinite estimates and
source hypotheses require mathematical review.

[clocks]: https://github.com/GettysburgResearch/collatz/blob/17b1d1406c5bc5d11a7b30b5a43cdf77fa536007/research/circuit-memory-20261220/CLOCKS.md
[transfer]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
[gauge]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/GAUGE.md
[order]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/ORDER.md
[prog]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md

[groups]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase5/SMOOTH_SOURCE_CLOCK_GROUPS.md
[target]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/TARGET.md
