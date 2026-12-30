# Quantitative tails and uniform domination for component labels

**Explore · PROPOSED · source-qualified.** Use the positive shortcut
$T(2u)=u$, $T(2u+1)=3u+2$. Components are classes for eventual
meeting, allowing different times. Write C for one component,
$m_C$ for its least integer and $d_C$ for its natural density.
The inputs are [Landing](Landing.md), including its source
dependencies, and the existence and exhaustion of the
densities as in [Components §1](../cutoff/Components.md).
In particular every union of components has its indicated
natural density, by approximation with finite lists.

Write $d(A)$ for the density of such a union A and
$N_A(X)=\#(A\cap[1,X])$. Uniformly for **all** unions,
$$
         \boxed{\displaystyle N_A(X)\ll Xd(A).}                 \tag{C90}
$$
No assumption of largeness in terms of $1/d(A)$ is needed.
This statement uses only the lower of Landing. In the other
direction, with $W,a,\omega$ as there,
$$
          d(A)\ll W(\#(A\cap[R/2,R))/R)+R^{-a}
                        \qquad(R\ge2).                          \tag{C91}
$$
Thus a low shell controls the ultimate density with a
relative logarithmic loss and an additive power. We also
obtain
$$
 \begin{aligned}
       &\sum_{m_C\ge R}d_C\ll R^{-a},\qquad
          \#\{C:m_C\le R\}\ll R^\omega,\\
       &\sum_{d_C\le t}d_C\ll t^a,\qquad
          \#\{C:d_C\ge t\}\ll t^{-\omega}\quad(0<t\le1).
 \end{aligned}                                                   \tag{C92}
$$

## Proof

Let $N_A^*(X)$ count units modulo three in A through X.
In (C88) take $\epsilon=1$, sum over those units in
$[R/2,R)$ and send Z to infinity. An input landing at
any of these targets is in A. This gives an upper
$O(Rd(A))$ for the number of targets, so
$N_A^*(X)\ll Xd(A)$ by summing half-open dyadic intervals.
Every x in A writes uniquely as $2^j u$ with odd u.
Then $Tu=(3u+1)/2\le 2X2^{-j}$ is a unit in A for
$x\le X$, and distinguishes the inputs at fixed j.
Summing $N_A^*(2X2^{-j})$ proves (C90).
For (C91) the event of membership in A forces first landing
in the displayed set or failure to land. Use (C87) and
take the same limit. For the union of all components with
$m_C\ge R$ this gives the first bound of (C92).

For sufficiently large $m_C$, every $T^i m_C\ge m_C$
implies $Q_j(m_C)\ge j\log 2/\log(3+1/m_C)\ge\beta j$
for all j, with $\beta$ as in Landing. The second input
of its §1 counts these minima, giving the second bound of
(C92). Also (C90) implies $d_C\gg1/m_C$. Therefore
$d_C\le t$ implies $m_C\gg1/t$, proving the third bound.
For $d_C\ge t$, count all minima up to $1/t$, then use
the first estimate on the remaining components and divide
by t. This gives the last bound.

## Further consequences

Write $C(x)$ for the label of x. For every function F on
components with $\sum_C d_C|F(C)|<\infty$,
$$
       \lim_{X\to\infty}\frac1X\sum_{x\le X}F(C(x))
                   =\sum_C d_C F(C)                             \tag{C93}
$$
by (C90) and dominated convergence. This includes
$m_C^b$ and $d_C^{-b}$ for $0<b<a$ by (C92), and all
powers of $\log(1/d_C)$. It also gives convergence of
label laws in relative entropy. Indeed for empirical
probabilities $p_X(C)$ we have $0\le p_X(C)/d_C\ll1$
and pointwise convergence to one. Apply dominated
convergence under d to $u\log u$ at that ratio,
taking $0\log 0=0$. Thus the empirical Shannon entropy
converges as well, by (C93) with $F=-\log d_C$.
One can replace $[1,X]$ in these assertions by
$[X,(1+\epsilon)X)$ for any fixed $\epsilon>0$,
normalizing by the population size.

For the function J of [Components (2)](../cutoff/Components.md)
this gives
$$
                  t-J(t)=\sum_C\min(td_C,1)\ll t^\omega
                              \qquad(t\ge1).
$$
Indeed use (C92) on either side of $d_C=1/t$.
The exponent still permits infinitely many components,
and no conclusion about $J(2)=1$ follows.
