# Separate tests for cycles and escapes on the raw odd clock

**Explore · PROPOSED · written proof for review.** This combines
the record argument in [Raw](Raw.md) with the adaptive drift
bound in [Average](Average.md) and the individual column result
in [Phases](Phases.md). It uses the same fixed-trit mixing
input as those notes. There is one unshifted trit test and
one integer clock index. The lower band uses the terminal
integer in the *weight*, without retaining it as a label.

Let $S,g,B_n$ be the odd map, its gap and its cumulative
clock. Set $\gamma=\log_2 3$, $\chi(x)=(x\bmod3)-1$ and
$$
 H_n(x)=\frac{2^{B_n(x)}S^n x}{3^n}
       =x\prod_{j<n}\left(1+\frac1{3S^j x}\right),
       \qquad u_n=\gamma n+\sqrt n.
$$
With all starts positive and odd, define two statistics on a
single table by
$$
 \begin{aligned}
 E_n&=\sum_{b\le u_n}
       \left[\sum_{x\le2^n,\ B_n(x)=b}\frac{\chi(x)}{H_n(x)}\right]_+,
 \\
 C_n&=\sum_{u_n<b\le7n/4}
       \left[\sum_{x\le2^n,\ B_n(x)=b}\frac{\chi(x)}x\right]_+ .
 \end{aligned}                                                   \tag{82}
$$
Both tests use the same signed trit and no adjacent clock
shift. The square root in the division between bands can be
replaced by any function going to infinity and $o(n)$.

* If there are no escapes, $E_n\to0$. If $M$ is the smallest
  odd escaping start, then
  $$
      \liminf_{N\to\infty}\frac1N\sum_{n=1}^N E_n
                               >\frac{.00025}{H(M)},\qquad
                   H(M)=\lim_n H_n(M)<\infty .                 \tag{83}
  $$
  Either assertion permits nonstandard cycles.
* If there are no nonstandard cycles, $C_n\to0$. If one exists,
  $\liminf_N N^{-1}\sum_{n=1}^N C_n>0$. In fact a single column
  in this band has a positive limit on an arithmetic progression
  of dates, for each nonstandard cycle slope. Either assertion
  permits escapes.

These distinctions do not determine which alternatives occur.
The necessary independent upper bounds are missing.

## 1. Separating the bands

On an escape $H_n(x)$ has a finite limit $H(x)$ by the simple
path estimate of [TritBoundary §3](TritBoundary.md), so
$B_n(x)\le \gamma n+O_x(1)$. On a fixed cyclic component
$B_n(x)=\alpha n+O_x(1)$ with
$\alpha>\gamma$. Here $\alpha=2$ for successes and
$\alpha<1.586$ on any nonstandard cyclic component, by
[Raw §3](Raw.md) and its first-drop check. Thus for fixed
starts the lower band eventually singles out escapes and the
upper band nonstandard cyclic components.

In both bands the sum norm of the signed vectors contributed by
$x\ge X$ is $O((\log X)^{-2})$ for large $X$, uniformly in $n$.
For the upper band use [Raw §4](Raw.md) with its octave exponent
increased to 3. This is just the fixed-trit bound of
[TritMix §§1,3](TritMix.md) before grouping. In the lower band
this remains true with **any** $H_n(x)^{-\sigma}$, $\sigma\ge1$.
Indeed, on an octave $[Y,2Y)$ that can contribute, use
$h=\lfloor(\log_2 Y)/10\rfloor\le n$. The weight is determined
by the retained pair $(S^h x,B_h(x))$ because $S^n x$ and
$B_n(x)$ both are. The weight is bounded by $1/Y$ since
$H_n(x)\ge x$. Thus use the unweighted retained-pair estimate
normalized by $Y$ and multiply each pair by a factor at most
one before summing by the desired clock. Equivalently use the
argument of [Green §4](Green.md) before partial summation.
The restriction $x\le2^n$ only cuts an octave to an interval.

This proves the zero assertions by discarding tails and then
using fixed starts. The positive conclusion for cycles follows
from [Phases (77)](Phases.md) since the indicated clock is in
the upper band eventually. The phase progression has positive
density, giving the asserted lower limit of the averages.

## 2. No affine error in the escape band

Work on the set of escapes and suppose it is nonempty. Take
$1<\sigma<1.01$ near 1. At each date $n$, group by $B_n=b$
with mass $H(x)^{-\sigma}$, now including **all** escaping
starts. Write $m_n(b)$ for this mass and $d_n(b)$ for its
version with multiplier $\chi(x)$. They are summable for fixed
$\sigma>1$. Since
$$
                  H(x)=2^{g(x)}H(Sx)/3,
$$
the inverse formula in [Scalar §1](Scalar.md) has no affine
correction. In particular
$$
             m_{n+1}\le P_n(m_n+[d_n]_+) .
$$
Here $P_n$ sends clock $b$ to $b+a$, choosing the odd or even
conditional geometric law at the label as in Scalar. Its
mixing proportions can vary with both time and label. Indeed
the exact incoming term uses $P_n(w_1m_{1,n}+w_2m_{2,n})$
where $m_{r,n}$ counts residue $r$ and $w_1\le1$, $w_2\le2$.
Since $m_{1,n}+2m_{2,n}=m_n+d_n$, this gives the inequality.

For the orbit of $M$ use records of $1.59 n-B_n(M)$.
As in [Raw §3](Raw.md), the fraction of record dates through
$N$ exceeds $(1.59-1.586)/.59$ and subsequent records always
lie below the line of slope $1.59$ through any hit.
Any walk with the indicated transitions hits an expected
number at most 25 of these records. Indeed apply
[Average §2](Average.md) to the height above this line
after a hit. With probability greater than $1/25$ the walk
stays strictly above it at all subsequent dates. No
homogeneity of the kernels in time is required.

Iterate the inequality, evaluate at the record clocks and sum
as in [Raw §4](Raw.md). This gives
$$
      \frac{.004}{.59} N H(M)^{-\sigma}
            \le25\left(\|m_0\|_1+
                           \sum_{n=0}^{N-1}\|[d_n]_+\|_1\right).
$$
At fixed $\sigma>1$ the signed vectors $d_n$ differ by $o(1)$
in sum norm from the finite lower-band test with weight
$H_n(x)^{-\sigma}$, by domination by $x^{-\sigma}$ and §1.
Take the lower limit in $N$ first. Finally the uniform tail
bound in §1 allows $\sigma\downarrow1$ in the finite vectors,
uniformly in $n$. On a bounded initial interval there is no
difficulty with moving $H_n$ since $t^{-\sigma}\to1/t$
uniformly on $[1,\infty)$. As $.004/(25\cdot.59)>.00025$,
this proves (83).

## 3. A fixed escaping launch visible at its own clock

Write $V_n(b)$ for the signed inner sum of the lower band in
(82), setting it to zero for $b>u_n$. If any escape exists,
there is a **fixed** escaping odd integer $x\equiv2\pmod3$
and a number $\epsilon>0$ such that
$$
                       V_n(B_n(x))>\epsilon
$$
on a set of dates of positive upper natural density.

To see this choose $\delta>0$ below half the lower bound in
(83). By §1 choose a fixed finite cutoff $X$ making the
discarded tail smaller than $\delta$ in sum norm uniformly.
In the retained interval only escapes contribute eventually.
The positive entries from that interval occur only at clocks
of members of the finite set
$A=\{x\le X:\ x\text{ escapes},\ x\equiv2\pmod3\}$.
Thus
$$
             E_n\le\delta+\sum_{x\in A}[V_n(B_n(x))]_+
$$
eventually. At least one of the finitely many terms has a
positive upper time average. All entries are uniformly bounded
by §1, giving the stated positive upper density. Consequently
a pointwise zero upper-average theorem at the clocks of all
fixed odd $x\equiv2\pmod3$ would suffice on the escape side.
It cannot be inferred from the large-octave bound.

For an entirely integer convention in the finite tests one
may take $u_n=\lfloor\gamma n\rfloor+\lfloor\sqrt n\rfloor$.
The first term is the binary length of $3^n$ minus one.
All proofs above are unchanged.

The cycle alternative also gives a fixed witness of residue
2. In [Phases (77)](Phases.md) a positive signed sum at
$(j,b)$ requires some odd $x\equiv2\pmod3$ in that class.
Its own clock equals $\alpha n+b$ on the progression
eventually. In particular if $V_n^*(s)$ denotes the signed
entry from the appropriate band of (82), zero outside both
bands, then ordinary Collatz is equivalent to requiring
$$
  \text{For each fixed odd } x\equiv2\pmod3,\qquad
   \limsup_{N\to\infty}\frac1N
      \sum_{n=1}^N[V_n^*(B_n(x))]_+=0.
$$
Use zero for the finitely many initial dates at which the
bands would overlap or the lower band extends past $7n/4$.
Each success has eventually zero entry at its clock. The
converse uses the two witness arguments above.

## 4. A square test and the order of limits

The positive parts in (82) can also be traded for a square,
retaining both signed bands. Define
$$
       A_n(t)=\sum_s V_n^*(s)\exp(2\pi i t s),\qquad
       Q_n=\int_0^1|A_n(t)|^2\,dt=\sum_s |V_n^*(s)|^2.
$$
This is the average square of a single clock character with a
signed trit at the source. If all starts succeed then
$\sum_s|V_n^*(s)|\to0$ by §1, so $Q_n\to0$.
Any failure implies
$$
             \liminf_{N\to\infty}\frac1N\sum_{n=1}^N Q_n>0.
$$
For cycles use the single column on a progression. On escapes
use the finite set $A$ in §3. The sum of the positive parts
at its clocks has positive lower time average and is at most
$|A|\sqrt{Q_n}$. Apply Cauchy–Schwarz in time.

Since the trit vectors are uniformly bounded in sum norm,
a proof for almost every real $t$ that the time average of
$|A_n(t)|^2$ tends to zero would suffice, by bounded convergence.
Conversely under failure a set of $t$ of positive measure has
positive upper time average. Testing only fixed rational phases
does not by itself justify this exchange of limits. Moving
integer clocks can agree modulo every fixed modulus eventually
without becoming equal.

In (82) and these consequences the cutoff $2^n$ can be reduced
to any $X_n\le2^n$ with $X_n\to\infty$, however slowly. This
follows from the uniform tail estimate in §1 and does not
supply the missing upper on the remaining starts.
