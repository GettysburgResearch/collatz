# A uniform angular estimate for both Collatz clocks

**PROPOSED written extension.** The proof adapts
[PR 230, SPECTRUM](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md)
with the proof of its
[ANGLES (1)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ANGLES.md)
and the inputs cited there. Those proofs are written proposals.
We spell out the changes because a twist can put a genuine
resonance at a **nonzero** integer frequency.

Use $T(2u)=u,\ T(2u+1)=3u+2$ on positive integers. Write
$Q_j(x)$ for the number of odd departures in the first j steps,
$e(v)=\exp(2\pi i v)$ and $\gamma=\log_2 3$. Suppose $|f|\le1$
and at every $x>Y$,
$$
          f(x)=e(c+b(x\bmod 2))\,f(Tx).                         \tag{1}
$$
Here $Y$ is fixed. All of $f,c,b$ may vary with the scale n.
Take $|c|\le 1$ by reducing it modulo one, and put
$$
 \theta=c\gamma+b,\qquad
 F(w)=e(-cw) f(\lfloor2^w\rfloor),\qquad
 F_n(v)=F(n+v),\quad 0\le v<1 .
$$
The circle Fourier convention is $\widehat F_n(l)=\int F_n(v)e(-lv)\,dv$.
For every $A\ge1$,
$$
 \boxed{
   \lim_{J\to\infty}\limsup_{n\to\infty}
   \sum_{\substack{|l|\ge J\\ \|l\gamma+\theta\|\le 1/(A\sqrt n)}}
                  |\widehat F_n(l)|^2\ll A^{-1}.
       }                                                        \tag{2}
$$
Here $\|u\|$ is distance to the nearest integer. Bounds are
uniform in the three varying data. For example, take a fixed
target $a\le Y$ and let $t,q$ be the shortcut and odd counts
up to first arrival there. Then $f(x)=\mathbf1_{\rm hit} e(ct+bq)$
works. Equation (2) controls the angular averaging of arbitrary
characters of these clocks including characters depending on X.
No assumptions about the fate of the inputs enter (2).

## 1. The two modifications to the fine bands

Use PR 230 SPECTRUM's real smooth compactly supported mean-zero
$\psi$ with $|\widehat\psi|$ bounded below on $1\le|\xi|\le2$.
At an integer scale m put
$$
 B_m(w)=\int\psi(u)F(w+2^{-m}u)\,du,\qquad
 \Delta_m F_n(v)=\int\psi(u)F_n(\{v+2^{-m}u\})\,du .
$$
Only $w\gg1$ is used. For $w\ge m+2$ and m sufficiently large,
the recurrence becomes
$$
 B_m(w)=\tfrac12 B_m(w-1)+
           \tfrac12 e(\theta)B_m(w+\gamma-1)
                   +O_P((1+w-m)^{-P}) \qquad(P>0).              \tag{3}
$$
Indeed (1) gives factors $e(c),e(c+b)$ on the two physical
branches. The shifts of the real log argument are $-1,\gamma-1$,
respectively, leaving precisely $1,e(\theta)$ after including
the factor $e(-cw)$. To check errors, in the variable $2^w2^{2^{-m}u}$
the kernel with that phase has supremum and total variation
$O(1/U)$ on a window of length $O(U)$, $U=2^{w-m}$. Replacing
each cell average by a left endpoint or translating an
endpoint by a bounded distance thus costs $O(1/U)$ summed.
For the odd branch remove the trit restriction as in SPECTRUM §1.
Explicitly, on any subinterval of length at least $\sqrt U$
use [TAO (1)](../harmonic/TAO.md) at $j=\lfloor(\log_2 U)/4\rfloor+O(1)$
taken large enough. The marks throughout are recovered as
$e(cj+bQ_j) f(T^j x)$, since all states stay above Y for these
j steps. Partial summation gives the claimed error, including
shorter intervals by their length.

Use $s=m+m^\delta$ for the fixed small exponent in ANGLES,
and let a denote a multiplier bounded in supremum and total
variation by an absolute constant. For
$$
 G_m(v)=a(v)B_m(s-1+v),\quad
 Rv=\{v+\gamma\},\quad c_k=\langle G_m,G_m\circ R^k\rangle
$$
we have the bounds of ANGLES (1),
$$
 \begin{split}
 |c_k|&\le c_0\ll m^{-1/2+\delta},\\
 K^{-1}\sum_{K\le k<2K}|c_k| &\ll
 \frac{m^{-\eta}}{\sqrt m\min(K,\sqrt m)}
                 \qquad(m^{1/8}\le K\le m^{3/4})                \tag{4}
 \end{split}
$$
for some $\eta>0$. Here are all changes to the proof. First,
freeze the factor $e(-c(s-1+v+2^{-m}u))$ at $u=0$, at cost
$O(2^{-m})$ absorbed by (4). This multiplies a by a uniformly
bounded-variation factor. At the short interval records in
ANGLES §§2–3 a counted join within either family after j actual
steps identifies both $T^j x$ and $Q_j(x)$. Thus it identifies
the marks in (1), including both phases. The joins used there
are at equal clocks within each family. All intervening values
are above Y by the halving bound. In particular the expansion
by classes in ANGLES (3) is unchanged, using the corresponding
complex mark for the class. The subsequent absolute bound on
the class differences is still two. The rest uses only the
averaged real convolution estimate there and the probabilities
of the same finite join events. This also proves the individual
norm bound by the single-window argument there.

## 2. Averaging with the shifted angle

Write $Sg(v)=e(\theta)g(Rv)$, a unitary rotation with
multipliers $e(l\gamma+\theta)$. The positive drop walk of
SPECTRUM §2 has steps $1,1-\gamma$ with probabilities $1/2,1/2$.
Stop (3) from $n+v$ upon entering $(-\infty,s)$ with $D=n-s\ge2$.
The factor at the stopping time is $e(q\theta)$ for q occurrences
of the second step. Its modulus is one, so expected visit and
summed probability errors are unchanged. In (4) take a to be
the overshoot weight $h$ from SPECTRUM §2. Its definition uses
the probability that all nonempty partial sums of the drop
walk are at least $1-v$. For $P_D=\sum_q p_D(q) S^q$ with the
Gaussian weights of SPECTRUM §2 and $U_D$ circle translation
by D this gives
$$
 \begin{split}
 \Delta_m F_n&=U_D P_D G_m+ E_{n,m},\\
 \|E_{n,m}\|_2 &\ll_P
 m^{-P}+m^{-1/4+\delta/2}(1+D)^{-1/2}\log^C(2+D).               \tag{5}
 \end{split}
$$
Indeed the error envelope independent of v in SPECTRUM (3)
now multiplies translates of the same raw band with unit phases.
Apply the norm bound in (4) for $a=1$. The circle seam has
exponentially small measure. The squares of the errors in (5)
summed over $m\ge m_0$ with $n\ge s+2$ have limsup
$O_P(m_0^{1-2P})$ by splitting at $n/2$.

On $r\le m<2r$ dyadic put $D_m=4r-s$ and
$A_H=H^{-1}\sum_{j=0}^{H-1}S^j$. For $\sqrt r/20\le H\le r^{3/4}$
the comparison SPECTRUM (7) becomes
$$
 \|A_HG_m\|_2^2=\frac{\|P_{D_m}G_m\|_2^2}
         {H\sum_q p_{D_m}(q)^2}+O(r^{-1-c_1})                   \tag{6}
$$
with $c_1>0$. Namely the two quadratic forms use exactly the
same correlations $\langle G_m,S^k G_m\rangle$ with absolute
values $|c_k|$. For $|k|\le\lceil m^{1/8}\rceil$ their rescaled
coefficient difference is $O(|k|/r)$, by the triangular and
Gaussian kernels. The sum costs $O(r^{-5/4+\delta})$ by (4).
Above that cutoff the kernels are bounded by $O(1/\sqrt r)$
through $K\le\sqrt r$ and their dyadic maxima times K are
summable above $\sqrt r$. Use (4) block by block, as in
SPECTRUM §3. The Gaussian tail beyond $r^{3/4}$ is negligible.
This proves (6).

Crucially (1) holds on **all larger heights for the same f**.
Thus use (5) at $4r$ for that f with the same $c,b$, even when
they depend on n. Parseval and
$\sum_m|\widehat\psi(2^{-m}l)|^2\ll1$ give a bounded sum of
the numerator norms squared in (6). Its Gaussian denominator
sum is comparable to $r^{-1/2}$. Consequently
$$
      \sum_{r\le m<2r}\|A_H G_m\|_2^2
                          \ll \sqrt r/H+r^{-c_1}.
$$

Now set $H=\lfloor\min(A\sqrt n/8,r^{3/4})\rfloor$ for $r\le n$.
The $A_H$ multipliers are bounded below in modulus on the
frequencies in (2). Both operators in (5) commute with $A_H$
and have bounded norm. For $n\ge s+2$, passing back to (5)
thus costs $O(\sqrt r/(A\sqrt n)+r^{-1/4}+r^{-c_1})$ on
these frequencies in the block, plus the squared errors.
Sum dyadically from $m_0$ and then take $m_0\to\infty$.
The higher annuli with $n<s+2$ have total energy $o(1)$
as in SPECTRUM §4. Local averaging on a window of angular
length $2^{-n+3n^\delta}$ changes the profile in $L^2$ by
$o(1)$ since counted joins identify the marks and the extra
phase is smooth. The averaging multiplier tends to zero
uniformly there. This proves (2), using the lower annulus bound
for $\psi$. No exclusion of any fixed frequency is required.

## 3. One retained harmonic

For applications take $n=\lfloor\kappa L\rfloor-1$, $L\to\infty$,
then $\kappa\downarrow0$. Let $p_L$ be probability weights on
$\mathbb Z$ with
$\sum_q |p_L(q+1)-p_L(q)|\le C/\sqrt L$ where C stays bounded
as $\kappa\downarrow0$. Set $P=\sum_q p_L(q) S^q$. On frequencies
with $\|l\gamma+\theta\|>1/(A\sqrt n)$ the multiplier is
$O(C A\sqrt\kappa)$ by summation by parts. By (2), the $L^2$
norm of $P F_n$ from all sufficiently high frequencies has
limsup, first in L then as the fixed frequency cutoff increases,
of order
$$
                   O(A^{-1/2}+C A\sqrt\kappa).
$$
For a fixed low frequency l the multiplier tends to zero
whenever $\sqrt L\|l\gamma+\theta\|\to\infty$.
Along any subsequence we may pass to one on which these
scaled distances have limits in $[0,\infty]$ for every l.
At most one l has a finite limit by irrationality of $\gamma$.
Denote it by $l_0$ if it exists. In the successive limits
$L\to\infty,\ \kappa\downarrow0$, the $L^2$ error in replacing
$P F_n$ by
$$
      e(l_0 v)\widehat F_n(l_0)
                  \sum_q p_L(q)e(q(\theta+l_0\gamma))            \tag{7}
$$
tends to zero, with zero replacing (7) if there is no such l.
Indeed let $A\to\infty$ last in the bound above.
The same proof works with any fixed fractional change of L
and a bounded shift of n. The low mode in (7) cannot simply be
discarded for general moving characters.
