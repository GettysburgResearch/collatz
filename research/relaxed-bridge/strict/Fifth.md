# Separating edits costs at least a fifth power in reverse

**Explore · PROPOSED.** Here is a quantitative distinction
between two control sets that both allow all positive sources
to reach all positive unit targets. The lower bound below uses
no finite certificate.

Use the inverse words and clocks of [Inverse](Inverse.md).
Impose the extra rule of [Separated](Separated.md) that no two
adjacent forward slots both have digit at least two. As before,
a reverse word must end at a unit modulo 3.

**Theorem.** There are $\Omega(A^5)$ unit classes modulo $3^{A+1}$
such that every nonempty permitted reverse word with at most
$A$ inverse multiplications has multiplier **strictly greater
than one**, on every positive representative.

In contrast, [Reverse](../grid/Reverse.md) allows adjacent
edits and proves that only $O(A^4)$ classes resist multiplier
$\le99999/100000$. Hence for a proportion tending to one of the
classes in the construction below, every path achieving that
cutoff within the indicated clock bound uses adjacent edits.

## Higher cost at a zero predecessor

Write $x=Ry-H$ for the affine inverse formula. Suppose a legal
forward word from 0 uses $m\ge6$ multiplications and that its
first two slots have integer endpoints. If the first digit is
0, every multiplication has at least one preceding division, so
$H\ge1-3^{-m}$. Otherwise the first digit must be 2. That slot
ends at 2, so the next slot has even digit. Separation forces
this next digit to be 0. Every multiplication after the first
two therefore has at least two preceding divisions. In either case
$$
 H\ge\frac13+\frac19+4\sum_{j=3}^m 3^{-j}
   =\frac23-2\cdot3^{-m}>.661.
$$
When a reverse word stops partway through a slot its final
digit may decrease, which preserves separation.

## Five perturbations

Take $t_0=1/4$. Choose $m_1\ge9$ with successive $m_i$ at least
nine dates apart, and $m_5\le A$. Choose $b_i$ with
$q_i=2^{b_i}/3^{m_i}$ in the indicated interval. Put
$$
            S_i=2^{e_i} q_i,\qquad t_i=t_{i-1}+1/(2S_i).
$$

| $i$ | $q_i$ | $e_i$ | Upper bound on $t_{i-1}$ |
|---|---|---|---|
| 1 | $[.65,.66]$ | 3 | $.25$ |
| 2 | $[.93,.95]$ | 2 | $.347$ |
| 3 | $[.67,.68]$ | 2 | $.481$ |
| 4 | $[.96,.98]$ | 1 | $.668$ |
| 5 | $[.68,.71]$ | 1 | $.929$ |

The bounds follow by adding the largest perturbation in each
row. They give $S_i>1$, $S_i t_{i-1}/2 < .661$ and $t_5<1.30$.

Follow the argument of Inverse. On $t_0$ reaching the first
inverse multiplication requires at least two doublings, and
thereafter all states are nonnegative integers. Inductively,
on $t_i$ every word with a unit predecessor has multiplier $>1$
unless empty. After the $m_i$th inverse multiplication all
states are nonnegative integers except possibly $1/2$ at that
very step.

Indeed, before that date compare with $t_{i-1}$ by congruence.
At that date the path on $t_{i-1}$ has a nonnegative integer
endpoint $x_0$. The first two slots in forward order also end
at integers, since they account for at most six inverse
multiplications and the dates are separated by nine. The new
zero-predecessor bound applies, while for $x_0\ge1$ we have
$Rt_{i-1}\ge1+(1-3^{-m_i})/2$. Either way $R>S_i/2$.
The ratio $R/S_i$ is an integral power of two, so $R\ge S_i$.

At equality $Rt_{i-1}<1.322$ forces $x_0=0$, giving the
perturbed endpoint $1/2$ and $R>1$. The half must be doubled
before another inverse multiplication. For $R\ge2S_i$ the new
endpoint $x_0+R/(2S_i)$ is a positive integer. All later unit
endpoints have multiplier at least
$(1+(1-3^{-m_i})/2)/1.30>1$, as required.

Finally choose $m_i$ in $[(2i-1)A/12,2iA/12]$. For large $A$
each interval gives $\gg A$ choices by irrational rotation.
The successive valuations $v_3(t_5-t_{i-1})=m_i$ distinguish
the resulting classes just as in Inverse. This proves the claim.
