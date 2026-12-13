# Prescribing parity letters in interior windows

**PROPOSED written theorem.** Use the strict inverse cells and
interval counts $B_{n,k}(z,I)$ of [JETS](JETS.md).
We use the progression comparison of [BURN](BURN.md) with
its inputs. A uniform start from a strict cell can have many
fewer than n free binary digits. Nevertheless the relative
probability of prescribed data in a few short windows is
as for a uniformly chosen n-bit word of that grade, even
for windows far from the source.

## 1. Statement

Fix $0<\delta<\eta<2\epsilon<1$. In a word of length n
prescribe some b parity letters, u of them ones. Their
positions are covered by $o(\log n)$ intervals of length
$\le n^\delta$, not meeting the last $\lceil n^\eta\rceil$
positions. The intervals may overlap and their positions
can be chosen arbitrarily. Write $B^*_{n,k}$ for the
normalized count restricted to these letters. Provided
$$
               |k-u-(n-b)/2|\le n^{1-\epsilon},
$$
for every $A>0$ we have, uniformly in targets z, intervals I,
and prescribed data of the indicated sizes,
$$
 \boxed{\displaystyle
   B^*_{n,k}(z,I)=2^{-b}\left(B_{n-b,k-u}(z,I)
                        +O_A(n^{-A}\pi_{n-b}(k-u))\right).}      \tag{1}
$$
Here and below uniformity in $o(\log n)$ intervals means
for any given bound on their number that is $o(\log n)$.
No restriction on the odd count k itself is needed beyond
the displayed hypothesis and integrality in $[0,n]$.

For example take $\beta=11/20$, any $3\nmid z$, and k the
nearest integer to $n/2$. Choose x uniformly in the strict
cell at this grade, disregarding the displacement. For
each $0<\tau<2/3$ one may take windows of length
$n^{2/3-\tau}$ anywhere outside the last $n^{2/3-\tau/2}$
dates, and prescribe **all** their letters. Then
$$
 \boxed{\displaystyle
       \Pr(\text{all prescriptions hold})
        =(1+o(1))\frac{\binom{n-b}{k-u}}{\binom nk}.}             \tag{2}
$$
Indeed take $\delta=2/3-\tau$, $\eta=2/3-\tau/2$,
$\epsilon=1/3$. We have $b=o(n^{2/3})$.
Apply (1) and JETS (2) with a slightly smaller exponent
if necessary. The uniform lower bound
$\Lambda_z(\mathbb R)\gg1$ used in the ratio follows
from [TAO §4](../harmonic/TAO.md) as recalled in
[SHARP (3)](SHARP.md). This argument applies also when
$\beta$ is increased to any fixed value below $\log_3 2$.

For the central k, windows of length $n^{1-\tau}$ outside
the last $n^{1-\tau/2}$ dates are also allowed in (2)
if the prescribed data have $|u-b/2|\le\sqrt n$.
For this use $\delta=1-\tau$, $\eta=1-\tau/2$ and any
$\eta/2<\epsilon<1/2$. Thus the **entire distribution**
on these windows has distance tending to zero in sum norm
from the corresponding hypergeometric word law. Indeed under
that reference law the variance of u is $O(b)=o(n)$
by sampling without replacement. The reference probabilities
of the indicated data therefore sum to $1-o(1)$, and so
do the actual probabilities by the uniform relative error.
By a hypergeometric word law we mean the marginal of the
uniform word of grade k including the order of the selected
letters. Nothing here asserts such independence at the
terminal dates, where strictness itself constrains the bits.

## 2. Hiding the long prefix in a small trit modulus

We prove a uniform estimate on a frequency circle before
extracting grades. Use $\widetilde g_t$,
$w=r e^{iv}$ and $\lambda(r)$ from BURN, with
$|r-1|\le 8n^{-\epsilon}$, $t\le n$. For a prescription P
write
$$
    Z(P;w)=\frac{w^{u(P)}}{(1+r)^{b(P)}},\qquad
                   p(P)=|Z(P;w)|.
$$
Thus $p(P)\ge 3^{-b(P)}$ for large n. Use the superscript
P for restricting to this pattern. The goal at $t=n$ is
$$
 \widetilde g_t^P(w;z,I)=
       Z(P;w)\widetilde g_{t-b(P)}(w;z,I)
                          +O_A(n^{-A}p(P)).                      \tag{3}
$$

Choose $\delta<\rho<\eta$ and put
$D=\lfloor n^\rho\rfloor$, $K=\lfloor D/8\rfloor$.
All together the number of marked positions is $o(D)$.
We first record that for any $0\le s\le n$,
$$
  \widetilde g_s(w;y,\mathbb R)
                  =G_s(y)+O_N(n^{-N}),\qquad
         G_s(y+3^K)=G_s(y),\qquad \|G_s\|_\infty\ll1              \tag{4}
$$
for arbitrary fixed N. Each $G_s$ may depend on the
frequency and n. For $s\le K$ the function itself has
this period. In fact every inverse path of length s is
legal or illegal according to at most s trits of y.
Each even inverse is a doubling and each odd inverse a
division of $2y-1$ by three when integral. Integrality
always gives a positive odd predecessor. The strict
condition and weight depend only on the parity word.
For $s>K$ use (6) in BURN with $e=K$ (choose its $\xi$
less than $\rho$). This replaces $\widetilde g_s$ by a
scalar times $\widetilde g_K$, with absolute scalar at
most one. The norm bound follows from JETS (11) by
positivity.

## 3. Arranging the windows

Choose a large fixed constant C to be specified in §4.
We repackage the original intervals as disjoint windows
of h consecutive dates, each spanning the prescribed
positions it contains. In particular a window need not
be completely prescribed. Use dates starting with zero
and half-open intervals. Between each window of length h
and the next leave at least $2C(h+D)$ unmarked dates,
and require this also after the final window.

To do this first merge overlaps, remove empty windows and
trim unmarked ends. Scan left to right, merging the
next window into the current one whenever the following
gap is smaller than $2C(h+D)$. This increases $h+D$ to
at most $(2C+1)(h+D)$ plus the length of the next original
window. The sum of the original lengths is $o(D)$.
Consequently every resulting window has length at most
$D(2C+3)^{o(\log n)}=n^{\rho+o(1)}$. This also ensures
the terminal gap since $\rho<\eta$. Use these windows
unchanged on every shorter prefix considered below,
when retaining its earlier prescriptions.

Prove (3) by induction on the number of windows. The
induction allows any $t\le n$ for which the final gap is
at least $C(h+D)$, with h the length of the last window.
All intervening gaps still have the factor $2C$.
Bounds in (4) and BURN use the original n as their scale.
In particular for any fixed N, BURN (5) applies to a
pattern in the first $h+2D$ bits and an odd modulus
$\le 3^{2D}$ if the available length is at least
$C(h+D)$ and $h\le n^{\rho+o(1)}$. Indeed choose L
a sufficiently large fixed multiple of $h+D$ for its
$\delta_N$, and then C sufficiently large so $2L$ fits.
We have $|r-1|\sqrt L=o(1)$ since $\rho<2\epsilon$.

## 4. Removing the last window

Let the last window be $[a,a+h)$ with prescription B,
and let P denote the earlier prescription only. Put
$b=b(B)$, $b_0=b(P)$. Let E bound the normalized error
in (3) for the earlier windows on all shorter lengths
with the required gap. For no earlier windows use $E=0$.
We show that the normalized error with the new window
is at most
$$
                           C_0(E+n^{-N})                          \tag{5}
$$
for a constant $C_0$ independent of the number of windows.
Here the normalization is by $p(P)p(B)$.
If $a<D$ there are no earlier windows, and the assertion
is BURN (5) with no periodic mark. Assume henceforth
$a\ge D$.

Cut at the last strict boundary no later than
$L_0=a-\lfloor D/2\rfloor$ from the source, and the
first boundary after it, as in
[JETS (14)](JETS.md). Write s for the prefix length to
the first cut, d for the length of the next primitive and
$T=t-s-d$ for the length remaining. For comparison use
the same split at length $t-b$, dropping the B prescriptions
and retaining P. Terms with $d>D/4$ cost
$O(n^2 e^{-cD})$ on both sides by JETS (7), (11), using
positivity and dropping all marks, whether or not the
cut crosses any of them. They are negligible even after
division by $p(P)p(B)\ge3^{-o(D)}$.

For $d\le D/4$ we have $s\ge a-D$ and $s+d<a$ for
large n. All of P lies in the prefix of length s, with
the required terminal gap for induction by §3. The middle
primitive has no prescriptions, and B lies in the first
$h+D$ bits of the suffix. The comparable suffix of length
$T-b$ is present in the other decomposition since
$t-(a+h)\ge C(h+D)$. In particular the short-d pairs of
cut indices s,d are identical in the two expansions.

At each such pair we may test the final displacement
using the suffix alone. The preceding portion is strict
and its displacement is in $[0,C_\beta]$, so at each
suffix grade j this changes membership only in endpoint
bands of width $C_\beta/R(T,j)$. The number of affected
integer starts of that suffix per grade is $O_\beta(1)$.
The total error is $O(e^{-c T})$, since
$R(T,j)\ge e^{\gamma T}$ on strict words, the tilt
cost is $e^{o(T)}$, and all earlier weights in absolute
value are bounded in sum by the unmarked positive operators
of JETS (7), (11). The same argument works with $T-b$.
These errors over all pairs are negligible even with the
normalization in (5).

Thus the contribution at this pair to the marked expression
is $\widetilde g_T^{F,B}(w;z,I)$ as in BURN, with the
positions of B shifted to the start coordinate of the
suffix. Here F, evaluated at the input y of this suffix,
is
$$
                F(y)=(\widetilde{\mathcal P}_d
                             \widetilde g_s^P)(y,\mathbb R),
$$
with the primitive operator from JETS in the circle
normalization. In the comparison expression the contribution
is $\widetilde g_{T-b}^{F}(w;z,I)$ with the **same** F.
These formulas are linear in F, without a periodicity
assumption so far. Induction at length s and (4) give
$$
 \begin{split}
     F(y)&=F_0(y)+O\big(e^{-c d}p(P)(E+n^{-N})\big),\\
     F_0(y)&=Z(P;w)(\widetilde{\mathcal P}_d G_{s-b_0})(y),
         \qquad \|F_0\|_\infty\ll e^{-c d}p(P).
 \end{split}
$$
For the last operator use no displacement test. This
function has period $3^{K+d}$ since the d inverse steps
cost at most d trits in addition to K. The cost of
replacing F by $F_0$ in the marked suffix sum is
$O(e^{-c d}p(P)p(B)(E+n^{-N}))$: for the absolute mass
apply BURN (5) to the B prescription alone at $w=r$.
For the comparison expression multiply it by $Z(B;w)$
and use the unmarked positive bound, at the same cost.

Finally BURN (5) for $F_0$ divided by its norm shows that
the two remaining expressions agree up to
$O_N(n^{-N}e^{-c d}p(P)p(B))$. Indeed the mean of $F_0$
multiplies $Z(B;w)\widetilde g_{T-b}$ in both.
There are at most d choices of s for fixed d by
$s\le L_0<s+d$. Summing the errors with
$\sum d e^{-cd}<\infty$ proves
$$
 \widetilde g_t^{P\cup B}
    = Z(B;w)\widetilde g_{t-b}^P
                 +O_N\big(p(P)p(B)(E+n^{-N})\big).
$$
Induction at length $t-b$ still has the required gap
after P and proves (5).

Iterating (5) over $o(\log n)$ windows costs a factor
$n^{o(1)}$. Taking $N>A+2$ proves (3). All constants C
in the construction are fixed after choosing N. At $t=n$
take $r=(k-u)/(n-b-k+u)$ with b,u now the full totals.
This satisfies the radius bound by §1. Integrating (3)
against $e^{-ikv}$ gives the factor $2^{-b}$ on the main
coefficient, since $\lambda(r)/(1+r)=1/2$. The error
after division by $2^{-b}$ costs the additional factor
$\lambda(r)^{n-b}r^{-(k-u)}\asymp\sqrt n\,\pi_{n-b}(k-u)$
by Stirling. Increase A in (3) to absorb it. This proves (1).
