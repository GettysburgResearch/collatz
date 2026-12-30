# Every realized success pattern has a two-class binary certificate

**Explore · PROPOSED.** Let $F(x)$ be one if the positive
integer x reaches one and zero otherwise. Use
$T(2u)=u,T(2u+1)=3u+2$. Fix any finite list of affine inputs
$3^{a_i}X+b_i$, $a_i\ge0$ integral and $b_i$ integral.
Take a prescribed **nonconstant** Boolean pattern on these
inputs. The two parts of the associated partition are the
positions prescribing success and those prescribing failure.

A **certificate** is a finite binary prefix $X=2^t U+z$,
$0\le z<2^t$, such that the affine maps
$$
                 U\longmapsto T^t(3^{a_i}X+b_i)
$$
are identical inside each part and different between the two
parts. This is decidable for each proposed prefix by the
integer recurrence, using it on signed intercepts as needed.
The certificate ignores which part is assigned success.

## 1. A sharp distinction for actual patterns

* If the pattern occurs at **even one** integer X with all
  inputs positive, a certificate exists. This direction uses
  no density assumptions.
* **SOURCE-QUALIFIED.** Suppose there is at least one ordinary
  Collatz failure. If a certificate exists, then on X uniform
  in $[2^n,2^{n+1})$ the pattern and its Boolean complement
  **each** have probability of order $n^{-1/2}$ for every
  sufficiently large n. The constants can depend on the
  fixed list and partition. The additional inputs are those
  of [OrdinaryWindows](OrdinaryWindows.md) at two colors,
  including existence and positivity of both ordinary
  densities as specified there.

In particular under failure, for this particular labeling by
arrival at one, the probability of a fixed nonconstant pattern
is either identically zero on positive inputs or comparable to
$n^{-1/2}$ on large octaves. There are no intermediate orders,
even for patterns involving arbitrarily many fixed positions.
The first direction uses the specific asymptotic grade
separation between success and failure. It is not asserted
for a general finite-defect coloring.

## 2. Turning one occurrence into two charts

Fix an occurrence at integer X. Follow the low t bits of
that single X. Each present grade is the initial grade plus
the number of odd departures on the corresponding ordinary
path. For a success it is $t/2+O(1)$ because $1,2$ is the
eventual shortcut cycle. A failure stays at least three, so
each odd departure gives a factor of at most $10/3$ before
division by two. From a fixed starting value x it has
at least
$$
                    (t-\log_2 x)/\log_2(10/3)
$$
odd departures through t. The coefficient of t is strictly
larger than $1/2$. Thus after this prefix the two groups
have a grade gap at least $ct$ for all sufficiently large t
and some $c>0$. All resulting intercepts have log magnitude
$O(t+1)$ by the affine formulas, since the initial list
is fixed and $z<2^t$.

Sort the current grades, with the success group first.
Write $r$ for the list size and $s$ for the last index of
the first group. Restart the charts with a common fresh fair
binary input, writing $G_j(k)$ for the grade at k further
dates. Put
$$
  D_k=|G_r(k)-G_1(k)|-
        \sum_{1\le j<r,\ j\ne s}|G_{j+1}(k)-G_j(k)|.
$$
This is the two-part version of [Isolation §3](Isolation.md).
By [Ties (3)](Ties.md) the first expected absolute difference
is at least its initial value, and every subtracted one is
at most its initial value plus $O(\sqrt{t+1})$. Thus
$\mathbb E D_k\ge ct-O_r(\sqrt{t+1})>0$ uniformly in k
after fixing sufficiently large t.

If any two charts from opposite groups have fused, then
$D_k\le0$, by going from the first index to the common
chart in the first group and then from it to the final
index in the second. The contribution to the positive part
from at least three surviving classes tends to zero with k:
their probability is $O_t(1/k)$ by Ties (1), and the
second moment of the first difference is $O_t(\sqrt k)$
by the stopped martingale estimate there. Cauchy–Schwarz
suffices. Hence some finite continuation has exactly two
classes with no cross-group merger. Appending that finite
word to the original t bits gives a certificate.

## 3. Both assignments on a certified progression

After a certificate of length t, condition on its prefix
in the large octave. Then U is uniform in the octave of
exponent $n-t$, and the two remaining charts are distinct,
say $3^aU+b,3^d U+c$. The success label was preserved
through all t dates, since the original inputs are positive.

For clarity the two-color lower bound in
[OrdinaryWindows §§3–4,8](OrdinaryWindows.md) works for
**any two distinct fixed affine charts in either order**.
If their grades coincide, read a fixed prefix through
the first different parity at position $v_2(b-c)$, counting
the first parity as position zero. The parity bijection
ensures all earlier parities match and this one differs,
so the grades are then distinct. Fix one such prefix.
For distinct grades start directly. Order by grade and
assign the desired colors to the two ordered arms. The
exit calculation in §8 starts at this fixed positive
gap instead of j, giving a probability $\gg n^{-1/2}$
of reaching a small fixed multiple of the square root
of the initial block length before tying, with both
centered grades bounded at that scale. The final Brownian
step reaches the two chosen grade targets as there.

The comparison of §4 of that note still uses the full
effective grades including $a,d$. The initial residuals
are b and c, fixed, and they satisfy the same update.
All prospective real charts, the grid mesh and the
remaining-bit argument are unchanged. Both orders use
positive-density colors, and the designated colors in
the angular groups of §3 can be chosen in either order.
The additional fixed prefixes cost only fixed positive
factors. This proves the lower bounds.

For the upper bound use just one pair from opposite parts.
Opposite labels require nonfusion through
$\lfloor n/2\rfloor$ bits of the original X, which have
the exact fair distribution. Use [Ties (2)](Ties.md).
This completes the second direction.

## 4. A resulting finite-pattern test

Take the fixed separated translates of
[Chambers §6](Chambers.md). On any specified split into
two groups one can apply that construction to arrange
the two groups at distant grades by choosing the translates
for the split. A stronger statement for **one list of
translates depending only on r** is that under failure
all Boolean assignments occur for that list. Indeed the
following refinement provides enough distinct colors for
[OrdinaryWindows §6](OrdinaryWindows.md).

For either value of F, choose arbitrarily many distinct
positive odd units $y$ in $[Y,1.05Y]$ with that value for
one sufficiently large Y. Here is a justification using
only the positive means and [Predecessors §2](Predecessors.md).
The count of odd occurrences in this interval is asymptotic
to half the corresponding total, by subtracting the even
occurrences and using $F(2u)=F(u)$. Among the odd occurrences
the counts in residue classes two and zero modulo three differ
by $o(Y)$. Indeed use Predecessors (3) with the indicated
color of the final odd state and
$m=\lfloor(\log_2 Y)/16\rfloor$. The number of units among
them is therefore at least half their total up to $o(Y)$.

Label each integer by the **first** of the chosen y it visits,
or by a separate symbol if none. Each of these finitely many
indicators is invariant above a fixed height and has a
natural mean by [PR 248, Renewal (2)][renewal]. Each chosen
symbol has positive mean: in the cone proof of
[Predecessors (1)](Predecessors.md), earlier odd states
of every retained inverse path are at least
$(2^{9/5}/3)(Y-C_0)>1.05Y$ for large Y, so no other chosen
target has been visited first. Positive lower logarithmic
density gives the assertion. A chosen first target
determines the original Boolean label.

For any desired Boolean assignment, use a distinct such
symbol in each position with the required value, and
apply OrdinaryWindows §6. This gives at least one actual
occurrence, so §§2–3 improve the order for **every**
nonconstant assignment on this same list to $n^{-1/2}$.
The two constant assignments each have probability tending
to their positive marginal mean by Ties (2) and invariance
of F. Consequently under failure the monomials in these
r Boolean variables with exponents zero or one are linearly
independent on tails over every field, by evaluating at
all $2^r$ vertices of the Boolean cube. Obtaining any
missing assignment on a list with this property would
be sufficient for Collatz. No such missing assignment
is proved here.

[renewal]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md
