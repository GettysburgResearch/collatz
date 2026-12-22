# A Fourier test with a square-root transition

**PROPOSED.** This is an attempt to prove the upper bound in [Trace (5)](TRACE.md). It uses the same real offset and binary residue. We replace the pole weight by a cut at the rate of the pair $1,2$, and average over the part of the word invisible to a dyadic frequency. That averaging has a computable transition. It permits a test with no reference to trajectories or real densities. The remaining signed estimate (5) is **OPEN**.

We use elementary word coding from [Trace §1](TRACE.md), the classical Berry–Esseen estimate for fair coin sums and the ordinary central limit theorem. In particular we do not use positive predecessor density, assertions about synchronized trajectories, or a bound on how long any start takes.

## 1. The test

Keep $N=2^n,P,D,V=D/P,r_w$ from Trace, and set $e(u)=\exp(2\pi i u)$. Use **only** the words with
$$
                          3^n D^2<4^n P^2.                          \tag{1}
$$
Equivalently $V<\exp(\nu n)$, where $\nu=\log(2/\sqrt3)$. This is an ordinary real comparison. The frequencies use the **same** word via the modular inverse in $r_w=[-D/P]_N$. Put
$$
 \begin{split}
    M&=2^m,\qquad L=n-m,\qquad 0\le m<n,\\
    A_{n,m}(h)&=2^{-n}\sum_{w:\ (1)} e(h r_w/M),
                    \qquad 0\le h<M,\\
    W(u)&=\frac{e(-u)}{2-e(-u)},\qquad
    R_{n,m}=\sum_{h=0}^{M-1} W(h/M) A_{n,m}(h).
 \end{split}                                                       \tag{2}
$$
Use the full factor $2^{-n}$, with no division by the number of retained words. There is no additional $1/M$ in $R$. Although displayed using complex numbers, $R$ is rational and belongs to $[0,1]$.

Let $B=\sum_{x\in E}2^{-x}$ where $E$ is the set of positive integers never visiting 1. For any sequence with $L\to\infty$,
$$
 \boxed{\quad
 \begin{array}{lll}
 m/\sqrt L\to0     &\Longrightarrow& R_{n,m}\to 1/2,\\
 m/\sqrt L\to\infty&\Longrightarrow& R_{n,m}\to(1+B)/2 .
 \end{array}\quad}                                                  \tag{3}
$$
The first line holds even if there is a counterexample. In the second line one can take $m=\lceil\sqrt n\log n\rceil$ for all sufficiently large $n$. No limiting odd frequency on an escaping orbit is needed.

Let $\Phi$ denote the standard normal distribution function and put
$\delta=2\log 2/\log(10/3)-1>0$. At $m/\sqrt L\to a\in(0,\infty)$ we get
$$
 B(\Phi(\delta a)-1/2)\ \le\ \liminf (R_{n,m}-1/2)
    \ \le\ \limsup (R_{n,m}-1/2)\ \le\ B(\Phi(a)-1/2).              \tag{4}
$$
In particular a single sequence suffices. For $n=k^2+k$, $m=k$, the desired estimate is
$$
         \boxed{\displaystyle\liminf_{k\to\infty}
             \Re\sum_{h=1}^{2^k-1} W(h/2^k) A_{k^2+k,k}(h)
                       \le 0 .}                                   \tag{5}
$$
It is necessary and sufficient for universal convergence, since $A_{n,m}(0)\to1/2$ and $W(0)=1$. A least failure $b$ would force a lower bound $2^{-b}(\Phi(\delta)-1/2)$ for that liminf. The small constant is a reason to distinguish a theorem from numerical agreement.

## 2. What averaging the remaining bits does

Write $Q_j(x)$ for the number of odd departures through $j$ steps. Define the conditional proportion
$$
   P_{n,m}(x)=2^{-L}\#\{w:\ (1),\ r_w\equiv x\bmod M\}.
$$
It is periodic in $x$. Each choice of the $L$ remaining parities is possible once after fixing the first $m$, by parity lifting. Concatenation gives the exact physical cut
$$
     V_n=V_m(x)+2^m 3^{-Q_m(x)} V_L',
                                                                    \tag{6}
$$
where the prime denotes a fresh, fair suffix **in parity coordinates**. Arithmetic inversion of the first $m$ steps has already fixed the prefix. No fresh-bit assumption is being made after conditioning on a full ordinary start.

For $m\le n/8$ the following holds uniformly in $x\in\mathbb Z$,
$$
 \boxed{\displaystyle
   P_{n,m}(x)=
     \Phi\!\left(\frac{2Q_m(x)-m}{\sqrt L}\right)+O(L^{-1/2}).}       \tag{7}
$$
For arbitrary $m<n$ the same estimate holds for $|x|\le \exp(\nu L)/4$. This last assertion uses $Q_m$ of the indicated signed representative. It need not hold for every residue at every split.

To prove this, divide the prefix term in (6) by $\exp(\nu n)$. For $m\le n/8$ it is at most $2^m\exp(-\nu n)$ by the definition of $V$, hence less than $1/2$ for large $n$. For the other assertion, (2) of Trace over any two successive steps gives a factor at most $4/3$ for a positive input. Indeed, if neither departure is 1 it is at most $(10/9)^2<4/3$, and the cases involving 1 use the pair. Hence $V_m(x)\le(4/3)\exp(\nu m)x$ on positive integers. For $x<0$ use $V_m(x)<|x|$, and $V_m(0)=0$. The ratio is thus at most $1/2$ here as well.

Let $J$ be the odd count and $B_L'$ the real intercept $D'/2^L$ of the suffix. Its input offset is $V_L'=2^L3^{-J}B_L'$. Taking logarithms in (6) gives the selected condition
$$
    (J-L/2+Q_m(x)-m/2)\log3 >
          \log B_L'-\log(1-\exp(-\nu n)V_m(x)).                    \tag{8}
$$
The all-zero suffix is retained and can be handled separately at cost $2^{-L}$. To replace the right side by zero it is important to keep the dependence of $B_L'$ on $J$.

For every $j$ and $u\ge0$ there are absolute $c,C>0$ such that
$$
 \Pr(J=j,\ B_L'>0,\ |\log B_L'|\ge u)
               \le C L^{-1/2}\exp(-cu).                            \tag{9}
$$
Here are details. At depth $b$ the square-root moment of the intercept is uniformly bounded since it starts at zero, is updated by $r\mapsto(3^e r+e)/2$, and the mean square-root multiplier is $\chi=(1+\sqrt3)/(2\sqrt2)<1$. Split into two independent parts at $\lfloor L/2\rfloor$. In $B_L'=B_{\rm last}+A_{\rm last}B_{\rm first}$ the first summand costs $O(L^{-1/2})$ in square-root moment with $J=j$, by conditioning on the last part and using the maximum binomial mass of the first. The second costs $O(\chi^{\lceil L/2\rceil})$ without any count restriction. Markov's inequality proves the upper tail. For the lower tail, if there are $b$ trailing zeros after the last one then $B_L'\ge 2^{-b-1}$. For $b<L/2$ this exact suffix with $J=j$ costs $O(2^{-b} L^{-1/2})$ and for $b\ge L/2$ use $2^{-b}$. Sum the geometric tails starting at $b\ge u/\log 2-1$.

For each $J=j$ a change of the decision in (8) requires $|\log B_L'|$ at least the absolute left side minus $\log 2$. Apply (9), or the binomial maximum near zero. Summing the geometric bound over the unit-spaced $j$ costs $O(L^{-1/2})$. Berry–Esseen for the fair binomial, including the possible central tie, gives (7).

## 3. Signed samples and the square-root scale

By finite Fourier inversion,
$$
 P_{n,m}(x)=\sum_{h=0}^{M-1}A_{n,m}(h)e(-h x/M),
 \qquad R_{n,m}=\sum_{x\ge1}2^{-x}P_{n,m}(x),                       \tag{10}
$$
using the convergent geometric series for $W$. This proves the rationality assertion by grouping a full period. It also bounds the cost of truncation at $x=X$ by $2^{-X}$.

If $x>0$ hits 1, then $2Q_m(x)-m$ is eventually bounded. If $x\in E$, then $1\le T^mx\le x2^{-m}(10/3)^{Q_m(x)}$, hence
$$
       \delta m-\frac{2\log x}{\log(10/3)}\le 2Q_m(x)-m\le m .       \tag{11}
$$
For $x<0$, $1\le |T^mx|\le |x|2^{-m}3^{Q_m(x)}$ gives the same lower estimate with 3 and $|x|$. At zero the count vanishes. Consequently in the second regime of (3) the limiting values of $P_{n,m}$ at each **fixed signed** site are
$$
    p(x)=
       \begin{cases}
         1 & x<0,\\
         0 & x=0,\\
         \tfrac12+\tfrac12\mathbf1_E(x) & x>0 .
       \end{cases}                                                \tag{12}
$$
Apply (7) at fixed $x$ and use (10) and the summable weights to obtain (3)–(4). In the first regime of (3) even the uniform estimate $P_{n,m}(x)=1/2+O((m+1)/\sqrt L)$ holds. On taking $m=0$ this proves the zero-frequency assertion in (5).

## 4. Why small individual Fourier coefficients do not give (5)

In all regimes $m=o(n)$ one has
$$
   \sum_{h=1}^{M-1}|A_{n,m}(h)|^2
     =\frac{m}{2\pi L}
         +O\!\left(\frac{\sqrt{m+1}}L+
                     \left(\frac mL\right)^2\right).               \tag{13}
$$
In particular for $m\to\infty$, $m=o(n)$ the left side is asymptotic to $m/(2\pi n)$. By Parseval it is the variance of $P_{n,m}$ over a uniform period. Over that period $Y=2Q_m-m$ is a sum of $m$ independent fair signs. Use
$$
       \Phi(Y/\sqrt L)=1/2+Y/\sqrt{2\pi L}+O(|Y/\sqrt L|^3).
$$
The cubic remainder has quadratic mean $O((m/L)^{3/2})$ since $\mathbf E Y^6=O(m^3)$ by expanding and pairing indices. Equation (7) contributes a further $O(1/\sqrt L)$ in quadratic mean. Taking variances by Cauchy–Schwarz gives (13).

More generally if $m/n\to a\in[0,1]$ the left side tends to $\arcsin(a)/(2\pi)$. Indeed the second moment is the probability that **two** words pass (1) when they share their first $m$ parities and take independent fair suffixes. In each word replace (1) by $Q_n>n/2$. The probability of a change is $O(1/\sqrt n)$ by the decision comparison following (9) with **empty** prefix, since each marginal word is fair. This use also covers bounded $L$. The two standardized totals converge to
$\sqrt a\,Z+\sqrt{1-a}\,G_i$ for independent standard normals $Z,G_1,G_2$, by the ordinary central limit theorem on each growing block and a second moment bound on negligible blocks. The quadrant boundary has zero limiting mass even for $a=1$. Rotational symmetry in the span of the two unit coefficient vectors gives positive quadrant probability $(\pi-\arccos a)/(2\pi)$, with the coincident case giving $1/2$. Subtract the squared limiting mean $1/4$.

Thus even the sum of squared magnitudes in (5) tends to zero regardless of the answer. The signs and the summation over an increasing number of frequencies matter. See [local tests](LOCAL.md) for an attempt to use those signs.
