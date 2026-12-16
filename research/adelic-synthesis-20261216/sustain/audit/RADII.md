# Exact radii of both synchronized class series

**PROPOSED necessary conditions on an escape.** We determine
two abscissae in terms of the same single number, the lower
growth rate of the minima of the synchronized odd classes.
The proof uses [Ladder](LADDER.md) and [Every row](EVERY_ROW.md)
at a common clock. It gives formulas on individual components,
with no averaging over the reference launch.

## 1. The formulas

Use the notation of [Classes](CLASSES.md) and
[Transpose](TRANSPOSE.md), in one hypothetical escaping
component. All logs are base two. Write
$$
 L=\log 3,\qquad \kappa=L-1,\qquad d=2-L .
$$
Let $C_i$ be the odd classes, numbered by odd departures,
with $H_0=H(y)$ for a fixed $y\in C_0$. Here H is the corrected
height of [Edge](../rigid/EDGE.md), extended by $H(2x)=2H(x)$.
Put
$$
 m_i=\min_{x\in C_i}H(x),\quad E_i=\kappa i-\log(m_i/H_0),
 \quad \nu=\liminf_{i\to\infty}\frac{\log m_i}{i},\quad
 b=\kappa-\nu=\limsup_{i\to\infty}\frac{E_i}i .
$$
We have $0\le\nu\le\kappa$. Let $N(i,e)$ count all launches
in the cell of height $H_0(3/2)^i2^{-e}$ in the component,
and $U(i,e)$ count the primitive odd ones there, as in
[Tower](TOWER.md). The latter may further be restricted to
ternary units by writing $U^*(i,e)$.

Define $s_\nu$ by
$$
  \lambda_s=\frac{3^{s-1}}{2^s-1},\qquad
             \log\lambda_{s_\nu}=\nu s_\nu,\quad
                        \kappa\le s_\nu\le1 .
$$
Then the common odd-class abscissa $\alpha$ of
$\sum_{x\in C_i}H(x)^{-s}$ and the exponents
$\beta_e=\limsup_{i\to\infty}(\log N(i,e))/(\kappa i)$ satisfy
$$
           \boxed{\qquad
           \alpha=s_\nu,\qquad
           \beta_e=\frac b\kappa s_\nu\quad(e\in\mathbb Z).
                    \qquad}                                      \tag{1}
$$
Thus the radii of the series $\mathcal C_y$ and $G_e$ of
Classes §5 and Transpose §2 are $2^{-s_\nu}$ and $2^{-b s_\nu}$.
In particular the latter radius is independent of e.

More generally for any integers $e_i$ with $e_i/i\to a\in\mathbb R$,
and for each $W=N,U,U^*$,
$$
          \limsup_{i\to\infty}\frac{\log(1+W(i,e_i))}{i}
                      =s_\nu(b-a)_+ .                           \tag{2}
$$
At fixed i the corresponding formula is
$$
          \limsup_{e\to-\infty}\frac{\log(1+W(i,e))}{-e}
                          =s_\nu.                              \tag{3}
$$
The same formulas hold for any count between $U^*$ and N.
These are upper limits and do not assert pointwise convergence.

## 2. A common optimal frequency

On $[\kappa,1]$ the function $\log\lambda_s-\nu s$ has
derivative $L-\nu-1/(1-2^{-s})<0$. Its endpoint values are
$\kappa(\kappa-\nu)$ and $-\nu$, giving the unique root.
Write $s=s_\nu$, $p_*=1-2^{-s}$ and $m_*=1/p_*$. Thus
$1/3\le p_*\le1/2$ and $2\le m_*\le3$. For binary entropy h,
$$
 \begin{split}
       h(p)-Lp &\le s(1-(L-\nu)p)\qquad(0\le p\le1),\\
       m_*h(p_*)-L&=s(m_*-L+\nu).                               \tag{4}
 \end{split}
$$
Indeed the first line is the tangent at $p_*$, using
$\log(2^s-1)=(L-\nu)s-L$. Strict concavity gives equality
only there. The choice $p=1/2$ gives $s\ge d/(d+\nu)$, strictly
for $\nu>0$.

## 3. Upper counts at the least future height

By (4) of Transpose, $N(i,e)$ is the number of odd launches
in $C_i$ of height at most $D=H_0(3/2)^i2^{-e}$. Each such
launch has a unique multiple by a power of two of height D.
Set $K=\log D$. If $\nu=0$, $s=1$ and the bound $N(i,e)\le D$
by $H(x)\ge x$ gives both upper bounds.

Suppose $\nu>0$. To handle (3) it suffices to take $i=0$,
by translating the class origin. In (3) use $Q=-e$ as the
large parameter and in (2) use $Q=i$. Thus $i\ge0$ and
$|K|=O(Q+1)$. Consider only occupied cells. Follow a launch
of height D until it reaches the least corrected height of
its future shortcut trajectory, including time zero. The
minimum exists and is at an odd z, since the height tends
to infinity and decreases strictly on even departures.
Let t be the shortcut length and j its number of odd departures.
Then $z\in C_{i+j}$ and
$$
        R=t-Lj=K-\log H(z)\ge0.
$$
The prefix is a final record as in [Record](RECORD.md).

For $0<\eta<\nu$ we have $m_l\ge c_\eta 2^{\eta l}$ for $l\ge0$.
Hence $t,j=O_\eta(Q+1)$ and
$$
               R+\nu j\le K-\nu i+o(Q).                         \tag{5}
$$
In fact $\log m_{i+j}\ge \nu(i+j)-o(Q)$ uniformly in this
range. By Classes (5), for each fixed $t,j$ the number of
possible z is $O_\eta(Q+1)$. Indeed $m=H(z)=2^{K-R}$ is fixed
and
$$
  0\le m-z\le \frac13\sum_{l\ge0}
       \min(1,m c_\eta^{-1}2^{-\eta(i+j+l)})\ll_\eta Q+1.
$$

If $t>0$ and $j\le t/2$, Ladder and (4) bound the log count
for each z by
$$
    t h(j/t)-Lj+o(Q)\le s(R+\nu j)+o(Q).
$$
The uniform error allows bounded t as well. When $j>t/2$,
$R<dj$, so Record (2) gives the same upper bound by
$R+O(\log(Q+2))\le s(R+\nu j)+o(Q)$. At $t=0$ there is just
the endpoint. Summing over the polynomial number of choices,
(5) proves
$$
             \log N(i,e)\le s(K-\nu i)+o(Q)                      \tag{6}
$$
on occupied cells. For fixed i this gives the upper side
of (3). With $e_i/i\to a$ it gives at most $s(b-a)$ on
occupied cells in (2), which eventually do not exist if $a>b$.

## 4. Lower counts by fixing the target clock

Take a sequence of positive j tending to infinity with
$\log m_j=\nu j+o(j)$. Choose an odd unit $z_j\in C_j$ with
$H(z_j)\le4m_j$, replacing a nonunit minimizer by four times
itself plus one. Write its cell as $(j,E'_j)$, so
$$
            E_j-2\le E'_j\le E_j,\qquad E'_j=bj+o(j).
$$

For (3), fix i, take $n=j-i$ and choose t nearest to $m_*n$.
Every launch leading to $z_j$ in t shortcut steps with n
odd departures lies in the cell $(i,e)$ with $e=E'_j-(t-n)$.
In particular
$$
                 -e=(m_*-1-b)n+o(n)\to\infty .
$$
By Every row, using its lower bound along limits,
$$
  \log U^*(i,e)\ge n(m_*h(p_*)-L)+o(n)
             =s(m_*-1-b)n+o(n).
$$
This proves (3). The fixed-i counts of all odd launches at
exact height are bounded between $U^*$ and N, and the possible
heights are on one dyadic progression bounded below. The
root test therefore gives $\alpha=s$.

For (2) assume $a<b$. Along the same j choose n nearest to
$$
                     \frac{E'_j-a j}{m_*-1-a}
$$
and set $i=j-n$. Since $m_*-1>b$, both n and i grow linearly
in j. Now put $t=n+E'_j-e_i$, exactly the clock reaching the
required cell. Then
$$
          t=m_*n+o(n),\qquad (m_*-1-b)n=(b-a)i+o(i).
$$
Every row again gives $\log U^*(i,e_i)\ge s(b-a)i+o(i)$.
For $a\ge b$ the lower bound is immediate. This proves (2).
Since $E_i\to\infty$, the fixed-e cells are eventually occupied,
so (2) gives the remaining assertion of (1).

## 5. Where a large cell sends its launches

For $\nu>0$ there is a further restriction in (6). Consider
cells for which $K-\nu i$ is comparable to Q and
$\log N(i,e)=s(K-\nu i)+o(Q)$. With the minimum and notation
of §3, outside an exponentially small proportion the values
$$
 \frac{j}{K-\nu i},\qquad \frac{t}{j},\qquad
 \frac{\log H(z)}{i+j},\qquad \frac{\log m_{i+j}}{i+j}
$$
are arbitrarily close, respectively, to
$$
              \frac1{m_*-L+\nu},\qquad m_*,\qquad \nu,\qquad \nu .
$$
Here the exponential saving is for each fixed positive
tolerance and we count $j=0$ as an exception. Indeed any
choice $(t,j,z)$ with log count $s(K-\nu i)+o(Q)$ must have
$t\gg Q$. It must eventually have $j\le t/2$ by the strict
comparison in §2, and $j/t\to p_*$ by the strict tangent.
Equality up to $o(Q)$ is required in (5), giving the other
limits. If a fixed tolerance failed to give an exponential
saving, a subsequence and one of the polynomially many choices
would violate these necessary limits.

All these conclusions are conditional on a component existing.
In particular the formulas alone allow both $\nu=0$ and
$\nu=\kappa$.
