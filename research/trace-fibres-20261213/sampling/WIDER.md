# The derivative power has exact log-growth exponent one half

**PROPOSED written theorem, source-qualified.** Use
[CRITICAL](CRITICAL.md) and its inputs, including
[PR 230, ANGLES][A], [PAIRS][P] and their inputs. We show
how to pass from the critical frequency strip in CRITICAL
to **every polynomially wider shrinking strip** and some
polynomially narrower ones, including translated strips. Our only
change to the cited angular estimate is in the allowed lower
cutoff for the angular separation, detailed in §1.

Keep $m_n,\epsilon_n,c_n,V,\mu$ from CRITICAL. There is an
absolute $\tau_0>0$ such that for every fixed
$0<\kappa\le1/2+\tau_0$, $H=M^\kappa$, and every continuous
compactly supported test on $(0,\infty)\times\mathbb R$,
extended by zero, we have
$$
 \boxed{\displaystyle
   \lim_{M\to\infty}\frac{H}{\sqrt M}
    \sum_{n\ne0}|c_n|^2\Phi(m_n/M,H\epsilon_n)
    =V\sqrt{\mu/\pi}\int_0^\infty\int_\mathbb R
                       \Phi(x,z)\,\frac{dx\,dz}{\sqrt x}.}          \tag{1}
$$
In (1) one can replace $H\epsilon_n$ by $H(\epsilon_n-u_M)$
for any real $u_M=O(M^{-\nu})$ with fixed $\nu>\kappa/2$.
Thus even a strip centered away from zero by many of its
own widths has the same limit in that range.

For **any nonconstant bounded invariant mark**
$$
 \boxed{\displaystyle
      \sum_{1\le|n|<2^M} n^2|\widehat P_F(n)|^2
                             =M^{1/2+o(1)}.}                       \tag{2}
$$
Indeed take a nonnegative nonzero test with x support inside
$(0,1)$, use $V>0$ by [RIGID](RIGID.md) and let $\kappa$
be arbitrarily small for the lower exponent. The upper
exponent follows from [DERIVATIVE](DERIVATIVE.md).
For the success mark an upper bound $O(M^{1/2-c})$ for any
fixed $c>0$, even on an unbounded subsequence, would settle
the ordinary conjecture. We do not prove such an upper bound.

## 1. The angular estimate used below

Choose $0<\rho<\min(\kappa/4,1/8)$, taking $\rho=1/16$
when $\kappa\ge1/2$. We may take $\delta>0$ as small as
needed depending on $\rho,\kappa,\nu$. Let
$s=m+\lceil m^\delta\rceil$ and let $\chi$ be a smooth
compactly supported real kernel of integral zero. Write
$B_0(t)=\mathbf1_{t\ge0}(F(\lfloor2^t\rfloor)-p)$ and
$$
   W(t)=\int \chi(u)B_0(t+2^{-m}u)\,du,\qquad
   G_m(v)=a(v)W(s-1+v),\qquad 0\le v<1 .
$$
In this section $a(v)$ is any bounded weight of bounded
variation with fixed norm bounds. The estimates are uniform
for dilates of the kernel over a fixed compact range.
For $R v=\{v+\gamma\}$ write $d_j=\langle G_m,R^jG_m\rangle$.
Then for some $\sigma'>0$,
$$
 \begin{split}
 |d_j|&\ll m^{-1/2+\delta},\\
 \frac1K\sum_{K\le j<2K}|d_j|
      &\ll \frac{m^{-\sigma'}}{\sqrt m\min(K,\sqrt m)}
               \qquad(m^\rho\le K\le m^{3/4}).                  \tag{3}
 \end{split}
$$

Here are details of the parameter change in [ANGLES (1)][A]
from $\rho=1/8$. The constant p disappears under convolution.
In [PAIRS][P] replace $m^{1/8}$ by $m^\rho$ in the range for k
and the lower bound on the initial block size u, taking
$0<\delta<\rho/4$. The two local records there remain
independent, since $j\asymp k\gg m^\rho$ exceeds every fixed
multiple of $b=\lceil10m^\delta\rceil$. In the block estimate
the grades are still polynomial in u, so the bound on binary
valuations remains $O_\rho(\log u)$, and
$\log m=o(u)$. Cross separation $k/\sqrt u\ge\log^2 m$ is
unchanged. In alignment $b=o(\sqrt j)$ and $j\gg b$ still
hold with a power margin, absorbing the exponential residual
bound. The terminal block cutoff
$\min(m/20,k^2/\log^4 m)$ still exceeds j by a growing factor,
and the losses from the iteration in PAIRS §4 are still
absorbed in $m^\epsilon$ for arbitrarily small $\epsilon>0$.
This gives the unchanged joint survival estimate (3) there.
The block averaging and record arguments of ANGLES §§1–3
now apply: in its last estimate $K^{-\sigma/2}$ is
$O(m^{-\rho\sigma/2})$ for the positive rotation discrepancy
exponent $\sigma$ there. Choose
$4\delta+\epsilon<\rho\sigma/4$. The same calculation gives
(3), for instance with $\sigma'=\rho\sigma/4$. All the
smoothing bounds only require bounded smooth norms and a
common compact support for the indicated dilates. In (1)
take $\tau_0=\min(1/16,\sigma/256)$, so when
$\kappa>1/2$ we have $\kappa-1/2<\sigma'/2$.

## 2. Starting the filter at the physical wavelength

Use $\widehat{\ }$ with positive sign as in PACKETS.
For the kernel in §1 write $p_m(n)=\widehat\chi(-2^{-m}n)$.
We may choose a **single** real weight a of bounded variation
independent of m and the kernel so that for $0<b_0\le1/2$,
$$
 \left(\sum_{\substack{n\ne0\\|\epsilon_n|\le b_0}}
       \left|p_m(n)c_n-e(-n\gamma)\widehat G_m(n)\right|^2
       \right)^{1/2}
      \ll_\delta b_0 m^{-1/4+3\delta}+O_A(m^{-A}) .              \tag{4}
$$
For its use below take $\delta$ smaller if needed, with
$6\delta<\min(\kappa,2\nu-\kappa)$. The phases on the G
term have modulus one.

Here is a justification of passing from the odd smoothing in
PACKETS to $B_0$. Let $B(t)$ be the function there and put
$$
       C(t)=B(t)-B_0(t-1+\gamma),\qquad
       R_0(t)=B_0(t)-\tfrac12 B_0(t-1)-\tfrac12 B_0(t-1+\gamma).
$$
Both C and $R_0$ satisfy the signed interval estimate
[PACKETS (6)](PACKETS.md) for the same reason: in the notation
of PACKETS §1 the averaged odd sum $U(J)$ equals the full
average $V(3J/2)$ up to that error. Also
$V(J)=\tfrac12 V(J/2)+\tfrac12 U(J)+O(1/|J|)$.
Their norms on $[l,l+1]$ are $O(l^{-1/4})$ as $l\to\infty$
by the bounded shifts and counted fusion in [INVERT §2](INVERT.md).
The localization estimate in PACKETS §2 applies to both,
including the argument with the two centered frequency
derivatives. For $l\le m$ in the nonzero range the step
functions cost $O(2^{(l-m)/2})$ in norm under translation
by $2^{-m-4}$ away from any fixed cutoffs, by counting
crossed integers. Thus their transforms have the bound in
INVERT (7) and so do their samples in $\ell^2$ on each band.
The smooth transform of $B_0$ on compact frequency intervals
is justified as for B by LOCAL with the full integer sum.

For $n\ne0$ the sample identity of INVERT §2 gives
$$
 c_n=e(-n\gamma)\widehat R_0(n)
             +D(n)\left(\widehat C(n)+\widehat E(n)
                                  +\frac{b-p}{z_n\ln2}\right).
$$
Here E and b refer to PACKETS, and
$|D(n)|\le\pi|\epsilon_n|$. By the preceding bounds and
[DERIVATIVE (5)](DERIVATIVE.md), the part with $D(n)$
after multiplication by $p_m$ has $\ell^2$ norm
$O_\delta(b_0m^{-1/4+\delta})$ in (4). Indeed on a frequency
band of log size l the multiplier $p_m$ is
$O(\min(2^{l-m},2^{m-l}))$, including the first nonzero
frequencies. Sum by geometric decay away from m.

It remains to read $p_m(n)\widehat R_0(n)$. This is the
sample of the transform of
$$
                 W(t)-\tfrac12 W(t-1)-\tfrac12 W(t-1+\gamma).
$$
For $t\ge s$ this expression is $O_A((1+t-m)^{-A})$ in
supremum norm by the signed interval estimate for $R_0$
and partial summation in the physical variable $2^t$.
The physical kernel is bounded by $O(2^{m-t})$ in both
supremum and total variation on an interval of length
$O(2^{t-m})$. In particular the periodization of that
tail costs $O_A(m^{-A})$ in norm, increasing the exponent.
At the other end,
$$
                 \sum_{l<s}\|W\|_{L^2([l,l+1])}
                               \ll_\delta m^{-1/4+3\delta}.        \tag{5}
$$
Below $m-m^\delta$ use the zero-mean kernel and count crossings
of steps as before, costing $O(2^{(l-m)/2})$ in norm for
$l\ge0$, with only an exponentially small boundary error
below zero. In the remaining $O(m^\delta)$ unit intervals
use the label agreement argument of ANGLES §3 on blocks
of physical width at most $O(2^{m^\delta})$, giving squared
norm $O(m^{-1/2+\delta})$ on each interval. Explicitly, use
overlapping intervals of length $O(2^{\lceil10m^\delta\rceil})$
on that power-of-two grid to cover the windows, strip off
those initial digits and apply the cited mixed-family
estimate there on a fixed fraction of the binary period.
The starting grade range and logarithm of total residual
weight are $O(m^\delta)$, and the interval has
$2^{m-O(m^\delta)}$ blocks, enough for that period comparison.

Integrate the displayed difference of W through s against
$e(nt)$. A term $D(n)\int_{-\infty}^s W(t)e(nt)\,dt$
costs $O_\delta(b_0m^{-1/4+3\delta})$ by (5) and Parseval
on each unit interval. The boundary terms are precisely
$$
  \tfrac12\int_0^1 W(s-1+v)e(nv)\,dv
    -\tfrac12 e(-n\gamma)\int_0^{\gamma-1}W(s+v)e(nv)\,dv,         \tag{6}
$$
since s is integral.

Start the auxiliary walk of [PR 230, SPECTRUM §1][S] at
$s+v$ for $0\le v<\gamma-1$, with equally likely steps
$-1,-1+\gamma$. Stop at the first position below s.
The stopping duration has exponentially decaying tail
uniformly in v by the negative drift. Applying the estimate
above (5) until stopping replaces $W(s+v)$ by the expected
exit value of W with uniform $O_A(m^{-A})$ error, since
the error at each visited point is absorbed by this bound
and the expected duration is bounded. Its contribution
to the second integral of (6) costs $O_A(m^{-A})$ in
$\ell^2$ by Parseval.

For a given stopping word of length j and q steps of the
second type, the allowed v form an interval, possibly
empty, as all conditions are linear inequalities in v.
Translate this interval by $1-j+q\gamma$, obtaining an
interval $I_w\subset[0,1]$ in the exit coordinate. The
changed integral in (6) has the coefficients of
$\mathbf1_{I_w}(v)W(s-1+v)$ with prefactor
$-\tfrac12 2^{-j}e(-(q+1)n\gamma)$. The sum of
$(j+1)2^{-j}$ over all stopping words with nonempty
interval is finite: survival to $j-1$ from any allowed
v implies survival from the largest starting displacement
$\gamma-1$, and the latter probability decays exponentially.
Therefore at the cost $O_\delta(b_0m^{-1/4+3\delta})$ in
restricted $\ell^2$ norm, by (5) and Parseval, we may
replace every displayed phase by 1. This gives (4) with
the bounded variation weight
$$
               a(v)=\tfrac12-\tfrac12\sum_w2^{-|w|}
                                              \mathbf1_{I_w}(v).
$$

## 3. Comparing phase widths

Let $m\asymp M$ and $H=M^\kappa$. We include the shift
$u_M$ in (1), with the unshifted case given by zero.
For a fixed smooth
compactly supported function $\varphi$ on the real line put
$$
  J_{m,H}(\varphi)=H\sum_{n\in\mathbb Z}
                |\widehat G_m(n)|^2\,\varphi(H(\epsilon_n-u_M)),
                \qquad \epsilon_0=0 .
$$
Use a fixed nonnegative smooth compactly supported
$\varphi_0$ of integral one as reference, with zero shift
whenever it occurs as reference. We claim that,
uniformly on this range of m, for some $\tau>0$,
$$
      J_{m,H}(\varphi)
       =\left(\int\varphi\right)J_{m,\sqrt M}(\varphi_0)
                          +O(m^{-1/2-\tau}).                       \tag{7}
$$
Indeed for large M periodize $H\varphi(H(u-u_M))$ on the circle.
Its support before periodization lies inside $(-1/2,1/2)$.
Use its Fourier series to write J as the sum of
$e(ju_M)\widehat\varphi(j/H)d_j$ over j, up to the fixed
choice of sign on j. The analogous reference coefficients
agree at $j=0$ after the factor in (7). Through
$|j|\le\lceil m^\rho\rceil$ their difference is
$O(|j|m^{-\zeta})$ with $\zeta=\min(\kappa,\nu,1/2)$.
This gives total error $O(m^{-1/2+\delta+2\rho-\zeta})$
by (3), taking $\delta<\zeta-2\rho$. Beyond this cutoff and through $m^{3/4}$ use
dyadic blocks and the second bound in (3). Up to
$\sqrt m$ each block costs $O(m^{-1/2-\sigma'})$.
For larger K this bound is multiplied by
$O((K/\sqrt m)(1+K/\max(H,\sqrt M))^{-2})$ by Fourier
decay. Its dyadic sum costs a factor $O(1+H/\sqrt M)$,
which the choice of $\tau_0$ allows.
The tail beyond $m^{3/4}$ costs every inverse power by
the same smoothness. This proves (7).

## 4. Summing the bands

Choose a nonzero kernel $\chi$ as above. Use the dilates
$\chi_u(t)=2^u\chi(2^u t)$ for $0\le u\le1$, indexing the
corresponding functions $G_{m,u}$ and quantities
$J_{m,H,u}$ by u. Put
$$
     C_\chi=\int_\mathbb R|\widehat\chi(2^{-t})|^2dt>0 .
$$
Fix a smooth compactly supported function $\lambda$ on
$(0,\infty)$. We claim, both for H with its shift and
for $\sqrt M$ with zero shift,
$$
 \begin{split}
  \frac1{\sqrt M}\sum_m\lambda(m/M)
                 \int_0^1J_{m,H,u}(\varphi)\,du
      =\frac{C_\chi H}{\sqrt M}
         \sum_{n\ne0}|c_n|^2\lambda(m_n/M)\varphi(H(\epsilon_n-u_M))
                              +o(1).                              \tag{8}
 \end{split}
$$
First take nonnegative $\lambda,\varphi$. Treat the left
side as a squared norm. The term $n=0$ is negligible:
(4) can include this index with $p_m(0)c_0$ defined to
be zero. Indeed $p_m(0)\widehat R_0(0)=0$ and the proof
from (5) onward uses $D(0)=0$ and the exact phases.
By (4) with $b_0=C/H+|u_M|$ for a fixed constant covering the
support, replacing $\widehat G_{m,u}(n)$ by
$e(n\gamma)\widehat\chi(-2^{-m-u}n)c_n$ costs
$$
                 O_\delta\left(M^{6\delta}(H^{-1}+H|u_M|^2)\right)+O_A(M^{-A})
$$
in **squared error**, after summing with those nonnegative
weights. This tends to zero.

For the replaced squared norm sum the multipliers over m
and u. Their unweighted total over all integer m and
$0\le u\le1$ equals $C_\chi$ at every nonzero n by changing
variable, using that the kernel is real. Replacing
$\lambda(m/M)$ by $\lambda(m_n/M)$ costs $O(1/M)$ per
frequency after this multiplier sum, since the multipliers
decay geometrically in $|m-m_n|$. If $m_n$ is beyond twice
the upper support scale this error decays exponentially in
$m_n$. Hence by [DERIVATIVE (1)](DERIVATIVE.md) the total
cost including $H/\sqrt M\le M^{\tau_0}$ tends to zero. This gives
the right side of (8) for the replaced squared norm.

For $H=\sqrt M$ with zero shift the right side of (8) is bounded by
[CRITICAL (1)](CRITICAL.md), so the squared-error comparison
proves (8) there. In the other cases first use (7) summed over
the same range to bound the original norm by the reference
one up to a fixed factor and $o(1)$. Thus the squared-error
comparison gives (8) also in this case. Linearity now allows
general smooth compactly supported factors since each real
or imaginary part is a difference of nonnegative such
functions with the same prescribed open support range.

Apply (7) and (8) to reduce (1) for the product
$\lambda(x)\varphi(z)$ to CRITICAL with test
$\lambda(x)\varphi_0(z)$ times $\int\varphi$. The result
for all continuous compactly supported tests follows by
uniform approximation on compact rectangles, since the
measures there have uniformly bounded mass by the result
for a nonnegative smooth product majorant. This proves (1).

[A]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ANGLES.md
[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/PAIRS.md
[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md
