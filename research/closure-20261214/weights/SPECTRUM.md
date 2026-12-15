# The two clocks of an ordinary atomic eigenmeasure

**Proposed written theorem.** On each hypothetical escaping component the
finite positive eigenmeasures with some positive power moment have an
exact parameter range. At the upper boundary one scalar series decides
finiteness even when no positive power moment survives. The lower
boundary for powers strictly below one remains open. The criterion
uses actual positive integers.

We use the pressure inputs of [WIDTH](../coordinator/WIDTH.md) for
powers below one. For the main comparison at powers **at least one**
the proof is elementary, including its assertion at the upper boundary.
[PR 227](https://github.com/GettysburgResearch/collatz/blob/9b5e82c9a2eaf61f33d11027ec8e0db428aed129/research/edit-cover-20261130/explorer_a/CRITICAL_ATOMIC_EIGENMEASURES_ON_POSITIVE_INTEGERS.md)
already gives existence at power one for odd eigenvalues slightly
above one when the odd grade minima grow exponentially. That result and
the earlier supercritical construction there are prior work.

## The shortcut test

Use $T(2x)=x$, $T(2x+1)=3x+2$ on positive integers. On bounded
functions define the inverse operator
$$
             K_s f(y)=\sum_{T x=y}(3^{x\bmod2}/2)^s f(x),\qquad s>0 .
$$
Work first on a fixed escaping component $C$. Use the corrected
height $P$, shortcut dates $d$, and minima $P_j\asymp m_j$ in
[WIDTH](../coordinator/WIDTH.md), with $m_j$ the least integer at date
$j$. Put
$$
 A=\liminf_{j\to\infty}j^{-1}\log_2 m_j,\qquad
 r(s)=\log_2(1+3^{s-1})-s,\qquad
 R(s)=\begin{cases}r(s)&0<s\le1,\\0&s>1.\end{cases}
$$
Thus $0\le A\le\log_2(3/2)$. At eigenvalue $2^a$, the equation
$K_s^*\mu=2^a\mu$ for a nonzero positive atomic measure supported
on $C$ forces, up to a common positive factor,
$$
                         \mu(x)=2^{a d(x)} P(x)^{-s}
                                \qquad (x\in C).                      \tag{1}
$$
Indeed the singleton equation follows from the unique outgoing edge,
and $P(Tx)=3^{x\bmod2}P(x)/2$. This also proves sufficiency once the
sum is finite. Any component on which this eigenmeasure has positive
mass must carry it on all its vertices. For $a\ge0$ a cyclic component
cannot occur, since the strictly positive affine correction around
a lap forces its homogeneous multiplier to be less than one.

Here are the conclusions for **nonnegative** $a$.

1. If $a>R(s)$, there is a two-sided comparison with constants
   independent of the component and its date origin,
$$
          \boxed{\quad
          \sum_{x\in C} 2^{a d(x)} P(x)^{-s}
                 \asymp_{s,a} \sum_{j\in\mathbb Z}2^{a j}m_j^{-s}.
                  \quad}                                             \tag{2}
$$
   It includes the upper boundary $a=sA$ whenever this is strictly
   above $R(s)$. In particular $R(s)<a<sA$ implies finiteness.
2. If $a>sA$ or $a<R(s)$ then the sum diverges. At $a=0$ it is
   finite precisely for $s>1$. The $s=1$ assertion at zero uses the
   reciprocal mass result in [DATES](../coordinator/DATES.md).
3. Finiteness **with** some positive moment
   $\sum x^\eta\mu(x)<\infty$ holds exactly in the following cases,
$$
                    a=0,\ s>1,\qquad\text{or}\qquad R(s)<a<sA.        \tag{3}
$$
   If $a=0$ the supremal power is $s-1$. In the second case define
   $p(a)\in(0,1)$ by $r(p(a))=a$ when $0<a<r(0)$, and put $p(a)=0$
   for larger $a$ including equality. Then the supremal power is
$$
                         s-\max\{a/A,p(a)\}.                          \tag{4}
$$
   If $a/A>p(a)$ the moment **at** this power is finite exactly when
   $\sum_{j\ge0}2^{a j}m_j^{-a/A}<\infty$. The other case can involve
   the lower boundary.

## Comparing all sites with one site per date

Let $E_*$ contain the sites $u\in C$ with $3^{Q_t(u)}\ge2^t$ at
every $t\ge1$, where $Q_t$ counts odd departures. Put
$\kappa=\log_3 2$. At $u$ take all backward paths of length $h$
ending at $u$ on which every nonempty suffix has odd fraction
strictly below $\kappa$. Include the empty path. These cones,
as $u$ ranges over $E_*$, partition the component since we may cut
at the first maximum of $\kappa t-Q_t$ as in WIDTH. At $0<s<1$,
[WIDTH (7)](../coordinator/WIDTH.md) gives for each $\epsilon>0$
$$
              \sum_{x\ {\rm in\ cone\ at\ length}\ h}P(x)^{-s}
                      \ll_{s,\epsilon} P(u)^{-s}2^{h(R(s)+\epsilon)}. \tag{5}
$$
For $s\ge1$ this follows directly. At fixed $k=Q_h$ and
$L=2^h/3^k\ge1$, all sources satisfy $P(x)=L P(u)$. The affine
formula from $x$ to $u$ gives $u=x/L+B$, $0\le B\le h/2$,
since every odd correction is multiplied by the slope of a suffix,
at most one. There are $O((h+1)L)$ integer possibilities and
$L^{1-s}\le1$. Sum over at most $h+1$ grades. This proves (5)
without an analytic input for $s\ge1$.

For $a>R(s)$ choose $\epsilon<a-R(s)$ and sum (5) with the factor
$2^{a(d(u)-h)}$. It suffices to bound
$\sum_{u\in E_*} 2^{a d(u)}P(u)^{-s}$ by the right side of (2).
A width bound linear in the date could cost convergence at the
endpoint. The next argument avoids such a factor.

Write $L_j=P_j2^{-a j/s}$ and fix $0<\rho<\min(1,s)$.
On date $j$ a level-$k$ root has $P(u)=3^k P_j$, $k\ge0$.
By the exact telescoping formula of WIDTH and the root condition,
$$
 \begin{split}
   P(u)-u
    &\le\tfrac13\sum_{t\ge0}\min(1,3^k P_j/P_{j+t})\\
    &\le \tfrac13 3^{k\rho}\sum_{t\ge0}
                 2^{-\rho a t/s} L_j^\rho L_{j+t}^{-\rho}.
 \end{split}                                                        \tag{6}
$$
The number of integers in that level is at most one plus this
last bound. Multiply by $3^{-ks}L_j^{-s}$ and sum over levels.
It remains to sum a constant times
$$
        L_j^{-s}+\sum_{t\ge0}2^{-\rho a t/s}
                          L_j^{-s+\rho}L_{j+t}^{-\rho}
$$
over all dates. By weighted arithmetic-geometric mean the last
product is at most $(1-\rho/s)L_j^{-s}+(\rho/s)L_{j+t}^{-s}$.
The coefficients sum geometrically since $a>0$. This proves the
upper bound in (2) by nonnegative summation. The reverse bound
comes from one minimizer per date. In particular no regular growth
of the minima is required.

## Divergence and moment tests

The right series in (2) converges when $0<a<sA$ and diverges when
$a>sA$. For $a>sA$ the same minimizer lower bound works without
any condition on $R(s)$. If $a<R(s)$ then $s<1$ and at any fixed
unit $u\in C$ the strict cones of increasing lengths in (5) have
weights bounded below by a positive constant times
$2^{h(r(s)-\epsilon-a)}$ after inserting the date factor. This uses
the lower side of WIDTH (7), which applies even when $u$ lies outside
$E_*$. Their dates are distinct. At $a=0$ the ordinary positive
sum at $s>1$ is finite because $P(x)\ge x$. At $s=1$ the sum is
infinite by [DATES (1)](../coordinator/DATES.md) and $P(x)\asymp x$.
The comparisons with ordinary integer size have absolute constants
by [LINEAR](LINEAR.md).

Multiplication by $x^\eta$ changes $s$ to $s-\eta$ in (1) up to
fixed factors. At $s-\eta\le0$ the nonnegative dates alone force
divergence. At $a>0$, a positive moment requires $a<sA$ and
$a>R(s)$ since $r$ is strictly decreasing on $[0,1]$. The open
range supplies all moments below (4) and the divergence tests
exclude all higher moments. At $a=0$ the analogous argument uses
the threshold one. This proves (3)–(4).

## Odd-clock corollary

On positive odds write $Sx=(3x+1)/2^{v_2(3x+1)}$. Let $g$ be the
odd grade with $g(Tx)=g(x)+(x\bmod2)$ and $g(y)=d(y)=0$ at one
fixed reference point. Then
$$
              P(x)/P(y)=3^{g(x)}2^{-d(x)} .
$$
For $b>0$ use the odd inverse operator on bounded functions
$$
        J_b f(y)=\sum_{Sx=y}
                       (3/2^{v_2(3x+1)})^b f(x).
$$
At eigenvalue $\lambda\ge1$ for $J_b^*$, put $a=\log_3\lambda$.
On the odd portion of $C$ the necessary and sufficient weights up
to normalization are
$$
      \lambda^{g(x)}P(x)^{-b}
               = P(y)^{-a} 2^{a d(x)} P(x)^{-(b-a)} .
$$
Extending the left weights to **all** integers in $C$ costs the
constant factor $(1-2^{-b})^{-1}$ in total mass, by summing every
dyadic tower. The same holds for a moment $\eta<b$ with $b-\eta$
in the factor. When $b-a\le0$ the forward odd path alone precludes
finiteness. Otherwise use $s=b-a$.

The odd and shortcut criteria now give this full range of finite
eigenmeasures with a positive power moment on $C$:
$$
 \boxed{\begin{array}{ll}
     \lambda=1:& b>1,\\[2pt]
     \lambda>1:&
         L_b<\lambda<3^{\,b A/(1+A)},\\[2pt]
     &\displaystyle L_b=
       \begin{cases}
         3^{b-1}/(2^b-1),&0<b\le1,\\
         1,&b>1 .
       \end{cases}
 \end{array}}                                                       \tag{7}
$$
For $b\le1$ and $s>0$, the lower inequality at $\lambda>1$
is exactly $a>r(b-a)$. For $b>1$ it is automatic, since when
$s\le1$ we have $r(s)\le1-s<a$ and when $s>1$ only $a>0$ is
required. The upper inequality is $a<s A$, ensuring $s>0$.
At $b=1$ the supremum in (7) is $3^{A/(1+A)}$ when $A>0$.
Finiteness there, with no positive moment, is equivalent to
$$
             \sum_{j\ge0}
                    \left(\frac{2^{A j}}{m_j}\right)^{1/(1+A)}
                     <\infty .
$$

A power moment can be dropped in each **open** range in (7),
and (2) still decides the upper boundary if it exceeds the
lower one. At the lower boundary for $b<1$, the strict record
pressure up to $\exp(o(h))$ does not decide the series.
Nothing here establishes a nonzero measure on any unknown
escaping component.

[check_spectrum.py](check_spectrum.py) verifies the finite cone
decomposition and weighted width bound on exact predecessor trees.

