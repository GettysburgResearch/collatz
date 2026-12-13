# Local mean growth on every frequency arc

**PROPOSED elementary written results.** Use the positive
maps $T(2x)=x$, $T(2x+1)=3x+2$, S between consecutive odd
states, and the finite trit sums of [BOUNDARY (1)](BOUNDARY.md).
We use just the **first** sum $A_k$ unless explicitly including
the fixed-point term. Write $d\theta/(2\pi)$ for normalized
arc length, and put
$$
    \omega=2\pi/\log2,\qquad \lambda=3^{i\omega},\qquad
    P_N(z)=\sum_{1\le k\le N} A_k z^k,\qquad
    F_A(z)=\sum_{k\ge1}A_k z^k.
$$
As in BOUNDARY, let $M_h=2^{-h}\sum_{x\in E}
H(x)^{-h-2+i\omega h}$ for $h\ge1$, with E the escaping odd
starts and $H(x)=\lim_k 2^{s_k}S^kx/3^k$. The positive odd x
give the actual elapsed shortcut times $s_k$ in this formula.

## 1. Two weak limits

As $N\to\infty$ and $r\uparrow1$, respectively, on the
unit circle we have
$$
 \boxed{\begin{aligned}
  \frac{|P_N(e^{i\theta})|}{\log N}\frac{d\theta}{2\pi}
     &\longrightarrow \frac4{\pi^2}
                      \sum_{h\ge1}|M_h|\,\delta_{\lambda^{-h}},\\
  \frac{|F_A(r e^{i\theta})|}{\log(1/(1-r))}\frac{d\theta}{2\pi}
     &\longrightarrow \frac1\pi
                      \sum_{h\ge1}|M_h|\,\delta_{\lambda^{-h}} .
 \end{aligned}}                                                     \tag{1}
$$
These are weak limits of positive measures. On a fixed arc,
endpoints carry half weight unless the whole circle is used.
The same formulas hold on adding $B_k$ to $A_k$, with the
additional atoms at roots of unity and with masses inside
the sums given by [BOUNDARY (2)](BOUNDARY.md). The total mass
of those additional atoms before the constant factor is
exactly $\sum_{y>1\ \mathrm{odd,periodic}}y^{-2}$.

Thus **any one** nonempty open arc I suffices for the following
test on the trit-only sum:
$$
     \liminf_{N\to\infty}\frac{1}{\log N}
          \int_I |P_N(e^{i\theta})|\,d\theta=0
          \quad\Longleftrightarrow\quad
          \text{no positive start escapes}.                        \tag{2}
$$
Indeed a single escape makes the first limiting measure
positive on every open arc by BOUNDARY (7). This asks only
for a sublogarithmic bound on some subsequence in place of
holomorphic extension. The required estimate remains open.

## 2. A stronger remainder than coefficient convergence

Use the uncut trit sum. By BOUNDARY the total error of this
replacement, summed absolutely over k, is finite. We have
$$
       A_k=\sum_{h\ge1}\lambda^{hk} c_{k,h}
          + O((9/1024)^k),\qquad
       c_{k,h}=2^{-h}\sum_{x\ \mathrm{odd}}
                      H_k(x)^{-h-2+i\omega h},
$$
where $H_k(x)\ge x$ increases to its extended limit.
For $q=h+2$,
$$
   |c_{1,h}|+\sum_{k\ge1}|c_{k+1,h}-c_{k,h}|
       \le 2^{-h}\left(1+\frac{|q-i\omega h|}{q}\right)
                                      \sum_{x\ge1}x^{-q}.          \tag{3}
$$
Indeed integrate the absolute derivative of
$t^{-q+i\omega h}$ on the consecutive intervals
$[H_k(x),H_{k+1}(x)]$. This bound is $O(2^{-h})$.
Consequently on the disk one has
$$
     F_A(z)=E(z)+\sum_{h\ge1}\frac{G_h(\lambda^h z)}
                                       {1-\lambda^h z},\qquad
     G_h(u)=c_{1,h}u+\sum_{k\ge1}(c_{k+1,h}-c_{k,h})u^{k+1},
$$
where E extends past the closed disk, each numerator has
absolutely summable coefficients of sum norm $O(2^{-h})$,
and $G_h(1)=M_h$.

For $D_N(u)=\sum_{k=1}^N u^k$ the $L^1$ mean is
$(4/\pi^2)\log N+O(1)$. Indeed use
$|\sin(N\theta/2)/\sin(\theta/2)|$ on $[-\pi,\pi]$ and
replace $1/|\sin(\theta/2)|$ by $2/|\theta|$ with bounded
integrated error. After rescaling, the absolute sine has
mean $2/\pi$ and its centered primitive is bounded.
The mean of $|1-r e^{i\theta}|^{-1}$ is
$\pi^{-1}\log(1/(1-r))+O(1)$ by comparing the denominator
to $((1-r)^2+r\theta^2)^{1/2}$ with bounded integrated error.
Each kernel is bounded outside any fixed neighborhood of its
peak. Consequently for any finite linear combination of
distinct translates with fixed coefficients, its absolute
value after the indicated normalization gives the sum of
the claimed atoms. Near each peak all other summands are
bounded. The kernels are even in angle, giving the boundary
convention.

Finally, replacing a sequence $c_{k,h}$ by one constant
beyond a fixed K changes its partial-sum mean by at most
$$
                 O(\log(N+1))\sum_{j\ge K}|c_{j+1,h}-c_{j,h}|,
$$
if the constant is $c_{K,h}$. Expand in the successive
differences and use the $D_N$ estimate on each shifted
interval. The radial estimate follows identically with
$1+\log(1/(1-r))$. Truncation to finitely many h also has
arbitrarily small normalized cost by (3). This proves (1)
on sending both truncations to infinity. The rational
frequencies of $B_k$ already have absolutely summable
constant coefficients by BOUNDARY (6).

## 3. A continuous twist at one fixed bias

For a second version take just the independent gap law
$\Pr(G=g)=3\cdot4^{-g}$. Omit cutoffs or use the same cutoffs
as in (1) of BOUNDARY. For real $u$ set
$$
     V_k(u)=3^k\mathbb E\left[
       2^{iu s_k}
       \sum_{\substack{y>0\ \mathrm{odd}\\ y\equiv Z_k\ (3^k)}}
                              y^{-2+iu}\right].
$$
The twist on the total clock allows an *interval* of
frequencies. Reversal gives
$$
   3^{-iku}V_k(u)=\sum_{x\ \mathrm{odd}} H_k(x)^{-2+iu}
                    +O((9/1024)^k)
           \longrightarrow D(u)=\sum_{x\in E} H(x)^{-2+iu}.
$$
The convergence is uniform on compact real u intervals by
domination. The right side extends holomorphically to
$\operatorname{Im}u>-1$ by $H(x)\ge x$. Hence if any positive
orbit escapes, the limiting amplitude D is nonzero at every
real u except a discrete set, since $D(0)>0$. In particular,
for any infinite bounded set U of real twists,
$$
     \forall u\in U\quad\liminf_k|V_k(u)|=0
         \quad\Longleftrightarrow\quad
           \text{no positive start escapes}.
$$
This version probes a family of different finite sums at the
same probability bias. In (1)–(2) the bias varies in the
harmonic expansion of a **single** finite sum.
