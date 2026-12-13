# Prime polynomial triangles and independent Collatz components

**Proposed written theorem, using Lichtman's twin estimate.**
Fix $q=3^a>(600e\cdot3)^2$. Take the integer address X of
[README](README.md), using any fixed basis of the field over
$\mathbb F_3$ to read a coefficient as a ternary integer with a trits.
All polynomial variables below are monic of degree n, unless indicated.

For **every** polynomial B of degree below n (zero allowed), choose
a uniform ordered triple of irreducibles satisfying
$$
                         F_1+F_2+F_3=B.                             \tag{1}
$$
For B zero these are three-term arithmetic progressions in characteristic
three. Let $D_i$ be the ordinary positive Collatz component of $X(F_i)$.
Write d for the probability distribution on components given by
ordinary natural densities.

**Conclusion.** As $n\to\infty$, uniformly in B,
$$
                  d_{\rm TV}(\mathcal L(D_1,D_2,D_3),d^{\otimes3})
                           \longrightarrow 0 .                     \tag{2}
$$
In particular the probability all three trajectories meet, allowing
different dates, tends to $\sum_C d_C^3$. This limit is one if
and only if every positive integer reaches one. This uses the
source-qualified density input in [DIGITAL](DIGITAL.md) and positivity
for every component from
[TAO (1)–(2)](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md)
and the cited density conclusions of TERMINALS. Indeed each component
contains an odd state prime to three, so the lower logarithmic
predecessor bound applies. Proving that the limit is one remains open.

We prove the stronger statement that in (1), **removing all three
prime tests** changes the joint law of the three counted endpoints
at $K=\lfloor c_q n/\log(2n)\rfloor$ by
$O_q(\log^3(2n)/\sqrt n)$ in total variation. Here $c_q$ is the
sieve constant of [SIEVE](SIEVE.md) at exponent ten. Thus one may
inspect the complete future of all three orbits after K. No
independence of those endpoints is asserted. After removing the
prime tests the coefficients are uniform subject to the one
vector equation (1). Consequently (2) follows from (2) of DIGITAL,
using its countable-label conclusion. For B zero, requiring the
three polynomials to be different changes either law by $o(1)$,
by the total count below and the at most $q^n$ constant progressions.

## 1. A statement for arbitrary pairwise independent rows

Use the high and low split in [ROWS](ROWS.md), with
$m=\lceil100\log_q(2n)\rceil,\ V=\{g:\deg g<m\}$. Let $H_1,H_2,H_3$
be **any pairwise independent uniform high rows**. Their joint law
can be singular. Choose any deterministic $h=h(H_1,H_2,H_3)\in V$
and then draw $g_1,g_2$ independently uniformly on V, setting
$g_3=h-g_1-g_2$. Let $F_i=H_i+g_i$,
$B_H=H_1+H_2+H_3+h$ and $w(F)=n\,1_{\{F\ {\rm irreducible}\}}$.
The following is a statement in mean absolute error over the rows:
$$
 \boxed{\displaystyle
   \mathbb E_H\left|\mathbb E_{g_1,g_2}\prod_i w(F_i)
                   -\mathfrak S_3(B_H)\right|\ll_q q^{-m/40},
 \quad
 \mathfrak S_3(B)=\prod_P
     \left(1+\frac{1-|P|1_{P\mid B}}{(|P|-1)^3}\right) .}           \tag{3}
$$
The local factor for $P\mid B$ is $1-1/(|P|-1)^2$. Both extremes
give absolutely convergent products bounded above and away from
zero. Here P runs through monic irreducibles. The estimate even
holds with a pointwise supremum over h inside the row average.
For fixed B in (1) choose two independent uniform high rows and
let the third have high coefficients completing the sum to B.
It is uniform independent of either one. Then $B_H=B$ with h the
low part of B. The reference law is exactly uniform on (1).
The number of prime solutions is therefore
$$
        \frac{q^{2n}}{n^3}\big(\mathfrak S_3(B)+O_q(q^{-m/40})\big).
$$

## 2. Proof of the row estimate

For a character $\chi$ of V set
$C_\chi(H)=\mathbb E_g\,w(H+g)\overline{\chi(g)}$ and
$b_\chi=\mathbb E_H|C_\chi(H)|^2$ for a uniform row.
Exactly as in ROWS use the small characters whose primitive
squarefree conductor l has $\deg l\le D=\lfloor m/10\rfloor$.
Write $\widetilde\chi$ for the corresponding character on the
quotient modulo l. Put
$$
              A_\chi(H)=\widetilde\chi(H)\,\mu(l)/\varphi(l).
$$
Equation (6) of ROWS, **before** taking absolute values of individual
Fourier coefficients, gives
$$
 \sum_{\chi\ {\rm small}}\mathbb E_H|C_\chi(H)-A_\chi(H)|^2
       \ll_q q^{2D}\big((n+m+1)q^{-(m-D)}+q^{-cn}\big).             \tag{4}
$$
Indeed the Fourier coefficient of the quotient row density is
$\overline{\widetilde\chi(H)}C_\chi(H)$, and that of the unit
density is $\mu(l)/\varphi(l)$ by the Chinese remainder theorem.
Sum the nonnegative square errors over the moduli as there.
Also $\sum_\chi b_\chi\le n$ and outside this set
$$
     b_\chi\ll_q (m+1)q^{-D}+(n+m+1)q^{-m}+q^{-cn}=:\mathcal E
$$
up to an implied constant. These bounds are where we use
[Lichtman's Theorem 1](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf)
through the two descriptions of row energy in ROWS. We use no
three-prime input.

Fourier expansion of the inner mean in (3) gives
$$
                \sum_\chi \chi(h)\prod_i C_\chi(H_i).
$$
For a nonsmall character, Cauchy and independence of the first
two rows bound the average absolute product by $b_\chi^{3/2}$.
Together these terms cost $O_q(n\sqrt{\mathcal E})$.
On small characters replace each coefficient by $A_\chi$.
There are $O_q(q^{2D})$ such characters and both versions have
absolute value at most n. By (4) and Cauchy, the total mean
absolute replacement cost is
$$
       \ll_q n^2 q^{2D}\sqrt{(n+m+1)q^{-(m-D)}+q^{-cn}} .
$$
Both errors are $O_q(q^{-m/40})$ since $n\le q^{m/100}$.

For a primitive character of l the resulting expression is
$\mu(l)\widetilde\chi(B_H)/\varphi(l)^3$. Summing over all such
characters and extending to all squarefree l gives precisely the
product in (3), since the sum of nontrivial characters modulo P
at $B_H$ is $|P|1_{P\mid B_H}-1$. The absolute tail is bounded
by $\sum_{\deg l>D}\varphi(l)^{-2}\ll_q(D+1)^2q^{-D}$. Indeed
$|l|/\varphi(l)\ll_q 1+\deg l$ by the full prime product through
that degree. All error estimates disregard the phase $\chi(h)$,
giving the asserted uniformity.

## 3. Reading actual futures

By (3), conditioning on the three prime tests reweights the row
law by $\mathfrak S_3(B_H)$, up to total variation $O_q(q^{-m/40})$
after normalizing. We must still justify discarding the low digits
of the starts. This would not follow just from (3).

Mark the third arm by the event E that $Y(X(H_3+g_3))$ differs
from $Y(X(H_3))$, where $Y(x)=(Q_K(x),T^K x)$.
The other arms are identical in this argument by symmetry of
the conditional low law. Write $C_\chi^E$ for the Fourier
coefficient with w replaced by $w1_E$ in that arm.
Now $\sum_\chi\mathbb E|C_\chi^E|^2\le n$ by Parseval.
By the same Cauchy inequality the nonsmall contribution in
absolute mean is at most
$$
 \left(\sum_{\chi\ {\rm not\ small}} b_\chi^2\right)^{1/2}
 \left(\sum_\chi\mathbb E|C_\chi^E|^2\right)^{1/2}
                \ll_q n\sqrt{\mathcal E}.
$$
Replace the other two coefficients on small characters by
$A_\chi$, with the same error as before. The absolute contribution
left is at most
$$
 \mathbb E_{H_3,g_3}(w1_E)\sum_{\deg l\le D}\varphi(l)^{-1}
       \ll_q (D+1)^2\sqrt{(m+1)/K}.
$$
Here we used $|C_\chi^E|\le\mathbb E_{g_3}(w1_E)$ at fixed row,
and each l has at most $\varphi(l)$ primitive characters.
The last estimate follows from the single-prime replacement proof
in [README](README.md#proof) since this one high row is uniform.
In the unweighted law the replacement error per arm is
$O_q(\sqrt{(m+1)/K})$. Dividing by the uniformly positive total
weight, and taking the union over the arms, proves the stated
total variation conclusion for constant B. More generally the
reference law for arbitrary rows uses the bounded positive row
weight $\mathfrak S_3(B_H)$ and fresh low digits with the same
sum constraint.

The argument distinguishes the pairwise independence of the high
rows from full independence. A pair of translates with identical
high row does not meet that hypothesis.

## Finite controls

Run `python -OB check_triangle.py` with `check_rows.py` in the same
directory. At degrees 5, 6 and 7 over the three-element field it
compares 203,391 cubic Fourier inversions in the Eisenstein integers
with direct prime enumeration, over every row pair and low target.
The three AP counts, including constant progressions, are 192, 812
and 5,928. These examples are outside the field-size hypothesis
and check the identities only. The same script checked all 8,188
adjacent input pairs of the indicated two-carry construction through
multiplier 2048. In Lean 4.36.0 with Std, `TritBlock.two_pairs`
compiled with warnings as errors, reporting only propext,
Classical.choice and Quot.sound. The Fourier and prime estimates
are written arguments.
