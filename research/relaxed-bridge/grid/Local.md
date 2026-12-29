# Pointwise masses of tilted Syracuse measures

**Explore · PROPOSED.** The main estimates are (3), a running
maximum at every ternary unit, and (6), a sharp test at the
integer endpoint. They give a nonconcave local dimension
spectrum including the fair law. The other tilt regimes and
the moment calculations are in [Moments](Moments.md).

We use [Cone](../exceptions/Cone.md), [Returns](../exceptions/Returns.md),
[Spectrum](Spectrum.md) and the uniform inverse lower bounds
of [OptimalSupply](../exceptions/OptimalSupply.md). To see
where less would suffice, the upper mass bounds in §§2–3
use only Cone and Returns. The endpoint test in §4 requires
only those upper bounds and the single-word lower bound.

## 1. Definitions

Use $D=\log3,\ \gamma=\log_2 3$ and $H,a_*,A,B,C_n$ from
[Spectrum](Spectrum.md). For $0<\theta<1$, let $\mu_\theta$
be the law on $U=\mathbb Z_3^\times$ of
$$
   \sum_{j\ge1}3^{j-1}2^{-S_j},\qquad
   S_j=g_1+\cdots+g_j,\qquad
   \Pr(g_i=g)=\theta(1-\theta)^{g-1}
$$
with iid positive gaps. Set
$$
   t_\theta=-\log(1-\theta),\qquad
   L_\theta(a)=-\log\theta+(a-1)t_\theta,\qquad
   m_\theta(n,y)=\mu_\theta(y+3^n\mathbb Z_3).
$$
For a fixed tilt we omit the subscript where convenient.
A word of length $n$ and total $u$ contributes $e^{-nL(u/n)}$
precisely when it is integral from $y$, since its first $n$
trits fix the cylinder. Only the final inverse letter can
end at a nonunit. Write $\widehat C_n$ for the minimum
total allowing this. Then $0\le C_n-\widehat C_n\le5$,
by replacing the final letter by a legal one through six.

Put $\theta_*=1/a_*$, and
$$
  d_\theta(y)=\liminf_{n\to\infty}-n^{-1}\log m_\theta(n,y),
  \qquad
  d^+_\theta(y)=\limsup_{n\to\infty}-n^{-1}\log m_\theta(n,y).
$$
These are in natural units per trit. Divide by $D$ to get local
dimensions for the ternary metric. For all $n,y$ we have
$$
 m_\theta(n,y)\ge e^{-nL(C_n/n)}.                               \tag{1}
$$
At every fixed $\theta\le\theta_*$ we also have
$$
             \inf_{y\in U}m_\theta(n,y)\ge e^{-Dn-o(n)} .       \tag{2}
$$
For $1/\theta>a_*$ use OptimalSupply (1) with $a=1/\theta$,
since $H(a)=L_\theta(a)$ there. Then send the cost and count
tolerances to zero. At equality use (1) and the uniform upper
bound $C_n/n\le a_*+o(1)$ from OptimalSupply §5.

## 2. All cylinders at and below the fair parameter

**Proposition.** For $0<\theta\le1/2$,
$$
    \log(3^n m_\theta(n,y))=
        \max_{0\le j\le n}\{Dj-jL_\theta(C_j(y)/j)\}+o(n)        \tag{3}
$$
uniformly in $y\in U$, with the term at zero defined to be zero.
Consequently
$$
                  d_\theta(y)=\min(D,L_\theta(A(y))).          \tag{4}
$$
In particular $d_\theta=d^+_\theta=D$ on **all positive
integer units**, since $A\ge\gamma$ there and
$L_\theta(\gamma)\ge D$ for $\theta\le1/2$.

For the lower bound in (3) take one minimizing prefix at date
$j$ ending at a unit and use (2) for the remaining $n-j$ gaps.
The error is uniformly $o(n)$ including when the remainder
is short. For $\theta\le1/3$ every gap mass is at most $1/3$.
The maximum is then zero and [Returns (2)](../exceptions/Returns.md)
at block length one gives the matching upper bound.

For $1/3\le\theta\le1/2$ put $s=t_\theta/\log2$ and solve
$L_\theta(\sigma)=D$. Then $\gamma-1\le s\le1$ and
$1\le\sigma\le\gamma$, exactly the parameters of Cone §1.
For each integral word cut at a minimum of $S_i-\sigma i$
over $0\le i\le n$, say at $j$. The suffix satisfies the cone
condition and contributes a total normalized weight at most
$e^{o(n)}$ by Cone (1), uniformly in the source and length.
The prefix has $S_j\le\sigma j$ and all its terminal segments
of length $i$ have total at most $\sigma i$.

Fix $j>0$ and $u=S_j$. For each such prefix the integer
$$
     K=\sum_{i=1}^j3^{i-1}2^{u-S_i}
$$
satisfies $K\equiv 2^u y\bmod3^j$ and $0<K\le j3^{j-1}$
by the terminal segment restriction and $\sigma\le\gamma$.
At fixed $u$ the integer determines the word, by stripping
successive lowest binary powers with their odd coefficients.
There are at most $1+j/3$ possibilities. Each prefix has
normalized weight at most
$\exp(Dj-jL_\theta(C_j/j)+5t_\theta)$ by the final-letter
convention. There are only polynomially many choices for $j,u$.
This gives the upper bound and proves (3).

For any bounded sequence $b_j$ the limsup of
$\max(0,\max_{1\le j\le n}j b_j)/n$ is
$\max(0,\limsup b_j)$ by discarding a fixed initial segment.
This proves (4). When $C_n/n$ has a limit the same proof gives
a limit on the left as well. For integer units use also
$L_{1/2}(\gamma)=D$ and that $L_\theta(\gamma)$ decreases
on $0<\theta\le1/2$.

## 3. Hausdorff spectrum and the jump at full dimension

For $1/3<\theta\le1/2$ and $1\le a<\sigma$,
$$
 \begin{aligned}
 \dim_H\{y:d_\theta(y)=L_\theta(a)\}
   &=H(a)/D,\\
 \dim_H\{y:d_\theta(y)=d_\theta^+(y)=L_\theta(a)\}
   &=H(a)/D.                                                     \tag{5}
 \end{aligned}
$$
For the exact limit level in the second line its packing
dimension is also $H(a)/D$. At value $D$ all these dimensions
are one. Other values do not occur.

Indeed (4) and [Spectrum (1)–(2)](Spectrum.md) give the
Hausdorff upper bounds and the lower bounds for both dimensions,
using $A=B=a$ for the exact limits and $A=B=a_*$ at $D$.
For the packing upper bound suppose the left hand side of (3)
divided by $n$ tends to $v=D-L_\theta(a)>0$. For any maximizing
$j=j_n$, one has $j/n\to1$. Otherwise use the bound $vj+o(j)$
on the running maximum at $j$ to contradict $vn+o(n)$ at $n$.
Then $C_j/j\to a$, and $C_j\le C_n\le C_j+6(n-j)$ implies
$C_n/n\to a$. Apply the packing upper bound in Spectrum §2.

Thus as the local dimension approaches one from below, the
Hausdorff dimensions of the level sets tend to
$H(\sigma)/D<1$, since $\sigma\le\gamma<a_*$. At one they
jump to one. The function is not concave. In particular
the Legendre transform of the moment exponents alone cannot
recover this spectrum. At $\theta\le1/3$ the only local
dimension is one by §2.

## 4. Above the fair parameter

For $\theta>1/2$, compare the weight of an individual word
to its fair weight. Their ratio is decreasing in its total.
Consequently
$$
 m_\theta(n,y)
 \le m_{1/2}(n,y)\,
      \exp\big(\widehat C_n\log2-nL_\theta(\widehat C_n/n)\big).
$$
By (1) and the upper half of (3) at $1/2$, this gives
$$
 \min(D,A\log2)+(t_\theta-\log2)A+L_\theta(1)-t_\theta
                      \le d_\theta(y)\le L_\theta(A).
$$
In particular for every unit,
$$
 \begin{array}{ll}
 d_\theta(y)=L_\theta(A) & (A\le\gamma),\\[2mm]
 (t_\theta-\log2)(A-\gamma)
      \le d_\theta(y)-L_\theta(\gamma)\le t_\theta(A-\gamma)
                                   & (A\ge\gamma).
 \end{array}                                                     \tag{6}
$$
The first line follows by cancellation. At $A=\gamma$
the two statements agree. These estimates do not require
the uniform lower bound (2). The same comparison at each
$n$ shows that if $C_n/n\to a\le\gamma$, then $d^+_\theta$
also equals $L_\theta(a)$.

Therefore for $1\le a\le\gamma$ the two Hausdorff equalities
in (5) hold for these tilts as well, by (6) and Spectrum.
In particular for any fixed positive integer unit, the condition
$A=\gamma$ is equivalent to $d_\theta(y)=L_\theta(\gamma)$
at **one** and hence **every** $\theta>1/2$.

At $y=1$ this is precisely the unbounded-ratio alternative
of [Dichotomy](../exceptions/Dichotomy.md). A strict improvement
$d_\theta(1)>L_\theta(\gamma)$ at any such tilt would give
a finite logarithmic upper bound on first-hit times throughout
the basin. This is an open inequality. The value at the fair
parameter alone cannot distinguish the two alternatives.
