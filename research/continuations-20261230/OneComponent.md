# A pointwise alternative for escape using every incoming clock

**PROPOSED.** This note combines the smaller-visitor test with
the multiplicative coordinate on an escaping component. Sections
1–4 are elementary. Section 5 also uses the draft analytic results
cited in [FinitePatterns](FinitePatterns.md). No existence of an
escape is assumed outside the stated implications.

Use $T(2n)=n,\ T(2n+1)=3n+2$ and write $Q_t$ for the odd count.
Let $H_*(a)>t$ mean that **no** positive $b<a$ reaches $T^t(a)$,
even with unlimited incoming time. This is exactly $H_1(a)>t$
in [Roots](Roots.md), including the requirement at date zero.
For a fixed ordinary $x>0$, $t\ge0$ and $R\ge0$ let
$$
 P_{t,R}(x)=\lim_{n\to\infty}
 \Pr_{2^n\le a<2^{n+1}}
  \left(H_*(a)>t\ \middle|\ a\equiv x\bmod 2^t3^R\right).
$$
The limit exists. Fixing $t$ before taking the limit is essential.

**Alternative.** Exactly one of the following holds.

* Every positive trajectory eventually repeats. For each $x$ some
  finite $t$ gives $P_{t,R}(x)=0$ for every $R$. In fact all
  sufficiently large lifts in that binary class lose.
* There is an escaping component. In **each** escaping component
  there is a unique positive integer $x$ such that
  $$
       \sum_{R\ge1}\sup_{t\ge0}(1-P_{t,R}(x))<\infty .
       \tag{1}
  $$
  In particular $\lim_{R\to\infty}\inf_{t\ge0}P_{t,R}(x)=1$.
  All other integers in that component lose at a finite date in
  a whole ternary neighborhood.

The same result holds if one prescribes the next $o(n)$ binary
digits after the first $t$, in any prescribed way. These are
statements about **ordinary integer frequencies**. Section 3 also
gives a single ternary probability space on which the losses over
all $t$ can be taken in union before the bound. A possible
nontrivial finite cycle belongs on the first side if there are no
escapes. The test specifically separates escape from repetition.

## 1. A unique representative of each escaping component

An escaping trajectory has no repetitions and tends to infinity.
On any such component define
$$
 W(s)=s\prod_{j\ge0,\ T^j s\ {\rm odd}}(1+1/(3T^j s)).
$$
The product converges and $s\le W(s)\le C s$ with one absolute
constant $C$ by [the single-orbit bound](FinitePatterns.md#1-a-bounded-error-from-the-smaller-visitor-argument).
It satisfies
$$
 W(T^t s)=g_t(s)W(s),\qquad g_t(s)=3^{Q_t(s)}2^{-t}.
$$
Choose $x$ minimizing $W$ on the whole component, breaking ties
by taking the **smallest ordinary integer**. A minimum exists
since $W(s)\ge s$. This may differ from the ordinary component
minimum. If $y=T^t x$ and $T^l s=y$, then
$$
 \frac{g_l(s)}{g_t(x)}=\frac{W(x)}{W(s)}\le1.
 \tag{2}
$$
At equal gain, $s\ge x$. In particular $g_t(x)>1$ for $t>0$
by taking the empty incoming word and using unique factorization.

## 2. The limiting comparison at a single date

Write $y=T^t x$ and $g=g_t(x)$. In the formulas for the binary
class of $x$, take a ternary variable $V$ Haar-uniform on
$x+3^R\mathbb Z_3$. The formal target is $y+g(V-x)$. For each
candidate incoming word with gain $g'=3^{r'}2^{-l}$ and additive
constant $c'$, test legality by the usual residue modulo $3^{r'}$
at the target. Charge a loss if it is legal and
$$
 g'>g,\qquad\text{or}\qquad g'=g\ \text{ and }\ c'>y-gx .
 \tag{3}
$$
Then $P_{t,R}(x)$ is exactly the probability of no loss. Indeed at
an ordinary large lift $a$ the competing source would be
$(y+g(a-x)-c')/g'$. For fixed words positivity and the comparison
are exactly as stated once $a$ is large. Integrality ensures all
the parity tests by inversion. For any fixed cutoff the formula
follows by CRT.

Here are details for unlimited incoming clocks and varying extra
binary digits. Put $X=2^n$, truncate incoming lengths at
$J=\lfloor3n/8\rfloor$ and take $t$ fixed. For large $n$ the
comparison (3) is simultaneous through $J$ by the slope and
intercept bounds in [Roots §2](Roots.md). All tests depend only on
the ternary digits up to $J$, with negligible rounding error
because the sampled progression has $2^{n-o(n)}$ points and
$3^J=2^{(3\log_2 3/8+o(1))n}$. If an omitted competitor exists,
the target lies in the orbit union of
$T^J([1,2X]\cap\mathbb N)$ below $O_t(X)$. The third estimate of
Roots §2 bounds the number of such targets by
$O_t(X^{0.99})$. Here the target map on the single prescribed
binary class is injective, so no multiplicity estimate is needed.
This error divided by the sample size tends to zero. The finite
ternary tests decrease to the no-loss event. The argument is
uniform over all choices of the additional $o(n)$ bits.

If $x$ eventually repeats, choose $t$ so that $T^t x=T^l x$
with $l<t$. The intervening positive cycle has gain strictly
less than one since its affine correction is positive. The
shorter word starting at $x$ thus has greater gain. Its legality
extends throughout the binary class because $Q_l(x)\le Q_t(x)$.
This proves the finite loss assertion. In an escaping component a
nonchosen $x$ loses by the same comparison with the chosen
representative at a common site. In this case one may need
$R\ge\max(0,r'-Q_t(x))$ to keep the competing word legal. At a
gain tie the smaller representative wins by the intercept in (3).

## 3. One bound for all future dates

Now take the chosen $x$ in an escaping component $\mathcal C$.
For each $s\in\mathcal C$ define
$$
 d(s)=Q_l(s)-Q_t(x),\qquad b(s)=l-t,\qquad T^l s=T^t x .
$$
These integers are independent of which common site is used.
There are no cycles and the trajectories agree thereafter.

At date $t$, put $q=Q_t(x)$ and $V=x+3^R Z$. Every incoming
word with at most $q+R$ odd letters legal at the formal target is
also legal at $y=T^t x$. Inverting at this **positive integer**
always gives a positive integer, since the odd inverse
$(2y-1)/3$ is positive whenever integral. Such a word cannot
win (3) by (2) and the tie choice.

For any longer competitor, read its inverse steps only through
the $(q+R)$-th odd inverse, with $R\ge1$. At the genuine target
this prefix ends at a positive odd source $s$ with $d(s)=R$.
At the formal target the same prefix ends at
$$
                s+2^{b(s)}Z .
$$
This follows by dividing the displacement $g\,3^R Z$ by the
prefix gain. Its normalized gain relative to the native word is
$W(x)/W(s)$. **Neither quantity depends on the meeting date.**
Thus for a fixed $s$ there is just one remaining test, even
when taking the union over all future dates. A winning continuation
must have gain at least $W(s)/W(x)\ge1$.

For a Haar-uniform ternary argument, the chance that any legal
nonempty inverse word has gain at least $A\ge1$ is at most
$A^{-2}$. Indeed take first crossings, which are prefix-free.
A word of length $l$ with $r$ odds and gain $g'$ is legal with
probability $3^{-r}$. Its mass under independent inverse bits
with odd probability $3/4$ is
$3^r/4^l=(g')^2 3^{-r}$. Summing the prefix-free masses proves
the bound. It applies here since $2^{b(s)}$ is a ternary unit,
also for negative $b(s)$.

Consequently, using the **same** $Z$ at all dates,
$$
 \Pr_Z(\exists t\text{ with a loss in (3)})\ \le\
 E_R=\sum_{\substack{s\in\mathcal C,\ s\ {\rm odd}\\d(s)=R}}
                       \left(\frac{W(x)}{W(s)}\right)^2 .
 \tag{4}
$$
There is no factor for the number of dates. The sets of starting
integers in this sum are disjoint for different $R$, so
$$
 \sum_{R\ge1} E_R\le
 \sum_{s\ge1}\min(1,W(x)^2/s^2)\ll W(x)\ll x .
$$
This proves (1). The proof also gives a finite decision on the
**wrong** side of a given prefix. If a word strictly improves
the gain, or improves the intercept at equal gain, it witnesses
failure of this optimality test. Finding no improving word through
a finite cutoff does not prove all-time survival.

## 4. A simultaneous growing horizon on ordinary lifts

In fact let the native date $t=t(n)$, additional consecutive binary
precision $b=b(n)$ and ternary precision $R=R(n)\ge1$ satisfy
$$
                 t+b+R\log_2 3 \le n/200.
$$
Sample on $a\equiv x\bmod 2^t3^R$ with any values for the next
$b$ binary digits. Then
$$
       \Pr(H_*(a)>t)\ge 1-E_R-o(1).
$$
Indeed the sample has $\gg X^{0.995}$ elements, the targets are
below $X^{1+1/40}$ for large $n$ and the same $O(X^{0.99})$
exceptional count and ternary rounding in §2 are negligible.
All finite comparisons are simultaneous since $t\le J$.
The favorable ternary probability through the growing cutoff
follows from (4) without interchanging limits.

Consequently set, for example, $t=R=\lfloor n/1000\rfloor$ and
$b=0$. The ordinary frequency tends to **one** exactly at the
chosen representative of each escaping component. At every other
fixed integer it is eventually **zero**. Indeed the fixed losing
word from §2 applies once both precisions are large enough, and a
smaller visitor at a given date is still a smaller visitor at all
later native dates. At a chosen representative one even has
$\inf_t P_{t,0}(x)>0$ without prescribing trits. Fix a single
$R$ with $E_R<1/2$ and use the subcylinder of probability $3^{-R}$.

## 5. Successful imitations at a central deadline

**Source-qualified additional result.** Fix the chosen $x$, a native
date $t$, and finitely many positive $y_i$ known to reach 1. For
any fixed $M>0$ and every sufficiently large $R$ there are, in
every sufficiently large octave, at least $2^{n-O(\sqrt n)}$
integers $a\equiv x\bmod 2^t3^R$ such that

* $H_*(a)>t$ with unlimited incoming clocks,
* $a$ reaches 1 later than $n/\mu+M\sqrt n$ but in finite time,
* all the $a+y_i-x$ reach 1 before $n/\mu-M\sqrt n$.

Here $\mu=1-\frac12\log_2 3$. The count permits constants depending
on all the fixed data. There is no implication that the original
$x$ reaches 1. Indeed the premise says it escapes.

To see this, follow the low bits of $x$ for at least $t$ steps
and further as needed. The center's odd count is at least
$h/\log_2 3$ at each date $h$ by §1. Each of the finitely many
other starts has count $h/2+O(1)$. Use the two-group lemma and
[FinitePatterns §2](FinitePatterns.md) to arrive at $D,D-1$ after
a fixed length $h$, assigning the center to $D-1$. If the list
is empty include $y_1=1$. Force $D$ even through
$J=\lfloor A\sqrt n\rfloor$ fresh steps. With
$m=n-h-J$, the remaining pair has the form
$3^b z+u,3^{b+J}z+v$ with $b$ fixed and each intercept bounded
by twice its slope. The high part $z$ ranges over the $m$-bit
octave subject to a single class modulo $3^R$.

Use the projection and clock arguments of
[FinitePatterns §3](FinitePatterns.md) and
[BasinHardness §6.2](BasinHardness.md), retaining their cited
analytic inputs. The extra fixed class on $z$ merely multiplies
the spacing in the progression comparison by $3^R$. To be
explicit, in each of the $2^j$ top-bit bins the number of terms
is $2^{m-j}/3^R+O(1)$. Matching to its full interval by PAIR
gives the same ordinary bin, with relative endpoint and weight
errors $O(3^R2^{j-m})$. Take $j=\lfloor(1-\lambda)m\rfloor$ for
fixed small $\lambda>0$.

Both visit-to-1 marginals have the same mean $p+o(1)$ with
$p>0$. The limiting covariance of their projected versions
is nonnegative by WALSH (3), since the kernel for a common
observable and fixed scaled gap $A$ is nonnegative. The two
unprojected residuals each have limiting squared norm
$p(1-p)(1-(2/\pi)\arcsin\sqrt{1-\lambda})$. Taking $\lambda$
sufficiently small, the probability of simultaneous successes
is eventually at least $p^2/2$. This includes $p=1$ directly.

By the two-sided clock tightness in BasinHardness (5), the two
arrival times on successes differ from their respective predictions
by at most $C\sqrt n$ except for probability below $p^2/8$ each.
Here $C$ may be chosen independently of fixed $A,R$ since the
matched full intervals have bit lengths asymptotic to $n$.
The predictions after including the common prefix are
$n/\mu\pm(\log_2 3)A\sqrt n/(2\mu)+O(1)$. Choose $A$ sufficiently
large for the stated margins. The fraction satisfying the timing
conditions is thus at least $p^2/4$ for large $n$. Section 2
and (4) show that a fraction at most $E_R+o(1)$ fail the smaller
visitor condition, since only $O(\sqrt n)$ extra bits were
prescribed. Choose $R$ large enough that $E_R<p^2/8$.
This establishes the count.

The same conclusion holds if $t,R$ grow to infinity with
$t+R=o(\sqrt n)$. At clock $t$ the hit arms have intercepts 1 or
2 and exponents $t/2+O(1)$ since the initial $x$ and $y_i$ are fixed.
Factor out the common power of three from the slopes of those arms
by changing their high parameter. The resulting forms belong to
a fixed finite list and can be merged in bounded time, since the
factor is odd and every finite binary restriction pulls back.
The center retains a linear count gap in $t$. By FinitePatterns
§2 a further $O(t)$ bits suffice for the adjacent pair since the
intercepts have $O(t)$ bits. Thus $h,b=o(\sqrt n)$ in the pair
calculation, changing the clock centers by $o(\sqrt n)$.
The spacing factor $3^R$ still costs $o(\sqrt n)$ bits in the
bin and clock transfers, and §4 applies to the entire prescription.

## What remains

For nonescape alone it would suffice to prove that for each
ordinary $x$ and arbitrarily large $R$ there is a date $t$
at which the loss probability in §2 exceeds one fixed positive
constant depending on $x$. The bound (4) explains precisely how
a single escaping component could avoid that conclusion. The
proof supplies no lower bound of this kind. It also leaves the
exclusion of nonstandard cycles separate.
