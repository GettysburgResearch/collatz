# How large is the set that merges with one orbit at equal times?

**PROPOSED, source-qualified.** An escaping component would have positive density. A single class of starts which merge with one another *without any time shift* has finite reciprocal sum. Its upper counting exponent is given by an explicit series over roots of strict record cones. In particular a gap below exponent one is equivalent to exponential growth of the smallest site at every sufficiently late date. This is a statement about all sites of the component. The existence of such a component remains **OPEN**.

[PR 233, MINIMA (2)][minima] gives the upper counting exponent in terms of the growth of corrected minima, for each single date. The series in terms of record roots and the statement for the union of later dates here give another route. See also [WIDTH](WIDTH.md) for the conversion of its notation and [TYPICAL](TYPICAL.md) for individual scales.

[minima]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/horizon/MINIMA.md

Use the shortcut $T(2x)=x,\ T(2x+1)=3x+2$. Let $C$ be a component of an escaping positive integer $y$, meaning the set of all positive integers whose forward paths intersect its path. Set
$$
 C_i=\{x:\exists t\ge\max(0,-i),\ T^t x=T^{t+i}y\},\qquad
 C_{\ge i}=\bigcup_{j\ge i} C_j,\qquad m_i=\min C_i .
$$
The classes $C_i$ partition $C$ since $y$ never repeats. Write $d(x)=i$ for $x\in C_i$. Then $d(Tx)=d(x)+1$, and every integer date is occupied by forward iteration and taking even predecessors. These are the dates of [FLOOR](../weights/FLOOR.md), with $m_i$ minimizing the **uncorrected** integer.

Write $Q_t(x)$ for the odd count in $t$ steps, $D_t=22t-35Q_t$, and
$$
 E=\{u\in C:\forall t\ge1,\ D_t(u)\le0\},\quad
 E^+=\{u\in E:d(u)\ge0,\ 3\nmid u\},\quad
 \nu=\ln 2-\tfrac12\ln 3 .
$$

## The claims

1. The sum $M_i=\sum_{x\in C_i}1/x$ is finite for every date and
$$
       \lim_{i\to-\infty}M_i=\nu\,\mathrm{dens}(C)>0,\qquad
       \lim_{i\to+\infty}M_i=0.                                  \tag{1}
$$
   In particular the unweighted harmonic sum over one synchronous class detects escape. For any eventually periodic $y$ that sum over $C_0$ is infinite.

2. Put $\overline e(A)=\limsup_{X\to\infty}\log |A\cap[1,X]|/\log X$ and
$$
 r(s)=\log_2(1+3^{s-1})-s,\qquad
 \sigma=\inf\left\{0<s\le1:
             \sum_{u\in E^+}u^{-s}2^{r(s)d(u)}<\infty\right\}.
$$
   Then for every integer $i$
$$
 \boxed{\displaystyle
    \log_3(3/2)\le\overline e(C_i)=\overline e(C_{\ge i})=\sigma\le1 .} \tag{2}
$$
   In particular the union of **all later dates** has the same upper counting exponent as a single date. No assertion of convergence at the abscissa is needed.

3. Let $a=\liminf_{j\to\infty}(\log_2 m_j)/j$. Then
$$
           \sigma<1\quad\Longleftrightarrow\quad a>0,\qquad
           a\ge r(\sigma)/\sigma.                                  \tag{3}
$$
   Thus if even a subsequence of late dates permits subexponentially small sites, each synchronous class has exponent one despite (1). Exponential growth on the chosen reference orbit alone would not establish $a>0$.

## Inputs and disjoint decomposition

Use the proposed [PR 231, RECORD_CONES (1)–(3) and its failure decomposition](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md) in precisely the form below. For (2)–(3) also use [PR 237, PRESSURE (1)–(3)](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md) with its own entropy and supply hypotheses. These are research inputs, including their dependencies.

Write $A_u(t,k)$ for the positive $x$ with $T^t x=u,\ Q_t(x)=k$, and $D_t(x)>D_l(x)$ for all $0\le l<t$. Include the empty word. All trajectories in $C$ are simple. As shown by the elementary octave packing in [LINEAR (4)](../weights/LINEAR.md), on every simple path the total of $\ln(1+1/(3x))$ at odd departures is bounded by an absolute constant. Consequently
$$
      x\asymp u\,2^t3^{-k}\quad(T^t x=u\in C,\ Q_t(x)=k).          \tag{4}
$$
For fixed $x\in C$, taking $u\ge1$ shows $Q_t(x)\ge (t-O_x(1))/\log_2 3$ and $D_t(x)\to-\infty$. Cut at the first maximum of $D$ over the whole future. This gives the disjoint union
$$
               C_i=\bigsqcup_{u\in E,\ d(u)\ge i}
                    \ \bigsqcup_k A_u(d(u)-i,k).                   \tag{5}
$$
Indeed the prefix is strict, and the suffix never gains above zero, which characterizes this cut in both directions. With $\beta=22/35$ and binary entropy $H$, we have
$$
             \#(E\cap[1,X])\ll X^{H(\beta)},\qquad H(\beta)<1 .    \tag{6}
$$
The first $\lfloor\log_2 X\rfloor$ parities determine one class modulo the corresponding power of two, and at least a $\beta$ fraction must be odd. The binomial tail bound gives (6).

## The critical sum

By RECORD_CONES, uniformly for $u\ge3$,
$$
  V_u(t)=\sum_k\sum_{x\in A_u(t,k)}u/x
      =\lambda_u+O((1+t)^{-1/2}),\qquad
  \lambda_u\asymp {\bf1}_{3\nmid u},\qquad
  \sum_{u\in E}\lambda_u/u=\nu\,\mathrm{dens}(C)>0 .
$$
Apply dominated convergence to (5) using (6) and $V_u(t)\ll1$. As $i\to-\infty$ each term tends to $\lambda_u/u$, and as $i\to+\infty$ each term eventually disappears. This proves (1).

If $y$ is eventually periodic, the synchronous classes in its basin are indexed by the finitely many phases modulo the least period. Applying $T$ sends each class to the next and has at most two preimages with input comparable to output. Hence reciprocal convergence in one phase implies it in every phase. The basin has positive density at least in the sense of a positive lower bound, by the record cone at any ternary unit $u\ge3$ in the basin. Take 5 for the standard basin, and a cycle member for any extra cycle (every cycle contains an image of an odd member). Its reciprocal sum therefore diverges.

## Tilting a strict cone

For $0<s<1$ and uniformly over $u\in C$ with $3\nmid u$ we have
$$
      \sum_k\sum_{x\in A_u(t,k)} x^{-s}
                =u^{-s}2^{t(r(s)+o(1))}\quad(t\to\infty).         \tag{7}
$$
To see this, put $\gamma=\log_2 3$, $p=3^{s-1}/(1+3^{s-1})\in(1/4,1/2)$.
The tangent to $G(q)=H(q)-\gamma q$ at $p$ is
$$
    J_p(q)=-\log_2(1-p)-s\gamma q .
$$
The required hypothesis in PRESSURE holds since
$J_p(\beta)\ge J_{1/2}(\beta)=1-\gamma\beta>(1-\gamma\beta)H(\beta)$
(the derivative in $p$ has the sign of $p-\beta$). By (4), multiplying the uniform upper bound $2^{tJ_p(k/t)+o(t)}$ by $x^{-s}$ makes the grade term cancel, giving at most $u^{-s}2^{tr(s)+o(t)}$ after summation. The matching lower bound uses $k=\lfloor pt\rfloor$ in PRESSURE (3). For bounded $t$ one can use the even chain and the trivial $2^t$ preimage bound. Thus the two sides of (7) also give bounds with exponents $r(s)\pm\epsilon$, up to fixed factors for all $t\ge0$.

## Counting exponents

For any set of positive integers the upper counting exponent equals the abscissa of convergence of $\sum x^{-s}$. This follows by dyadic summation in one direction and bounding each summand below by $X^{-s}$ through $X$ in the other. All single dates have the same abscissa since $T$ has bounded multiplicity and $x\asymp Tx$, and $x\mapsto2x$ gives the reverse injection. The same argument works for all future unions. It suffices to use $i=0$.

On $[0,1]$, $r$ is strictly decreasing, with $r(1)=0$. For $\sigma<s<1$ choose $\sigma<s'<s$ where the defining series converges and choose $0<\epsilon<r(s')-r(s)$. In (5) summed over all $i\ge0$, a unit root contributes at most
$$
       O_s\left(u^{-s}\sum_{t=0}^{d(u)}2^{(r(s)+\epsilon)t}\right)
                    \ll_{s,\epsilon} u^{-s'}2^{r(s')d(u)} .
$$
Here and below implicit constants may depend on the chosen exponent slack. Every unit start stays a unit. A nonunit start in (5) with a nonunit root can only follow even steps to the root. Each such root is odd by $D_1\le0$, so $u\mapsto Tu$ embeds those roots into the unit starts at positive dates, with $Tu\asymp u$. The even chains cost an additional geometric factor at exponent $s$. Thus the series over all future dates is finite.

Conversely if the series over $C_0$ converges at $0<s<1$, then (5) and the lower bound in (7) imply convergence of the defining root series at every $s<s'\le1$ by choosing $0<\epsilon<r(s)-r(s')$. The defining series is finite at 1 by (6). This proves the equality in (2).

## The least sites

If $\sum_{x\in C_0}x^{-s}<\infty$ at $0<s<1$, use (7) at **any** unit of date $j\ge0$, irrespective of record status. Its length-$j$ strict cone lies in $C_0$. In fact the cones for distinct targets at that same date are disjoint, giving
$$
          \sum_{\substack{u\in C_j\\3\nmid u}} u^{-s}
                          \ll_{s,\epsilon}2^{-j(r(s)-\epsilon)}. \tag{8}
$$
From $m_j$ one reaches a unit of height $\le 2m_j$ at some date $\ge j$, by stripping any even prefix and taking one odd step if necessary. Thus $a\ge r(s)/s$. Also $m_j\le T^j y\le(3/2)^j(y+1)$, so $r(s)\le s\log_2(3/2)$, or $3^s\ge3/2$. Taking limits proves the lower bound in (2) and the inequality in (3), including the trivial case $\sigma=1$.

Conversely if $0<c<a$, choose $s<1$ sufficiently near one that $s>H(\beta)$ and $r(s)<c(s-H(\beta))$. By (6) the contribution from date $j$ to the root series is at most
$$
                 O_s\big(2^{jr(s)} m_j^{H(\beta)-s}\big).
$$
This is summable since $m_j\ge2^{cj}$ eventually. This proves (3).

The obstruction left here is quantitative. The simple-path packing controls the total toll but gives no strict upper bound below one for the exponent in (2). Conversely the positive density of the whole component does not force divergence of the sum in (1) for any individual date.

