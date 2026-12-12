# Complete tower blocks at the critical and smaller widths

**Proposed written theorem.** Fix $c\in\mathbb Z$ and
$M\in\mathbb Z_{>0}$. Use either tower
$$
                 X_j=c+M3^j\qquad\text{or}\qquad X_j=c+M3^{-j},
$$
with the shortcut map on rationals of odd denominator.
Take $t=\lfloor\log_2 N\rfloor$, n uniform among N consecutive
nonnegative integers, and **all** the numerical endpoints
$$
             T^t X_n,\ T^t X_{n+1},\ \ldots,\ T^t X_{n+k}.
$$
Let $D_N$ be their number of distinct values. For
$k/\sqrt t\to\lambda\in(0,\infty)$ we obtain
$$
     \boxed{\quad
       \Pr(D_N=1)\longrightarrow\operatorname{erfc}(\lambda),
       \qquad \mathbb E D_N\longrightarrow1+2\lambda/\sqrt\pi .
                \quad}                                            \tag{1}
$$
Both limits are uniform in the exponent origin. In particular
the chance that the ends agree but **any** intermediate value
is different tends to zero. For $1\ll k=o(\sqrt t)$, where we
require $k\to\infty$, we get the asymptotics
$$
          \Pr(D_N>1)\sim\mathbb E(D_N-1)
                      \sim 2k/\sqrt{\pi t}.                       \tag{2}
$$
All limits are for the full displayed integer date.

[PR 214, critical tower families](https://github.com/GettysburgResearch/collatz/blob/1e0fb541d2439dcb2d7162cce6462405b66e1b47/research/astra-critical-rigidity-20261128/literature/CRITICAL_TOWER_FAMILIES.md)
has the limit for marked subsets of $o(\sqrt t)$ positions
containing the two ends, and tightness of the number of misses
given their agreement. It gives a finite example where endpoints
agree and intervening members do not. The distinction here is
between counting positions in a class and counting the distinct
classes themselves. We use the latter to pass from finitely many
positions to the whole block.

More generally, the limiting law of $D_N$ in (1) is as follows.
Start coalescing Brownian motions of variance rate $1/4$ on
the $2^q+1$ equally spaced points of $[0,\lambda]$, with
independent increments up to joining, and count positions at
time one. Take $q\to\infty$. These finite count laws have a
limit with finite mean. They specify the law in (1) without
needing a topology for systems started at every real point.

## 1. Controlling the expected range after a short initialization

We first work with a common Haar binary variable x, nonnegative
integer grades $k_i\le k$ including the two ends 0 and k,
and affine arms $3^{k_i}x+c_i$ with common real center
$\beta$ such that
$$
                  \max_i\log_2(2+|c_i-3^{k_i}\beta|)=o(k).
                                                                    \tag{3}
$$
Here k tends to infinity. An arbitrary number of arms is
allowed. Remove duplicates, leaving at most $2^{o(k)}$ arms.
We can shift x by an integer to make $0\le\beta<1$, so that
$\log_2(2+\max_i|c_i|)=O(k)$. We use the notation $R_u,N_u,W_u$
of [Cuts §1](CUTS.md), the effective grade span, number of
distinct affine labels and residual weight. For the residual use
the real center $\beta$ as in [Potential §2](POTENTIAL.md).
In particular $W_0=2^{o(k)}$.

Choose an integer $b=o(k)$ with $b\ge\sqrt k$ so that the
contraction in Cuts §1 gives $\mathbb E W_u\ll k+u$ for $u\ge b$.
This is possible by (3) and the bound on $W_0$. Residuals stay
unit-spaced within each grade with this center too. The very
same adjacent-pair argument at b gives
$$
               \mathbb E(N_u-1)\ll k/\sqrt u\qquad(u\ge 2b).
                                                                    \tag{4}
$$
At $r=2b$ the span is at most $k+r$. Conditionally sort the
survivors at r by grade and follow this list to any later time.
Its total variation of grades bounds the new span. For each
adjacent pair the expected **excess** of its absolute gap over
the original gap is
$$
     O(\sqrt{\log_2(2+k+r+|B_1|+|B_2|)})
$$
by [Cuts (8)](CUTS.md), with $B_i$ the residuals at r.
Up to residual magnitude $k^{12}$ this sums in expectation to
$O(\sqrt{\log_2 k}\,k/\sqrt b)=o(k)$ by (4).
Above that magnitude the extra charge is
$O(k^{-3}\mathbb E W_r)=o(1)$ as in Cuts (9).
Since the original gaps telescope, uniformly at all later times
$$
                   k\le \mathbb E R_u\le k+o(k).                  \tag{5}
$$
The lower bound uses the expected signed distance between the
initial extremes. In particular, the limiting cut mass of these
families is asymptotic to k.

## 2. The expected number of classes at a common deadline

Let T denote the shortcut map as before. Use an integer deadline
$t\to\infty$ with $k=O(\sqrt t)$. The main upper bound is
$$
                    \mathbb E(N_t-1)\le
                      (2/\sqrt\pi+o(1))k/\sqrt t.                 \tag{6}
$$
Fix $0<\epsilon<1/4$ and sort the distinct labels again at
$m=\lfloor\epsilon t\rfloor$, now using the untouched high
binary digits for the remaining steps. The final class count
minus one is bounded by the number of neighboring pairs in
this list which have yet to fuse.
An edge whose endpoint has residual greater in magnitude than
$t^{12}$ costs at most one. The mean number of these edges is
$O(t^{-6}\mathbb E W_m)=O(t^{-5})$.

For the other edges, at grade gap d the conditional probability
of failure is at most
$$
            \frac{2d}{\sqrt{\pi(t-m)}}+o(1).
$$
For $d\ge\sqrt{t-m}$ this follows from the trivial bound.
Otherwise apply [PR 212, coalescing grade paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md)
as in [Cuts §3](CUTS.md). The offset between the higher state
and $3^d$ times the lower is at most $(1+3^d)t^{12}$ and the
lower state is Haar on the remaining digits. The resulting
failure law is $\operatorname{erf}(d/\sqrt{t-m})+o(1)$ uniformly
by the sequence criterion. The error is summed over only
$O_\epsilon(k/\sqrt t)$ edges in expectation by (4).
Apply (5) to the telescoping main terms, and then let
$\epsilon\downarrow0$. This proves (6). In particular the
qualitative error does not have to be smaller than $k/\sqrt t$.

### Matching lower bounds

If $k/\sqrt t\to0$ use just the two extremes. Their potential
lies between k and $k+o(k)$ by (5). Apply [Cuts (4)](CUTS.md)
to the two arms, where the parameter L is $O(k)$.
This bounds the probability of a split from below by
$(2/\sqrt\pi+o(1))k/\sqrt t$. This argument uses the fusion
part of Cuts, so it requires no mark assumption. It proves (2)
for Haar affine classes.

For $k/\sqrt t\to\lambda>0$ assume all integer grades from
0 through k are represented. Select one arm at each of
$\lfloor j k/J\rfloor$ for $0\le j\le J$, with J fixed.
By PR 212 the limiting partition of this finite set is given
by the Brownian system stated above. To see this directly from
the convergence of paths and pair meeting probabilities, under
a joint subsequential coupling every fused pair is equal in the
limiting grades at the deadline. For each pair this inclusion
is an equality up to null events by the known meeting probability.
Intersect over the fixed list. Thus no extra partition assertion
is needed from the source.

In the Brownian system classes are contiguous by order. Its mean
count minus one is exactly
$$
              J\operatorname{erf}(\lambda/J)\to 2\lambda/\sqrt\pi.
$$
Indeed neighboring gaps start at $\lambda/J$ and diffuse at
variance rate $1/2$ until their first zero. Every finite grid
count bounds $N_t$ from below. This proves convergence of the
mean by (6), and the expected excess over the grid count has
upper limit at most $2\lambda/\sqrt\pi-J\operatorname{erf}(\lambda/J)$.
This tends to zero. The dyadic grid counts in the limiting system
also increase in a common coupling by consistency of coalescing
Brownian motions, or one may use the finite nested grids here to
obtain that coupling. The expectations remain bounded.
This proves the distribution claim and (1) for Haar affine labels,
since every limiting grid has probability
$\operatorname{erfc}(\lambda)$ of a single class.

## 3. Passing to powers of three on the entire binary horizon

Use the Haar family $3^i x+c$ for $0\le i\le k$. Its conclusions
still hold if x is restricted to a fixed binary residue cylinder
of depth h. Indeed after h steps write $x=r+2^h u$. The effective
grades are now $i+Q_h(3^i r+c)$, within h of their old values.
After subtracting the common minimum grade we can absorb that
power of three into the fresh Haar variable u and multiply the
center $r/2^h$ by the same power. The residuals about that center
are bounded in terms of c and h alone by the finite residual
recursion. Thus (3) holds with grade span $k+O(h)$. Although
some grades might be omitted, the selected grid of original
indices still approaches the same limiting positions. This
is all that is needed in the lower bound. For (2) the two
original endpoints still have gap $k+O(h)$, so the same
argument works for them.

Take $x=M3^n$ in the ascending case and $x=M3^{-(n+k)}$ in
the descending case, reversing member order for the latter.
At every depth $u\ge h_0=v_2(M)+3$ the period visits exactly
the lifts of two fixed residues modulo $2^{h_0}$ once each.
Indeed 3 generates the units congruent to 1 or 3 modulo eight
at every binary depth at least three, by
$v_2(3^{2^j}-1)=j+2$ for $j\ge1$, proved by squaring.
The period has length $2^{u-h_0+1}$. Multiplication by M
and change of direction give the assertion.

Let P be Haar conditioned on those two cylinders, equally
weighted. For **every nonnegative** test read by depth u the
empirical expectation over n and its P expectation differ by
at most $2^{u-h_0+1}/N$ times the P expectation. This follows
by counting complete periods and at most one extra copy of each
residue. It is uniform over exponent origins even at the full
depth. In particular all depth-t tests have a constant majorant.
Use also $v=t-\lfloor\sqrt t\rfloor$. At v the relative error
is $o(1)$. By §2 at these two deadlines,
$$
   \mathbb E_P (N_v-N_t)=o(k/\sqrt t).
$$
Here (1) or (2) applies at both, and the number of affine
labels never increases. Thus by the full-depth majorant the
empirical change also has mean $o(k/\sqrt t)$. When there is
no change, the partition is identical, since only mergers are
possible. This proves the claimed mean and probability limits
for the actual empirical **affine** partition.

Finally, at each original member i the physical state at date t
is
$$
              2^{-t}(3^{G_i(t)}x+b_i),\qquad
                    b_i\in\mathbb Z,\quad |b_i|\ll_c 3^t .
$$
This follows by the affine recursion on the constant input c
with the chosen bits, using the sum of the geometric weights.
For ascending exponents $n>t^2$ the term containing x dominates
any intercept difference at unequal grades. For descending
exponents $n>t^2$ the nonzero difference of slope terms has
magnitude at most $2M3^{t-n}<1$, so cannot cancel an integer.
Equal grades give numerical equality exactly when the intercepts
agree, also exactly the affine comparison on the cylinder.
At most $t^2+1$ exponents were omitted. Even after multiplying by
$k+1$ their contribution divided by N is $o(k/\sqrt t)$.
This completes (1), (2) and the limiting count law for the
two physical towers.

The [finite checks](check_towers.py) verify the period transfer
data and compare the two types of endpoint partitions. They also
replay the interior miss at date 16 from PR 214. The estimates
above are asymptotic. They do not force agreement for every
individual exponent, or imply convergence of a selected orbit.
