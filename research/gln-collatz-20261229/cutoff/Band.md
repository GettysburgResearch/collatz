# A quantitative decorrelation estimate on one level of trits

**Explore · PROPOSED · source-qualified.** We prove the local input
to [Angular](Angular.md). This is the ternary counterpart of the
real scaling argument of [PR 248, Angular §§1–2][ang]. Use its
single-pair bound (3), with the inputs there, and the **block
estimate (5)** of §1.1 for two surviving pairs. We spell out
the change of alignment. The other new step is finite averaging
over slopes and translations on one block of trits.

## 1. The band

Use $T(2x)=x$, $T(2x+1)=3x+2$ by parity on positive rationals
of odd denominator. Count odd departures by $Q_t$. For positive
p let $A_n(p)$ be the odd integer obtained from $p/3^n$ after
n odd departures, removing initial and final powers of two.
Thus we start by removing initial twos and make n odd returns.
This convention uses all n departures even if fractions simplify.
Let $b$ be any function on positive odd integers of modulus
at most one. For a ternary unit z write $[z]_n$ for its least
positive representative modulo $3^n$. Define
$$
 F_n(z)=b(A_n([z]_n)),\qquad Rg(z)=g(2^{-1}z).
$$
On ternary units use probability Haar. Let $E_m$ project to
the first m trits and $\Delta_m=E_m-E_{m-1}$ for $m\ge2$.
Fix
$$
 \delta=1/1000,\quad \eta=.024,\quad r=\lceil m^\delta\rceil,
 \quad V_m=\Delta_m F_{m+r},\quad c_s=\langle V_m,R^s V_m\rangle.
$$
We claim uniformly in b, with fixed factors allowed in the range,
$$
 \begin{split}
 c_0&\ll m^{-1/2+2\delta},\\
 \frac1K\sum_{K\le s<2K}|c_s|
    &\ll \frac{m^{-\eta}}{\sqrt m\min(K,\sqrt m)}
          \qquad(m^{1/8}\le K\le m^{3/4}).
 \end{split}                                                      \tag{B1}
$$
Only actual equalities of two states **and their grades** are
used to force equal b. At any clock below m there are enough
unused odd steps in common to give the same final integer.

## 2. The two blocks

Let $B=\lfloor(\log_3 m)/16\rfloor$, $D=3^B$,
$L=3^{m-B}$ and $J=3^{B+r}$. Take $1\le v<L$ prime to three.
The level-m inputs above v are $v+Ld$, $0\le d<D$. To form
$E_m F_{m+r}$ average over the additional lifts, so that the
family of actual rational starts is
$$
      x+(d+Di)/J,\quad x=v/3^{m+r},\quad
               0\le d<D,\quad 0\le i<3^r .
$$
For the second block let $a=\lfloor2^s v/L\rfloor$ and
$v'=2^s v-aL$. The lower point is $y=2^s x-a/J$, and
the d-index for the second block is $2^s d+a\bmod D$.
The higher lifts are averaged separately. Since R is unitary,
taking $2^s$ in place of $2^{-s}$ conjugates the correlation.

Let $\partial$ subtract the average of the three lifts modulo
$D/3$ in a function on $\mathbb Z/D$. Thus $\partial$ is exactly
$\Delta_m$ within either block. It retains only the additive
frequencies prime to three. For any fixed functions U,V of
modulus at most one, if c is uniform modulo D then
$$
 \frac1K\sum_{K\le s<2K}\mathbb E_c
 \left|\mathbb E_d\ \partial U(d)
      \overline{\partial V(2^s d+c)}\right|
                         \ll D^{-1/2}.                            \tag{B2}
$$
In fact square inside the averages. By orthogonality in c the
answer is a sum of products of squared Fourier coefficients
with one frequency obtained from the other by multiplication
by $2^s$ or its inverse. On units each has occupancy $O(1/D)$
since 2 generates the group and $K\gg D$. Parseval followed by
Cauchy–Schwarz proves the bound.

## 3. Compressing the lists

For all tests through $s+\lfloor m/2\rfloor$ binary digits
we can work with an independent uniform integer $0\le a<2^s$
and a binary Haar x in $y=2^s x-a/J$. Indeed at each a the
interval for v has length $L/2^s$. Testing v prime to three
and prescribing x through the required bits has rounding error
$O(1)$ in each count by coprimality. Thus the total variation
error is $O(2^{2s+m/2}/L)$, exponentially small. This comparison
will be applied to survival tests and lists of classes, never to
a terminal label on the original rationals.

Let $h=\lceil C(r+B+\log m)\rceil$ for a sufficiently large
absolute C. Record x and y modulo $2^h$ and $a\bmod D$.
Except for total variation error $O(D2^{h-s})$ they are independent
uniform variables: $y\equiv-a/J\bmod2^h$. Conditional on the two
low-bit records **alone**, the remaining bits of x and the bits
of y from h through $s-1$ are independent fair bits. In the
latter assertion adding the record modulo D requires care.
When the latter record is imposed we may still use y through
$\lfloor s/2\rfloor$ with error $O(D2^{\lfloor s/2\rfloor-s})$,
by the same counting. A probability estimate using *all* s bits
of y can instead lose a factor $O(D)$ when needed below.

In either family start J arms with offsets $j/J$ for $0\le j<J$.
After t bits of the base input, each current state in terms of
the common unread z is $3^g z+c$ with grade $g=Q_t$.
Write $\beta$ for the already read low residue divided by $2^t$.
The residual $E=c-3^g\beta$ has initial value $j/J$ and evolves
by $E\mapsto L_e(E)$ according to that arm's parity e. This bit
is fair given the read bits since the remaining slope is odd.
When $g\ge B+r$, c is integral by the affine formula. Equal
expressions are kept just once.

At half of h all the intercepts are integral except with probability
$O(m^{-20})$, by a binomial lower tail and a union over J,
choosing C large. On this success event the expected number of
distinct expressions at time h, counting zero on the exceptional
event, is $O(h)$. Here are details. Use the weight
$1+\sqrt{|E|}$ per distinct expression. Its conditional expected
next value is at most $2+\rho\sqrt{|E|}$ with
$\rho=(1+\sqrt3)/(2\sqrt2)<1$. For a large enough fixed cutoff
on $|E|$ this contracts by a factor less than one above the cutoff.
Below it there are only $O(h)$ expressions, by integer spacing
at each grade. Identifications only reduce the total weight.
At the halfway point the unconditional expected total is $O(J)$
by summing the contraction estimate on single arms. Iteration
up to h gives the bound after taking C large. Also every
residual at h is bounded deterministically by $\exp(O(h))$.
The classes at h depend only on the corresponding h-bit record.

For any two classes the single-pair probability of surviving
another $m/3$ steps without merging is $O(h/\sqrt m)$ by
[Angular (3)][ang]. Indeed the initial grade gap is at most h,
and the displacement after taking the lower arm as input is
at most $(1+3^h)\exp(O(h))$ by the common residual center.
Taking pairs with the class containing offset zero and using
the expected list size, we get $O(h^2/\sqrt m)$ for any
disagreement in one block. Since a constant list gives zero
after $\partial$, this proves the first part of (B1).

## 4. Two pairs after the shift

For each list choose any one of its classes and the zero-offset
class at h, on the successful h-bit records. Given the three
records, simultaneous survival of the pairs up to date
$\lfloor m/3\rfloor$ in each family has probability at most
$$
              \ll_\epsilon\frac{h^2 m^\epsilon}
                                {\sqrt m\min(s,\sqrt m)} .       \tag{B3}
$$
This adapts [Angular §1.2][ang]. We give the timing and conditioning
details to clarify what is imported.

Advance the y pair alone to date $s+h$. Its survival already
through $\lfloor s/2\rfloor$ costs $O(h/\sqrt s)$ by §3 and
the single-pair bound. After revealing a and the first h bits of
x, both pairs at respective dates h and $s+h$ use the same
fresh unread variable, since a change by $2^h z$ in x changes
y by $2^{s+h}z$. Intercepts relative to z are integral: the
grade clears J and the affine formula has no binary denominator
remaining by the parity rule. Within each pair one may choose
its own common residual center. For y the center is
$(2^s[x]_{2^h}-a/J)/2^{s+h}$, using the least **nonnegative**
binary residue here. Thus the residual itself still follows the
same recursion. Require both pairs to survive another s dates.
The x pair alone costs $O(h/\sqrt s)$ conditional on this prefix.
The two necessary tests therefore cost $O(h^2/s)$ in total.

We record bounds on the configurations **without** conditioning on
survival. During the $s-h$ unrecorded y bits before date s the
usual fair-bit bounds apply, losing $O(D)$ in probabilities
to impose $a\bmod D$. The last h bits before date $s+h$
cost at most h changes of a grade and a factor $\exp(O(h))$
in the bound for residuals plus one. Thus at alignment each
y grade is $s/2+O(h+\sqrt s\log m)$ and each residual is
$\exp(O(h))$ or smaller, except for probability $O(m^{-10})$
given the records, by binomial tails and the square-root moment
bound. For the next s common bits, and through at most $m/5$
additional dates, marginal grade errors over t common bits
are $O(\sqrt t\log m)$ simultaneously by the union bound.
After the initial s common bits the residuals are bounded by a
fixed power of m throughout, using square-root contraction,
$s\gg h$ and a union bound. All these exceptional probabilities
can be made $O(m^{-10})$. Hence, through
$u_0=\min(m/20,s^2/(\log m)^4)$ common bits, cross-pair gaps
are at least $s/4$ for large m.

We recall the precise input [Angular (5)][ang]. Use
$D_i=1+a_i/\sqrt u$ at common time u for the two within-pair
grade gaps $a_i$. For fixed $\xi>0$ take a sufficiently large
fixed integer L. At each eligible prefix with polynomially
bounded residuals, grades $O(m)$ and cross gaps $\gg s$,
$m^{1/8}\ll u\le u_0$, the conditional expectation of the
product of the new $D_i$ at time Lu, times the indicator of
joint survival, is at most $L^{-1+\xi}D_1 D_2$. Its argument
uses the common unread variable and the grade separations
across the two pairs. Only within a pair is a common center
needed for a displacement bound. Equivalently take the center
to be the two respective values in the residual update of §3.
No cross-pair displacement bound enters the block estimate:
the cross terms in [Angular §1.1][ang] use the nonzero grade
gaps and integer affine intercepts.

At common time s the product is $O(\log^2 m)$ on the good
prefixes. Apply the input at scales $s,Ls,\ldots$ up to the
largest scale $u_*\le u_0$, stopping the iteration **at** $u_*$.
At each start retain only prefix bounds at that time, charging
discarded paths to the exceptional probability above. The final
product expectation restricted to joint survival is
$O((h^2/s)\log^2 m\,(s/u_*)^{1-\xi})$. More than $m/6$ dates
remain for x. Requiring survival there costs at most
$O(D_1\sqrt{u_*/m})$ using the current prefix. This proves
(B3) by taking $\xi<\epsilon/2$ and absorbing logarithms.

## 5. Removing all terminal colors

For an h-class C in one family set
$$
               U_C(d)=3^{-r}\#\{i:d+Di\in C\}.
$$
Use $V_E$ for the analogous function in the other family.
On the **actual** input residues all members of a class have
the same eventual mark b by the common affine expression.
Subtract the mark of the zero-offset class within each family
before applying $\partial$. A class contributes nothing if it
has joined that reference by date $\lfloor m/3\rfloor$. Thus
the absolute value of the correlation within the block is at most
$$
 4\sum_{C,E} 1_{\{\text{both pairs survive}\}}
 \left|\mathbb E_d\ \partial U_C(d)
              \overline{\partial V_E(2^s d+a)}\right| .           \tag{B4}
$$
In particular the absolute value is taken **after** the
d-average. The entire majorant is a test of the short binary
prefixes and of a, so §3 applies. Even the trivial cost $O(J^2)$
preserves exponential smallness of the rounding error.
Exceptional h-bit records are charged directly using bounded
correlation.

Given the records apply (B3) to each term in (B4). The
remaining two class lists depend only on the respective
binary records. Their joint law can now be taken independent
of $a\bmod D$, and independent of s over the dyadic range,
by §3. The error is negligible even with the factor $J^2$.
Using (B2) and the $O(h^2)$ expected product of the list sizes
gives the bound
$$
       \ll_\epsilon
       \frac{h^4 m^\epsilon D^{-1/2}}
                           {\sqrt m\min(K,\sqrt m)} + O(m^{-9}).
$$
Taking $\epsilon=1/1000$ gives (B1), since
$4\delta+\epsilon-1/32<-.024$.

[ang]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/ANGULAR.md
