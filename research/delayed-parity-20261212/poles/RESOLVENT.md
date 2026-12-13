# A rational trace with an absolute gap per escaping component and per cycle

**PROPOSED written results.** Use [TRACE](TRACE.md) and
[CORRECTION](../bit/CORRECTION.md) with their stated inputs
including Tao's Proposition 7.3. There is **no finite
verification assumption** here. The map is $T(2u)=u$,
$T(2u+1)=3u+2$, with S denoting the odd-to-odd map on positive
odd integers. Components are equivalence classes under eventual
meeting, allowing different dates. Write $\nu=\tfrac12\log(4/3)$.

The first sum below always has a leading term $\nu/w$.
If any orbit escapes, **each** escaping component forces
a deficit of at least $c\log(1/w)$ as $w\downarrow0$, with
the same absolute $c>0$ even for arbitrarily small component
density. After differencing scales $w,2w$ each still contributes
an absolute gap. A second term on exactly the same trit grid
counts each nonstandard cycle with weight at least a constant
times its odd period. We have no independent evaluation of
these discrepancies.

## 1. Finite tests

For $k\ge1$, sum over positive gap words $(g_1,\ldots,g_k)$
with $s_i=\sum_{j\le i}g_j$ and $s_k\le 10k$. Form
$$
 R=\sum_{i=1}^k3^{i-1}2^{-s_i},\qquad Z=R\bmod 3^k
$$
by inverting two. At each word sum over positive odd
$y\le2^{20k}$ congruent to Z modulo $3^k$. Write $\langle f\rangle_k$
for this double sum of $3^k2^{-s_k} f(R,y)$. All its points
have $0<R<y$. For $w>0$ put
$$
 \begin{aligned}
 L_k(w)&=\left\langle\frac1{R+wy}
                   -\frac1{R+wy+(1+w)/3}\right\rangle_k,\\
 P_k&=\left\langle\frac{1-1/y}{y-R}\,
          \frac{[k(1-R/y)]^2}{[1+k(1-R/y)]^4}\right\rangle_k.
 \end{aligned}                                                     \tag{1}
$$
For rational w these are finite rational sums. The limit
$L(w)=\lim_k L_k(w)$ exists. With E the number of escaping
components and $p_C$ the odd period of each extra cycle,
$$
 \boxed{\begin{aligned}
   \Delta(w)&=\frac{\nu}{w}-L(w)\ge0,\qquad \Delta(w)=o(1/w),\\
   \liminf_{w\downarrow0}\big[\Delta(w)-\Delta(2w)\big]&\ge cE,\\
   \liminf_{w\downarrow0}\frac{\Delta(w)}{\log(1/w)}&\ge cE,\\
   \liminf_{k\to\infty}P_k &\ge c\sum_{C\ne\{1,2\}}p_C .
 \end{aligned}}                                                    \tag{2}
$$
All constants can be taken absolute, with no effective
numerical value asserted. Infinite counts give infinite lower
limits. If E vanishes, $\Delta(w)$ is identically zero. If
there are no extra cycles, $P_k\to0$. Hence
$$
 \boxed{\displaystyle
 \liminf_{n\to\infty}\liminf_{k\to\infty}
       \left(\frac{n\nu}2-L_k(1/n)+L_k(2/n)+P_k\right)}
                                                                    \tag{3}
$$
is zero under convergence and at least $c(E+\sum p_C)$
otherwise, with the sum only over extra cycles. The limit
in k is taken first in the sense shown. In particular
one needs no estimate on a moving modulus simultaneously
with a moving w for the sufficient direction.

The large-w limit $\lim_{w\to\infty}wL(w)=\nu-\sum_{C\ \mathrm{escaping}}L_C$
from (5)
is the linear loss formula of [FLUX (3)](../slopes/FLUX.md).
At fixed $w>0$, equality $L(w)=\nu/w$ already excludes escape.
The point of small w is to obtain the absolute lower gaps
and to compare the trit sum with an ordinary real integral.

## 2. Telescoping in correction

Use $a_y=\log(1+1/(3y))$, $t_k(x)=\sum_{j<k}a_{S^j x}$.
Let
$$
                  f_w(t)=\frac1{(1+w)e^t-1},\qquad f_w(\infty)=0.
$$
On the positive odd source x corresponding to $(R,y)$ by
TRACE §2 we have $e^{-t_k}=1-R/y$. Direct subtraction shows
that $L_k(w)$ is the sum of
$$
                \frac{f_w(t_k(x))-f_w(t_{k+1}(x))}{x}.            \tag{4}
$$
In fact dividing the numerator by $y-R$ gives the summand
inside the first brackets of (1). The cutoffs specify just the
histories and terminal y in §1. They can be removed at an
exponentially small cost for each fixed w, since the numerator
is $O_w(a_y e^{-t_k})$ by differentiation. For $s_k>10k$ use
the gap bound of TRACE §2, and for $y>2^{20k}$ sum
$4^k O_w(y^{-2})$.

For an escaping start v, even or odd, write $t_\infty(v)$ for
the sum of all odd corrections on its trajectory. By TRACE (4)
it is bounded by 1000. Let $\tau_C$ be the measure of total
mass $\nu d_C$ on this coordinate for each escaping component C,
where $d_C$ denotes its logarithmic density. Precisely, this is
the pushforward of the measure from CORRECTION (1) under
$V\mapsto-\log V$. Put $\tau=\sum_{C\ \mathrm{escaping}}\tau_C$.
Then
$$
 \boxed{\displaystyle
              \Delta(w)=\int f_w(t)\,d\tau(t).}                   \tag{5}
$$

To prove (5), first keep finitely many target addresses y in
(4). The first-visit law and lap formula of TRACE §§3–4 give
in the limit the sum over these y of
$$
  \sum_j \int \big(f_w(t+j\sigma_C)-f_w(t+j\sigma_C+a_y)\big)
                                                \,d\lambda_y(t),
$$
taking only $j=0$ with zero shift off cycles, and all $j\ge0$
at a periodic y in C. The uniform unit-interval bound and tail
bound there permit removal of the y truncation since the
integrand before shifts is $O_w(a_y e^{-t})$. The first-visit
law [FIRST (2)](../trace/FIRST.md) interprets this sum as
$\nu$ times the ordinary logarithmic average over **all**
positive starts of the same increments at all visits.

For this last interchange on ordinary starts, first keep a
finite list of cycles of total density within $\epsilon$ of all
cycle basins together. Include their odd sites in the retained
targets. The contribution of omitted repeated laps elsewhere
is at most $\epsilon/w$ in the limiting average by telescoping
and countable additivity of the component densities. On the
simple portion of every path, omitted targets $y>Y$ cost
$O_w(Y^{-.01})$ uniformly by the octave bound in TRACE §3.
This justifies taking the full sum, which telescopes from
$f_w(0)=1/w$ to zero on periodic basins and to
$f_w(t_\infty)$ on escapes. Formula (5) follows. It gives the
first line of (2) by dominated convergence since $\tau$ has
no atom at zero.

## 3. A universal lower bound at the origin

For each escaping component,
$$
                   \tau_C([0,u])\ge c_0 u
                 \qquad(0<u<u_C),                                 \tag{6}
$$
with an absolute $c_0>0$ and a starting scale $u_C$ that
can depend on the component.

First recall the strict record construction of
[TAO §4](../harmonic/TAO.md). For any sufficiently large
integer z prime to three, there is a family of starts of
lower logarithmic density $\gg1/z$ reaching z on paths with
every nonempty suffix having odd fraction less than $11/20$.
Their log correction on the way to z is at most $B/z$ for
an absolute B. Indeed for any such suffix of length h the
affine formula at its starting point v is
$$
   z=3^q2^{-h}v+O(1),\qquad
   3^q2^{-h}\le(3^{11/20}/2)^h,
$$
by summing the geometric bounds on the shorter suffixes.
Thus $v\gg z(2/3^{11/20})^h$, giving the claim by summing
$1/(3v)$. There is no need for a uniform onset of the density
estimate in z.

Take an escaping odd ray $v_0,v_1,\ldots$ in C with
$S v_i=v_{i+1}$ and all vertices large. Write
$u_i=\sum_{j\ge i}a_{v_j}$. These positive numbers decrease
to zero. Since $S(4v+1)=Sv$, each i has a sibling z among
$$
                         4v_i+1,\qquad16v_i+5
$$
prime to three. More generally we can use an iterate of
$v\mapsto4v+1$ of order D or $D+1$, since consecutive terms
cannot both be nonunits modulo three. Choose D fixed so large
that $(B+1)/z<a_{v_i}$ for either choice. This keeps
$z\asymp v_i$ with absolute constants. Its strict family has
total correction in $(u_{i+1},u_i)$, including the departure
from z and the escaping tail. Thus
$$
        \tau_C((u_{i+1},u_i))\gg 1/v_i\gg u_i-u_{i+1}.
$$
These interval contributions are disjoint. Finite sums and
then exhaustion give $\tau_C([0,u_i])\gg u_i$.
Also $u_i/u_{i+1}\le4$, since $a_{v_{i+1}}\ge a_{v_i}/3$
by $v_{i+1}\le(3v_i+1)/2$. This proves (6).

For $0\le t\le w\le1/2$ the difference
$$
 f_w(t)-f_{2w}(t)=
 \frac{w e^t}{((1+w)e^t-1)((1+2w)e^t-1)}
$$
is $\gg1/w$, and is nonnegative everywhere. Apply (6) to
any finite set of components and then take the supremum.
This gives the second line of (2). Summation on the dyadic
scales from w to a fixed small threshold gives the third line.

## 4. The extra cycle term

The second term of (1) has ordinary summands
$$
          \frac{1-1/y}{x}\,h(t_k(x)-\log k),
               \qquad h(v)=\frac{e^{-2v}}{(1+e^{-v})^4}.
$$
On any simple prefix one has $t_k\le1000$. Its contribution
is $O(k^{-1})$ since $h(t_k-\log k)\le e^{2000}/k^2$ and
$x\le2^{30k}$ by the cutoffs. A repeated prefix forces y to
be periodic. At $y=1$ the summand is zero.

Fix a nonstandard cycle C with $p_C$ odd sites and
$0<\sigma_C=\sum_{y\in P_C}a_y<1000$. At every such y the
ordinary reciprocal mass arriving with
$$
                 \log k<t_k\le\log k+2000
$$
is at least $\lfloor2000/\sigma_C\rfloor\nu d_C-o_C(1)$.
Indeed use the individual-y case of TRACE (8) at
$u_k=\log k$. The projected periodic measure has mass
$\nu d_C$ on every interval of length $\sigma_C$. The
cutoffs in (1) give only exponentially small error at fixed y.
Multiplication by $1-1/y\ge2/3$ and the positive minimum
of h on $[0,2000]$ gives $\gg d_C/\sigma_C$ per site.

Finally $d_C\gg\sigma_C$ uniformly. For instance use a
sibling z of each odd site v as in §3 with D fixed sufficiently
large, and apply the strict family estimate. The siblings lie
off the cycle since the odd predecessor on the cycle is v.
Their incoming trees are disjoint, since after reaching one
of them a start is on the cycle at the next odd step. This
gives $d_C\gg\sum_{v\in P_C}1/v$. It is also the density
comparison from [harmonic FIRST (3)](../harmonic/FIRST.md).
Add over any finite family of cycles to finish (2).
If only finitely many cycles occur, $P_k$ is bounded, by
the same simple-prefix estimate and the unit-interval bound
from TRACE at each of the finitely many periodic y. Hence
$P_k\to+\infty$ precisely for infinitely many positive cycles.

## 5. A comparison to a real integral

Let $R_\infty$ be the almost sure real limit of the infinite
gap series with independent probabilities $\Pr(G_i=j)=2^{-j}$.
Replacing the odd trit grid with its continuous mean gives
$$
 \begin{aligned}
 C(w)&=\tfrac12\mathbb E\int_0^\infty
       \left[\frac1{R_\infty+wy}-
               \frac1{R_\infty+wy+(1+w)/3}\right]dy\\
 &=\frac1{2w}\mathbb E\log\left(1+\frac{1+w}{3R_\infty}\right)
   =\frac\nu w+\tfrac12\mathbb E\frac1{3R_\infty+1}+O(w).
 \end{aligned}
$$
Indeed $R_\infty$ has integrable log by
$R_\infty\ge2^{-G_1}$ and a finite positive fractional moment
from $\mathbb E(3\cdot2^{-G_1})^\theta<1$ for small $\theta>0$.
Taking log means in
$R_\infty=2^{-G_1}(1+3R'_\infty)$ for an independent copy gives
$\mathbb E\log(1+1/(3R_\infty))=2\nu$.
Taylor expansion in w of the remaining log is uniform.
Thus one can replace $n\nu/2$ in (3) by
$C(1/n)-C(2/n)$ with no change in the result. This equality
of leading terms alone leaves the decisive discrepancy open.

## 6. A Mellin obstruction

Use here also the minimum-tail input
[FLOOR (1)](../slopes/FLOOR.md) at exponent $\eta$, for example
any $0<\eta<1-H_2(\log_3 2)$ with its elementary parity
bound and Tao's proposition alone. Its stronger exponent
$0.08873$ uses the additional dependencies listed there.
Since $t_\infty\le u$ requires every odd state, hence every
state, to be $\gg1/u$ for small u, we have
$\tau([0,u])\ll u^\eta$. By (5),
$$
                 \Delta(w)\ll w^{\eta-1} \qquad (0<w<1),
$$
by dyadic subdivision at t of size w. The Mellin integral
$$
                   \int_0^1 \Delta(w)\,w^{s-1}\,dw
$$
is identically zero if there are no escaping components.
Otherwise it has abscissa of convergence $\beta$ satisfying
$0\le\beta\le1-\eta$ by (2), and a genuine singularity
at the **real** point $s=\beta$. This is Landau's positivity
argument. At a real point just right of $\beta$, expand
$w^{s-1}$ in powers of the distance to the left. All
coefficient integrals are nonnegative. If a disk of
analyticity reached past $\beta$, monotone convergence would
give convergence at a smaller real exponent. We have no
continuation excluding this singularity and do not claim
it must be a pole.
