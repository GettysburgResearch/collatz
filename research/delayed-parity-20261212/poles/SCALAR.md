# A scalar estimate for the block comparison

**PROPOSED written lemma.** Use $N=bM=2m$ and the hypotheses
of [JETS §1](JETS.md), with $b=2a$ fixed and $\beta>0$
fixed in the definition of g there. Use only integer-grid
operations modulo d. With the bridge on the block counts,
the weighted scalar path $G_1(x)$ of JETS §3 satisfies,
for each $A>0$ and some fixed s,
$$
              \sum_{x\ne0}(\mathbb E G_1(x))^s\le N^{-A}          \tag{1}
$$
for large N. We give the adjustments to [PR 230, FULL][F].
The two research inputs are [FULL (6)][F] and
[EXPONENTIAL (5)][E], including their dependencies. None
of the claims here presupposes any ordinary cycle exists.

## 1. A full pair path

Split the block counts into the a successive pair counts
using the conditional uniform law in each block. These pair
counts $l_i$ are iid $\mathrm{Bin}(2,\theta)$,
$\theta=h/N$, conditioned on total h. Starting with $x_0=x$
on the d-grid, take
$$
   4x_{i+1}=3^{l_i}x_i\pmod 1,\qquad 0\le i<m,
$$
in centered representatives, with division on the grid.
Then $x_{aj}$ gives the scalar phases of JETS. Call a site
hot when $|x_i|\ge\delta=1/32$, counting both endpoints
among the $m+1$ sites. If H sites are hot then
$$
             G_1(x)\le C\exp(-\rho H)                            \tag{2}
$$
for fixed $\rho>0,C$. Indeed if both endpoints of a block
have magnitudes below a sufficiently small $\delta'$ then
$4^a x_{i+a}-3^{l_i+\cdots+l_{i+a-1}}x_i$ is an integer
of magnitude below one. Thus $4^a$ divides $d x_i$ and the
intermediate fractions agree with their unwrapped values
by the grid recurrence, as the unwrapped magnitudes are
at most $3^{2a}\delta'<\delta$. Every hot site therefore
requires a large block endpoint. Each such endpoint costs
a fixed discount in g except possibly the final one, and
accounts for at most $2a+1$ sites. Write $P=\exp(-\rho H)$.

## 2. Uniform decay on a bridge

We show that for $x\ne0$
$$
              \mathbb E_x(P\mid\textstyle\sum l_i=h)
                              \ll N^{-c}                         \tag{3}
$$
for some fixed $c>0$. The endpoints are both fixed on the
bridge. Either traversal through the first $\lfloor3m/4\rfloor$
of its edges has density $O_\eta(1)$ relative to independent
pair labels by the binomial bounds. Put $L=\lceil N^{1/8}\rceil$.
The contribution where a site in $[L,m-L]$ is hot is
$O(L^{-c_0})$ by [FULL (6)][F] in both directions. Its hot-row
hypothesis holds for the source weight $\exp(-\rho
\mathbf1_{\rm hot})$ in either traversal. Dropping final
sites only increases this upper bound.

Otherwise the interior path is unwrapped, giving
$$
        4^{m-2L}d x_{m-L}
                     =3^{\sum_{i=L}^{m-L-1}l_i}d x_L .
$$
In particular $d x_L$ is nonzero and divisible by
$4^{m-2L}$, while $d x_{m-L}$ is nonzero and divisible
by $3^{h-4L}$ or a higher power. The second cap on d
in JETS (1) gives
$$
              |x_L|, |x_{m-L}|
                 \ge \exp(-C(L+N^{1/2-\epsilon})).
$$
Traverse in the direction with nonnegative expected log
increment, choosing the forward direction when
$2\theta\log3\ge\log4$. The first $\lfloor m/3\rfloor$
increments of the interior interval in that direction
must have all partial sums at most
$W=C'(L+N^{1/2-\epsilon})$. This test is on labels only
and is inside the first three quarters of the traversal.
It costs at most a constant times its independent
probability, maximized by using the critical bias
$\log 2/\log 3$ instead, by coupling the binomials.
For a centered sum with these bounded steps, stop on
first exceeding W or at the indicated time. The expectation
of the distance below W on survival, times the survival
indicator, is at most $W+O(1)$ by the stopped mean.
The remaining sum at the final time has maximum atom
$O(m^{-1/2})$ and spacing $\log 3$. Thus survival has
probability at most
$$
               C\left((W+1)/R+(R+1)/\sqrt m\right)
$$
for any $R\ge1$, splitting at distance R.
Take $R=\sqrt{(W+1)\sqrt m}$. This gives (3) for the
larger allowed real drift error in JETS (1).

## 3. Summing a fixed power

Write
$$
        Q=H+\sum_{\text{runs of cold sites }I}\log(1+|I|).
$$
For some $s_0>0$ and finite D, on nonzero starting points
$$
      \mathbb E_x(P e^{s_0 Q}\mid\textstyle\sum l_i=h)
                                 \le N^D.                        \tag{4}
$$
Indeed the three estimates of [EXPONENTIAL (5)][E] apply
to runs ending by a binary obstruction, beginning by a
ternary obstruction, and the remaining internal runs.
Their proofs allow $\log d=O(m)$ in place of $\log d\le m$,
as explained in [FULL §3][F]. The only size-dependent
refund pays $\exp(O(\log(2+\log d)))$. A reverse estimate
is used from the fixed endpoint on the bridge. Conditioning
costs at most $O_\eta(\sqrt m)$ in each estimate. The two
boundary runs cost $O(\log m)$ in Q. Apply Hölder with
equal exponents 3 to the three factors
$\exp(u Q_i-\rho H/2)$, with common u small and $Q_i$
the indicated portions of the run sum. They cover each
internal run at least once. Reducing $s_0$ gives (4).

As in [EXPONENTIAL §2][E] there is a binary prefix code
of length $O(1+Q)$ recording all hot positions, the edge
labels and integer wraps touching them, and the length and
total count of each cold run, using its internal edges
for the count. Encode nonnegative integers by unary bit
length followed by the bits, the bounded labels and wraps
in fixed lengths, and end when $m+1$ sites are accounted
for. Between cold sites the wrap vanishes. Two paths with
the same code therefore have centered numerator differences
satisfying
$$
               4^m\Delta(d x_m)=3^h\Delta(d x_0).
$$
If $2^N\ge3^h$, the starting numerator is specified modulo
$2^N$. Otherwise the final one is specified modulo $3^h$.
In the latter case the endpoint map is a fixed permutation
on the bridge. Under the first cap in JETS (1), an extra
$O_B(\log N)$ bits thus identify the initial frequency
in either case, by its index among these representatives.

Let q(x) be the shortest resulting code length for any
bridge path starting at x. Then $\sum_x 2^{-q(x)}\le1$
and $q(x)\le C Q+C'\log N$ on **every** such path.
Equation (4) gives
$\mathbb E_x(P\mid\sum l_i=h)\le N^{D'} e^{-s_0 q(x)/C}$.
Taking a sufficiently large fixed power and summing costs
at most a fixed power of N. Increase the moment again
using (3), then use (2), to prove (1).

[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/jets/FULL.md
[E]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/jets/EXPONENTIAL.md
