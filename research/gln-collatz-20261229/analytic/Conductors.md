# Approaching the Haar law on growing moduli

**Explore · PROPOSED, SOURCE-QUALIFIED.** This extends the
[fixed-modulus argument of PR 224][endpoint]. One may let
**every** prime power grow, with a uniform power rate. A
weighted deficit avoids multiplying the error by the largest
mass of a trit cylinder. The result also sharpens the finite
defect estimate in that argument, uniformly in the cutoff.

These are constraints on a class of probabilities. Under
positive escape the [critical measures of PR 224][critical]
are examples. The proof uses the [central inverse row floor of
PR 215, (4)–(5)][floor] and the global weak second moment from
[PR 237, Oscillation (1) at depth zero][tails], with their
inputs. There is **no exclusion** of an escaping component.
In particular the equations admit independent controls. In the
[PR 224 Riesz construction][riesz], the growing-modulus
conclusion is already known with a stronger allowance in the
odd places. That source also gives a universal bound at the
opposite end of the binary scale.

## 1. Hypotheses and results

Use the shortcut $T(x)=(3^b x+b)/2$, $b=x\bmod2$, on
$\widehat{\mathbb Z}=\mathbb Z_2\times G$ with
$G=\prod_{\ell\text{ odd prime}}\mathbb Z_\ell$.
Fix $0\le s\le S<\infty$, $p=1+\epsilon$, $0<\epsilon\le1$.
Let $\mu$ be any probability on
$\widehat{\mathbb Z}\times[1,\infty]$ obeying the following
equations. For a raw branch of multiplier $A$ and intercept B,
the restriction of $\mu$ to sources on that branch is obtained
from all eligible targets $(y,t)$ by
$$
    (y,t)\longmapsto\big((y-B)/A,(t+B)/A\big),
    \qquad \text{with weight}\quad
                A^p\left(\frac t{t+B}\right)^s .                   \tag{C1}
$$
The fraction at $t=\infty$ is one. Even inversion is everywhere
eligible. Odd inversion requires $y=2\bmod3$. The second
coordinate is called defect and is denoted by d at a source.
Both inverse defects lie in $[1,\infty]$.

For a positive integer M write $u_M$ for uniform probability
on the quotient, $\mu_M$ for the residue marginal and TV for
half the sum of absolute differences. With constants depending
at most on S and the stated analytic inputs, there is $a>0$
such that
$$
  \boxed{\begin{aligned}
     \mu\{d\le D\}&\ll\min(1,\epsilon\log(2D))\qquad (D\ge1), \\
     \|\mu_M-u_M\|_{\rm TV}&\ll
                      \min\big(1,(\epsilon\log(2M))^a\big).
  \end{aligned}}                                                   \tag{C2}
$$
This second estimate works jointly in the binary and all
specified odd places. It permits $\log M=o(1/\epsilon)$.
Moreover for constants independent of M $c,C>0$,
$$
 c\exp(-C\epsilon\log(2M))
       \le 1-\|\mu_M-u_M\|_{\rm TV}
       \le C\exp(-c\epsilon v_2(M)).                              \tag{C3}
$$
Thus along $\epsilon h\to\infty$ one can distinguish these laws
from fair bits on the first h binary digits. This last upper
bound on common mass also follows from [PR 224, Riesz (6)][riesz].
We give a proof using a test on the terminal trit class.

### Application to the escape weight

For an ordinary escaping component use
$u(x)$ of [Pressure (P2)](Pressure.md), $H(x)=x\exp u(x)$
and $d(x)=H(x)-x$. These quantities obey
$H(Tx)=A H(x)$ and $d(x)=(d(Tx)+B)/A$ on a raw branch.
One has $d(x)\ge1$ by expanding the last identity along
successive odd steps. Each inverse odd gap has the defect
formula $d_i=1/3+(2^{g_{i+1}}/3)d_{i+1}$ with $g_{i+1}\ge1$.
Discarding the nonnegative final remainder after j gaps
gives at least $1-(2/3)^j$. Initial halvings can only increase
the starting defect.

Take the critical exponent
$$
      s_*(p)=\sup\{b:\sum_{x\in C}x^{-p}u(x)^{-b}<\infty\}.
$$
It is bounded above uniformly for $1<p\le2$ even by
[Pressure §4](Pressure.md). Indeed the lower bound there for
the harmonic sum uses a single escaping ray, and at $b>1$
the terms with $u\le 8C_0 X^{-1/40}$ give
$\gg_b X^{(b-1)/40}$ after replacing $w_L$ by $1/u$.
Here $C_0$ is the packing constant. Multiplying by
$X^{1-p}$ gives divergence when $b>1+40(p-1)$.
Also $s_*\ge p-1$ by $1/u\ll x$.
Use the positive laws on the actual component proportional to
$x^{-p}u(x)^{-b}h(1/u(x))$ as $b\uparrow s_*$, where h is
the positive slowly varying factor used to force endpoint
divergence in [PR 224, Critical (3)][critical]. The limit laws
of $(x,d(x))$ in the displayed compactification obey (C1)
with $s=s_*$ by [Critical §2][critical]. Thus (C2)–(C3)
hold through this entire family, uniformly in the component,
in the chosen factor and in the boundary subsequence.
The order here first takes the boundary law at fixed p.
No convergence rate from the original positive integers to
that law is used or asserted.

## 2. The odd section

The even branch in (C1) gives $\mu\{2^j\mid x\}=2^{-pj}$.
Condition on odd sources to form a probability $\nu$.
Omit the binary coordinate when taking its projection to G.
We still retain d unless specified otherwise.
After the first odd departure the next odd state is found
almost surely. Indeed a binary zero endpoint has mass zero
and its inverse on each finite word has mass zero by (C1).
Apply this at all dates. Thus a gap g means one odd step
followed by $g-1$ even steps up to the next odd state.
For a word w of r consecutive gaps, let $v=\sum g_i$ and
$$
      F_w(x)=A_w x+B_w,\qquad A_w=3^r 2^{-v},\qquad
      B_w=\sum_{i=0}^{r-1}\frac{A_w}{3A_i}
$$
where $A_i$ denotes the multiplier of the first i gaps,
$A_0=1$. The formula for B follows by composing
$x\mapsto(3x+1)/2^g$. A target odd point is eligible precisely
when $y\in F_w(G)$ at the odd places, a single trit class
modulo $3^r$. The intermediate inverse conditions follow
successively from this congruence. Its binary inverse is
automatic, with the stipulated gap word. In (C1) the defect
factors telescope on composition, giving exactly the same
formula with $A_w,B_w$ on the two odd sections.

Write m for Haar on G. On functions of G set
$$
   K f(y)=\sum_{g\ge1:\ 2^g y\equiv1\ (3)}
          \frac3{2^g}\, f((2^g y-1)/3),\qquad W_j=K^j1 .
$$
The sum in $K^r$ is over eligible r-gap words with weights
$A_w$. We have $W_0=1$, while $W_1$ takes values 0, 1, 2 on
classes 0, 1, 2 modulo three, respectively.
Each inverse from Haar on its eligibility set returns Haar
on G with the original mass reduced by $3^{-r}$.
Consequently $K^*m=m$. In fact when the source is marked by
its r gaps, Haar targets with kernel weights $A_w$ induce
Haar odd source coordinates independent of r fair gaps
($\Pr(g_i=g)=2^{-g}$). These are the gaps of Haar odd
binary sources, by the parity bijection. In particular taking
$r\ge h$ supplies all h initial binary digits on this section.

Here are the two external estimates we use.

* **Floor.** There are $F,c_0,C_0>0$ such that whenever
  $Q\ge1$, $(Q,6)=1$, $k\ge0$ and
  $r\ge C_0(k+1+\log Q)$, every ternary unit y and every
  specified residue of the inverse source modulo $3^k Q$
  have at least
  $$
                c_0 A_w^{-1}/(3^k Q\sqrt r)
  $$
  eligible words at **each** fixed total $|v-2r|\le\sqrt r$
  with $B_w\le F$. Here $A_w$ is fixed by the total.
  This is [PR 215 (4)–(5)][floor] with the intercept cap.
  The inverse source condition prescribes
  $B_w\equiv y-A_w x\bmod 3^{r+k}Q$.
  Its trit part is a unit, and all congruences see only the
  finite target projection. Reversing the gap order converts
  the intercept to that source's series. Thus profinite y
  are included.
* **Uniform integrability.** For $0\le\zeta\le m$ and
  $j\ge0$,
  $$
                        \int W_j\,d\zeta\ll\sqrt{\|\zeta\|}.       \tag{C4}
  $$
  Indeed $W_j$ is the density of $B_w\bmod3^j$ for j fair
  gaps. The infinite trit series agrees at that level.
  [PR 237, Oscillation §1][tails] gives a weak second
  moment for the full density. Integrating its distribution
  bound $O(\min(1,u^{-2}))$ gives (C4), also after averaging
  on cylinders. The same holds on all finite projections
  containing these j trits. Here and below $\|\zeta\|$
  denotes total mass of a positive measure.

## 3. Finite defects on growing scales

It suffices to bound the odd section on ternary units. The
even tower gives $\mu(d\le D)\le\nu(d\le D)$. On the odd
section the inverse gap ratio is at most $(3/2)^\epsilon$
times its K weight. If the source defect is at most D, then
the target defect is at most $3D/2$. Hence
$$
          \nu(d\le D)\le 3\nu(d\le 2D,\ 3\nmid y).
$$

Use a large R, $N=\log R/\log(4/3)$,
$|r-N|\le c\sqrt N$ for a small absolute c, and
$v=\lfloor\log_2 R+r\log_2 3\rfloor$.
Then $|v-2r|\le\sqrt r$, $R/2<A_w^{-1}\le R$.
Apply the floor at $k=0,Q=1$ to unit targets with
$d\le2D$. With $B_w\le F$, (C1) puts the source defects
in $[R/2,(2D+F)R]$ and the mass at each r is at least
$$
           c_S R^{-\epsilon}\nu(d\le2D,\ 3\nmid y)/\sqrt r.
$$
Here $c_S$ is positive and independent of R and D.

The important point is that overlap over r is bounded
**independently of D**. At any participating source let r
be its last selected depth. Every earlier participating
depth i on that same gap word contributes
$A_w/(3A_i)\ge1/6$ to $B_w\le F$. There are at most
$1+6F$ participating depths. Summing proves
$$
         \nu\{R/2\le d\le(2D+F)R\}
                       \gg_S R^{-\epsilon}\nu(d\le D).
$$
Take $R=R_0[3(2D+F)]^j$ for $j\ge0$.
The shells are disjoint, and summing the geometric series
proves the first assertion of (C2), also for $\nu$.
This is where the intercept cap improves the dependence
on D in [PR 224, Endpoint (4)][endpoint].

## 4. A weighted deficit on finite projections

Write $m_{k,Q},\nu_{k,Q}$ for the projections to
$G\bmod 3^k Q$ and take $0\le c\le1$. Use the **positive
part** of a signed measure in
$$
  E_{k,Q}(c)=\max_{0\le i\le k}
      \int W_i\,d(c m_{k,Q}-\nu_{k,Q})_+ .
$$
In particular $E_{k,Q}(0)=0$ and
$E_{k,Q}(1)\ge\|m_{k,Q}-\nu_{k,Q}\|_{\rm TV}$. We claim that
some $0<\rho<1$ independent of $k,Q,c,\epsilon$ satisfies
$$
  \boxed{E_{k,Q}(c+\rho(1-c))\le E_{k+r,Q}(c)
                   +C_S\big(\epsilon r+\sqrt{\epsilon\log(2/\epsilon)}\big)}
                                                                    \tag{C5}
$$
whenever $r\ge C_0(k+1+\log Q)$ and $\epsilon r\le1$.
The coefficient on the previous deficit is **one**.
Ignoring the factor $W_i$ could cost a large column mass at
each step.

### A part bounded by Haar

At the target resolution $(k+r,Q)$ split $\nu=\alpha+\zeta$
by retaining in $\alpha$ the minimum, on each residue, of the
available mass and $c m_{k+r,Q}$. This is a split of measures
before projection, for example by splitting proportionally
on each residue. Retain all defects in both parts.
Write $\mathcal K$ for the r-gap inverse transport (C1)
including all words, and $\mathcal K_0$ for the same transport
with $A_w$ as the only weight. On projection to $(k,Q)$
the latter acts by the adjoint of $K^r$ at the two stated
resolutions. In particular the effect there is determined
by the target residue. Below we suppress projection subscripts
on transported measures when unambiguous.

For the $\alpha$ part there is a positive error measure e
such that
$$
   \mathcal K\alpha\ge c m_{k,Q}-e,\qquad
   \max_{0\le i\le k}\int W_i\,de
         \le E_{k+r,Q}(c)+C_S\big(
                 \epsilon r+\sqrt{\epsilon\log(2/\epsilon)}\big).   \tag{C6}
$$
First transport the missing mass $c m_{k+r,Q}-\alpha_{k+r,Q}$
by $\mathcal K_0$. Its $W_i$ integral is exactly the
$W_{i+r}$ integral of that deficit because $K^r W_i=W_{i+r}$.
This accounts for the first term.

Next include the positive losses in going from
$\mathcal K_0\alpha$ to $\mathcal K\alpha$. Relative to
$A_w$ they are bounded by
$$
  (1-A_w^\epsilon)_+ +
                     1-(t/(t+B_w))^s .
$$
The first term is at most $\epsilon v\log2$. For
$t\ge1/\epsilon$ the second is at most
$C_S\sqrt{\epsilon B_w}$ by the mean value theorem and
the trivial bound one. These two costs after weighting with
$W_i$ are $O_S(\epsilon r+\sqrt\epsilon)$, since we may
dominate the target projection of $\alpha$ by Haar.
Under this Haar transport, $W_i$ at the source has mean one,
independently of the word. The fair gap law gives
$\mathbb E v=2r$ and $\sup_r\mathbb E\sqrt{B_w}<\infty$.
For the latter, use the intercept formula and sum the geometric
bounds for square roots of the suffix multipliers, of common
base
$$
           \sum_{g\ge1}2^{-g}\sqrt{3/2^g}
                          =\frac{\sqrt3}{2\sqrt2-1}<1 .
$$
The remaining targets $t<1/\epsilon$ cost at most the
$W_{i+r}$ integral of their projected $\alpha$ mass.
That projection is bounded by Haar and has total
$O_S(\epsilon\log(2/\epsilon))$ by §3. Use (C4). This proves
(C6). All the stated integrals with word-dependent bounds
require only the finite target resolution, since all functions
of the source are on the specified finite quotient.

### The remainder restores a fixed fraction

The one-gap estimate in §3 gives
$$
       (3/2)^{-\epsilon}\le \int W_1\,d\nu
          \le c +2\zeta(3\nmid y).
$$
Here $k+r\ge1$, so the $\alpha$ portion is bounded by the
Haar integral times c. On any unit target the central floor
of §2, summed over its $\gg\sqrt r$ totals, gives
$$
            \mathcal K\zeta\ge
                  c_1\zeta(3\nmid y)\,m_{k,Q},\qquad c_1>0 .
$$
Indeed $A_w^\epsilon$ is bounded below on the central range
by $\epsilon r\le1$, while $(t/(t+B_w))^s\ge(1+F)^{-S}$.
Consequently the right side dominates
$[\rho(1-c)-C_S\epsilon]m_{k,Q}$ for fixed small $\rho>0$.
Combine with (C6) and use $\mathcal K\nu=\nu$ and the
Haar mean one of $W_i$. This proves (C5).

## 5. Iteration and the binary digits

Put $H=k+1+\log Q$ and $z=\epsilon H$. First bound just the
odd-place deficit. We may assume that z is sufficiently small.
Starting at $k_0=k$ use
$$
       r_j=\lceil C_0(k_j+1+\log Q)\rceil,\qquad
       k_{j+1}=k_j+r_j .
$$
Choose $C_2>1$ with $k_j+1+\log Q\le C_2^j H$.
For $n=\lfloor\log(1/z)/(2\log C_2)\rfloor$ we have
$\epsilon\sum_{j<n}r_j\le\sqrt z$. Apply (C5) starting from
zero at depth $k_n$ and going back through these indices.
The final c is $1-(1-\rho)^n$. Increasing it to one costs
at most $(1-\rho)^n$ by the mean of $W_i$. Thus
$$
 E_{k,Q}(1)\ll_S (1-\rho)^n+\sqrt z+
                          n\sqrt{\epsilon\log(2/\epsilon)}
                  \ll_S z^a                                      \tag{C7}
$$
for any fixed $0<a<\min(1/2,-\log(1-\rho)/(2\log C_2))$.
The last comparison uses $\epsilon\le z$.

For $M=2^h3^k Q$, consider first the odd section jointly with
the first h binary digits. Use $r=\max(h,1)$ gaps, retaining
those digits as well as the projection $(k,Q)$ in (C6) with
$c=1$. That proof for $i=0$ needs no size relation between
$k+1+\log Q$ and r, and its estimates are unchanged. The
digits are determined by the gap word. Haar returns the
joint law of fair binary digits conditional on an odd source
and independent Haar on the odd quotient. The positive
deficit of $\mathcal K\alpha$ from that joint law has total
at most
$$
       E_{k+r,Q}(1)+C_S\big(
               \epsilon r+\sqrt{\epsilon\log(2/\epsilon)}\big).
$$
This bounds the TV distance for the odd section by (C7) and
positivity of the remainder.

Finally the unconditioned $\mu$ is obtained by multiplying
an odd source by $2^j$ with independent probabilities
$(1-2^{-p})2^{-pj}$. This is the even equation in (C1)
iterated j times. The corresponding probabilities for Haar
use $p=1$, and their TV distance is $O(\epsilon)$ by summing
the derivative bounds $O((1+j)2^{-j})$. Multiplication by
$2^j$ on the finite quotient cannot increase TV. This proves
the second bound of (C2).

## 6. Bounds on the common mass

For the lower bound of (C3), first use the floor directly on
$\nu$ with $r=\lceil C_0(k+1+\log Q)\rceil$. The unit mass of
$\nu$ is bounded below by §4 at $c=0$, and $A_w^\epsilon$
on central words is at least $e^{-C\epsilon r}$, for all
$0<\epsilon\le1$. Thus $\nu_{k,Q}$ dominates
$c e^{-C\epsilon r} m_{k,Q}$.

To include h binary digits of the odd section, now apply
this domination at $(k+j,Q)$, $j=\max(h,1)$. Take the inverse
j-gap transport keeping only words with $v\le 8j$ and
$B_w\le C_3$ for a sufficiently large absolute constant.
Their fair probability is at least half by the moments
in §4. Both extra factors of (C1) together are bounded below
there by $c e^{-C\epsilon j}$. Thus the observed law dominates
a multiple $c e^{-C\epsilon(k+j+1+\log Q)}$ of the joint
Haar subprobability from those words. This suffices for
the common mass. Retaining only odd source mass in both
unconditioned laws costs at most a factor two.

For the upper bound take h large and $j=\lfloor h/3\rfloor$.
In an odd source's binary string look for the next j odd
states after the initial one. When they are visible, let
$y\bmod 3^j$ be the terminal trit class computed from those
gaps. It is determined by the word itself. Require
$$
       (2-\delta)j\le v\le h-1,\qquad
       W_j(y)\le B ,
$$
where $0<\delta<2-\log_2 3$ is fixed. Under fair odd bits
the excluded mass is $O(e^{-c j}+1/B)$ for $B\ge1$.
Indeed the geometric gaps give the exponential tails by the
exponential moment bound, and the sampled terminal class has
Haar density $W_j$. Its mass where $W_j>B$ is $O(1/B)$
by (C4), taking $\zeta$ to be Haar restricted to that set.
Under $\nu$, the mass passing the test is at most
$B e^{-c_4\epsilon j}$, $c_4=(2-\delta)\log2-\log3>0$.
Use (C1), summing all eligible words at a target with
$W_j(y)\le B$ and using $A_w^\epsilon\le e^{-c_4\epsilon j}$
on the allowed clocks. The defect factor is at most one.
Take $B=e^{c_4\epsilon j/2}$. The sum of the two errors
bounds the common mass. On raw binary digits, remove the
initial even run and apply the test with $\lfloor h/2\rfloor$
digits left, discarding longer initial runs at exponentially
small cost. This proves (C3).

The sharp scale of the binary distinction permits a change
in parity behavior beyond order $1/\epsilon$. In particular
there is no passage here from growing conductors to the
all-time behavior of a fixed positive integer. One open
question is to determine the common mass for **actual**
critical laws when $\epsilon h$ tends to a positive finite
constant. [Crossover](Crossover.md) gives a sharp universal
upper envelope and two different control families.

The finite check [check_conductors.py](check_conductors.py)
uses exact rational arithmetic. Run it with Python 3.11+
and the `-B` option. It sums over the entire gap law for
small odd moduli using the period of two, checks the Haar
and weighted transport identities in 81 tests, verifies
81 instances of clipping and projection for Crossover,
and checks the intercept and defect identities on 1,364
gap lists. It does not test the asymptotic inputs.

[critical]: https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/CRITICAL_THERMAL_DIAGONAL.md
[endpoint]: https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/FIRST_POWER_THERMAL_HAAR_ENDPOINT.md
[riesz]: https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_a/RIESZ_CONTROLS_AT_THE_HAAR_ENDPOINT.md
[floor]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md
[tails]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/OSCILLATION.md
