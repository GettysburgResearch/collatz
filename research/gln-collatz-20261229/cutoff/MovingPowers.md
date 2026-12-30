# Growing exponents on ordinary powers of the same base

**Explore · PROPOSED · source-qualified.** No modular reduction
of any power is made. This follows a different route from
[PR 230, Polynomial][pol] and [PR 237, Windows][win].
They give richer families at fixed degrees. We allow the
degrees themselves to move, obtain a finite comparison for
the **entire vector** of late integer trajectories, and
deduce a conditional consequence of a single failure.

## 1. Statements

Let X be a large positive integer, $n=\log_2 X$, $L=\log n$,
$$
 D=\lfloor(\log_2 L)/4\rfloor,\qquad
 \epsilon=L^{-1/8},\qquad \kappa=L^{-2/3}.
$$
Let V be a uniform integer in $[X,2X)$ and let U be
uniform real on that interval. Compare these two vectors,
indexed by **all** $1\le a\le D$,
$$
           V^a,\qquad Y_a=\lfloor U^a(1+J_a)\rfloor ,           \tag{M1}
$$
where the $J_a$ are independent uniforms on $[0,X^{-\epsilon}]$,
independent of U. In the second law the starts are independent
**conditional on U**. Put $N_a=(4X)^a$, $d_a=\log_2 N_a$
and $t_a=\lfloor(1-\kappa/10)d_a/\lambda\rfloor$ as
in [Ordinary](Ordinary.md).

**Finite comparison.** The joint laws of all the grades
and integer states at dates $t_a$, including every subsequent
trajectory, differ in sum norm by
$$
                       O(D^2 L^{-1/16}).                        \tag{M2}
$$
One may include all first visits at each coordinate to
states below $N_a^{\kappa/20}$, including times and grades
and infinity on misses. This uses [Sparse](../analytic/Sparse.md)
and [PR 248, Pair (P)][pair] with their inputs. No Euler
product or uniform Subspace Theorem in growing dimension
is needed.

**Consequences for the ordinary conjecture.** Fix a finite
coloring of components, or a fixed finite list of visit
indicators, and let p be the ordinary distribution of the
resulting label. Then:

* For any **fixed number** of distinct degrees between
  1 and D, even chosen anew at every X, the joint law
  of the labels of $V^a$ tends to independent draws from p.
* There exists a coupling of the full label word with
  D independent draws from p with expected Hamming distance
  $o(D)$, even with an $o(1)$ mismatch probability
  **uniformly at each coordinate**.
* In particular, if a single ordinary counterexample exists,
  then for almost every base in the sense of natural density,
  a fraction $1-d_1+o(1)$ of these powers are actual
  counterexamples, in the concentration sense made precise
  in §5. One can replace the window by any predetermined
  growing subset of the indicated degrees.

The label conclusions use [PR 230, Arcsine (1)][arc] and
the density inputs of [Components](Components.md). The
fraction $1-d_1$ has not been shown to vanish. We separate
the proof into a comparison of character means, a transfer
step for trajectories and the passage from a shared real
base to the limiting marginals.


## 2. Elementary cancellation with moving degree

Write $e(t)=\exp(2\pi i t)$. We first claim
$$
 \left|\mathbb E\, e\left(\sum_{a=1}^D\beta_a V^a\right)\right|
       \le X^{-2L^{-1/2}}
\quad\text{if}\quad
 \max|\beta_a|\le X^{-\epsilon/2},\quad
 T_0=\max X^a|\beta_a|\ge X^{\epsilon/4}.                         \tag{M3}
$$
The same bound holds with V replaced by U, even if each
coefficient is multiplied by any constant in $[1,2]$.
For the integral only the lower bound on $T_0$ matters.

Here are details retaining the degree dependence. Write
$P(v)=\sum\beta_a v^a$, $\theta=\epsilon/16$ and
$u=\log_X T_0$. For the discrete estimate choose the
integer $1\le k\le D$ with
$k-1-\theta<u\le k-\theta$. The bounds on $T_0$ ensure
this range, and a maximizing monomial has degree at
least k since lower degrees give at most
$X^{k-1-\epsilon/2}$. For the integral take $k=1$.

The polynomial
$$
                  G(w)=X^k P^{(k)}(Xw)/T_0
$$
has some coefficient of magnitude at least one and has
supremum at most $\exp(O(D\log(2D)))$ on $[1,2]$.
Outside a union of $O(D)$ intervals of total length
at most $X^{-\theta/(32D)}$ there, we have
$$
        X^{-\theta/16}\le |G(w)|\le X^{\theta/16}.                \tag{M4}
$$
Indeed a sublevel set of measure m contains $D+1$ points
mutually separated by $m/(3D+3)$, by greedy deletion.
Interpolating at these points bounds every coefficient
by $(D+1)X^{-\theta/16}(C D/m)^D$, proving the estimate.
The interval count follows by solving the two level
equations, handling a constant separately. Split again
at the zeros of the derivative if needed.

For the integral, use monotonicity and integration by
parts on each remaining interval, at cost
$O(X^{\theta/16}/T_0)$ per interval after normalization.
For discrete $k=1$ use the first derivative sum bound
there. Indeed if $0<\alpha\le|P'|\le1/2$ and $P'$ is
monotone then the sum costs $O(1/\alpha)$ by telescoping
$e(P(v+1))-e(P(v))$ with weights
$1/(e(P(v+1)-P(v))-1)$ of size and total variation
$O(1/\alpha)$, using the fixed sign. Endpoints cost
$O(1)$ per interval. The upper derivative restriction
here follows from $u\le1-\theta$.


For $k\ge2$ set
$$
 b=\max(\theta/4,k-1+\theta/4-u),\qquad
 H=\lfloor X^{b/(k-1)}\rfloor.
$$
In particular $\theta/4\le b<5\theta/4$ and
$-1+\theta/4\le u-k+b\le-3\theta/4$.
On each good interval apply $k-1$ rounds of differencing
with positive steps $h_i\le H$. For clarity, Cauchy–Schwarz
on an H-translate average of the zero-extended summand
bounds its squared absolute sum normalized by $X^2$ by
$$
     2/H+(4/H)\sum_{h=1}^H
             X^{-1}\left|\sum_v z_{v+h}\overline{z_v}\right|.
$$
All sums have support on subintervals of length at most X
in integer count. The products after l rounds have phase
$\Delta_{h_l}\cdots\Delta_{h_1}P$ on the common intersection.
At a step, the fraction of $h<H X^{-\theta/(32D)}$
is at most $X^{-\theta/(32D)}$. Discard these using one,
and for the other terms use the worst remaining bound
at the next round. The diagonal $1/H$ is also
$O(X^{-\theta/(32D)})$.

For retained tuples the derivative of the remaining phase
is the multiple integral of $P^{(k)}$ over the step box,
of the same sign everywhere and monotone. By (M4), the
bound on $u-k+b$ and
$$
 X^{b-\theta/32}2^{-D}\le \prod_i h_i\le X^b,
$$
its magnitude lies between $X^{-1+\theta/8}$ and
$X^{-\theta/2}$. The preceding first derivative argument
costs $O(X^{-\theta/8})$ in normalized sum. Taking the
successive square roots gives, with an absolute C,
$C^D X^{-\theta/(32D\,2^{k-1})}$ per interval, which
suffices even after summing and including the bad set.
Indeed $2^D\le L^{1/4}$ and $\theta=L^{-1/8}/16$.
This proves (M3).


## 3. Adding short shifts

Let $W_a=V^a+B_a$ with independent shifts uniform on
$0\le B_a<\lfloor X^\epsilon\rfloor$, independent of V.
All W and Y coordinates belong to $[1,N_a]$. We have
$$
 \sup_{\beta\in\mathbb R^D}
 \left|\mathbb E e(\beta\cdot W)-\mathbb E e(\beta\cdot Y)\right|
                         \le X^{-L^{-1/2}} .                     \tag{M5}
$$
Reduce each frequency to $[-1/2,1/2]$ by integrality.

* If some $|\beta_a|>X^{-\epsilon/2}$, summing its
  shift gives $O(X^{-\epsilon/2})$ for W. For Y,
  condition on U. The uniform real interval being rounded
  down has length at least $X^{1-\epsilon}$ so summing
  that coordinate costs $O(X^{-1+3\epsilon/2})$, including
  the two ends.
* Otherwise, for $T_0\ge X^{\epsilon/4}$ apply (M3)
  to V and to U conditional on the multiplicative jitters.
  Rounding costs at most $2\pi D X^{-\epsilon/2}$.
* At smaller $T_0$, couple $V=\lfloor U\rfloor$ to U.
  The difference of phases in turns is bounded by
  $C D^2 2^D T_0(X^{-1+\epsilon}+X^{-\epsilon})$
  by the derivative bound on each monomial and the
  sizes of the shifts.

For comparison to the original integer powers, take
$m=\lfloor n/3\rfloor$. Except at cost $O(1/n)$ we can
condition on $s=v_2(V)\le\log_2 n$. Given s,
$Z=V/2^s$ is uniform among the odds in the corresponding
interval. At date $sa$ the two starts $V^a,W_a$ have
states and counts
$$
              (Z^a,0),\qquad (3^g Z^a+c,g),
             \quad c=T^{sa} B_a,\quad g=Q_{sa}(B_a).
$$
Use $T(0)=0$. The joint dependence needed to merge over
the next m dates is only on $Z^a\bmod 2^m$ for each fixed
a and shift. Its density relative to uniform residues is
$O(a)$. Indeed $Z\bmod2^m$ has bounded density by counting
and the power map on odd residues has kernel of size at
most $2a$ from the decomposition into cyclic groups of
orders 2 and $2^{m-2}$. This decomposition also follows
by taking $-1,5$ as generators, since
$v_2(5^{2^j}-1)=j+2$ by squaring.

Now $g\le sa$ and $\log(1+c)=O(1+sa+\epsilon n)$.
By Pair (P) the probability of a missed merger is at most
$$
         C a\big((1+sa)/\sqrt n+\sqrt{\epsilon}\big).
$$
Sum over the coordinates. Merger including counts persists
through date $t_a$. Neither true start could visit any
of our small targets by date $sa+m$, by positivity and
halving at worst. This proves the needed comparison of
V powers to W at cost $O(D^2 L^{-1/16})$.


## 4. The correlated reference law

We spell out the change to [Joint §2](Joint.md) since
Y has a common macroscopic parameter and its joint density
can be large. Its individual densities relative to uniform
on $[1,N_a]$ are at most $C4^D$. Indeed at fixed jitter
the derivative of $U^a(1+J_a)$ is at least $a X^{a-1}$.
Thus the height, grade, fractional-part and binary event
**upper bounds** used for a single marginal in Ordinary
hold at this loss. In particular we may bound all discarded
paths in Y by summing over individuals. We never need
a uniform approximation for the joint law of its initial
parities.

For W, transfer the needed binary and fractional upper
bounds from Y using (M5). Any event on $2^{l}$ binary
residues of a prescribed cut state costs at most
$O((1+d_a)^2 2^l)$ in Fourier sum norm, as in Ordinary
§3. With $l$ at most the block length plus one this gives
a comparison error at most $X^{-L^{-1/2}/2}$ since
$\kappa D=o(L^{-1/2})$. The fractional-part test costs
only $O((1+d_a)^2)$. In particular the expected absolute
projection error under either law is bounded by the
uniform-group error times $O(4^D)$ plus an exponentially
small term, since we can use the same comparison on every
binary class and the supremum bound of (O6). The ceiling
estimate works with the same loss.

Use the projections at $\rho=\kappa/100$, with
$s_i=\lfloor n^{\xi_i}\rfloor$ for the equally spaced
exponents of Joint over all $J=O(D L^{2/3})$ tests.
Here $\log d_a=L+O(\log(2D))$. Successive ratios are
at least $\exp(c L^{1/3}/D)$, which absorbs all earlier
log supremum costs compared with $\rho^2 s_i$. The
uniform norm error justification in [Separation §1](Separation.md)
holds since $\kappa\ge(\log d_a)^{-3/4}$.
The retained product count has logarithm at most
$n^{1/25+o(1)}$ and even after summing the early
replacement errors the cost is $O(e^{-c n^{1/25}})$.
Here the height loss $8^{O(1/\kappa)}=n^{o(1)}$ is inside
the logarithm of the count. As in Joint the combined
Fourier cost, including an arbitrary table of terminal
states, is now at most
$$
       \exp(O(\kappa \sum_a d_a))\le X^{O(\kappa D^2)}
                     \le X^{L^{-1/2}/2}
$$
for sufficiently large X. Apply (M5) to the product,
including its constant term which cancels. Sum as before
and transfer total retained mass to control discarded W
paths. The early-visit truncation (Ordinary §5) likewise
uses only the individual upper bound on Y and the cost
of one initial interval for W. This proves (M2).


## 5. Labels

For any one label take its indicator f, of mean p here
a scalar, and use $F_m(v)=f(\lfloor2^{m+v}\rfloor)$ on
$0\le v<1$. Such f is invariant under T above a fixed
bound. Write $\tau=X^{-\epsilon}$. We claim, uniformly
over our a,
$$
        \mathbb E_U\big|\mathbb E[f(Y_a)\mid U]-p\big|=o(1).    \tag{M6}
$$
Indeed, $w=a\log_2 U$ has density $O(1/a)$ on an interval
of length a. Conditional on $w=m+v$ in an octave,
we translate v by $\log_2(1+J_a)$, of density
$(\log 2)2^t/\tau$ on $[0,\log_2(1+\tau)]$.
Using translation on the circle in place of the line
costs $O(\tau)$ in total by the density bound, including
the pieces of octaves at the ends.

On each whole octave the squared norm after subtracting
p and averaging these translations tends to zero uniformly
for $m\ge n-1$. The constant coefficient tends to p by
partial summation. The nonconstant contribution through
$|\ell|\le\tau^{-2}$ is $o(1)$ by [Arcsine (1)][arc],
since $\log_2(\tau^{-2})/m\le 2\epsilon n/(n-1)\to0$
and the limiting law has no atom at the left endpoint.
This is uniform by the sequence criterion. The higher
frequencies have multiplier $O(1/(\tau|\ell|))=O(\tau)$
by integration, so Parseval suffices. Cauchy–Schwarz and
the density bound on $O(a)$ octaves prove (M6).

At fixed U couple each label independently with the stated
ordinary law by maximal coupling. The new labels are iid
even without conditioning and (M6) summed over a fixed
finite alphabet bounds the mismatch per coordinate by
$o(1)$ uniformly. Use a further coupling of the entire
word by (M2). This proves both claims about labels.
In particular for any predetermined $I_X\subseteq[1,D]$
with $|I_X|\to\infty$ and any fixed $\eta>0$,
$$
 \Pr_V\left\{
 \left|\frac{\#\{a\in I_X: V^a\text{ never reaches }1\}}
             {|I_X|}-(1-d_1)\right|>\eta\right\}=o(1).           \tag{M7}
$$
This follows by Markov on the mismatch count and the
ordinary variance bound on independent indicators.
For the full list one may use the individual cutoff D
evaluated at V, since its change over $[X,2X)$ is at most
one eventually. Dyadic exhaustion proves the density
assertion. We make no assertion for a fixed base and
infinitely many powers of **that** base.


## 6. A finite experiment and the unresolved need

Replace “never reaches 1” in (M7) by “does not reach 1 by
date $\lfloor5\log_2 N_a\rfloor$”. The same conclusion
holds. Indeed by [Samples §3](Samples.md) in each octave
$[2^m,2^{m+1})$ only $o(2^m)$ successful starts miss
the deadline $\lfloor5m\rfloor$. This holds uniformly
as the minimum m increases. On Y we have $m\ge n-1$
and the probability of any particular start in the
octave is at most $C/(a2^m)$ by the same log density
calculation as in §5. Sum over $O(a)$ octaves and transfer
the joint first-visit law by (M2). Thus the expected
fraction of changed answers is $o(1)$.

Consequently one way to prove Collatz would be to give,
on a fixed positive proportion of bases for unbounded X,
a proof of convergence for all but a vanishing proportion
of a **predetermined** growing set of these exponents.
No deadline is necessary in this sufficient condition.
The difficulty is proving many such convergences per base.
Allowing the set of exponents to depend on the outcomes
can select a dense successful subset even under failure.
A bound asserting that each typical base has *some*
successful power is too weak.

[pol]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/POLYNOMIAL.md
[win]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/WINDOWS.md
[arc]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ARCSINE.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
