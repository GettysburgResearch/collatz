# Each nonstandard cycle slope produces one positive clock column

**Explore · PROPOSED · written proof for review.** The ordinary
size order again uses only the retained-pair trit estimate of
[Green §4](Green.md). Here we look at **one signed trit in
one raw clock column**, with no translation and no endpoint.
This argument applies to cycles even in the presence of
escapes. It gives no uniform positive constant.

Keep $B_n,S,\chi$ of [Average](Average.md).
If a nonstandard primitive odd cycle has length $K$ and
total gap $A$, put $\alpha=A/K$. We claim that there are
integers $L>0$ and $0\le j<L$, and a rational $b$, with
$\alpha n+b$ integral on $n\equiv j\pmod L$, such that
$$
     \lim_{\substack{n\to\infty\\ n\equiv j\ (L)}}
         \sum_{\substack{x\le2^n,\ x\ {\rm odd}\\ B_n(x)=\alpha n+b}}
                         \frac{\chi(x)}x >0.                    \tag{77}
$$
The point is that several different cycles, phases and
synchronized classes can contribute to this same column.

## 1. The exact periodic labels

Let $D$ be the union of the full components of cycles with
slope $\alpha$. There are finitely many such cycles.
Indeed $3<2^\alpha\le3+1/y$ for each such cycle's minimum
$y$, bounding $y$ in terms of the slope. Take $L$ any
common multiple of their periods. As above
$\log_2 3<\alpha<1.59$, and the minimum $M$ of $D$ is at
least 10000 by [Green](Green.md). On $D$ put
$$
        b_j(x)=\lim_{n\to\infty,\ n\equiv j\ (L)}
                            (B_n(x)-\alpha n)
                            \qquad(j\bmod L).
$$
The limit is eventually constant. The labels
$v=(j,b_j(x))$ lie in a finite union of translates of an
integer lattice in the clock coordinate. Most importantly
$$
                     b_{j+1}(x)=b_j(Sx)+g(x)-\alpha .          \tag{78}
$$

The limit before the strict sign in (77) is the sum in
ordinary size order
$$
                    d(j,b)=\sum_{x\in D:\ b_j(x)=b}\chi(x)/x .
$$
For fixed starts the other cycles have different linear
slopes. On an escape $B_n(x)\le n\log_2 3+O_x(1)$ by
the convergent reciprocal correction in
[TritBoundary §3](TritBoundary.md), so it also drops out.
The uniform octave estimate of [Raw §4](Raw.md) allows passage
to the limit. For $d$ itself the same estimate is summable
in counting norm over all $v$, since each $b_j$ is determined
from the endpoint and clock at any earlier fixed date by (78).
Use it separately for each of the finitely many phases.

## 2. A summable bound for the affine correction

For each represented label $v$ let $x_v$ be its smallest
start. Then
$$
                             \sum_v 1/x_v<\infty .              \tag{79}
$$
Work at a fixed phase $j$. In $[X,2X)$ follow
$h=\lfloor(\log_2 X)/2\rfloor$ shortcuts $T$. Except on
$O(X^{1-\eta})$ starts, for an absolute $\eta>0$, the parity
word has at most $.55h$ ones, by binomial concentration and
the parity bijection. Their endpoints lie below
$O(X(3^{.55}/2)^h)$ since intermediate states are at least
$X/2^h$ and the multiplicative correction is bounded.
For odd launches, a shortcut endpoint $z$ and an odd departure
count $q$ determine
$$
            S^q x=z/2^{v_2(z)},\qquad B_q(x)=h+v_2(z).
$$
Indeed stripping the residual powers of two completes exactly
those $q$ odd steps. Thus the pair $(q,z)$ determines $b_j(x)$
by (78). There are at most $h+1$ times the indicated endpoint
bound many such labels outside the exceptional set. Summing
over dyadic $X$ proves (79), because $3^{.55}<2$.
This is why a bound uniform in the number of preperiodic
steps is available here.

## 3. A walk on phase and clock

Suppose all $d(v)\le0$. At every label use $m_r,m,f,d_\sigma$
as in [Scalar §1](Scalar.md), summing $x^{-\sigma}$ for
$\sigma>1$ and $x\in D$ with the indicated phase label.
Each start contributes once per phase. In particular
$\|f\|_1\ll L/M$ and $\|[d_\sigma]_+\|_1\to0$ by §1.
The exact incoming expression is
$$
 m=f+P_\sigma w,\qquad
 w=w_1m_1+w_2m_2\le c_\sigma(m+[d_\sigma]_+),
                         \qquad c_\sigma<1
$$
as in Scalar. The normalized kernel $P_\sigma$ now sends
$(j,b)$ to $(j+1,b+a-\alpha)$, using the appropriate mixture
of the odd and even conditional geometric laws. This follows
from (78). At zero outgoing mass choose the odd law. Equations
(62) and [Average §2](Average.md) give
$$
       m\le U_\sigma(f+[d_\sigma]_+),\qquad
        U_\sigma=\sum_{n\ge0}P_\sigma^n,
                         \qquad U_\sigma(v,u)\le25.            \tag{80}
$$
Here $u$ denotes the source, $v$ the destination. In particular
$m$ is bounded uniformly as $\sigma\downarrow1$ at every
label. Denote the finite values at 1 by $m,f$ from now on.

The kernels converge entrywise to the corresponding $P,U$
at 1. Indeed the finite masses $m_r$ converge monotonically,
and zero outgoing mass at 1 means zero also before taking the
limit. Each fixed length between fixed labels requires a fixed
gap sum, with finitely many compositions. For the infinite
sum set $z=183/200$ and write $b(v)$ for the clock coordinate.
By [Average (66)](Average.md) there is a fixed $\rho<1$ such
that
$$
 P_\sigma^n(v,u)\le \rho^n z^{b(u)-b(v)}.                       \tag{81}
$$
This also bounds the limiting kernel. Since $f$ converges
in sum norm by domination, (80) gives $m\le Uf$.
Moreover $m\le f+Pm$, by the incoming expression at 1 and
$d\le0$. For the passage in this individual expression,
incoming gaps have a summable geometric bound times the
uniform mass bound, or one can reindex the nonnegative
ordinary sums directly at 1.

## 4. Producing a left exponential moment

Put $a(v)=f(v)/m(v)$ at represented labels and zero elsewhere.
Then
$$
         a(v)\le 1/(3x_v),\qquad \sum_v a(v)<\infty
$$
by the mean value theorem and (79). Choose $R$ so large that
the sum of $a$ over $J=\{u:b(u)<-R\}$ is smaller than
$\min(1/25,1-\rho)/2$. Split $m\le Uf$ as
$$
      m\le H+Vm,\qquad H=U(\mathbf1_{J^c}f),\qquad
      V(v,u)=U(v,u)\mathbf1_J(u)a(u).
$$
In supremum norm $V$ has norm at most $1/2$ by (80).
The same holds in the weighted supremum norm
$\sup_v z^{b(v)}|h(v)|$, by summing (81). Also $H$ is
bounded in the weighted norm since $z^{b(u)}$ is bounded on
$J^c$ and $f$ is summable. Iterate first in the unweighted
norm, where $m$ is bounded, giving
$m\le\sum_{k\ge0}V^k H$. The latter sum is bounded in the
weighted norm. This proves $\sup_v z^{b(v)}m(v)<\infty$
without assuming the desired decay in the initial iteration.

Now $z'=19/20$ lies strictly between $z$ and 1. The sum
$D'=\sum_v (z')^{b(v)}m(v)$ is finite and positive. For positive
clocks use boundedness of $m$, for negative clocks use the
weighted bound and the lattice of §1. But $m\le f+Pm$
and the step estimate in [Scalar §2](Scalar.md) imply
$$
             D'\le(1/(3M)+.9985)D'<D',
$$
a contradiction. This proves (77).

The proof uses only the finite union of components of one
fixed rational slope. The corresponding phase labels and the
summability in (79) have not been supplied for a general
escape. The assertion that the clock columns in (77) have
no positive limit also remains open.
