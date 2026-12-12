# A local limit in sum norm on ordinary terminal integers

**PROPOSED written theorem.** The starting integers have a prescribed
odd count and lie in a fixed window of log heights on the square-root
scale. The observation at the end can be **any** set of positive
integers, varying with the window and date. The law splits into a short
ordinary evolution of a reciprocal measure and a sum of path occupation
measures, one for each component. The standard pair enters the same
formula as every other component. For moduli of subexponential size in
the square-root scale the short evolution has a universal replacement.

This uses [TAO (1)](../harmonic/TAO.md), [CURRENT §§2–3](../harmonic/CURRENT.md)
and the elementary recurrence of [PROFILE (6)](../harmonic/PROFILE.md).
The outside input is [Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7).
The earlier weighted profile and [SHORT_SUFFIX](../harmonic/SHORT_SUFFIX.md)
motivate the assertions here. No absence of extra components is assumed
or proved.

## 1. The ordinary law

Use $T(2a)=a,\ T(2a+1)=3a+2$ on the positive integers.
Write $q_j(x)$ for the odd count among the first j departures,
$r_j(x)=2q_j(x)-j$, and
$$
 \nu=\log 2-\tfrac12\log 3,\quad a=\tfrac12\log 3,\qquad
 h_j(x)=\log x + a r_j(x)-\nu j .
$$
Thus $\exp(h_j(x))=x3^{q_j(x)}/2^j$ keeps only the multiplicative
part of the composition. Use natural logs unless indicated, and let
$\phi$ denote the standard normal density.

Take integers $0\le k\le n$ with $z=(2k-n)/\sqrt n$ in a fixed
compact interval. Fix a real Lipschitz function G supported on
$[-B,B]$. For a test $|F|\le1$ on the positive integers set
$$
 \mathcal L_n(F)=
  \sum_{q_n(x)=k}\frac1x
        G\left(\frac{\log(x/R)}{\sqrt n}\right)F(T^nx),
             \qquad R=2^n/3^k.
$$
All estimates are uniform over F, including choices depending on n.
Equivalently, the error measures have small sum of absolute masses.

A component C consists of all starts whose paths meet a given
path, with meeting times allowed to differ. Let $m_C$ be its least
positive member and $d_C$ its logarithmic density. In this note $m_C$
is a starting integer, whereas PROFILE uses that letter for a slope.
The densities are strictly positive and sum to one by the cited
results and the grouping argument below. For each x define
$$
 K_n(x;F)=\frac2{\sqrt n}\sum_{j\ge0}
    \phi\left(z-\frac{r_j(x)}{\sqrt n}\right)
    G\left(\frac{h_j(x)}{\sqrt n}\right)F(T^jx).
$$
For **any** integers $u\to\infty$ with $u=o(\sqrt n)$,
$$
 \boxed{\displaystyle
 \mathcal L_n(F)=
  \frac{2\phi(z)}{\sqrt n}\sum_{x\ge1}
     \frac{G(\log x/\sqrt n)}x F(T^ux)
     +\nu\sum_C d_C K_n(m_C;F)+o(1).}                            \tag{1}
$$
Both terms have bounded norm. The second uses the actual orbit
of the least element, with no convergence of its empirical measures
required. In particular the support of each of its path terms can
be tested even when that support moves with n.

For the standard basin, of density $d_0$, its term in the component
sum including $\nu$ is
$$
 \phi(z)d_0\big(F(1)+F(2)\big)
                 \int_{-\infty}^0G(v)\,dv+O_G(n^{-1/2}).
                                                                    \tag{2}
$$
Indeed $m_C=1,\ r_j(1)\in\{0,1\}$ and $h_j(1)=-\nu j+O(1)$.
Take alternate mesh points in the Riemann sum. In particular the
entire central grade in a fixed square-root window has bounded
reciprocal mass. The short evolution in (1) gives a positive lower
bound on any such window having nonempty interior above R, by
minorizing with a nonnegative G supported in that part and using
$F=1$. These bounds also hold with a sharp window by comparison.

## 2. A quantitative signed form

Let
$$
 b(x)=\frac{3\mathbf1_{x\equiv2\ (3)}}{2x-1}-\frac1{2x},\qquad
 i(x)=\lfloor\log_2 x\rfloor,\quad p(x)=\lfloor i(x)/4\rfloor .
$$
Write $K_n^*(x;F)$ for K with only $j\ge p(x)$ retained.
The following estimate precedes the passage to components. For
integers $1\le u\le\sqrt n$ and $I\ge1$, any fixed $A>0$,
$$
 \begin{split}
 \mathcal L_n(F)={}&
  \frac{2\phi(z)}{\sqrt n}\sum_{x\ge1}
     \frac{G(\log x/\sqrt n)}x F(T^u x)
     +\sum_{x<2^I} b(x) K_n^*(x;F)\\
 &+ O_{A,G}\left(\frac{1+u}{\sqrt n}+u^{-A}+I^{-A}\right).
 \end{split}                                                       \tag{3}
$$
Constants throughout can depend on the compact bound on z.
The signed term has a short explicit truncation in j by §3 below.
The component replacement in (1) need not preserve the rate in
(3). In particular a fixed small start may take an unknown time
to merge with the minimum of its component.

Use [PROFILE (6)](../harmonic/PROFILE.md) with $f_j(x)=F(T^j x)$
and $g(y)=G(\log y/\sqrt n)$. Its recursion follows by splitting the
initial bit, and works here since $f_{j+1}=f_j\circ T$.
The initial term is
$$
 \pi_n(k)\sum_{x\ge1}\frac{G(\log x/\sqrt n)}x F(x),
 \qquad \pi_t(d)=2^{-t}\binom td
$$
with zero outside the grade range. The double sum, over $x\ge1$
and $0\le j<n$, has main summand
$$
 b(x)F(T^jx)P_j(x)G(h_j(x)/\sqrt n),\quad
 P_j(x)=\pi_{n-1-j}(k-1-q_j(x)).
$$
There is an additional term with $b(x)G$ replaced by
$$
 \frac{3\mathbf1_{x\equiv2\ (3)}}{2x-1}
 \left[G\left(\frac{h_j(x)+\log(1-1/(2x))}{\sqrt n}\right)
                    -G\left(\frac{h_j(x)}{\sqrt n}\right)\right].
$$
It is essential in the exact identity. It costs $O_G(n^{-1/2})$
here by the support estimate in the next section, since the displayed
expression is $O_G(x^{-2}n^{-1/2})$.

## 3. Support and the late terms

On the octave $2^i\le x<2^{i+1}$, if either cutoff is nonzero,
$$
 r_j(x)\ge(\nu/a)j-C_B(i+1+\sqrt n).
$$
This bound applies even on the standard pair. It replaces a
lower bound on the odd frequency of paths that avoid the pair.
Write $Q_j(x)=2\phi(z-r_j(x)/\sqrt n)/\sqrt n$, and let a supremum
over x be restricted to the octave and to the indicated support.
Then
$$
 \begin{split}
 \sum_{j<n}\sup P_j+\sum_{j\ge0}\sup Q_j &\ll 1+i,\\
 \sum_{j\ge0}\sup |\mathbf1_{j<n}P_j-Q_j|
                                      &\ll (1+i)^2/\sqrt n .
 \end{split}                                                       \tag{4}
$$
In the second line we extend P by zero. For clarity,
$w=z-r_j(x)/\sqrt n$ satisfies
$|w|\gg j/\sqrt n$ once $j>C(i+1+\sqrt n)$ for a sufficiently
large C. At $j\le n/2$ each kernel is
$O(n^{-1/2} e^{-c w^2})$ and their difference is
$$
              O\big(n^{-1}(1+j/\sqrt n)e^{-c w^2}\big).
$$
To see this, the normal argument for P is
$(\sqrt n\,w-1)/\sqrt{n-1-j}$. For a fair binomial of length m,
Stirling and the binomial tail bound give a pointwise error
$O(m^{-1}e^{-c v^2})$ against $2\phi(v)/\sqrt m$ at standardized
grade v. Indeed for $|v|\le m^{1/8}$ the relative error is
$O((1+v^4)/m)$, and outside this range one may absorb the
polynomial by decreasing c. Comparing the two normal arguments
and prefactors by differentiation gives the displayed difference.
Sum first up to $C(i+1+\sqrt n)$ and then the Gaussian tail.
For $j>n/2$ and $i\le c'n$ with $c'$ small, both tails are
exponentially small in n, using the binomial large deviation
bound also for $j=n-1$. Otherwise use
$\sum_{j<n}(n-j)^{-1/2}\ll\sqrt n$ and the same estimate as
before for Q. This proves (4). In particular the Q tail for
$j>D(i+1+\sqrt n)$ costs $O(e^{-c D^2})$ for large D.

Here is the cancellation used repeatedly. On any subinterval of
the octave, the sum of $b(x)H(q_j(x),T^jx)$ for $|H|\le L$
has magnitude at most
$$
 \begin{cases}
  O_A(L(1+i)^{-A}),&j\ge\lfloor i/4\rfloor,\\
  O_A(L((1+j)^{-A}+2^{j-i})),&j<\lfloor i/4\rfloor .
 \end{cases}                                                       \tag{5}
$$
For the first line use [TAO (1)](../harmonic/TAO.md) at date
$\lfloor i/4\rfloor$, from which the later pair is readable.
For lengths below $2^{i/2}$ trivial estimation suffices.
For the second line use successive intervals of length $2^j$
and a remainder. In both cases apply partial summation, since
$b(x)=(3\mathbf1_{x\equiv2\ (3)}-1)/(2x)+O(x^{-2})$.

For $j\ge p(x)$ use the first line of (5) together with (4),
for either kernel or their difference. We spell out the cutoff
detail. At fixed i and j take the grades q attained somewhere
on the octave with nonzero G at that point. Clip the kernel to
those grades. The kernel is a function of q only. The factor
$G((\log x+q\log 3-j\log 2)/\sqrt n)$ is a vector indexed by q.
Its supremum and its total variation in the supremum norm over x
are $O_G(1)$, the latter by Lipschitz continuity. Thus (5)
applies with that extra factor by partial summation, testing each
vector increment divided by its norm. It follows that replacement
of P by Q costs $O_G(n^{-1/2})$ summed over these dates, and
discarding the resulting octaves $i\ge I$ costs $O_{A,G}(I^{-A})$.
This gives exactly the signed term of (3).

## 4. The early terms

For $j<p(x)$ the cutoff forces $i\ll_B\sqrt n$, since
$h_j(x)\ge(i-j)\log2$. In particular $j<n/2$ for large n.
By the second line of (5) and the same vector argument, a given
octave and j cost
$$
           O_{A,G}\big(n^{-1/2}((1+j)^{-A}+2^{j-i})\big).
$$
The terms with $j\ge u$ therefore contribute $O_{A,G}(u^{-A})$
after increasing the power. We can discard the octaves
$i<4u+4$ at cost $O_G((1+u)/\sqrt n)$ by summing first over
the early j. Discard them also in the initial term at this cost.
On the remaining range $x\ge X=2^{4u+4}$ all $0\le j<u$
belong to the early part.

Replace $P_j G(h_j/\sqrt n)$ by
$2\phi(z)G(\log x/\sqrt n)/\sqrt n$. This difference as a vector
of grades has both supremum and total variation over the octave
$O_G((1+j)/n)$. Indeed $|r_j|\le j$, the cutoff arguments differ
by $O(j/\sqrt n)$, each cutoff has variation $O_G(n^{-1/2})$,
and $P_j=2\phi(z)/\sqrt n+O((1+j)/n)$ by Stirling.
Both cutoffs only concern $O_B(\sqrt n)$ octaves in this range.
Summing (5) with this vector bound gives total error
$O_G(n^{-1/2})$. The analogous replacement of $\pi_n(k)$ in
the initial term has the same cost.

Put
$$
 H_j=\sum_{x\ge X} \frac{G(\log x/\sqrt n)}x F(T^j x).
$$
Splitting the first departure in $H_{j+1}$ gives
$$
 H_{j+1}-H_j =
    \sum_{x\ge X} b(x) G(\log x/\sqrt n) F(T^j x)+O_G(1).
$$
Indeed the even and odd predecessors of x are $2x$ and, when
present, $(2x-1)/3$. Replacing their lower cutoffs by $x\ge X$
costs bounded reciprocal mass on an interval of bounded ratio.
Replacing each scaled log argument by $\log x/\sqrt n$ costs
$O_G(n^{-1/2})$ per unit of reciprocal mass over a total of
$O_G(\sqrt n)$. This proves the claimed difference uniformly.
Summing through $j=u-1$, adding the initial term, multiplying
by $2\phi(z)/\sqrt n$ and extending $H_u$ back to $x\ge1$
gives the first term of (3), with error $O_G((1+u)/\sqrt n)$.
This finishes (3).

## 5. Consolidation by component

At fixed x the terms deleted in $K_n^*(x;F)$ cost
$O_{x,G}(n^{-1/2})$. For two fixed starts in the same component
the sums K differ by $o(1)$ uniformly in F. Indeed deleting
finitely many terms aligns their paths. At corresponding dates
both $r_j$ and $h_j$ differ by fixed constants. Compare the
first $D\sqrt n$ terms by Lipschitz continuity and use (4)
to let D grow. No continuity is needed of F itself.

The norms $K_n(m_C;\cdot)$ are uniformly bounded over C and n.
For the standard pair this follows from (2). Otherwise all states
are at least $m_C\ge3$, so multiplication of the steps gives
$m_C\le T^jm_C\le m_C(10/3)^{q_j(m_C)}2^{-j}$.
Consequently $r_j(m_C)\ge(2\rho-1)j$ with
$\rho=\log2/\log(10/3)>1/2$. The Gaussian sum is bounded.

Finally [CURRENT (6)](../harmonic/CURRENT.md) gives
$\sum_{x\in C}b(x)=\nu d_C$ in increasing order, and the
component vector converges in sum norm. Indeed any choice
of signs by component is readable at date $\lfloor i/4\rfloor$
on the octave since it is invariant. Apply (5) with these
signs chosen according to the subtotal on any finite tail.
Summing over octaves proves a sum norm tail of $O_A(I^{-A})$
above $2^I$. In particular the component masses add to
$\sum_x b(x)=\nu$. Positivity for nonempty components follows
from [TAO (2)](../harmonic/TAO.md) as in CURRENT §3.

Truncate at fixed I in (3), let n grow, and replace each K
at a retained x by the one at its component minimum by the
comparison above. Remove the truncation by the component tail
bound and the uniform bound on these K. This proves (1).

## 6. An arbitrary modulus

Let $M=3^e m$ with $3\nmid m$. Define $\omega_M$ by independence
of a uniform residue modulo m and the residue modulo $3^e$ of
$$
          Z_e=\sum_{r=1}^e 3^{r-1}2^{-(D_1+\cdots+D_r)},
          \qquad \Pr(D_r=d)=2^{-d}\quad(d\ge1)
$$
for independent gaps. Powers of two are inverted modulo $3^e$.
For $F$ periodic modulo M the first term of (1) equals
$$
 2\phi(z)\left(\int_0^\infty G(v)\,dv\right)\omega_M(F)
       +O_{A,G}\left(u^{-A}+\frac{1+u+\log M}{\sqrt n}\right).
                                                                    \tag{6}
$$
In particular for $\log M=o(\sqrt n)$ this is a universal
replacement valid in sum norm. The component term is unchanged.

To prove it let $P_j(F)$ be the mean of $F(T^jx)$ over a period
$2^j M$. If $\bar{\mathbb E}$ denotes averaging over a common
period then
$$
 P_{j+1}(F)-P_j(F)
 =\tfrac12\bar{\mathbb E}\,
       (3\mathbf1_{x\equiv2\ (3)}-1)F(T^jx).
$$
Indeed even starts push to all residues uniformly. Odd starts
push as $3v+2$ for uniform v, giving the indicated correction
whether or not the original period is divisible by three.
Take a common period also divisible by $2^j$, split it into
intervals of length $2^j$, and apply TAO (1). Thus these
differences cost $O_A((1+j)^{-A})$ uniformly in M.

For each fixed M the limit is $\omega_M$. Under uniform input
over the period the j departure bits are independent fair bits.
Conditional on them, varying the input by $2^j$ varies the endpoint
by $3^{q_j}$, giving uniformity modulo m. As soon as $q_j\ge e$,
the final residue modulo $3^e$ depends only on the last e
odd departures. Read the fair bits backwards, measuring the
distance through the first one, then through each next one.
The affine formula gives exactly $Z_e$ when all e gaps fit,
an event of probability tending to one. This also proves
independence in the limit. Consequently
$|P_u(F)-\omega_M(F)|\ll_A u^{-A}$ uniformly by the difference
bound. No comparison of e with u is required.

In the reciprocal sum in (1) discard $x<2^u M$ at cost
$O_G((u+\log M)/\sqrt n)$. Above this threshold partial summation
of the periodic difference from $P_u(F)$ gives error
$O_G(n^{-1/2})$, since partial sums cost at most $2^{u+1}M$.
Replacing the full reciprocal sum for constant one by its integral
and using the limit of $P_u(F)$ proves (6).

The same replacement holds for arbitrary M when G vanishes on
$[0,b]$ for some $b>0$ and
$\log M\le b\sqrt n+o(\sqrt n)$. The discarded initial interval
then has weighted cost $o(1)$ after scaling. This permits moduli
exponential in $\sqrt n$ on windows separated from the central
height.

For $M=2^l$ the residue determines the next l parity bits
bijectively. For the universal part they are fair, even for
$l=o(\sqrt n)$ growing with n. For the standard term they
alternate. For extra components (1) uses the actual forward
itinerary at its Gaussian-weighted dates. Bounding or eliminating
the mass of those components is still open.
