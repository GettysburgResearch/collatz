# A limit on the saving from two collision counts alone

**PROPOSED method bound.** The Cauchy–Schwarz upper bound in
[GAPS (4)](GAPS.md) cannot by itself give a barrier saving g
greater than
$$
   g_*=\frac{2\kappa}{1+\kappa}\simeq .095319,\qquad
    \alpha=\frac1{\log_2 3},\quad H=H_2(\alpha),
                           \quad\kappa=1-H .
$$
This holds even with exact second moments, arbitrary
retained lengths and unbalanced groups. It also applies
to the unpadded version in [BALANCE](BALANCE.md). The
statement concerns the size of that upper bound **before**
any separate restriction using the prescribed translation.
It puts no such limit on the true saving.

## 1. A class with large lists

Take a fixed positive integer C and $T=CL$. Apply the
test in GAPS (1) to all parity words of length T, before
restricting to any starting interval. They all occur on
the full period. Cover the passing words with
$2^{o(L)}$ classes as follows. In a class use two
disjoint sets of dates J and K in the first N dates,
$L\le N\le T$. All other dates in that prefix are
gaps G. We require lists of words on J and K that
contain the respective projections of the class,
allowing any additional words. Write
$$
           n=|J|+|K|,\qquad r=|G|,\qquad N=n+r .
$$
The classes can impose arbitrary further tests within
the full parity period. This includes choosing all the
piece boundaries and grades by the word itself using
the rule in GAPS §1. Lists, date sets and N may all
depend on the class.

In some class the two list sizes satisfy
$$
                 W_A\ge 2^{H|A|-o(L)},\qquad A=J,K.              \tag{1}
$$
Indeed, under independent Bernoulli parities of bias
$\alpha$, almost all words pass the barrier by the
bounded-increment concentration bound at each date.
For any fixed $\eta>0$ we can also demand that, for
**every** J and K used, the grade on that set differs
from $\alpha$ times its size by at most $\eta L$.
The failure probability per set is at most
$2\exp(-2\eta^2 L/C)$ by Hoeffding's inequality.
Take $\eta$ tending to zero sufficiently slowly.
Some class then has probability $2^{-o(L)}$ among
the remaining words, while each of its remaining
projected words on A has marginal probability at most
$2^{-H|A|+o(L)}$. This proves (1). In particular there
is no need for a fixed mesh or explicit chronology
in this obstruction.

## 2. The diagonal and the mean

Evaluate the GAPS expression for such a class. Use its
two independent sets of extra intervals, including
the one for the input width. Each set has at least
$2^{L+r}$ tuples. Thus each group gives an integer
counting measure on $2^N$ residues of mass
$M_A\ge 2^{L+r} W_A$. Its squared norm satisfies
$$
                     E_A\ge\max(M_A,2^{-N}M_A^2).
$$
The first term just counts identical tuples. The
second uses Cauchy–Schwarz against the constant
function. Consequently
$$
       2^{-L-r}\sqrt{E_J E_K}
        \ \ge\ \max\{ 2^{H n/2},\ 2^{L-\kappa n} \}\,2^{-o(L)} .
                                                                    \tag{2}
$$
A factor $2^{o(L)}$ change in the normalizing
multiplicity makes no difference. In the unpadded
version take $N=n$, measures of mass $W_A$ on
$2^{n-L}$ residues, and no normalizing factor.
The same argument gives (2).

The larger exponent on the right is minimized at
$n=2L/(1+\kappa)$, where both are $(1-g_*)L$.
A prescribed shorter or longer retained length gives
the corresponding stronger restriction from (2).
In particular even at $n=2L$ the plain Cauchy–Schwarz
expression has saving at most $\kappa$, although its
mean term has saving $2\kappa>.10$.

The numerical obstruction is sharp as a consequence
of mass, integrality and ambient size alone. In the
unpadded abstract problem take $n=2a$, $L=2a-\lfloor
Ha\rfloor$, equal group lengths a and one word per
residue on each side. Both inequalities for the
norms are equalities and the mass condition (1)
holds. This example makes no claim to model the
arithmetic lists.

## 3. What centering would require

For the unpadded problem at $n=2L$ suppose both groups
have length L and $W_A=2^{HL+o(L)}$. At any prescribed
residue z the convolution is exactly
$$
    2^{-L} W_J W_K+
     \sum_y f_J(y) f_K(z-y),\qquad f_A=\rho_A-2^{-L} W_A .
$$
The centered squared norms are still at least
$W_A-2^{-L}W_A^2=(1-o(1))W_A$. Thus to bound this
convolution by $2^{.90L+o(L)}$, the **positive part**
of the centered inner product divided by the product
of the centered norms must be at most
$$
                      2^{-(.10-\kappa)L+o(L)} .
$$
Conversely that decorrelation would suffice on these
classes if their norms matched the diagonal up to
subexponential factors. This illustrates the role of
the prescribed residue. Suppressing collisions without
using the relative positions of the two lists cannot
provide the needed estimate through this inequality.
