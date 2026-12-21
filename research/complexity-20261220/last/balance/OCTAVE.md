# A positive octave test for the balanced deficit

**PROPOSED, source-qualified.** This note uses the strict-record rows of
[PR 251, Flux][F] and [Octaves][O], the translated upper bound in
[Reverse §1](../../reverse/README.md), and for the last section the
progression comparison of [Erase §1](../../strike/ERASE.md). Their
dependencies include an ineffective separation estimate. In particular
the constants here are not numerical verification thresholds.

Let $T(2u)=u$, $T(2u+1)=3u+2$. Use any Boolean mark $f$ on the positive
integers satisfying $f(Tx)=f(x)$ **everywhere**. Let $p$ be its natural
mean. For the failure mark, [Bridge](../../signed/BRIDGE.md) identifies
$$
       p=1-\lim_m B_m^*/c,\qquad c=\log(2/\sqrt3).
$$
All logs without a subscript are natural. Set $\eta=.08957$.

## 1. How much of a deficit must be visible at a finite scale?

The estimates are uniform in f, including a union of components chosen
at the sampling scale. Write $D_X(f)=2X^{-1}\sum_{X/2<x\le X} f(x)$.
For $X\ge2$ we obtain
$$
  D_X(f)\ll p,\qquad
  p\le (1+\epsilon)D_X(f)+C_\epsilon X^{-\eta}
          \quad(\epsilon>0).                                      \tag{1}
$$
In particular $D_X(f)\sim p$ uniformly as $X p^{1/\eta}\to\infty$ for
$p>0$. For the failure mark we can replace f on the right of the
second inequality by any finite upper test, for example **no visit to 1
by a chosen deadline**. This removes the logarithmic loss in the sparse
set term of [Entrance (1)](../../basin/ENTRANCE.md) for such tests.
The invariant subset of the tested set is essential.

A fixed positive reweighting gives a more precise statement. Let
$W_t$ be the sum of t independent steps, each $\log 2$ or
$-\log(3/2)$ with probability one half. Let $\sigma_+$ be the first
strictly positive date in height, $H_+=W_{\sigma_+}$, and use
$$
 K(v)=\mathbf1_{v\ge0}\frac{\Pr(H_+>v)}{\mathbb E H_+},\qquad
 A_X(f)=\sum_{X/2<x\le X}\frac{f(x)}x K(\log(X/x)).
$$
The kernel integrates to 1, has bounded variation, and is bounded
above and below by absolute positive constants on $[0,\log 2)$ since
the first step can be positive. For any $A>0$ and $2\le R\le X$,
$$
       |A_X(f)-p|\ll_A p(1+\log R)^{-A}+(X/R)^{-\eta}.            \tag{2}
$$
For example, for any fixed $\epsilon>0$, uniformly as $X\to\infty$
with $X\ge p^{-1/\eta-\epsilon}$, the relative error is
$O_{A,\epsilon}((\log X)^{-A})$ for **every** A. The kernel may be
truncated at $O_A(\log\log X)$ steps for this accuracy, since
$\Pr(\sigma_+>k)\le\Pr(W_k\le0)$ decays exponentially and
$D_X(f)\ll p$. Both heights and the comparisons with $\log(X/x)$
are logarithms of ratios of integers for integral X.

Here is a scale-by-scale form. For certain nonnegative masses
$\alpha_y$ with $\sum_y\alpha_y=p$, specified in §2,
$$
 \begin{split}
   &\sum_{n\ge0}\sup_{2^n\le X<2^{n+1}}
       \left| A_X(f)-\sum_{y\le X}\alpha_y\right| \ll p,\\
   &\sum_{x\le X} f(x)/x
          =\sum_{y\le X}\alpha_y\log(X/y)+O(p).                   \tag{3}
 \end{split}
$$
Thus the reweighted means at successive dyadic scales have total
variation $O(p)$. The bound for the cumulative harmonic count has
an error of order p even when $p$ is very small. None of these
estimates excludes $p>0$ for failures. In particular the error
$X^{-\eta}$ in (1) is larger than the mass forced by a single
hypothetical failed unit near X.

## 2. Two uniform estimates on terminal labels

Put $\gamma=\log_2 3$. Fix a rational $\theta=a/b$ between $1/2$ and
$1/\gamma$ with $2000(1-\gamma\theta)<10^{-7}$ and a sufficiently
large **fixed** cutoff L satisfying [Flux §1, (4)][F]. No verification
through L is assumed. Write $Q_t$ for the number of odd departures
in t shortcut steps and use score $d_t=at-bQ_t$. A strict record
at t means $d_i<d_t$ for every $0\le i<t$, allowing $t=0$.
Let $\sigma(x)$ be the first positive date of strictly positive score
from x, infinite if none. The terminal set is
$$
 {\cal T}=\{y>L:\ \sigma(y)=\infty\ \text{or}\
     [\sigma(y)<\infty,\ T^{\sigma(y)}y\le L]\}.
$$
A launch above L has one last strict record above L. Its endpoint
is in $\mathcal T$. Conversely any strict record ending at such y
must be the last above L by [Flux §2][F]. Write $\mathcal T_f$ for
the members with $f(y)=1$, and
$$
 H_t(y)=\sum_{x:\,T^tx=y,\ t\ {\rm strict}}1/x,\qquad
 H(y)=\lim_t H_t(y),\qquad \alpha_y=\mathbf1_{y\in\mathcal T_f}H(y)/c
$$
for $y>L$, setting $\alpha_y=0$ below or at L.
By [Flux §§3–4][F] and [Octaves (1)][O] these masses sum to p.
On units $3\nmid y$ one has $H(y)\asymp 1/y$, on nonunits $H(y)=0$.

Two bounds used below are
$$
  \sum_{y\in\mathcal T,\,y>M} 1/y\ll M^{-\eta}\quad(M\ge1),
  \qquad
  \sum_{y\in\mathcal T_f} 1/y+\sum_{x\le L} f(x)/x\ll p.           \tag{4}
$$
For the first, even a terminal with finite $\sigma$ above a large
dyadic scale must survive the translated test. Indeed
$0<d_\sigma\le a$ gives
$$
    L\ge T^\sigma y\ge y\,3^{-\theta}2^{-(1-\gamma\theta)\sigma}.
$$
In $[2^k,2^{k+1})$ for large k this forces $\sigma>2000k$.
Then $\gamma Q_i-i\ge-(1-\gamma\theta)i\ge-10^{-7}k$
through $2000k$. Sum [Reverse (1)](../../reverse/README.md) over octaves.

For the second bound the unit terminals are immediate. Any marked
integer $x\le2L$ yields a marked unit above L of size $O(L)$ by
taking the odd part, making one odd step and doubling if needed.
Its last record above L is a unit and no larger. This bounds the
cost of all marked integers through $2L$ by $O_L(p)$.

A nonunit terminal $y>2L$ is odd, else its first halving is a record
above L. Put $z=Ty$ and take the last strict record above L from z,
at time t with endpoint u. Then $u\in\mathcal T_f$ is a unit if y
is marked, and
$$
                         0\le d_t(z)\le b-a .
$$
Indeed $d_i(z)=d_{i+1}(y)+b-a$. If $\sigma(y)$ is finite then at
$\sigma(y)-1$ from z there is a strict record below or at L, and t
precedes it. In the other case the displayed inequality holds at
every record. The total incoming harmonic weight at u of **all**
such small-score records is $O(1/u)$, uniformly in u. For detail,
set $\lambda=1-\gamma\theta$ and $r=\lfloor\lambda t/3\rfloor$.
The strict test forces $Q_r(z)>(ar-b+a)/b$ for large t. At each
grade j, the enclosing interval has length $O(2^t3^{-j})$ and the
weights are $O(3^j2^{-t}/u)$ by [Flux (6)][F]. Complete parity
periods of length $2^r$ give exponentially small cost by a binomial
tail, and the end loss is exponentially small as
$2^t3^{-j}\ge 2^{\lambda t}$. Sum on j and t, absorbing bounded t.
Since the map from odd y to z is injective and $1/y\ll 1/z$, the
unit sum bounds the nonunit sum too. This proves (4).

## 3. A renewal identity with no angular error

Use $U=\sum_{t\ge0}{\cal L}(W_t)$ and let $\tau$ be the expected
occupation measure of $W_t$ at dates $0\le t<\sigma_+$.
Its mass is $\mathbb E\sigma_+<\infty$, and it is supported on
$(-\infty,0]$. The mean step is c, so
$\mathbb E H_+=c\,\mathbb E\sigma_+$ by summing the independent
mean increments until this integrable stop. Cutting at successive
strict ascending records gives
$$
 U=\tau*\sum_{l\ge0}{\cal L}(H_+)^{*l},\qquad
          (U*K)(v)=\frac{\tau((-\infty,v])}{\mathbb E H_+}.       \tag{5}
$$
For the second identity, the increasing sums of independent copies
of $H_+$ bracket each $v\ge0$ exactly once using the half-open
intervals from each sum to its successor. Taking expectations gives
the convolution of their renewal measure against K. Hence $U*K$
is monotone, everywhere at most $1/c$, and **exactly** $1/c$ for
every nonnegative argument.

For $y>L$ let $\nu_{t,j}$ put mass $y/x$ at
$r=\log(x/(2^t3^{-j}y))$ for each strict incoming path from x of
length t and grade j. Its support lies in a fixed $[-C,0]$. By
[Octaves (2)][O] after changing the log base, with zero entries off
the grading triangle,
$$
 E_{t,j}=\nu_{t,j}-\tfrac12(\nu_{t-1,j}+\nu_{t-1,j-1}),\qquad
 \sum_j\|E_{t,j}\|_*\ll_B(1+t)^{-B},\quad
 \|m\|_*=\sup_s |m((-\infty,s])| .                              \tag{6}
$$
Take $E_{0,0}=\nu_{0,0}$. Testing a signed measure in this norm
against a bounded function of bounded variation costs at most a
constant times the norm times the sum of supremum and variation.

For $N=\log(X/y)$ unroll (6) and sum over t and grade. With
$A_X(y)$ denoting the contribution from all strict arrivals at y,
$$
 yA_X(y)
       = \sum_{i,h}\int (U*K)(N-i\log2+h\log3-r)\,dE_{i,h}(r).
                                                                    \tag{7}
$$
To justify summation, first truncate total time. The partial
convolutions $\sum_{0\le t\le m}{\cal L}(W_t)*K$ are bounded by
$1/c$ and have uniformly bounded variation **on every interval of
length C**. Indeed only translates by a walk position in an interval
of length $C+\log2$ can contribute there. U gives uniformly bounded
mass to such intervals, by starting at the first visit and using an
exponential tail for later displacements of bounded size. Thus the
sum over i admits a summable bound in (6). For each fixed i,h the
measure is finite and the integrals converge. This proves (7)
without summing total variation norms of the errors.

When $N\ge0$ and $i\le N/\log 2$ the kernel in (7) is exactly
$1/c$. As $\sum_{i,h}\int dE_{i,h}=yH(y)$ by telescoping, this gives
$$
   A_X(y)=H(y)/c+
          O_B\left(y^{-1}(1+\log(X/y))^{-B}\right)
                        \qquad (X\ge y).                         \tag{8}
$$
For $X<y$ there is no arrival since all preceding states are larger.
No irrational rotation rate is needed.

## 4. Summing the rows

The discrepancy of $A_X(f)$ from $\sum_{y\le X}\alpha_y$ is bounded
by the error in (8) summed over $\mathcal T_f$ and the direct
contribution through L. Sum the suprema over dyadic intervals with
$B>1$ and use (4). This gives the first claim of (3) and
$A_X(f)\ll p$ at every scale. Integrate in $dX/X$ from 1 to the
desired endpoint. Each x contributes its full weight for $X\ge2x$
and at most that much otherwise. The cost of the last partial octave
is $O(p)$ since K is bounded below on its support interval.
This gives the second claim of (3).

For (2) use (8) on $y\le X/R$ and (4) on the rest. Contributions
from $x\le L$ are bounded by $O_L(p)$ and vanish at $X>2L$.
For the corollary with $X\ge p^{-1/\eta-\epsilon}$ take
$R=X^\delta$ for a sufficiently small fixed positive $\delta$.

The upper bound in (1) follows from $A_X(f)\ll p$. For the lower
bound use [Octaves (1)][O] on $y\le X/R$. The same estimate holds
on the real octave $(X/2,X]$ since the proof there uses only the
real translate $N=\log_2(X/(2y))$ and one may interchange half-open
edges in the bounded-variation test. Its sum is
$(1+o_{R\to\infty}(1))\sum_{y\le X/R}\alpha_y+o_{R\to\infty}(p)$
by (4). Keeping just these nonnegative rows and taking R a large
constant proves (1). Retaining all rows, the remaining error is
$O((X/R)^{-\eta})$ by (4), (8) and the lower bound on K.
Thus $|D_X(f)-p|\le o_{R\to\infty}(p)+O((X/R)^{-\eta})$
for $X>2L$, which gives the uniform equivalence.

## 5. Relative estimates in each progression

The comparison extends to exponentially many residue classes. For
any fixed $\epsilon>0$ there exists $\delta>0$ such that whenever
$p>0$, $X\ge p^{-1/\eta-\epsilon}$, $m=2^k3^a$,
$k+a\le\delta\log X$, one has, uniformly in b and f,
$$
 \begin{split}
      mD_X(f\,\mathbf1_{x\equiv b\bmod m})&=p(1+o(1)),\\
      mA_X(f\,\mathbf1_{x\equiv b\bmod m})
              &=p(1+O_{\epsilon,B}((\log X)^{-B}))
                                  \qquad(B>0).                  \tag{9}
 \end{split}
$$
Here $X\to\infty$. The residue at two can equally prescribe the
whole initial k-bit parity word by the parity bijection. For fixed
marks and ordinary averages, [PR 230, Flow][P] treats much larger odd
smooth multipliers. The issue here is relative precision when even
the unconditional density can be a negative power of the input scale.

First treat $k=0$. At each t and grade j, in a strict row with
endpoint y, insert the signed factor
$3^a\mathbf1_{x\equiv b\bmod3^a}-1$ in the masses of $\nu_{t,j}$.
For some $\delta_0>0$, if $a\le\delta_0 t$ the resulting measures
have sum of distribution-function norms $O_B((1+t)^{-B})$ over j.
Here is the argument since relative scale is important. For scores
$0<d_t\le\zeta t$ use the small-score estimate of §2 with
$r=\lfloor\lambda t/3\rfloor$. A sufficiently small fixed $\zeta>0$
still forces a fixed upward bias on the prefix. The exponential
saving absorbs $3^a$ on choosing $\delta_0$ sufficiently small.
For higher scores take $s=\lfloor c_0t\rfloor$ with
$0<c_0<\min(\lambda/4,\zeta/(2a_{\rm score}))$, where
$a_{\rm score}$ is the numerator of the slope in §2, distinct
from the trit precision in this section. Then the record tests
through s are automatic. All later tests including the endpoint
and total grade depend only on $(Q_s,T^s x)$.

Put $R'=2^t3^{-j}$. On every subinterval of the enclosing interval
of length $H\ge\sqrt{R'}$ apply [Erase §1](../../strike/ERASE.md)
at s with $a\le .01s$, decreasing $\delta_0$ again. The error
$3^a2^s/H$ is exponentially small. Multiplying the conditional
mean by $3^a$ times the proportion of the progression costs just
$O(3^a/H)$ extra. For shorter intervals the trivial count costs
$O(3^a\sqrt{R'})$. Use $R'\ge2^{\lambda t}$, partial summation
with $y/x\ll1/R'$ and sum on grades. This proves the asserted
norm bound. The constants are uniform over subintervals, as
required to include the threshold in the distribution function.

Let $e=1/(1/\eta+\epsilon)<\eta$, so $p\ge X^{-e}$. Choose
$\Delta>0$ with $(1-\Delta)\eta>e$. On $y\le X^{1-\Delta}$ the
octave requires $t\ge\log_2(X/(2y))$ because $T^tx\ge x/2^t$.
Hence the previous bound applies if $a\le\delta\log X$ with
$\delta>0$ sufficiently small. Both octave tests are bounded
variation tests in r after multiplying by $y/x$ as in (7) or
[Octaves (4)][O]. Sum the signed bounds on t and y using (4).
The total error is $O_B(p(\log X)^{-B})$. On larger y the
absolute error is at most $O(3^a X^{-(1-\Delta)\eta})$ by
(4), (8) and positivity of K. Taking
$\delta\log3<(1-\Delta)\eta-e$ absorbs this as well. This
proves (9) for pure trits using (1)–(2).

For the mixed statement fix the low k bits. They prescribe the
first k parities with q ones, hence
$$
             z=T^kx=A x+D,\qquad
             A=3^q2^{-k},\qquad 0\le D\le(3/2)^k .
$$
The progression maps bijectively to a progression modulo
$3^{q+a}$ in $(AX/2+D,AX+D]$. Invariance preserves f.
Set $X'=AX$. Normalization works since $m A=3^{q+a}$.
Removing D from the edges costs $O((D+3^{q+a})/X')$ after
normalization. The same cost suffices for the reweighting,
since translating a bounded-variation function by D on a
progression of step $3^{q+a}$ changes its sum in absolute
value by at most its variation times $1+D/3^{q+a}$.
Use this for $K(\log(X'/z))/z$ extended by zero off the
octave, of variation $O(1/X')$. The error is
$O((3^k+2^k3^a)/X)$, negligible relative to $p(\log X)^{-B}$
for small $\delta$. Since $X'\ge 2^{-k}X$, by shrinking
$\delta$ we can use the pure-trit estimate at $X'$ with
$\epsilon/2$ and precision $q+a$. This proves (9).

[F]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/FLUX.md
[O]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/OCTAVES.md
[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md

## Finite replay

Run `python3 -B check_octave.py` here. It uses integer comparisons of
rational exponentials and exact fractions. It checks the ladder cut
at every date through 20, its bracketing law on 18 thresholds,
54 truncated strict-row convolutions, the low-score transfer of 102
nonunit terminals below 20000 and 819 progression transformations.
For the small record checks the slope is $11/20$ and $L=2$. The
asymptotic error estimates and the near-critical slope used for
$\eta$ are outside the computation.
