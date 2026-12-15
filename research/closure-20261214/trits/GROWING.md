# The same conditional law on growing ordinary intervals

**PROPOSED written theorem.** The weak limit in
[BOUNDARIES](BOUNDARIES.md) can be used at a growing resolution in
the actual octave. We prove total variation convergence of entire
color patterns conditioned on one specified disagreement. A
restriction to this rare event is essential in the proof. The
unconditioned first-order error in [CUTS (3)][C] can exceed its
probability by a diverging factor.

Use [BOUNDARIES](BOUNDARIES.md) including its inputs, [CUTS][C]
and [AFFINE (1)][A]. Keep the binary invariant coloring F of mean
$0<p<1$, the uniform octave $x\in[2^n,2^{n+1})$ and the probability
$\mathbb P_*$ on oriented affine splits there. To obtain colors
under $\mathbb P_*$ give the two sides opposite colors in a
uniformly random order.

## 1. The conditional approximation

Include the anchors $x,x+1$ in any finite list of distinct arms
$3^k x+c$ with $k,c$ nonnegative integers. Set
$$
                 L=2+\max k+\log_2(2+\max c).
$$
If $L=o(\sqrt n)$, then
$$
 \boxed{\displaystyle
 d_{\rm TV}\left(
    \mathcal L\big((F(3^k x+c))_{k,c}\mid F(x)\ne F(x+1)\big),
       \mathcal L_{\mathbb P_*}(\text{colors on this list})\right)
                                  \longrightarrow 0 .}            \tag{1}
$$
The list can change with n. More precisely for $L\le a\sqrt n$
with any fixed $0<a<1/4$, the upper limit in (1) is $O_p(a)$,
with a constant independent of a. In particular there are
consequences on the scale of a sufficiently small fixed multiple
of $\sqrt n$.

* Take **all** descendants $2^j x+c$ through depth
  $J=o(\sqrt n)$, $0\le c\le 2^j$. Identity (2) of BOUNDARIES
  reduces the list to $L=O(1+J)$. With conditional probability
  arbitrarily close to one, one endpoint color has no more
  than $1+\sum_{i=0}^K\binom ji$ sites simultaneously at every
  such j, for a suitable fixed K. The first J digits of the
  persistent bracket are within vanishing total variation of
  the first J digits of the purely atomic law.
* In particular there is a **fixed rational** $r\in[0,1]$,
  dyadic or a dyadic multiple of a third, and $a_0>0$ such that
  $|\theta(x)-r|\le2^{-a_0\sqrt n}$ for $\gg_p2^n/\sqrt n$
  ordinary disagreements in every large octave. Indeed choose an
  atom of positive mass in [BOUNDARIES (1)](BOUNDARIES.md) and
  apply the fixed-a estimate with the error less than half that
  mass, rounding the number of digits up. This conclusion still
  allows each address to differ from r.
* For any fixed $0<\delta<2$, and integers $K_n\to\infty$ and
  $J_n=o(\sqrt n)$ with $K_n\le J_n$, there is a single color
  on **all integers** in the following union, with conditional
  probability tending to one:
  $$
         \bigcup_{K_n\le k\le J_n}
          [3^k x,\ 3^k x+2^{(2-\delta)k}].                       \tag{2}
  $$
  For $\delta<2-\log_2 3$ these intervals contain both
  $3^k x$ and $3^k(x+1)$ and extend past them by an exponentially
  growing factor compared with their separation. One of the
  two opposite anchor colors is thus absent throughout the
  union.

For (2), extend [BOUNDARIES (3)](BOUNDARIES.md) on the lower
side to $0\le c\le 2^{(2-\delta)k}$ with a constant depending
on $\delta$. In the first passage proof take the barrier
$\eta L'$ for the band $L'\le k\le 2L'$, where
$\eta=\min(1/8,\delta/4)$, and the second barrier $\eta L'/2$.
At first passage the initial shift now contributes at most
$$
          2^{(2-\delta)k-t}3^{G(t)-k}\le1 .
$$
Indeed $G(t)\le t/2+\eta L'$ and $t\ge2(k-\eta L')$,
so the exponent in base two is at most $-\delta k+2\eta L'$.
The label count and reversal estimates are unchanged after
adjusting constants. Sum the resulting probabilities over
doubled bands and apply (1). This proves (2).

## 2. Conditional counts and grade fluctuations

Here and below probabilities of prefix events refer to the
common fair binary input. Let $\tau$ be the first joining date
of the anchors, $N_t$ the number of distinct affine labels,
$G_i(t)$ their effective grades and
$$
             Z_t=\max_i|G_i(t)-t/2|,\qquad
             H_t=\sqrt t\,\mathbb E[(N_t-1)\mathbf1_{\tau>t}].
$$
We claim for $t\ge C_0 L$, enlarging $C_0$ if needed,
$$
 \boxed{\quad
   H_t\ll1+L^2/t,\qquad
   \mathbb E[Z_t^2\mathbf1_{\tau>t}]
                 \ll (t+L^2)/\sqrt t .\quad}                      \tag{3}
$$
In particular, at $t\ge L^2$ the number of surviving labels
has bounded conditional expectation given that these two anchors
survive. The bound for their grade spread is at the usual
diffusive scale, with no logarithmic loss.

As in [BOUNDARIES §3](BOUNDARIES.md), sort distinct labels
at $s=\lfloor t/2\rfloor\ge C_0 L$ and pay for adjacent pairs
still separate at t. Use the event $\tau>s$ on the whole sum.
The grade gaps sum to at most $2Z_s$, the residuals up to
$s^{12}$ cost $O(\sqrt{\log s})$ per edge inside the
parentheses of the two-arm estimate, and the remaining
fourth-root costs have expectation $O((L+s)s^{-3})$.
This gives
$$
  H_t\le C\left(\mathbb E[Z_s\mathbf1_{\tau>s}]
             +\sqrt{(\log s)/s}\,H_s+1\right).                    \tag{4}
$$
Here [CUTS (6)][C] is used for the sum of the residual
half-moments.

We prove $H_t\le D(1+L^2/t)$ by induction, with a large absolute
D. The initial range $C_0L\le t\le2C_0L+2$ follows directly
from $\mathbb E(N_t-1)\ll L/\sqrt t$ of [CUTS (6)][C],
choosing D after $C_0$. We give the bound on the first term
of (4) under the induction hypothesis.

For any $C_0L\le v<t$ decompose the time through v by repeated
halving with integer parts until the initial range is reached.
On a resulting interval $[b,b']$, $b'=2b$ or $2b+1$, let W
be the largest absolute centered grade increment among labels
present at b. Each label has fair future bits, so
$$
 \Pr(\tau>v,\ W>u\sqrt b)
  \ll \min\left\{\frac1{\sqrt v},\,
       \frac{D(1+L^2/b)}{\sqrt b} e^{-c u^2}\right\}.
$$
Use $\Pr(\tau>v)\ll1/\sqrt v$ for the first bound, and for
the second take a union on each prefix at b, using
$N_b\le 2(N_b-1)$ when $\tau>b$. Integration in $u^2$ yields
$$
 \|\mathbf1_{\tau>v} W\|_2
   \ll \sqrt b\,v^{-1/4}
       \sqrt{1+\log D+\log(v/b)+\log(1+L^2/v)} .
$$
Indeed integrate the constant bound up to a constant multiple
of the expression under the square root and the exponential
bound afterwards. The initial range costs $O(Lv^{-1/4})$ by
the deterministic grade bound there. Sum the norms using
$\sum_b\sqrt{b/v}\sqrt{1+\log(v/b)}\ll1$. Every final label
has an ancestor in every earlier list, so
$$
 \|\mathbf1_{\tau>v} Z_v\|_2
       \ll v^{-1/4}\big(L+\sqrt v\sqrt{1+\log D}\big).             \tag{5}
$$
Cauchy and the anchor survival bound give
$\mathbb E[Z_s\mathbf1_{\tau>s}]\ll L/\sqrt s+\sqrt{1+\log D}$.
Choose $C_0$ large enough that the coefficient of $H_s$ in
(4) is at most $1/8$. Then choose D sufficiently large to
close (4), since $1+L^2/s\le3(1+L^2/t)$ and
$\sqrt{1+\log D}=o(D)$. This proves the first part of (3),
and (5) gives the second.


## 3. Conditional total variation

Choose $0<\epsilon<1/4$ fixed and $m=\lceil\epsilon n\rceil$,
requiring $L\le\sqrt m$. For the ordinary octave first disclose
the m low bits. These have exactly the fair law. All marks
agree on joined labels, so no pattern separating the anchors
can come from $\tau\le m$.

On the surviving prefixes order the $N_m$ affine labels by
grade, resolving ties deterministically. Remove prefixes with
$Z_m>\sqrt n$ or some absolute residual above $m^{12}$.
The probability removed multiplied by $\sqrt n$ is
$O(\sqrt\epsilon)+o(1)$ by (3) and [CUTS (6)][C]. The expected
grade span removed is also $O(\sqrt\epsilon)+o(1)$ by (3)
and the deterministic span bound $m+L$. In this paragraph
and below the little-oh allows dependence on $\epsilon$ and F.

For each consecutive pair and the end-to-end pair let d
denote the grade gap, g the lower grade. Conditional on the
prefix the probability of oriented opposite colors $(i,1-i)$
is, for either i,
$$
       p(1-p)\operatorname{erf}
          \left(d\sqrt{\frac{\mu}{n-m+\gamma g}}\right)+o(1),
       \qquad\gamma=\log_2 3,\quad \mu=1-\gamma/2.                \tag{6}
$$
This is exactly [CUTS (10)][C] using [AFFINE (1)][A].
In detail the unread ordinary integer runs over an octave of
length $2^{n-m}$. The lower label has slope $3^g$ with
$0\le g\le m+L$, and intercept $3^g r/2^m+B$ with
$0\le r<2^m$, $|B|\le m^{12}$. Reducing that intercept
modulo the slope costs at most polynomially many endpoint
terms. The other offset divided by $3^d$ is at most $2m^{12}$,
and $d\le2\sqrt n$. These meet the uniform sequence hypotheses
there. The finite list size costs only the expected edge count
on the retained prefixes.

Multiply the probabilities by $\sqrt n$ and replace (6) by
$$
                       2\sqrt{\mu/\pi}\,p(1-p)\,d .
$$
The **sum of the expected absolute errors** over the edges
including the end-to-end pair is $O(\sqrt\epsilon)+o(1)$.
Indeed the qualitative error costs
$o(\sqrt n)\mathbb E[(N_m-1)\mathbf1_{\tau>m}]=o(1)$ by
(3), at fixed $\epsilon$. The remaining cost per edge is
$O(\epsilon d+d^2/\sqrt n)$ by the denominator and the
quadratic error in linearizing erf. The consecutive d sum
to the end-to-end gap, at most $2Z_m$. Apply (3) and Cauchy.

As in [CUTS §3][C], the expected number of color changes
along the list minus the probability of an end-to-end color
change therefore costs $O(\sqrt\epsilon)+o(1)$ after scaling.
This difference pays for all lists with two or more changes,
including their edge multiplicities, since for $j\ge2$ one
has $j+1\le3(j-1)$. On a single change the edge and its
ordered colors give the entire pattern. Consequently, in sum
norm on patterns separating the anchors, the scaled law is
approximated to this error by the oriented split measure at m,
with weight $2\sqrt{\mu/\pi}\,p(1-p)$ for each of the two color
orders. The split measure here is **restricted** to separating
the anchors.

For clarity the replacement of this restricted measure by its
infinite-time limit has error $o(1)$ even with the moving list.
Apply the threshold comparison of [CUTS §2][C] conditional on
the ordering at m. Prefixes with $\tau\le m$ give no restricted
mass at any later date. On the rest the expected sum of
downward crossings integrated in height is at most
$$
    C\sqrt{\log m}\,\mathbb E[(N_m-1)\mathbf1_{\tau>m}]
                  +O((L+m)m^{-3})=o(1).
$$
Indeed use [CUTS (8)][C] for the excess of the absolute gap and
the same tail estimate as in (4). At each height with no downward
transition the upward edge, if present, records the correct
split. Otherwise the count of all upward edges plus the one
actual split is at most three times the count of downward
edges. Replacing the positive parts of the oriented gaps by
signed gaps costs at most the same integrated downward charge
again, and the signed gaps have their initial conditional means.
This proves the replacement uniformly through any later finite
date, hence at the limit. Restoring the discarded prefixes at
m costs only the grade span estimate already given.

Finally the scaled probability of opposite anchor colors tends
to $4\sqrt{\mu/\pi}\,p(1-p)h(0,1)>0$ by [POTENTIAL (1)][P].
Normalizing gives upper limiting total variation $O_p(\sqrt
\epsilon)$. Set $\epsilon=a^2$ for the fixed-a statement.
For $L=o(\sqrt n)$ let $\epsilon$ decrease to zero. This
finishes (1).

[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CUTS.md
[A]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/AFFINE.md
[P]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/POTENTIAL.md

