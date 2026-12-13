# What the one-sided parity profile reads at dyadic points

**PROPOSED written theorem.** Use the period-two primitive
$\mathcal P$ of [PROFILE](../kernel/PROFILE.md), with derivative
coefficients $-G_c$ at odd c in the Wren–Weaver convention. Put
$$
  \alpha=\log_3 2,\quad \rho=\alpha-\tfrac12,\quad
  R_a(u)=\frac{\mathcal P(a+u)-\mathcal P(a)}{u\log_2(1/u)}
                 \quad(0<u<1),\qquad N=\log_2(1/u).
$$
We give a calibrated lower bound involving the two quarter points
in [QUARTERS](QUARTERS.md). Here we give the full formula for
dyadic a. We use the analytic prerequisites of PROFILE and
[THIN](../kernel/THIN.md), including the real stationary density f
and Tao's Proposition 7.3. The growing-denominator assertion also
uses the Wiener norm contraction in [DUAL](../probe/DUAL.md).

* If all positive starts converge to 1, $R_a(u)$ has the following
  limit at **every dyadic** a as $u\downarrow0$, giving residues
  modulo two.
  $$
     \boxed{\quad
        \begin{cases}
          -\alpha/2 & a=1/4,\ 3/4,\\
          +\alpha/2 & a=5/4,\ 7/4,\\
          0 & \text{all other dyadic }a.
        \end{cases}}                                             \tag{1}
  $$
  There is no phase average here.
* More generally, assume only that every positive orbit is
  eventually periodic. All fixed dyadic limits exist, with the
  cycle formula in §3. For some absolute $\eta>0$, whenever
  $l\to\infty$ and $2^l\le N^{1+\eta}$,
  $$
            \boxed{\qquad
        \sup_{m\ \mathrm{odd}} |R_{m/2^l}(u)|\longrightarrow0 .
                         \qquad}                                 \tag{2}
  $$
  Thus a nonvanishing signal on such a sequence would certify an
  **escaping** positive orbit. We do not prove the converse.

The frequency sum defining $\mathcal P$ itself is absolutely
convergent. No pointwise summation of its derivative is required.

## 1. Keeping the shift through the grade expansion

Write $T(2x)=x,\ T(2x+1)=3x+2$,
$Q_s(x)=\sum_{i<s}(T^i x\bmod2)$ and $E_s(x)=2(T^s x\bmod2)-1$.
For $a=m/2^l$, $l\ge0$, take m odd for $l>0$. Write
$$
 \begin{split}
 F_s^m(x)&=E_l(T^s x+3^{Q_s(x)}m),\\
 K_m(y,t)&=(\log 3)\sum_{r\ge\lceil t\rceil}3^{t-r} E_l(y+3^r m),\\
 Z_s^m(x)&=K_m(T^s x,\theta-\alpha s+\log_3 x+Q_s(x)),
                 \qquad\theta=-\log_3(2^l u).
 \end{split}
$$
Negative powers in $E_l$ are interpreted modulo $2^{l+1}$ by
inversion. Logs without base in this proof are natural.
The absolute kernel is bounded by
$W(t)=(3\log3/2)3^{t-\lceil t\rceil}$, of period and mean one.

For $l=o(\sqrt N)$, all m, and $H\ge3$, the useful expansion is
$$
 \begin{split}
 R_a(u)={}&\frac1N\sum_{0\le s<N}\left[
     \sum_{x>0\ \mathrm{odd}} f(x)F_s^m(x)
          +\frac{\rho}{\log H}
                   \sum_{H<x\le H^2}\frac{Z_s^m(x)}x\right]\\
          &\qquad+O\left(\frac{(1+l)^2}{N}+\frac{\log H}{N}
                    +\frac1{\log H}\right).
                                                                    \tag{3}
 \end{split}
$$
The bound permits sending N to infinity before H even for the
growing denominators in (2).

To prove (3), start from PROFILE (4). The total of its U terms
is bounded on any translated interval by the alternating grid
estimate of [GRIDS](../kernel/GRIDS.md), as in PROFILE §1.
Discard the first l of its V terms at cost $O(l)$ before
division by N. At date $s+l$ with $s\ge1$ translate the odd
summation variable by $2^s m$. The identity
$$
                  E_{s+l}(x+2^s m)=F_s^m(x)
$$
holds exactly, by the affine prefix identity on the first s
steps. We are left with the V series at the origin with width
$v=2^l u$, using $F_s^m$ in place of $E_s$.

Use $A_s^m,B_s^m,D_s^m$ as in [FILTER §2](../kernel/FILTER.md)
with this change of test, for all integer m. The remainder from
replacing the V terms by $B_s^m(2^s v)$ gives
$\sum_{1\le s<N-l}\sum_{x>0\ \mathrm{odd}}f(x)F_s^m(x)+O(1)$
by FILTER (6),(7), since those bounds use only absolute values
of the test. Extend the range to $0\le s<N$ at cost $O(1+l)$.
The predecessor relations now read
$$
 \begin{split}
 B_s^m(Y)&=\tfrac12 A_{s-1}^{3m}(3Y/2)+D_{s-1}^{3m}(3Y/2),\\
 A_s^m(Y)&=\tfrac12 A_{s-1}^m(Y/2)+B_s^m(Y).
 \end{split}
$$
Thus the remaining B sum is exactly
$$
   \sum_{r\ge1} A_0^{3^r m}(3^r v)
     +\sum_{s\ge0}\sum_{r\ge1}D_s^{3^r m}(2^s3^r v).              \tag{4}
$$
The coefficient at each depth is one by the same summation of
fair binomials as in PROFILE §3. Summability after expansion
follows as there. In detail, $A_0$ has period averaging bound
$\min(1,2^{l+1}/Y)$ for $Y\ge1$, so its total is $O(1+l)$.
For D there is zero below 1, a bounded term otherwise, and
decay of every log power at large Y once $s\ge(\log_2 Y)/4$
by [TAO (1)](../harmonic/TAO.md), since this is a bounded test
of grade and state. Below that time the period times three
gives $O(2^l Y^{-3/4})$, including the endpoint adjustment.
For a fixed s, the period bound is needed only at $Y>2^{4s}$.
In particular if $s\ge l$ the log-power bound applies for
**all** $Y\ge1$, with uniform constants. If $s<l$ the absolute
sum over the geometric scales might cost $O(1+l)$ per s.
This is harmless for the stated range.

## 2. A cutoff independent of the denominator

For $s\ge l$ extend the r sum in (4) to all integers and truncate
s to $s<N$. The total cost is $O(1+l)$ before division by N,
by the log-power bound and the vanishing at scales below one.
At the early dates $0\le s<l$ bound the sum over r by
$O(1+l)$ **per date**, as above. We will use the resulting
$O((1+l)^2/N)$ error. For the range $l=O(\log N)$ in (2) it
tends to zero. For fixed l it is $O_l(1/N)$.
For each remaining s use the truncation of THIN §2 at height
$B\ge3$. Its subinterval bound still holds uniformly. In the
large-s case use TAO on any subinterval of length at least
$\sqrt Y$, otherwise the trivial bound relative to Y. In the
small-s case $s<(\log_2 Y)/4$ we have $2^{s+l}\le\sqrt Y$,
so every partial-period error suffices. The tail beyond B after
summing the scales is $O_A((\log B)^{-A})$, with any A, by
increasing the log power. Here the label $3^r m$ can vary from
scale to scale because the trit bound is uniform over tests.

In the finite sum use the geometric kernel $K_m$ for the cutoff
$x\le 2^s3^r v$, with argument
$\theta-\alpha s+\log_3 x+Q_s(x)$. For the positive term with
$x-1/2$ in the cutoff, write $y=(2x-1)/3$. Its argument becomes
$$
 \theta-\alpha s+\log_3(x-1/2)+Q_s(x)
       =\theta-\alpha(s+1)+\log_3 y+Q_{s+1}(y).
$$
For the even predecessor $2x$ the analogous identity uses
$\log_3(2x)=\alpha+\log_3 x$ and no new odd count. This is
why simply dropping the grade from the translated test could
give the wrong answer. Exactly as in THIN (5) we obtain
$$
 \begin{split}
  (\log3)\sum_{r\in\mathbb Z} D_s^{3^r m}(2^s3^r v)
    ={}&\sum_{y\le2B}\frac{Z_{s+1}^m(y)}y
       -\sum_{x\le B}\frac{Z_s^m(x)}x\\
       &-\sum_{\substack{2B/3<y\le2B\\ y\ {\rm odd}}}
                     \frac{Z_{s+1}^m(y)}y+O_A((\log B)^{-A}).
 \end{split}
$$
Average s from l to $N-1$ and B from H to $H^2$ with measure
$dB/(B\log H)$, using normalization $1/N$ for s. The two
fixed-ratio bands contribute respectively $\log2$ on all
integers and $-\log3$ on odds, up to $O(1/\log H)$ from the
fringes. Shifting the dates by one costs $O((\log H)/N)$.
The identity $Z_{s+1}^m(2x)=Z_s^m(x)$ makes the odd harmonic
average half the full one to the same precision. The missing
early dates in this final bounded average cost $O(l/N)$.
This gives (3).

## 3. A fixed denominator

Suppose x eventually reaches a cycle of period P with Q odd
departures. Let d be the order of three modulo $2^{l+1}$
and $d'=d/\gcd(d,Q)$. Let $y_i=T^i x$ on any full consecutive
lap after entry and put $q_i=Q_i(x)$. Set
$$
       J(x)=\frac{1}{P d'}\sum_{i\ \mathrm{in\ lap}}
                 \sum_{j=0}^{d'-1} E_l(y_i+3^{q_i+jQ}m),
 \quad
       A(x)=\frac{1}{P d}\sum_{i\ \mathrm{in\ lap}}
                 \sum_{j=0}^{d-1} E_l(y_i+3^j m).
$$
For fixed l,m the mean of $F_s^m(x)$ is $J(x)$. The mean of
$Z_s^m(x)$ tends to $A(x)$ uniformly in $\theta$. Indeed on
the progression $s=i+jP$ the kernel's argument advances by
$Q-\alpha P$, an irrational rotation modulo d. The kernel is
piecewise smooth on this circle and its integral mean equals
the average of $E_l$ on the indicated subgroup orbit because
W has mean one. Uniformity follows by continuous envelopes.

In particular, if all positive trajectories are eventually
periodic, the limit is
$$
             \sum_{x>0\ \mathrm{odd}} f(x)J(x)
                 +\rho\sum_{C}d_C A(C),                          \tag{5}
$$
where $d_C$ is the ordinary density of the component of the
cycle and $A(C)=A(x)$ there. The weights of the components
sum to one by the inputs of
[PR 230, INDEPENDENCE §5](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md).
First let N increase with H fixed, using dominated convergence
on the f sum. Let H increase and use partial summation for each
component, then truncate the component list. In general J need
not be constant on a component.

Under Collatz there is just the pair $1,2$ with $Q=1$, so
$J=A$ and the weight in (5) is $1/2+\rho=\alpha$, using
[PR 229, DIAGONAL (4)](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/DIAGONAL.md).
For $l\ge3$ the subgroup consists of the units 1 or 3 modulo
8, by the usual order of three. Its coset is invariant under
addition by $2^l$ and that addition negates $E_l$. For $l=0,1$
the cycle average is zero by the two parities or the two shifts.
For $l=2$ and $m=1$ or 3 the two orbit averages at 1 and 2 are
respectively zero and $-1$. Shifting m by 4 negates both.
This proves (1). The same cancellation at sufficiently high
fixed l occurs on any given cycle even for J, because its step
in the exponent is a fixed Q and the subgroup then contains
$1+2^l$ modulo $2^{l+1}$.

## 4. Growing denominators

For fixed integer y and $l\ge3$ put
$B(r)=E_l(y+3^r m)$ on $\mathbb Z/d$, $d=2^{l-1}$, m odd.
All its Fourier coefficients obey
$$
                       |\widehat B(j)|\ll c^l,\qquad c<1,         \tag{6}
$$
uniformly in y and m. Indeed expand $E_l$ additively modulo
$2^{l+1}$. Its support is odd and the sum of the absolute
coefficients is $O(2^{l/2}c^l)$ by DUAL (2), summing over
grades for the terminal parity character. Each character on
the powers of three extends to the full unit group by choosing
either sign at $-1$ (the subgroup has index two and excludes
$-1$). Thus its pairing with any odd additive frequency costs
$O(2^{-l/2})$ by the elementary Gauss bound. For example square
the unnormalized sum, put one unit equal to the other times t,
and sum over the second unit. The inner Ramanujan sum vanishes
unless $t=1\bmod 2^l$, giving the bound. This proves (6).

On a fixed eventual lap progression of length $M\asymp_x N$,
the contribution of $F_s^m$ is
$$
        O_x\big(c^l(1+d\log(2d)/N)\big)
$$
after normalization. Expand B by (6) and sum the geometric
series at frequencies $jQ/d$. Each grid point has bounded
multiplicity for fixed positive Q.

For $Z_s^m$ on this progression the real argument is
$t=t_0+\beta n$ with $\beta=Q-\alpha P\ne0$ irrational. Write
$e(w)=\exp(2\pi i w)$. The kernel has the exact expansion
$$
  K_m(y,t)=\sum_{j=0}^{d-1}\widehat B(j)e(jt/d)
       \frac{(\log3)3^{t-\lceil t\rceil}
                         e(j(\lceil t\rceil-t)/d)}{1-e(j/d)/3}.
$$
To justify summation uniformly, multiply the **whole kernel**
by a smooth 1-periodic cutoff vanishing close to each integer
and equal to one outside a fixed $\epsilon$-neighborhood.
The cost in the mean is $O(\epsilon)+o_{x,\epsilon}(1)$ by
the uniform irrational rotation estimate and the bound by W.
The cut-off periodic factors after $e(jt/d)$ have Fourier
coefficients $O_\epsilon((1+|h|)^{-2})$ uniformly in $j,d$,
by two differentiations. For every integer h,
$$
 \sum_{0\le j<d} \min\left(1,
       \frac1{M\|\beta(h+j/d)\|}\right)
             \ll_\beta 1+\frac{d\log(2d)}M .
$$
At a zero use the value one. This follows by splitting into
boundedly many unit intervals before reduction modulo one,
using mesh $|\beta|/d$. Thus the smoothed mean satisfies the
same bound as for $F_s^m$, with a constant depending also on
$\epsilon$. Choose $\eta>0$ small enough that $c\,2^{\eta/(1+\eta)}<1$.
Both means now tend to zero uniformly in m in the range of (2),
on finally sending $\epsilon$ to zero.

For fixed H all x in the second term of (3) are fixed, and one
may truncate the summable f term. This proves (2) on sending H
to infinity last. No limit theorem uniform in the period of
an unknown cycle was used.
