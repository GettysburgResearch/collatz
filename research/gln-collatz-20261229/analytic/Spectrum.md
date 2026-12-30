# Exact leading order of the untwisted residual power

**Explore · PROPOSED · source-qualified.** Use [Window](Window.md)
with its inputs and the fixed-chart local disagreement law of
[PR 251, Local law §§2–5][local], including its sources.
The channel here is the residual of the **raw step function**
in [PR 239, TWIST][twist] at $a=0$. We obtain a positive
leading constant for all its frequencies together and a
weak limit on the rotation circle. Compare TWIST (2) on
shrinking arcs of that circle. Neither estimate determines
the variance of the success indicator without a further input.
This note concerns the raw residual. Interpolation with the
stationary real density in the nominal trit profile requires
a further argument.

## 1. Result

Use the positive shortcut map $T(2x)=x,T(2x+1)=3x+2$.
Let F be Boolean, invariant under T above a fixed cutoff,
of natural mean p. Set
$$
 \gamma=\log_2 3,\quad \lambda=1-\gamma/2,\quad
 K=2\sqrt{\lambda/\pi},\quad V=p(1-p).
$$
Put
$$
 B(t)={\bf1}_{t\ge0} F(\lfloor2^t\rfloor),\quad
 R(t)=B(t)-\tfrac12 B(t-1)-\tfrac12 B(t-1+\gamma),\quad
 C(n)=\int_{\mathbb R} R(t)e(nt)\,dt
$$
with $e(v)=\exp(2\pi i v)$, using the cutoff conventions of
Window. There exists a fixed finite positive measure
$\mathcal B$ of **strictly positive total mass** on
$\mathbb R/\mathbb Z$, independent of F, such that
$$
 \boxed{\quad \frac1{\sqrt M}
            \sum_{1\le|n|<2^M}|C(n)|^2\delta_{n\gamma}
                    \ \Longrightarrow\ 2 K V\,\mathcal B.\quad}   \tag{S1}
$$
M can run through positive integers. The Fourier coefficients
of $\mathcal B$ are absolutely convergent series of fixed
binary calculations in §3 below. No explicit error term or
numerical evaluation of the mass is used.

For $F(x)={\bf1}_{x\to1}$ the left side has total mass
with liminf zero precisely when all positive starts reach
one. Indeed p is positive by [PR 237, TAO (2)][tao] applied
to 5. If any launch fails there is a failing odd unit
$y\ge3$ by taking one odd step after removing initial twos
and then removing twos again. Applying TAO (2) to y gives
$1-p>0$ since natural means give the same log means.
Existence of p follows for example from [Curvature §2](Curvature.md).
The lower bound in (S1) is compatible with such a failure.

## 2. Local disagreement at each pair of dilation factors

Here is the input we take from Local law. For a fresh
uniform binary tape X consider two ordinary affine starts
$3^{g_i}X+d_i$ with fixed $g_i\ge0,d_i\in\mathbb Z$.
The initial grades are $g_i$ and increase by one on each
odd departure of the corresponding arm. Put H equal to
the limiting mean absolute difference of grades on the tape
as the number of common steps tends to infinity. If instead
X is an ordinary integer drawn uniformly in a fixed scaled
interval $2^j I$ with $I\subset(0,\infty)$ bounded away
from zero and of positive length, then
$$
   \sqrt j\,\Pr\big(F(3^{g_1}X+d_1)\ne F(3^{g_2}X+d_2)\big)
                         \longrightarrow 2KV H.                 \tag{S2}
$$
This is the unsigned comparison in Local law §4 with the
subsequence constant calibrated in §5. It applies to all
such fixed pairs in that proof, including a fixed prefix
condition. One can weight X by any fixed continuous
density on the scaled interval, by step approximation and
boundedness of the scaled mass. We also use their observation
that on the tape H is the initial absolute gap plus the
expected number of effective ties (equal grades and odd
displacement). The signed gap is a martingale, and increments
of its absolute expectation come exactly from those ties.
For ordered grades with difference g and states $Y,3^gY+D$
the increase is at most
$$
                      C(1+\sqrt{|D|/3^g})                       \tag{S3}
$$
by [PR 250, Ties §2][ties], first reaching a tie and then
counting transitions up to absorption.

For integers h,k define $H(h,k)$ by the following experiment,
so that for fixed real u,
$$
 \sqrt j\int_0^1
     |B(j+u+v)-B(j+u+v+h+k\gamma)|^2\,dv
              \longrightarrow 2KV H(h,k).                       \tag{S4}
$$
It is enough to give the rule for $k\ge0$, extending by
$H(-h,-k)=H(h,k)$. Take $x=2^{j+u+v}$ and use the uniform
fractional variable $w\in[0,1)$ in the indicated charts.
To justify the uniformity, partition w at the finitely many
breaks of all floor expressions used for fixed h,k. On each
piece and each whole base cell indexed by an integer m the
log weight is $dw/(m\ln2)+O_{h,k,u}(2^{-2j})$. There are
boundedly many partial cells. These errors vanish even
after the scaling. The resulting integer m can use (S2).

* If $h\ge0$, write $x=m+w$. The second start is
  $\lfloor2^h 3^k x\rfloor=2^h(3^k m+\lfloor3^k w\rfloor)+s$
  with $0\le s<2^h$. Run h steps on it. The two charts are
  $m$ and
  $3^{k+d}m+3^d\lfloor3^k w\rfloor+T^h s$, with $d=Q_h(s)$.
  Here $Q_h$ counts odd departures, $T(0)=0$, and the
  grades for (S2) are $0,k+d$. Average H of these charts
  over w.
* If $h=-l<0$, write $x=2^l(m+w)$, $s=\lfloor2^l w\rfloor$.
  Run l steps on the first start. The charts are
  $3^d m+T^l s$ and $3^k m+\lfloor3^k w\rfloor$ with
  $d=Q_l(s)$, grades $d,k$. Again use their mean H.

All these fixed initial steps stay above the cutoff for large
j, proving (S4). The initial chart grades here specify the
relative slopes after those steps. They need not record
the same physical number of steps in both original paths.

We need **uniform** large-scale information about this array.
Let $B_l^*$ denote a binomial variable of length l with fair
bits. Then
$$
 \begin{split}
   H(h,k)&=\tfrac12|h+2k|+T_0(h,k)+U(h,k),\qquad 0\le U\le C,\\
   T_0(h,k)&={\bf1}_{hk<0}\big(
           \mathbb E\big||k|-B_{|h|}^*\big|
                    -\big||k|-|h|/2\big|\big)\ge0.              \tag{S5}
 \end{split}
$$
Indeed in the first chart s is uniform, d binomial, and
$T^h s<3^d$ by applying the affine lift to $s-2^h<0$.
The normalized displacement is bounded. In the second
chart the normalized displacement is
$$
  3^{\min(k,d)}
       \left|3^{-d}T^l s-3^{-k}\lfloor3^k w\rfloor\right|
       \le 1+3^d 2^{-l}+J_l,
       \qquad J_l=T^l s-3^d2^{-l}s .
$$
The square-root expectation of the right side is bounded.
Use the parity bijection for s, hence fair branch choices,
and run the real branches from zero for $J_l$. The
square-root moment contracts with factor
$(1+\sqrt3)/(2\sqrt2)<1$ up to a bounded additive term.
Now (S3) gives the asserted bound for U in both charts.

For later use
$$
                   \sum_{h\in\mathbb Z} T_0(h,k)=|k|.             \tag{S6}
$$
For $k>0$ this sum is
$2\sum_{l\ge0}[\mathbb E(k-B_l^*)_+-(k-l/2)_+]$.
The first part inside the brackets sums to $k(k+1)$ by
$\sum_{l\ge s}\binom ls 2^{-l}=2$. The second sums to
$k(k+1/2)$. This proves (S6). For fixed $\epsilon>0$ and
$|k|\le N$ the portion $|h+2k|>\epsilon N$ is exponentially
small in N uniformly, by the binomial tail. Indeed the
difference from the absolute centered mean is twice a
wrong-side positive part requiring a deviation at least
$|h+2k|/2$, and for $|h|>4N$ at least $|h|/4$.

## 3. A covariance on the integer plane

Use three shifts $\alpha_0=(0,0),\alpha_1=(-1,0)$,
$\alpha_2=(-1,1)$ and coefficients
$c_0=1,c_1=c_2=-1/2$. Define the symmetric difference
operator and the array
$$
       Lf(z)=\sum_{r,s=0}^2 c_rc_s f(z+\alpha_s-\alpha_r),
              \qquad b(h,k)=-LH(h,k).
$$
Because the coefficients sum to zero, expanding the squared
differences in (S4) gives
$$
     \sqrt j\int_0^1 R(j+u+v)R(j+u+v+h+k\gamma)\,dv
                         \longrightarrow K V\, b(h,k).          \tag{S7}
$$
Take for a moment $F(x)={\bf1}_{x\to5}$. This is invariant
above 5 and has $V>0$. Indeed TAO (2) applies both to 5
and to 85, whose trajectory reaches 1 without visiting 5.
Thus b is positive definite on $\mathbb Z^2$ by (S7) applied
to the Gram matrix of any finite number of translates.
Moreover for every A,
$$
                         |b(h,k)|\ll_A (1+|h+k\gamma|)^{-A}.      \tag{S8}
$$
Apply (W1) to both factors in (S7), with $u=0$ and
$l=j$ and $l'=j+h+k\gamma$ respectively. Cauchy–Schwarz on
each band and summation give this bound after taking the
limit at fixed h,k. The constants of Window are uniform in
the real octave positions.

In particular
$$
             b_k(t)=\sum_h b(h,k)e(ht)
$$
is smooth for each fixed k. At every real t these are
positive definite as a function of k. Indeed in the
positive definite form for b take a finite vector on the
second coordinate and in the first take the character at t
on a long interval, divided by the square root of its length.
Pass to the limit by absolute convergence in h. In particular
$|b_k(t)|\le b_0(t)$.

## 4. Summing the log octaves

Write $S_M(v)=\sum_{j=0}^{M-1}R(j+v)$ for $0\le v<1$,
extended periodically. Then
$$
    \sum_n\left|
       \widehat S_M(n)-{\bf1}_{1\le|n|<2^M}C(n)\right|^2=O(1).
                                                                    \tag{S9}
$$
Indeed the negative part of R has bounded support and norm.
For $m<M$ the omitted $j\ge M$ cost
$O_A((1+M-m)^{-A})$ in band norm by (W1). For $m\ge M$
use instead $0\le j<M$ at cost $O_A((1+m-M)^{-A})$.
Frequency zero also costs boundedly. This proves (S9).
By (W2) we have $\|S_M\|_2=O((1+M)^{1/4})$.

For fixed integer k evaluate the correlation of $S_M(v)$
and $S_M(v+k\gamma)$. We may use the sum at $v+k\gamma$
without reducing that variable modulo one, since the cost
in norm is $O_k(1)$ from the ends. Divide the correlation
by $\sqrt M$. Group the octave pairs by $h=j'-j$.
At fixed h equation (S7) then gives $2K V b(h,k)$ in the
limit. To justify summation, apart from bounded end
contributions with $j'+k\gamma<-2$, the unscaled integral
per pair is bounded by
$$
      \frac{C_A(1+|h+k\gamma|)^{-A}}
           {(1+j)^{1/4}(1+|j'+k\gamma|)^{1/4}}
$$
by the same estimate as (S8). The product of the two date
factors sums over j at fixed h to $O_k(\sqrt M)$ by
Cauchy–Schwarz. Hence by Parseval and (S9),
$$
    \frac1{\sqrt M}\sum_{1\le|n|<2^M}|C(n)|^2 e(n k\gamma)
                             \longrightarrow 2KV b_k(0).         \tag{S10}
$$
Both signs give the same expression by symmetry. The limits
for the test $x\to5$ above define a positive finite circle
measure $\mathcal B$ with $\int e(kt)\,d\mathcal B(t)=b_k(0)$
by compactness and Fourier uniqueness. Approximate continuous
functions by trigonometric polynomials to get (S1).

## 5. Why the leading constant cannot vanish

This step must address cancellation over h. Positive diagonal
entries $b(0,0)$ alone would not suffice. Suppose
$b_0(0)=0$. By symmetry $b_0(t)=O(t^2)$ at zero. Since
$|b_k(t)|\le b_0(t)$, for every k we then have
$$
              \sum_h b(h,k)=0,\qquad \sum_h h b(h,k)=0.          \tag{S11}
$$
Let $\chi,\psi$ be fixed real smooth functions supported in
$[-1,1]$ and equal to 1 near zero. For $0<\delta<1$ set
$$
    f_N(h,k)=\chi\left(\frac{h+2k}{\delta N}\right)\psi(k/N).
$$
Taylor expand in h at $-\gamma k$. By (S11) the first two
terms cost zero after summation against b. By (S8) the
remainder costs $O((\delta N)^{-2})$ for each k. Thus
$$
                       \lim_N\sum_{h,k} b(h,k) f_N(h,k)=0.       \tag{S12}
$$

Now compute the same expression using (S5).
The term $|h+2k|/2$ contributes zero for all sufficiently
large N. Indeed on functions of $h+2k$ the operator L is
the square of $g(r)\mapsto g(r)-(g(r-1)+g(r+1))/2$.
Applied to $|r|$ once, the result has finite support.
Applied twice the result has sum zero and finite support,
on which $\chi=1$ for each k.

For the other two terms transfer L to $f_N$ by symmetry.
The vector $\sum c_r\alpha_r=(1,-1/2)$ is tangent to
$h+2k=\mathrm{constant}$. Consequently
$$
       -L f_N(h,k)
        =\frac{1}{4N^2}\chi\left(\frac{h+2k}{\delta N}\right)
                        \psi''(k/N)+O_\delta(N^{-3}) .            \tag{S13}
$$
Indeed L kills constants and first derivatives and its
second-order operation is minus the square of that
directional derivative. Both sides vanish outside a
bounded enlargement of the supporting region.

The U term now contributes $O(\delta)+o_\delta(1)$ by
boundedness and the $O(\delta N^2+N)$ sites of this region.
By (S6) and its tail estimate the $T_0$ term contributes
$$
    \frac1{4N^2}\sum_k |k|\psi''(k/N)+o_\delta(1)
           \longrightarrow \frac14\int |s|\psi''(s)\,ds
           =\frac12.
$$
This contradicts (S12) for small fixed $\delta$. We have
proved $b_0(0)>0$, completing (S1).

[local]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/LOCAL_LAW.md
[ties]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/adjacent/TIES.md
[tao]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
[twist]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/TWIST.md
