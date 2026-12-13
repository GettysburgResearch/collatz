# Recovering individual integer marks and testing one derivative

**PROPOSED written theorem, source-qualified.** We strengthen
[RIGID](RIGID.md), using the same inputs. The small divisor
in its lower bound can be capped at the physical observation
time. In particular **one square-integrable derivative** of
the limiting nominal trit profile is equivalent to a constant
invariant mark. We do not prove the derivative exists.

Keep $F,p,V,\gamma,\mu,z_n,\theta_n,D,P_F$ of RIGID. Fix
$0<\eta<1/4$ and for an integer $M\ge2$ take
$$
 \mathcal N_M=\{n\in\mathbb Z: 1\le |n|<2^M,\quad
                         \theta_n<M^{-1/4+\eta}\}.
$$
The following statements hold.

1. The periodic function $P_F$ belongs to $H^1(\mathbb R/\mathbb Z)$
   if and only if F is constant. More strongly, for any $K$,
   $$
      \sum_{\substack{|n|\ge K,\ n\ne0\\
                 \theta_n<(1+\log_2 |n|)^{-1/4+\eta}}}
                         n^2|\widehat P_F(n)|^2=\infty             \tag{1}
   $$
   if F is nonconstant. Applied to the positive success mark,
   **finiteness** in (1) for even one such $\eta$ suffices for
   the full conjecture.
2. For a prescribed positive integer x there are explicit
   linear forms $\Lambda_{M,x}$ in the finitely many harmonics
   with $n\in\mathcal N_M$, independent of F, such that
   $$
          \boxed{\displaystyle
          \Lambda_{M,x}(P_F)\ \longrightarrow\ F(x)-p .}         \tag{2}
   $$
   In particular differences $F(x)-F(y)$ can be read from
   the nonzero harmonics alone. The reconstruction is
   asymptotic with no effective error claimed. It takes
   coefficients of the limiting profile as input.

## 1. A finite filter

Let $N=\lceil2M/\mu\rceil$ and use
$$
  L_N(\xi)=\sum_{j=0}^{N-1}(1-D(\xi))^j .
$$
Use $C_n=[n-1/2,n+1/2]$ and
$m_n=\lfloor\log_2|n|\rfloor$ for $n\ne0$. Choose $\psi$
as in [RIGID §3](RIGID.md), and set $a=2^{1-M}$. For any
one-periodic integrable P define the real-line function
$Q_M(P)$ via its compactly supported Fourier transform
$$
 \widehat{Q_M(P)}(\xi)=\widehat\psi(a\xi)L_N(\xi)
  \sum_{n\in\mathcal N_M}\mathbf1_{C_n}(\xi)
   e(m_n(\xi-n)) 3^{-z_n}(1-z_n)\widehat P(n).                    \tag{3}
$$
Values at common endpoints are immaterial.
We prove the mean-square recovery
$$
  \boxed{\displaystyle
     \frac1M\int_1^M
       |Q_M(P_F)(t)-F(\lfloor2^t\rfloor)+p|^2\,dt\to0 .}           \tag{4}
$$
In particular, by Plancherel and the ordinary variance,
$$
 \liminf_{M\to\infty}
 \frac1M\sum_{n\in\mathcal N_M}|1-z_n|^2 |\widehat P_F(n)|^2
           \int_{C_n}|L_N(\xi)|^2\,d\xi\ \ge\ V .                 \tag{5}
$$
The weights satisfy
$$
           \int_{C_n}|L_N(\xi)|^2\,d\xi
                         \ll\min(M,\theta_n^{-2}).                 \tag{6}
$$
Indeed $|1-D|\le1$ gives $|L_N|\le\min(N,2/|D|)$.
Use [RIGID (4)](RIGID.md) and integrate near the center
$u_*$ given there, using also the uniform lower bound on
the compact complement. This proves the cap by M and the
uncapped estimate. Thus a finite sum in (1) makes (5)
impossible for $V>0$, by dominated convergence since the
sets $\mathcal N_M$ eventually miss each fixed n. Here the
restriction with $1+\log_2|n|$ in (1) can equivalently be
handled by using $\eta/2$ in (3)–(6), so the cutoff is
contained in the one in (1) for all large M.
For $F$ constant, $P_F=0$ by NOMINAL and linearity. This
proves the first assertion from (4).

## 2. The energy estimate

We first quantify [PACKETS (2)](PACKETS.md). For any
$\epsilon>0$, the left hand side in that estimate is
$$
                         O_\epsilon(m^{-1/4+\epsilon}).            \tag{7}
$$
Indeed the comparison of each smooth interpolant B to
$f_0(2^t)-p$, and the comparison of $f_0$ to its indicated
fixed dilates in PACKETS (5), have squared integral
$O(l^{-1/2})$ on $[l,l+1]$, $l\to\infty$. Only bounded
shifts are needed, so this follows directly from the rate
in [PR 231, PAIR (1)][C] with the same period transfer as
in PACKETS §1. Thus the L² norm of R there is $O(l^{-1/4})$.
For $|l-m|\le m^{\epsilon/4}$ sum the three centered
derivative costs, using Plancherel with factors
$O((1+|l-m|)^2)$. Use [PACKETS (7)](PACKETS.md) with
arbitrarily large power for the remaining intervals. This
gives (7), taking $\epsilon$ small without loss.

On the real line write
$\mathcal P B(t)=\tfrac12 B(t-1)+\tfrac12 B(t-1+\gamma)$.
We have the identity
$$
 \widehat\psi(a\xi)L_N(\xi)\widehat R(\xi)
       =\widehat{\psi_a*(B-\mathcal P^N B)}(\xi).                 \tag{8}
$$
On $[1,M]$ the term from $\mathcal P^N B$ after convolution
is exponentially small in M. In fact B is bounded and zero
below zero. The two possible displacements have mean
$-\mu$, so Hoeffding bounds the probability of a nonzero
term for $t\le M+1$ by an exponentially small quantity.
Use the Schwartz tail on convolution displacements larger
than one. The term from B itself recovers $F(\lfloor2^t\rfloor)-p$
up to $o(\sqrt M)$ in norm by the last paragraph of RIGID §3
and [PACKETS (5)](PACKETS.md).

It remains to replace the left side of (8) by (3) at
$P=P_F$ with real-line $L^2$ error $o(\sqrt M)$. The
central cell costs $O(1)$ by writing
$L_N\widehat R=(1-(1-D)^N)\widehat B$. On the other
cells first replace $\widehat R(\xi)$ by
$e(m_n(\xi-n))\widehat R(n)$. This has total squared error
$o(M)$ after the multipliers by the cell argument of
RIGID §3, since $|L_N|\le2/|D|$. All cells in the
frequency support have $|n|<2^M$.

Discard the cells with $\theta_n\ge M^{-1/4+\eta}$.
The squared error in this step is bounded by
$$
     O(M^{1/2-2\eta})\sum_{1\le|n|<2^M}|\widehat R(n)|^2
               \ll_\epsilon M^{1-2\eta+2\epsilon}=o(M)
$$
by (6), (7), and the unit-interval Sobolev estimate after
centering on each band. Here choose $\epsilon<\eta$.
On the remaining cells use [RIGID (3)](RIGID.md) to write
$$
 \widehat R(n)=3^{-z_n}(1-z_n)\widehat P_F(n)
             -D(n)\left(\widehat E(n)+\frac{b-p}{z_n\ln2}\right).
$$
Since $|D(n)|^2\int_{C_n}|L_N|^2\ll1$ by (6), the two
terms in parentheses cost $o(M)$ in squared error.
For the first, use [PACKETS (3)](PACKETS.md), comparing to
any fixed resonance width before Cesàro averaging and
then sending that width to zero. For the second, sum
$O(1/n^2)$. This proves (4) by Plancherel.

## 3. A finite mask for one integer

Let y be the next odd state from the odd part of x,
replacing a result of 1 by 5. Then $y\ge3$, $3\nmid y$
and $F(y)=F(x)$. Use the finite mask
$$
 U_{M,x}(t)=\mathbf1_{\{T^s\lfloor2^t\rfloor=y
                                 \text{ for some }0\le s\le M\}} .
$$
For large M depending on x we have
$$
                    \int_1^M U_{M,x}(t)\,dt\gg M/y .             \tag{9}
$$
Indeed the proof of [PR 237, TAO (2)][T], final paragraph,
uses only dates through $\log_2(X/y)$. Take $X=2^{M-1}$
and compare the weight of each integer $u\ge2$ with
$\log_2(1+1/u)\asymp1/u$. This proves (9).

Define $\Lambda_{M,x}(P)$ to be the integral of
$U_{M,x}Q_M(P)$ on $[1,M]$ divided by the integral in
(9), using zero when the denominator vanishes.
By invariance $F(\lfloor2^t\rfloor)=F(x)$ everywhere on
the mask. Cauchy–Schwarz with (4) and (9) proves (2).

[C]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
[T]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md
