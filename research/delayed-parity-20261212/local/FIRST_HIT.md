# A uniform Gaussian for the first visit to any integer

**PROPOSED written theorem.** Take any positive terminal integer y,
any date n and any grade $0\le k\le n$. The relevant large parameter
is the logarithm of the corrected input $y2^n/3^k$. The center of
the Gaussian is determined by one actual first visit from the least
ancestor of y. This includes moving targets, grades on either side
of the coefficient threshold and visits before a possible return.
The approximation to the entire signed source distribution has
a uniform error rate. Collapse to one center uses compactness
without a claimed rate.

The inputs are the [Tao comparison](../harmonic/TAO.md) from
[Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7),
the reciprocal packing argument in [CURRENT](../harmonic/CURRENT.md)
and the elementary first-visit recurrence, as in
[FIRST](../harmonic/FIRST.md). No further numerical or Diophantine
input is needed. For a different refinement at a fixed target see
[the real coordinate law](../renewal/ONE_GRADE.md).

## 1. Statements

Use $T(2u)=u,\ T(2u+1)=3u+2$ on positive integers. Put
$$
 q_j(x)=\#\{0\le i<j:T^i x\ \text{odd}\},\quad
 r_j(x)=2q_j(x)-j,\qquad
 U_j(x)=\prod_{\substack{i<j\\T^ix\ \text{odd}}}
                    \frac{3T^ix}{3T^ix+1}.
$$
The product starts at $i=0$. Let $\tau(x)=\tau_y(x)$ be the first
time $T^{\tau(x)}x=y$, with zero allowed and infinity on a miss.
Write $H_y=\{x:\tau(x)<\infty\}$. Define
$$
 m=m(y)=\min H_y,\qquad e_y=r_{\tau(m)}(m),\qquad
 \alpha=\log_3 2,\quad \lambda=2\alpha-1,\quad c=\sqrt{\lambda/\pi}.
$$
Here m can be y itself. For each triple $(n,k,y)$ put
$$
 X=2^n y/3^k,\qquad D=\log_3 X,\qquad
 f(e)=\exp\left(-\frac{\lambda(2k-n-e)^2}{4D}\right)
 \quad (D>0).
$$
On the first-visit fiber one has $x=U_n(x)X$. Consider both rows
$$
 C_n(k,y)=\sum_{\tau(x)=n,\ q_n(x)=k}\frac1x,\qquad
 B_n(k,y)=\sum_{\tau(x)=n,\ q_n(x)=k}\frac{U_n(x)}x
              =\frac{\#\{x:\tau(x)=n,\ q_n(x)=k\}}{X}.
$$
Write $\delta_y$ for the logarithmic density of $H_y$ and
$\nu=\log 2-\tfrac12\log 3$. The corrected row constant is
$b_y=\lim_{t\to\infty}\sum_k B_t(k,y)$.

**One center.** Both constants exist. Uniformly as $D\to\infty$,
$$
 \boxed{\displaystyle
 \sqrt D
 \begin{pmatrix}C_n(k,y)\\B_n(k,y)\end{pmatrix}
       = c\, f(e_y)
           \begin{pmatrix}\nu\delta_y\\ b_y\end{pmatrix}+o(1).}    \tag{1}
$$
In particular no comparison between n and D is imposed. The error
is absolute in the displayed normalization. The coefficient can
be small or zero. An upper bound valid everywhere is
$$
             C_n(k,y)+B_n(k,y)\ll(1+\max(0,D))^{-1/2}.            \tag{2}
$$
The moving-peak test in [PEAK](PEAK.md) uses no input about the
ancestor m or any individual component.

**Signed distribution.** For either row use the following notation.
If y is periodic let L be its least period and $p=q_L(y)$.
Omit the return term for nonperiodic y.
$$
\begin{array}{c|c|c|c}
 \text{row }A & a(x) & W_j(x)& v\\ \hline
 C & 3\mathbf1_{x\equiv2\ (3)}/(2x-1)-1/(2x) &1&1\\
 B &(3\mathbf1_{x\equiv2\ (3)}-1)/(2x)&U_j(x)&3^p2^{-L}
\end{array}
$$
Denote a unit point mass by $[e]$. On integer excesses define
$$
 \sigma_y=\frac{[0]-v[2p-L]}{y}
         +\sum_{x\in H_y} a(x)W_{\tau(x)}(x)[r_{\tau(x)}(x)].
                                                                    \tag{3}
$$
The x sum is in increasing order, convergent in sum norm.
For $D\ge1$ we have the quantitative approximation
$$
 \boxed{\displaystyle
       \sqrt D\, A_n(k,y)=c\int f\,d\sigma_y+O(D^{-1/2}).}          \tag{4}
$$
The sum norm of the tail in (3) above x of size Y is
$O_N((1+\log Y)^{-N})$ for every fixed $N>0$, uniformly in y.
This is a bound on the grouped tail. The sum of absolute values
of the ungrouped terms need not converge.

## 2. A signed source with a uniform tail

For either row, an integer $i\ge0$ and an arbitrary mark
$|F|\le1$ we claim
$$
 \sup_y\left|\sum_{\substack{x\in J\\\tau(x)<\infty}}
  a(x)W_{\tau(x)}(x) F(\tau(x),q_{\tau(x)}(x))\right|
                       \ll_N (1+i)^{-N}                          \tag{5}
$$
on every interval $J\subset[2^i,2^{i+1})$. Set $s=\lfloor i/4\rfloor$.
At most $2^s$ starts have a visit before s since the inverse tree
to depth $s-1$ has at most $1+2+\cdots+2^{s-1}$ vertices with
multiplicity. On the rest, both marked coordinates are readable
from $(q_s(x),T^s x)$. Even for the corrected row it suffices to
test the remaining product starting there, since
$$
                1-U_s(x)\le\sum_{j<s}1/(3T^jx)\ll 2^{s-i}.
$$
Allowing the discarded starts in this later test costs
$O(2^{s-i})$. Now both source coefficients agree with
$(3\mathbf1_{x\equiv2\ (3)}-1)/(2x)$ up to $O(x^{-2})$.
Use TAO (1) at date s on each subinterval of J and partial
summation. For lengths below $2^{i/2}$ the trivial bound
suffices. This proves (5), uniformly even if F depends on y.
Choosing signs after grouping by $(\tau,q_\tau)$ proves the
asserted tail for (3), with the stronger grouping by both clocks.

We recall why the product of a simple segment has a uniform
positive lower bound. On $[2^i,2^{i+1})$, apart from the last i
positions, the i-step images of the states in such a segment
are distinct. At $q_i\le3i/5$ each is at most
$2\cdot3^{3i/5}+(3/2)^i$ by the affine formula. The other
inputs number at most $3^i2^{-3i/5}$ by the parity bijection
and summing $2^{q_i}$ over the octave. All three exponential
bases are below two. Thus the sum of reciprocals on the segment
is bounded absolutely. The same proof applies to an infinite
simple path. A first-visit path through y is simple, as are
the states before the return on a least lap at y. Consequently
$$
        0\le d_x:=\log_3(y2^{\tau(x)}3^{-q_{\tau(x)}(x)})
                 =\log_3(x/U_{\tau(x)}(x))\le \log_3 x+O(1)       \tag{6}
$$
for $x\in H_y$. The same bound holds with $x=y$ and the
least positive return replacing the first visit.

## 3. Exact formula and the two constants

Use $\pi_s(t)=2^{-s}\binom st$, zero unless $0\le t\le s$,
including zero for negative s. Prepending one step gives
$$
 \begin{split}
 A_n(k,y)={}&
       \frac{\pi_n(k)-v\pi_{n-L}(k-p)}y\\
 &+\sum_{x\in H_y}a(x)W_{\tau(x)}(x)
       \pi_{n-1-\tau(x)}(k-1-q_{\tau(x)}(x)).
 \end{split}                                                       \tag{7}
$$
Indeed the even predecessor of x contributes half its mass,
the odd one contributes half plus the discrepancy coefficient
in the table times $W_{\tau(x)}(x)$. The odd branch adds one
to the grade. A prepended path fails the first-visit requirement
exactly if its initial value is y. This happens once on a
periodic orbit at length L, grade p and mass $v/y$. Iterating
the resulting binomial recurrence from the initial atom $1/y$
gives (7).

Sum (7) over k and let n grow. The bound (5) allows truncation
first in x by marking the duration cutoff. The limit is
$\sigma_y(\mathbb Z)$, hence $b_y$ exists for B. For C the
limit is $\nu\delta_y$ by [FIRST §4](../harmonic/FIRST.md).
For clarity put $H(X)=\sum_{x\in H_y,\ x\le X}1/x$.
The partial sum over $x\le3Y$ in (3), including the initial
and return terms, equals
$$
                 H(2Y)-\tfrac12 H(Y)-\tfrac12 H(3Y)
$$
for sufficiently large integers Y. The only possible difference
between $x\in H_y$ and $Tx\in H_y$ is $x=y$ at a nonperiodic
target. Its contribution is exactly the initial mass in that
case. Average over $Y=e^t,\ 0\le t\le T$, with $O(1/Y)$
rounding error. The right side averages to
$\nu H(e^T)/T+O(1/T)$ by bounded reciprocal masses in intervals
of fixed ratio. This gives the asserted density and value.
In particular both row constants are nonnegative.

## 4. The binomial kernel in log height

For the unshifted binomial attached to a hit write $j=\tau(x)$,
$q=q_j(x)$, $s=n-j,\ t=k-q$, and
$$
       E=s/2-t,\qquad D=d_x+\tfrac{\lambda}{2}s+E.
$$
For $D\ge1$ the following elementary approximation holds also
for the initial and return terms, with j and q their respective
durations and grades. For $l=0$ or 1,
$$
 \sqrt D\,\pi_{s-l}(t-l)
    =c\,\exp(-\lambda E^2/D)+O((1+d_x)/\sqrt D).                 \tag{8}
$$
For the initial term $d_x=\log_3 y$. For the return use the
last sentence following (6).

Here is a proof. For $l=1$ one can first replace $(s,t)$ by
$(s-1,t-1)$, increasing E by $1/2$ and changing $d_x$ by
$\alpha-1$. The Gaussian changes by $O(D^{-1/2})$. We can
therefore assume $l=0$, allowing bounded negative d and writing
$d=d_x$. If $|d|>D/4$ use the trivial bound. Otherwise outside
$D/(2\lambda)\le s\le 5D/\lambda$ one has $|E|\gg D+|s|$.
For negative s the binomial vanishes. For nonnegative s the
binomial tail bound gives an exponentially small term, allowing
also $s=0$ by direct inspection. When $s\asymp D$, Stirling's
estimate with the tail bound gives
$$
 \sqrt D\,\pi_s(t)
       =\sqrt{2D/(\pi s)}\,e^{-2E^2/s}+O(D^{-1/2})
$$
uniformly over t. See [TERMINALS §3](TERMINALS.md) for the
uniform estimate. Replacing $s/D$ by $2/\lambda$ in the
displayed normal density costs
$O((|d|+|E|)e^{-c' E^2/D}/D)$ by differentiation, which proves
(8).

On the octave of index i the error in (8) is
$O((1+i)/\sqrt D)$ by (6). It is a function of the two clocks
for fixed $n,k,y$, so (5) applies to this error normalized by
the bound on that octave. The initial and return errors cost
$O((1+\log y)/(y\sqrt D))$. Summing the octaves proves (4)
because $2E=n-2k+r_j(x)$. The uniform bounded sum norm of
(3) now proves (2) for $D\ge1$. At $D<1$ any contributing x
satisfies $x\le X<3$, so (2) is automatic.

## 5. Why one center suffices

The measures (3) are uniformly tight when centered at $e_y$.
Precisely,
$$
    \lim_{M\to\infty}\sup_y
          \sum_{|e-e_y|>M}|\sigma_y(\{e\})|=0.                    \tag{9}
$$
Truncate the source sum to $x\le Y$ by (5) and omit boundary
terms for $y>Y$ at cost at most $2/Y$. For each retained x
reaching y we have $m(y)\le x\le Y$. Among finitely many
such pairs of initial integers, fix one pair with paths meeting.
Once these paths merge, their excesses at matched later dates
differ by a constant. For targets visited before that merger
on either path there are only finitely many first-hit pairs.
Thus the difference in first-hit excess is bounded for the
fixed pair over **all** common targets. Take the maximum over
the finitely many pairs. The remaining boundary terms also
involve only finitely many targets. This proves (9).

The derivative of f is $O(D^{-1/2})$ uniformly over its center.
By (9) this implies
$\int f\,d\sigma_y=f(e_y)\sigma_y(\mathbb Z)+o(1)$ uniformly
as $D\to\infty$. This proves (1). The argument gives no
effective bound on the time needed to align all pairs
of small starts which eventually merge.
