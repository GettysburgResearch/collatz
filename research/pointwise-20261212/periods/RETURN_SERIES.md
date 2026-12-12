# A single positive series for both kinds of counterexample

**Proposed written theorem.** We give explicit finite-time coefficients,
a boundary formula at every frequency, and a limit in which the time
scale and the size of the input grow together. The first two parts are
elementary. The joint limit uses
[PR 231, RECORD_CONES](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
with its specified inputs. No conclusion here evaluates the
unknown density of failures.

## 1. Coefficients using only finite comparisons

Write $T(2x)=x,\ T(2x+1)=3x+2$ on the positive integers. At time
$n\ge1$, start at x and write $y_i=T^i x$. Add these two numbers:

* 1 if $y_0,\ldots,y_n$ are all distinct, 0 otherwise.
* If $y_n=y_{2n}>2$, add the least $j\in[1,n]$ with $y_{n+j}=y_n$.
  Otherwise add zero.

Call their sum $a_n(x)$. A return after a long transient can contribute
to both terms. For real $s>1$ put

$$
 A_n(s)=\sum_{x\ge1} x^{-s} a_n(x),\qquad
 F_s(z)=\sum_{n\ge1} A_n(s)z^n,\qquad |z|<1.
$$

These converge since $0\le a_n(x)\le 1+n$. For each n, $A_n(s)$ is
$\zeta(s)$ plus a **finite** Dirichlet polynomial obtainable from the
binary words of length $2n$. In fact any deviation from 1 needs a
collision $y_i=y_j$ at $0\le i<j\le2n$. On the residue specified
by the word, the two affine forms have distinct slopes, since
$3^{Q_j-Q_i}\ne2^{j-i}$ for the cumulative odd counts Q. Solve each
equality for x and keep only positive integers on the residue.
Take the union before evaluating $a_n(x)-1$ on the finite list.
This computation is exponential in n.

Let $\mathcal D$ be the escaping inputs, $\mathcal B_p$ those
eventually entering an additional cycle of least period p, and
$\mathcal B_*$ the basin of the usual pair. The second term in
$a_n$ is supported on the sparse time set of
[the iterate estimate](CYCLE_LENGTHS.md). Its factor j is essential.

## 2. Every frequency and the natural boundary

For $|\xi|=1$ we obtain, without any external estimates,

$$
 \boxed{\displaystyle
 \lim_{r\uparrow1}(1-r)F_s(r\xi)
 =1_{\xi=1}\sum_{x\in\mathcal D}x^{-s}
       +\sum_{p:\,\xi^p=1}\ \sum_{x\in\mathcal B_p}x^{-s}.}          \tag{1}
$$

Indeed an escaping x contributes 1 at every time before multiplication
by the Dirichlet weight. Otherwise write t for the length of the
transient and p for the eventual period. The first test contributes
exactly at $1\le n<t+p$. On an additional cycle basin the second
contributes p at every positive multiple of p at least t.
Write $m=p\max(1,\lceil t/p\rceil)$. Its generating function is
$p z^m/(1-z^p)$, and

$$
 (1-r)\left|\frac{p(r\xi)^m}{1-(r\xi)^p}\right|
     \le \frac{p r^p}{1+r+\cdots+r^{p-1}}\le1 .
$$

This proves (1) by dominated convergence. In particular:

* At $\xi=1$ the right side is exactly the Dirichlet series of all
  failures. If positive, its inverse s-th root tends as $s\to\infty$
  to the **least** failure, including a possible transient input.
  This follows by retaining the least term and bounding the rest by
  the tail of $\sum x^{-s}$.
* Infinitely many additional cycles imply a natural boundary for
  every $F_s$. Indeed each period has finitely many cycles by the
  affine calculation. The roots of unity of the unbounded periods
  are dense and have positive limits in (1). Each is a singularity.
  Conversely, if only finitely many periods occur, no such inference
  is made about analytic continuation from (1).
* Analytic continuation through the single point 1 is **equivalent**
  to every positive input reaching 1 in $O(\log(2x))$ steps, for
  any one fixed $s>1$. To see this, continuation implies all inputs
  reach 1 by (1). For nonnegative coefficients, regularity at 1
  implies radius greater than one. Indeed by monotone convergence
  the Taylor coefficients at 1 are $\sum_n\binom nk A_n(s)$
  for the respective orders k. Sum the Taylor series at $1+h$ for
  small positive h and interchange by positivity. Thus
  $A_n(s)\ll e^{-cn}$. If x has not reached 1 through n and
  eventually does, its first $n+1$ states must be distinct, so
  $x^{-s}\le A_n(s)$. This gives the claimed time bound.
  Conversely that bound makes the first test vanish unless
  $x\gg e^{cn}$ for some $c>0$, since after reaching 1 only two
  more steps are needed for a repeat. The second test vanishes
  identically. Summing the tail gives exponential decay.

The analytic criterion is stronger than vanishing in (1).
Absence of poles away from 1 alone would still allow escape.

## 3. Observing at the same scale as a typical descent

Set $\nu=\log 2-\tfrac12\log 3$ and let $d(S)$ denote ordinary
natural density. Fix $c>0$ and put $r=\exp(-c\delta)$.
At the principal frequency we obtain

$$
 \boxed{\displaystyle
 \lim_{\delta\downarrow0}
  \frac{(1-r)F_{1+\delta}(r)}{\zeta(1+\delta)}
       =1-\frac{\nu}{\nu+c}\,d(\mathcal B_*).}                     \tag{2}
$$

At any fixed $|\xi|=1$ with $\xi\ne1$ the corresponding limit is

$$
 \boxed{\displaystyle
 \lim_{\delta\downarrow0}
  \frac{(1-r)F_{1+\delta}(r\xi)}{\zeta(1+\delta)}
       =\frac{\nu}{\nu+c}\sum_{p:\,\xi^p=1}d(\mathcal B_p).}       \tag{3}
$$

In particular at $c=\nu$ the principal limit is at least $1/2$,
and equality is equivalent to Collatz by the positivity of each
component density in RECORD_CONES. The opposite bound is open.
At any fixed n, in contrast, $A_n(1+\delta)/\zeta(1+\delta)\to1$
by the finite formula in §1.

### Density calculation

For completeness we detail the required use of record dates.
Record the score $D_i=22i-35Q_i$ whenever it strictly exceeds all
previous values, including time zero as the initial record.
For each $Y\ge3$, the set $A_Y$ of starts with a record at Y has
density $d_Y$, contains $O(X/Y)$ starts through X, and a record
arrival date l unique for that Y. These facts and the Gaussian
date window about $\log(X/Y)/\nu$ are (1)–(3) of RECORD_CONES.

The failures form the disjoint union of the $A_Y$ whose Y
have no further record. The sum of their densities is the
density of the union by (5) there, also on any union of
components. For the standard basin, use the last record with
state at least three. The score grows without bound on the
usual pair since its gain is 9 per lap. Thus the relevant roots
are exactly those Y whose **next** record state is 1 or 2.
The cones are disjoint since once a record in the pair has been
reached there can be no later record outside the pair. Every
terminating input at least three belongs to one such cone.

These last roots have summable reciprocals. In $M\le Y<2M$ the
next record must be later than $k=\lfloor(\log_2 M)/2\rfloor$
for large M, since the states through k are at least $\sqrt M$.
Thus $Q_k(Y)\ge22k/35$. The parity permutation and binomial tail
on complete periods, with at most $2^k$ leftover inputs, give
$O(M^{1-b})$ possible roots for some $b>0$. Now use the uniform
$O(X/Y)$ count. The standard basin is therefore also approximated
in upper density by finitely many of its cones, up to the two
individual starts. Taken together the cones just selected on both
sides have densities summing to 1.

On any one fixed cone for a periodic component, its transient t
satisfies, outside $o(X)$ inputs through X,

$$
               |t-\log x/\nu|\le\epsilon\log x
$$

for every fixed $\epsilon>0$. Indeed t differs from its record
date l by at most a constant depending on Y and its eventual
cycle. If the cycle starts before l then Y is itself periodic,
and $l-t<p$, since two occurrences of Y one period apart cannot
end at a strict record if that cycle has negative score gain.
For an additional cycle the gain is negative because its
ordinary states exceed 200 and the lap identity gives
$m/p\ge\log 2/(\log 3+1/600)>22/35$. The usual pair cannot
contain Y. If the cycle starts later, the extra delay is just
that of Y. Apply the Gaussian window and discard inputs below
$\eta X$, then let $\eta$ decrease to zero. Zero-density cones
can be omitted throughout.

Under $\Pr_\delta(x)=x^{-1-\delta}/\zeta(1+\delta)$, on a fixed
cone the variable $\delta\log x$ has limiting measure
$d_Y e^{-u}\,du$ on $u\ge0$. This follows directly by partial
summation from natural density, or by testing the Laplace
transform at $v\ge0$, which gives $d_Y/(1+v)$ in the limit.
The same argument discards density-zero exceptions. Hence
$\delta t-\delta\log x/\nu$ tends to zero in probability on each
fixed periodic cone. The limiting integral of $r^t$ over this
cone is $d_Y\nu/(\nu+c)$.

At frequency 1 the first test gives $r-r^{t+p}$ on that cone,
and on any additional cycle the second gives $r^t+o(1)$ uniformly
in t for fixed p by the formula in §2. On an escape the first
test gives r. For $\xi\ne1$ the first test contributes $o(1)$
uniformly by the geometric sum, and the second survives just when
$\xi^p=1$, again giving $r^t+o(1)$ in that case. Finally the
uniform bound of two in §2 permits dropping all but finitely many
cones with arbitrarily small limiting cost. This proves (2)–(3).

The first two sections use no asymptotic distribution theorem for
ordinary inputs. The joint limit depends on the written record-cone
theorem. Neither it nor the analytic arguments are checked in Lean.
