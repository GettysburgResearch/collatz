# What is left at the critical displacement?

**PROPOSED.** This gives a different way of attempting the upper estimate in [Trace](TRACE.md). All rates in §§1–2 are elementary. It explains why approximating the limiting function very accurately on every compact interval still leaves one undetermined mass.

## 1. A decreasing height

On a positive ordinary integer $x$, use the even dates of Trace and put
$$
       C_k(x)=(3/4)^k(x+V_{2k}(x))
             =3^{k-Q_{2k}(x)}T^{2k}x,\qquad k\ge0.                \tag{1}
$$
In particular $C_0=x$. Each update multiplies by $3/4$ times the two factors from Trace (2), with an even departure contributing 1. If the pair starts at 1 or 2, the update is equality and all subsequent updates are equalities. Otherwise the ratio is at most **$8/9$**, attained at 3. Indeed, two odd inputs have sizes at least 3 and 5 in that order. The product is at most $(3/4)(10/9)(16/15)=8/9$. With at most one odd input it is at most $(3/4)(10/9)$, as a first input above 2 cannot give 1 at the very next step.

Consequently $C_k$ has a limit $C$ with
$$
 \begin{split}
  &0\le (C_k(x)-C(x))/x\le(8/9)^k,\\
  &C(x)=0\ \Longleftrightarrow\ x\in E,\\
  &C(x)\in\{3^j,2\cdot3^j:j\in\mathbb Z\}\quad (x\notin E).
 \end{split}                                                       \tag{2}
$$
Indeed if it is not already fixed at date $2k$, all k pairs contract. Equivalently for all x the ratio is the uniform limit of positive rational functions of the finite words and the start. On hits the limiting value is exactly the rational in (1) at any even date after the hit. This does not give a lower bound uniform in the hitting time.

## 2. A pole expansion with one possible atom at zero

Give $u_x=C(x)/x\in[0,1]$ mass $x^{-2}$ and call the resulting measure $\lambda$. For real $t\ge0$ consider
$$
 \begin{split}
 G_k(t)&=\sum_{x\ge1}(x+t C_k(x))^{-2}
         =(1+a)^{-2}H_{2k}(a/(1+a)),\quad a=t(3/4)^k,\\
 G(t)&=\int_{[0,1]}(1+tu)^{-2}\,d\lambda(u),\\
 0&\le G(t)-G_k(t)\le 2\zeta(2)t(8/9)^k .
 \end{split}                                                       \tag{3}
$$
The trace identity uses $k,t>0$. The error uses the derivative of the kernel in $u$. On $\Re t\ge0$ the same upper bound holds in modulus with $|t|$ in place of $t$.

The poles of $G$ are locally finite. A hit requires $\tau(x)\ge\log_2 x$ by the halving bound. For a hit, at least $\lfloor\tau(x)/2\rfloor$ pairs contract, as the first even date starting at 1 or 2 is at or after $\tau(x)-1$. Hence $u_x\to0$ as $x\to\infty$. On every bounded disk the tail defining $G$ is normally convergent, since eventually $|tu_x|\le1/2$. Each distinct nonzero $u_x$ gives a genuine double pole at $-1/u_x$ with a positive coefficient of order two. At zero in the **measure**, the possible atom has mass
$$
        \lambda(\{0\})=M=\lim_{t\to+\infty}G(t)
           =\lim_{t\to+\infty}\lim_{k\to\infty}G_k(t).               \tag{4}
$$
The reverse order always gives zero since each $C_k$ is strictly positive. These statements use dominated convergence on the positive real axis.

For integer $r\ge1$ an entirely finite lower approximation to the integral of $(1-u)^r$ is
$$
 F_{k,r}=\sum_{1\le x<4^k}x^{-2}(1-C_k(x)/x)^r,\qquad
 0\le\int(1-u)^r\,d\lambda-F_{k,r}
       \le r\zeta(2)(8/9)^k+\frac{1}{4^k-1},\quad k\ge1 .
$$
This follows from the derivative bound $r$ and the omitted tail. One can let $r=k$ to obtain $F_{k,k}\to M$. In particular the limit is accessible along a single sequence of rational sums without alternating binomial cancellation. Finite positive moments have similarly controlled error. No fixed moment bound used here shows that the atom is absent.

## 3. What would be enough

A uniform estimate $G_k(t)\le o_{t\to\infty}(1)$ over **all** $k$ is necessary and sufficient for convergence by (3)–(4), since $G_k$ increases to $G$ in k. The pointwise estimate $G_k(t)\le\zeta(2)(1+t(3/4)^k)^{-2}$ decays in t for each k and loses all decay upon taking that supremum. No interchange of these limits is justified by compact convergence.
