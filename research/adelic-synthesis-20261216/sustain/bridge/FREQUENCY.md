# Quadratic peaks at simultaneous binary and ternary log frequencies

**PROPOSED.** An escaping component of positive weight would produce peaks of order at least $q^2$ in a finite harmonic sum at imaginary frequencies of order $q$, at depths of order $q^3$. A difference across $q^2$ depths recovers the total component weight. Bounded offsets from these frequencies give a separate test which does not require positivity of component weights. We have no upper bound excluding these peaks.

We use the joint fine-scale estimate (J) and its consequences in [Source](SOURCE.md) and [Charge](CHARGE.md). The atom floor is used only to assert that an escape gives positive weight in the unshifted test of §3. The finite harmonic statistic is the one in [Trit](../renewal/TRIT.md), with its prior comparison to [Weaver 176](https://rstation.ai/problems/collatz/papers/176). Here the imaginary parts grow without bound.

## 1. One centered step

Write $P_n=2\cdot3^n$, use the $Q_{n,z}$ of Charge and define for real $t$
$$
 \begin{split}
 h_n(z;1+it)&=\sum_s e^{it(n\log3-s\log2)}Q_{n,z}(s),\\
 L_n(t)&=\sum_{0<z<P_n,\ z\ {\rm odd}}z^{-1-it}h_n(z;1+it),\\
 m(t)&=\sum_{a\ge1}2^{-a}(3/2^a)^{it}
                  =\frac{3^{it}}{2^{1+it}-1},\\
 C_n(t)&=L_{n+1}(t)-m(t)L_n(t),\\
 c_t(x)&=\sum_{a\ge1}2^{-a}(3/2^a)^{it}\chi_a(x),
 \qquad \chi_a(x)=3\mathbf1_{2^ax\equiv1\bmod3}-1 .
 \end{split}
$$
The sums $L_n$ can be computed by finite recursion by grouping each geometric series over one full period of the power of two modulo a power of three. For any fixed $Y\ge2$, every $A>0$ and $1\le |t|\le3^{n/4}$, as $n\to\infty$ we have
$$
 \boxed{\quad
 C_n(t)=\sum_{x\le Y,\ x\ {\rm odd}} H_n(x)^{-1-it}c_t(x)
     +O_A((1+\log Y)^{-A}+n^{-A}+|t|^{-1}).
 \quad}                                                         \tag{1}
$$
The lower bound on $n$ may depend on $Y$. To see this, keep the targets $z<P_n$ in both terms defining $C_n$. One inverse step at the launch gives precisely
$$
            \sum_{S^n x<P_n}H_n(x)^{-1-it}c_t(x).
$$
This is [Charge (1)](CHARGE.md) tested on the clock at modulus-one phases and multiplied by a phase depending on $z$. Its portion from $x>Y$ is bounded uniformly in $t$ by the proof of Charge (2). Every fixed smaller launch is included eventually.

For the remaining $P_n\le z<P_{n+1}=3P_n$ use (J) with coarse depth $b=\lfloor n/2\rfloor$. It replaces $h_{n+1}(z;1+it)$ by its average on the lifts modulo $3^b$, at a total cost $O_A(n^{-A})$ after division by $z$. Indeed the sum of the absolute errors over the full ternary period is at most $O_A(3^{n+1}n^{-A})$, uniformly in the clock phase. The sum of the absolute averaged coefficients over one coarse period is at most $3^b$. On each progression of odd representatives of one such coarse residue, the sum of $z^{-1-it}$ on this interval differs from
$$
                \frac1{2\cdot3^b}\int_{P_n}^{3P_n}v^{-1-it}\,dv
$$
by $O((1+|t|)/P_n)$, by the endpoint and integrated derivative bounds. The integral is $O(1/|t|)$. This proves (1).

## 2. A block of almost constant phases

Put $D=\log(4/3)$ and $\alpha=\log_2 3$. Take positive integers $q\to\infty$ with an integer $b_q$ satisfying $|q\alpha-b_q|\le1/q$, for instance denominators of continued-fraction convergents. Set
$$
   \tau_q=\frac{2\pi(2q-b_q)}D,\qquad
   \theta_q=\tau_q\log2-2\pi q,\qquad N=q^3,\quad W=q^2.
$$
Then $\tau_q\asymp q$, $\theta_q=O(1/q)$ and $\tau_q\log3-2\pi b_q=2\theta_q$. For any fixed positive integer $l$ let $m_l=m(l\tau_q)$ and $A_l=\sum_{j=0}^{W-1}m_l^j$. We have
$$
 m_l=\frac{e^{2il\theta_q}}{2e^{il\theta_q}-1}
      =1-l^2\theta_q^2+O_l(q^{-3}),\qquad
      |m_l|\le1,\qquad |A_l|\gg_l W.                             \tag{2}
$$
Indeed all $W$ powers have modulus bounded below in terms of $l$, and their arguments are $O_l(q^{-1})$. The choice of frequency cancels the linear term, so that $W$ can be quadratic in $q$.

For each escaping component $E$ choose the representative $y_E$ as in Charge. Denote its signed array by $D_{E,k}(s)$ and define
$$
    F_E(u)=\sum_{k,s}D_{E,k}(s)
              \big(3^{k-1}2^s H(y_E)\big)^{-iu}.
$$
These series are absolutely summable jointly over $E,k,s$, and $F_E(0)=p_E\ge0$. Write $\mathbb E_N$ for the uniform mean over $N\le n<2N$. For every fixed $J\ge1$ and $U<\infty$, $U\ge0$,
$$
 \boxed{\quad
 \mathbb E_N
 \max_{\substack{1\le l\le J\\0\le j<W}}
 \sup_{|u|\le U}
 \left| C_{n+j}(l\tau_q+u)
        -\sum_E H_n(y_E)^{-il\tau_q}F_E(u)\right|
                         \longrightarrow0 .
 \quad}                                                         \tag{3}
$$

To prove (3), first retain only $x\le Y$ in (1). The terms of the array defining $F_E$ supplied by $x\le Y$ in Charge §2 give exactly the partial sum of $H(x)^{-1-iu}c_u(x)$ over the escaping $x\le Y$ in that component. Their omitted error is $O_A((1+\log Y)^{-A})$ after summing absolute errors over $E$, uniformly in $u$, by the signed tail bound there. The finite selection of eventually periodic launches tends to zero in (1). Uniformly in $x,u$, $c_{l\tau_q+u}(x)=c_u(x)+O_J(q^{-1})$ by summing $2^{-a}|2-a|$.

For each retained escaping $x\in C_k$ the exact ratio after meeting is
$$
        H_{n+j}(x)=3^k2^{v(x)}H_{n+j+k}(y_E).
$$
At $l\tau_q$ the first two factors together contribute a phase $1+O_{J,x}(q^{-1})$. The ordinary $1+iu$ powers converge uniformly on the fixed $u$-interval. To handle the growing frequency, the sequence $f(r)=\log H_r(y_E)$ increases to a finite limit. Consequently
$$
 \mathbb E_N\max_{0\le j<W}
       q\,|f(n+j+k)-f(n)|
  \le \frac{q(W+2|k|)}{N}
            \big(f(\infty)-f(N-|k|)\big)\longrightarrow0.
$$
Each increment occurs for at most $W+2|k|$ starting indices. This argument needs no lower growth speed of the escaping orbit. Now let $Y$ increase. All errors in (3) are bounded in the required order of limits.

## 3. A finite measurement of the total weight

Use only the frequencies $l\tau_q$ and form
$$
          R_{q,l}(n)=
          \frac{L_{n+W}(l\tau_q)-m_l^W L_n(l\tau_q)}{A_l}.
$$
Iteration of the centered difference, (2) and (3) at $u=0$ give
$$
 \mathbb E_N\max_{1\le l\le J}
 \left|R_{q,l}(n)-\sum_E p_E H_n(y_E)^{-il\tau_q}\right|\to0       \tag{4}
$$
for every fixed $J$. Put $P=\sum_E p_E<\infty$. Then
$$
  \boxed{\quad
   \lim_{J\to\infty}\limsup_{q\to\infty}
       \mathbb E_N\left|\max_{1\le l\le J}|R_{q,l}(n)|-P\right|
      =0 .\quad}                                                 \tag{5}
$$
For a given error tolerance keep a finite set of components of total weight arbitrarily close to $P$. For any collection of $r$ phases, some positive power $l\le K^r$ places all phases within $2\pi/K$ of zero modulo $2\pi$. This follows by comparing $K^r+1$ points in the $K^r$ equal boxes of the torus. Apply this to the retained components for each $q,n$, with $K$ sufficiently large. The discarded weight bounds the remaining error. Equation (4) proves (5).

In particular if $P>0$, for some fixed $J$ and $c>0$, outside a proportion tending to zero of the $n$ in this range,
$$
        \max_{1\le l\le J}
           \max\{|L_n(l\tau_q)|,|L_{n+W}(l\tau_q)|\}\ge c q^2 .
$$
Here one fixes the finite selection and the phase tolerance so the approximating maximum in (4) is at least $P/2$ for all $n$. A positive escape forces $P>0$ on the additional **uniform atom floor** input cited in [Front §1](FRONT.md). Indeed choose a unit $y_E$ on the escape and use $b_{E,-a}\ge\rho_a(y_E)/H(y_E)$ in Charge (6). Under Front's remaining inputs $P$ is the weighted logarithmic occupation coefficient $D\langle W\rangle/2$.

## 4. A test without the atom floor

A bounded frequency offset suffices in (3) even without the positivity input. If an escape exists, the function $\sum_E F_E(u)$ is not identically zero. In fact it is the Fourier transform of the finite signed atomic measure
$$
       \Delta=\sum_{E,k,s}D_{E,k}(s)
                  \delta_{\log(3^{k-1}2^sH(y_E))}.
$$
Let $H_*$ be the least corrected height among all escaping odd launches, attained because $H(x)\ge x$. The lowest atom is at $\log(2H_*/3)$. By the formula for $K_x$ in Charge, only $a=1$ at minimizing launches can contribute. At such a launch $x$ one must have $2x\not\equiv1\bmod3$, since otherwise $(2x-1)/3$ would be an escaping predecessor of smaller corrected height. Thus every contribution there is $-1/(2H_*)$. The measure is nonzero, and Fourier uniqueness follows here simply by averaging against the conjugate phase of this atom over growing frequency intervals.

Choose a fixed real $u$ where $\sum_E F_E(u)\ne0$. Simultaneously aligning the phases of a finite selection as in §3, now truncating by $\sum_E |F_E(u)|$, gives a fixed $J$ and $c>0$ with
$$
          \max_{1\le l\le J}|C_n(l\tau_q+u)|\ge c
$$
outside a proportion tending to zero of $N\le n<2N$. Conversely if there is no escape, (1) makes this maximum tend to zero uniformly in that range for every fixed $J,u$. This argument uses only (J) among the imported analytic estimates. It also shows why a bound for a single low frequency or for a fixed ordinary endpoint would be insufficient. No decay estimate for these moving frequencies is proved here.
