# Quartic resistance to inverse descent

**Explore · PROPOSED.** This elementary lower bound is independent
of any finite table. It is the inverse counterpart to the forward
quadratic lower bound in [Signed](Signed.md).

In forward order, use slots $U^kD$ with $0\le k\le3$, where
$U(x)=3x+1$ and $D(2x)=x$. In reverse order each slot doubles and
then takes $k$ exact steps $z\mapsto(z-1)/3$. A word using $a$
inverse $U$ steps and $b$ doublings has inverse multiplier
$R=2^b/3^a$. We require that the final predecessor be a unit modulo
3. This requirement matters because a multiple of 3 cannot continue
to another inverse $U$ step, even after doubling.

**Theorem.** Among classes modulo $3^{A+1}$ there are $\Omega(A^4)$
distinct unit classes such that, on every positive representative,
**all nonempty inverse words** with $a\le A$ and unit final
predecessor have $R>1$.

## Comparing signed inputs

Test the words on dyadic rationals, reducing modulo powers of 3 by
inverting their denominators. Inputs congruent modulo $3^{A+1}$
permit precisely the same inverse words through $A$ inverse $U$
steps and give the same final predecessor residue modulo 3. Indeed
each doubling preserves the congruence and each inverse $U$ costs
one ternary digit. Agreement modulo $3^m$ also suffices for legality
through the $m$th inverse $U$, without preserving the endpoint
residue there.

For a reverse word on $y$ the predecessor is
$$
     x=Ry-H,\qquad
     H=\sum_{j=1}^a\frac{2^{f_j}}{3^j}
       \ge\frac{1-3^{-a}}2,
$$
where $f_j$ counts forward divisions before the $j$th forward
multiplication. This is the inverted affine formula of Signed.

## Four perturbations

Start at $t_0=1/4$. For $i=1,\ldots,4$ choose dates
$6\le m_1<m_2<m_3<m_4\le A$ and integers $b_i$ with successive dates at least five apart such that
$q_i=2^{b_i}/3^{m_i}$ lies in the indicated interval. Define
$$
       S_i=2^{e_i}q_i,\qquad
       t_i=t_{i-1}+\frac{1}{2S_i}.
$$

| $i$ | $q_i$ | $e_i$ | Upper bound on $t_{i-1}$ |
|---|---|---|---|
| 1 | $[.54,.55]$ | 3 | $.25$ |
| 2 | $[.74,.75]$ | 2 | $.366$ |
| 3 | $[.51,.515]$ | 2 | $.535$ |
| 4 | $[.68,.70]$ | 1 | $.780$ |

Direct substitution gives
$$
     S_i>1,\quad S_i t_{i-1}/2 < .552,\qquad
     t_4\le155891/135864<1.148 .
$$

On $t_0$ every inverse word with at least one inverse $U$ has a
nonnegative integer predecessor. In fact the first inverse $U$
requires an even number of preceding doublings since $1/4$ is 1
modulo 3. At least two doublings are therefore required, by which
time the current value is a positive integer. All further steps
preserve nonnegative integrality. The multiplier exceeds one at
any unit endpoint by the affine identity, or directly for a
nonempty word of doublings alone.

We induct on $i$. All nonempty inverse words on $t_i$ with unit
endpoint have $R>1$. Also, after the $m_i$th inverse $U$ all
endpoints are nonnegative integers except possibly $1/2$
immediately at that step. The half cannot take an inverse $U$
without first doubling, since $1/2\equiv2\pmod3$.

Indeed the change $t_i-t_{i-1}$ has ternary valuation $m_i$.
For words with $a<m_i$ the multiplier claim follows from
$t_{i-1}$ by congruence. For longer words stop at the $m_i$th
inverse $U$ and use $R$ for the multiplier at that time. The copy
on $t_{i-1}$ is legal and its endpoint $x_0$ is a nonnegative
integer. Moreover the first forward slot starting at $x_0$
also ends at an integer. That slot can consume at most three
inverse $U$ steps and one doubling in reverse. By the spacing it starts in reverse
strictly after the preceding exceptional half, or after
the first inverse $U$ for $t_0$. Stopping inside the slot only
shortens its digit.

If $x_0=0$, the even first digit gives $f_j\ge1$ for $j>2$, whence
$$
        R t_{i-1}=H\ge\frac59-3^{-m_i}>.552.
$$
If $x_0\ge1$, the stronger bound
$R t_{i-1}\ge1+(1-3^{-m_i})/2$ holds. In either case $R>S_i/2$.
Since $R/S_i$ is an integral power of 2, we have $R\ge S_i$.

* At equality necessarily $x_0=0$, as $S_i t_{i-1}<1.104$.
  The new endpoint is $x=x_0+R/(2S_i)=1/2$, with $R>1$.
* At $R\ge2S_i$ the correction is a positive integer.

This proves the asserted integrality property. At any subsequent
unit endpoint $x\ge1$ the total multiplier satisfies
$$
           R=\frac{x+H}{t_i}\ge
           \frac{1+(1-3^{-m_i})/2}{1.148}>1 .
$$
The induction is complete.

## Counting

Choose $m_i$ in $[(2i-1)A/10,2iA/10]$. This supplies the required
separations for large $A$. The phases $m\log_2 3$ modulo one visit
each indicated interval of clock ratios with bounded gaps by
irrationality and a finite initial rotation net, as in Signed.
There are $\gg A$ choices in each range. The exponent $b_i$ is
unique for a chosen $m_i$ since the endpoint ratio is below 2.

The classes of $t_4$ modulo $3^{A+1}$ are distinct. The valuation
$v_3(t_4-t_0)$ recovers $m_1$, hence $t_1$. Repeat for the other
three indices. Transfer by congruence now proves the theorem.
