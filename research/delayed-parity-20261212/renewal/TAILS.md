# Gaussian tails through linear deviations in strict inverse counts

**PROPOSED written theorem.** For the shortcut $T(2v)=v$,
$T(2v+1)=3v+2$ write $q_i$ for the odd count in i steps.
Fix $1/2<\beta<\log_3 2$ and let $D_i=\beta i-q_i$,
$R(t,k)=2^t3^{-k}$, $\gamma=\log2-\beta\log3$.
As in [MOMENTS](MOMENTS.md) use the strict cells
$$
    A_z(t,k)=\{x\ge1:T^t x=z,\ q_t(x)=k,\
                        D_i<D_t\ \text{for }0\le i<t\},
 \qquad a_t^z(k)=\frac{\#A_z(t,k)}{R(t,k)} .
$$
The measure $B_{t,k}^z$ has weight $1/R(t,k)$ at each
displacement $z-x/R(t,k)$ for $x\in A_z(t,k)$.
All these measures are supported on $[0,C_\beta]$
by summing the odd shifts on suffixes. Their row sums
converge weakly to $\Lambda_z$, as in MOMENTS. This note
uses [TAO (1)](../harmonic/TAO.md), via
[INTERVALS](INTERVALS.md), with its input Tao's Proposition 7.3.

## 1. The bound and the reason for recutting

Uniformly in positive z, $t\ge1$ and $A\ge0$,
$$
 \boxed{\displaystyle
   \sum_{|k-t/2|\ge A\sqrt t} a_t^z(k) \ll e^{-c A^2},
   \qquad
   a_t^z(k)\ll \frac1{\sqrt t}e^{-c'(k-t/2)^2/t}.}                \tag{1}
$$
The rapid decay of the signed trit errors gives control by
a Gaussian plus a term smaller than every inverse polynomial.
By itself this leaves open deviations larger than a multiple
of $\sqrt{t\log t}$. We handle that range by looking for
an earlier strict record in a small initial fraction of the
word. Ordinary binary counting sees this entire initial part.
At a successful cut, both pieces are strict, so the total cost
of lifting a shorter suffix back to the original row is bounded
for each cut date. The polynomial cost of the possible dates
can be absorbed because the remaining deviation in standard
deviation units increases by a fixed factor.

## 2. The initial estimates

Let $P_t(A)$ denote the supremum over z of the left sum
in (1). Uniform boundedness $P_t(0)\ll1$ follows from
[INTERVALS (4)](INTERVALS.md) with the full interval.
For each fixed N, also
$$
 P_t(A)\ll_N e^{-c_1A^2}+t^{-N},\qquad
 a_t^z(k)\ll_N t^{-1/2}e^{-c_1 A^2}+t^{-N}
 \quad\big(A=|k-t/2|/\sqrt t\ \text{in the second}\big).           \tag{2}
$$
Indeed the recurrence majorizes the row by a fair binomial
from time zero, and binomials injected at dates j with total
coefficients $O_M((1+j)^{-M})$ for arbitrary M. At $j\le\sqrt t$
each injected grade differs from $j/2$ by at most $\sqrt t$.
The ordinary binomial tail and point bounds give the displayed
exponentials after decreasing $c_1>0$. The later injections
have total mass $O_N(t^{-N})$.

## 3. A recursive estimate on the far tail

Fix a small $\lambda>0$ with $\lambda\log 2<\gamma/2$ and
set $l=\lfloor\lambda t\rfloor$. Put $\epsilon=\lambda/20$.
At large t call the first l bits good if

* the first maximum m of $D_i$ on $0\le i\le l$ occurs
  in $[l/2,l]$, and
* $|q_i-i/2|\le\epsilon A\sqrt t$ for every $i\le l$.

Under uniform sampling modulo $2^l$ the parity word is fair.
The first test fails with probability $O(t e^{-c_2t})$,
since then $D_l-D_i\le0$ for some $i\le l/2$, contrary to
the positive drift except on a binomial tail. The second
fails with probability $O(t e^{-c_2 A^2})$ by a union bound
on binomial tails. Assume $A\le\sqrt t/2$, since larger
values give zero mass. On any grade k of interest,
$R=R(t,k)\ge e^{\gamma t}$ and all starts lie in an
interval of length $C_\beta R$. Thus the count divided
by R on bad words, summed over k, is
$O(t^2 e^{-c_3 A^2})$ by complete periods and the bound
$2^l/R\le e^{-\gamma t/2}$.

For a good word at $|k-t/2|\ge A\sqrt t$ let $w=T^m x$.
The initial segment is strict at w by the first maximum,
and the length $s=t-m$ suffix is strict at z. Its grade
$k'=k-q_m$ satisfies
$$
        |k'-s/2|\ge(1-\epsilon)A\sqrt t
                         \ge (1+\rho)A\sqrt s
$$
for a fixed $\rho>0$ and all large t, since
$m\ge l/2\ge\lambda t/3$. The normalization $1/R$
factors. For each fixed w and m we may include the whole
strict row entering w, at cost $\sum_h a_m^w(h)\ll1$.
Consequently
$$
 P_t(A)\le C t^2 e^{-c_3 A^2}
       + C\sum_{l/2\le m\le l}P_{t-m}((1+\rho)A).                 \tag{3}
$$

Choose $0<c<\min(c_1,c_3)/2$. Above $A^2\ge C_0\log t$
with $C_0$ large enough, the first term in (3) is at most
$\tfrac12 e^{-c A^2}$, and
$Ct\exp(-c((1+\rho)^2-1)A^2)\le1/2$.
For $A^2\le C_0\log t$ use (2) with $N>c C_0$.
Induction on t now gives $P_t(A)\le C' e^{-c A^2}$,
including bounded t by enlarging $C'$. For the point
bound use this tail above $A^2\ge c^{-1}\log t$
and (2) below, decreasing the exponent constant.
This proves (1).

## 4. A distributional bound for small intervals

For $0<\delta\le1/2$ put $L=\log(2/\delta)$ and
$I_\delta(b)=[b-\delta,b+\delta]$. Uniformly in $z\ge1$
and $A\ge1$,
$$
 \begin{split}
    \sup_b\Lambda_z(I_\delta(b))&\ll\delta L,\\
    \Lambda_z\{b:\Lambda_z(I_\delta(b))\ge A\delta\sqrt L\}
                 &\ll e^{-c_4 A^2}.                              \tag{4}
 \end{split}
$$
The same bounds hold for $\sqrt t B_{t,k}^z$ at
$t\ge C L$. To see this, take $t_0=\lceil C_5 L\rceil$
as in [MOMENTS §1](MOMENTS.md). For every interval J of length
$3\delta$, the upper recurrence [INTERVALS (4)](INTERVALS.md)
gives, with $\mu=\Lambda_z$ or $\sqrt t B_{t,k}^z$,
$$
    \mu(J)\ll \sum_h B_{t_0,h}^z(J) + \delta .                    \tag{5}
$$
Indeed the errors from $t_0$ onward have this bound after
increasing $C_5$, also in the single-grade version by
binomial smoothing for $t\ge2t_0$. For the limiting measure
one may first take open slightly enlarged intervals and then
use continuity from above. Each term on the right of the
sum is $O(\delta)$ by integer counting.

The first bound follows at once. For the second, partition
the line into cells of length $\delta$ and enlarge each
threefold, using closed triples J. If a cell contains a
tested point b then $\mu(J)\ge A\delta\sqrt L$.
In (5) the grades $|h-t_0/2|\le c_6 A\sqrt{t_0}$ contribute
at most half this threshold, including the final error,
on choosing $c_6$ small and taking A above an absolute
constant. Thus $\mu(J)$ is at most a fixed multiple of the
outer-grade mass on J. Sum over these marked cells and use
bounded overlap and (1). The bounded A case follows by the
total mass bound. This proves (4).
