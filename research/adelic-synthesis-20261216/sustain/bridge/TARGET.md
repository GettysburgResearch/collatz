# What an incoming clock can show about the outgoing orbit

**PROPOSED, with the same joint estimate (J) as [Trace](TRACE.md).** A large resonant contribution from the predecessors of a fixed target can occur even for a target known to reach one. The incoming and outgoing factors are separated by keeping the actual endpoint at a later date. The test below involves a single fixed odd target and requires no comparison across components. [Stopped](../dual/STOPPED.md) gives the complementary incoming resonance with an ordinary height cutoff, including all initial powers of two.

## 1. Two sequences at a single target

Let $y$ be a fixed nonperiodic positive odd integer. Its odd first hitting time is $\tau_y(x)$, infinite on a miss. By nonperiodicity it can be hit only once. In the notation of [Frequency](FREQUENCY.md), set
$$
 \begin{split}
 f_j(t)&=h_j(y;1+it),\qquad a_r(t)=H_r(y)^{-1-it},\\
 d_0(t)&=1,\qquad d_{j+1}(t)=f_{j+1}(t)-m(t)f_j(t),\\
 L_n^y(t)&=\sum_{\tau_y(x)\le n}H_n(x)^{-1-it}.
 \end{split}
$$
These sums over positive odd launches converge absolutely, since at each hitting date the sum of the incoming multipliers is $\rho_j(y)<\infty$. For all large $n$ this is exactly the part of $L_n(t)$ contributed by starts already at or past $y$. In fact $S^n x=S^{n-\tau_y(x)}y$ and $S^r y+1\le(3/2)^r(y+1)$, so these targets are below $2\cdot3^n$.

By [Trace (2)](TRACE.md), adding the launch $1$ separately,
$$
     \sum_{j\ge0}\sup_{t\in\mathbb R}|d_j(t)|<\infty,
                \qquad \sum_{j\ge0}d_j(0)=h(y).                 \tag{1}
$$
Indeed $d_{j+1}(t)$ is $y$ times the Fourier test of the signed clock difference $D_{j,y}$ at the phase $t((j+1)\log3-s\log2)$ of clock $s$. At hitting date $j$ one has $H_n(x)=H_{n-j}(y)/g_j(x)$. Thus with convolution in the **date**,
$$
       L_n^y(t)=(f*a)_n(t),\qquad
       C_n^y(t):=L_{n+1}^y(t)-m(t)L_n^y(t)=(d*a)_{n+1}(t).       \tag{2}
$$
This holds even at $n=0$.

If $y$ reaches any cycle, $1/H_r(y)$ decays exponentially, by the strict discount around the cycle. Equations (1) and (2) imply
$$
                  \sum_{n\ge0}\sup_t|C_n^y(t)|<\infty .          \tag{3}
$$
For example $S5=1$ and $a_r(t)=(3/16)^{1+it}(3/4)^{(r-1)(1+it)}$ for $r\ge1$. The incoming part $f_j$ alone can have a large coherent sum for this target, while (3) holds for the outgoing statistic.

## 2. A fixed-target frequency test

Use $q,\tau_q,N=q^3,W=q^2,m_1,A_1,\mathbb E_N$ as in Frequency §§2–3. Define
$$
    R_q^y(n)=
         \frac{L_{n+W}^y(\tau_q)-m_1^W L_n^y(\tau_q)}{A_1}.
$$
Then
$$
 \boxed{\quad
    \mathbb E_N
      \left|R_q^y(n)-h(y) H_n(y)^{-1-i\tau_q}\right|\to0,
        \qquad
    \mathbb E_N |R_q^y(n)|\to\frac{h(y)}{H(y)} .
 \quad}                                                         \tag{4}
$$
Here $1/H(y)=0$ on bounded paths. In that case use (3) directly. On escape, in (2) retain the terms $d_j$ through a fixed $J$. For each such $j$ the defining clock phases at $t=\tau_q$ tend to one at each fixed clock. Dominated convergence gives $d_j(\tau_q)\to d_j(0)$. For the other factor,
$$
     \mathbb E_N \max_{0\le v<W,\ 0\le j\le J}
      |a_{n+v+1-j}(\tau_q)-a_n(\tau_q)|\to0
$$
by the monotone increment argument of Frequency §2 applied to $\log H_r(y)$. The omitted terms are bounded by $y^{-1}\sum_{j>J}\sup_t |d_j(t)|$. Thus $C_{n+v}^y(\tau_q)$ is close in this mean of maxima to $h(y)a_n(\tau_q)$. Iterate (2) over the $W$ dates and use $|A_1|\gg W$ to obtain (4).

For comparison, iterating the defining equation of $d_j$ alone gives
$$
       \sum_{j=0}^{W-1} f_j(\tau_q)
                   =\big(h(y)+o(1)\big) A_1 .                   \tag{5}
$$
Indeed for each fixed $k$ the coefficient of $d_k$ is $\sum_{j=0}^{W-1-k}m_1^j=A_1+O(k)$, and (1) controls the tail after division by $A_1$. On the atom floor input of [Front §1](FRONT.md), (5) has magnitude comparable to $q^2$ for every fixed unit target, including $5$. Under that input (4) distinguishes precisely the escaping unit targets.

## 3. Offsets without a positivity theorem

For completeness, for each fixed $u\in\mathbb R$ put $d(u)=\sum_{j\ge0}d_j(u)$. The same finite truncation proof gives
$$
          \mathbb E_N |C_n^y(\tau_q+u)|\to |d(u)|/H(y).
$$
On escape $d(u)$ is not identically zero. It is the Fourier transform, with phase $e^{iuv}$, of the finite signed measure obtained from $\delta_0$ by adding, for every $j\ge0$ and $S^j x=y$, the terms
$$
     g_j(x)2^{-a}\chi_a(x)\ \delta_{\log(3g_j(x)/2^a)},\qquad a\ge1 .
$$
Group by $j$ and clock $T_j(x)+a$ before taking norms. The grouped measures have summable norms by Trace (2) and the separate launch $1$. Choose a launch of least corrected height among all ancestors of $y$, allowing $y$ itself. Then $G=\max g_j(x)=\max H(y)/H(x)$ exists and is at least one. The highest possible frequency $\log(3G/2)>0$ can arise only for $a=1$ and $g_j(x)=G$. For each such launch $\chi_1(x)=-1$, or else the admissible predecessor $(2x-1)/3$ would give a larger multiplier. Hence the top atom is strictly negative. Fourier uniqueness proves the assertion. This gives a test independent of the atom floor, still without a bound excluding escape.
