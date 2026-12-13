# One odd state modulo eight, observed at two sample sizes

**PROPOSED written theorem.** Let $z_0(x)$ be the odd
part of x, then $z_{j+1}(x)$ the odd part of $3z_j(x)+1$.
Use the periodic integer function
$$
        f(1)=0,\quad f(3)=1,\quad f(5)=-2,\quad f(7)=1
                         \qquad\bmod 8 .
$$
For integer X define
$$
   m(X)=\max\{j:4^j\le3^jX\},\qquad
   J(X)=\frac1X\sum_{x\le X} f(z_{m(X)}(x)).
$$
Write $d_E$ for the ordinary density of starts missing 1.
For $A_m=\lceil(4/3)^m\rceil$ and $B_m=A_{m+1}-1$
we propose
$$
 \boxed{\displaystyle
  \frac{d_E}{50}\le
   \liminf_{m\to\infty}(3J(A_m)+4J(B_m))
     \le\limsup_{m\to\infty}(3J(A_m)+4J(B_m))
     \le\frac72 d_E.}                                            \tag{1}
$$
Here $m(A_m)=m(B_m)=m$ for large m. Thus it would
suffice to show a nonpositive lower limit for this
particular sum. Equivalently one can sample $1\le x\le B_m$
giving double weight to $x\le A_m$, since $B_m/A_m\to4/3$.
In particular **$\limsup J(X)\le0$** is also equivalent
to positive Collatz. For the single-sample version so
stated this is a limsup, unlike the liminf in [FOUR](FOUR.md).
None of the required upper estimates is known here.

We use the averaging in FOUR with all its inputs. The
stationary models in [EIGHT](EIGHT.md) constrain an
argument at one fixed ratio of sample sizes. The present
proof requires two endpoints with the **same underlying**
small trajectories. A second version uses one interval
and harmonic weights, in §2 below.

## 1. A two-term estimate

Use binary logs here, $\gamma=\log 3$, $\alpha=\gamma-1$,
$\kappa=2-\gamma$ and $\mu=\kappa/2$. Put $L=\log A_m$.
On failing y let
$$
  a_j=v_2(3z_j(y)+1),\qquad d_j=\min(2,a_j-1),\qquad
                          f_j=f(z_j(y)).
$$
From [SIXTEEN (2)](SIXTEEN.md), with its finite check
through 1024, and direct substitution,
$$
   0\le d_j\le2,\quad \sum_{j<J}d_j\le .586J+\log y,\qquad
                       f_j\ge1-\tfrac32d_j .                      \tag{2}
$$
The score is centered over the four odd residues, and
zero at one. Hence [FOUR (2)](FOUR.md) holds for these
$f_j$ with the same proof. Indeed only those properties,
boundedness and readability from a fixed number of bits
were used there. Choose a common slowly increasing M
for both endpoints. Their Gaussian weights $D_j$ there
have sum of absolute differences $o(1)$, since the
parameters L differ by a bounded amount. We may use
$D_j$ from $A_m$ in both sums.

For $u=\{\log y-\log B_m-\gamma m+\gamma j\}$ the
combined weight, omitting the Gaussian, is
$$
                      W(u)=4\cdot2^u+3\cdot2^{\{u-\gamma\}}.
$$
Indeed $\log(B_m/A_m)=\kappa+o(1)=-\gamma\bmod1+o(1)$.
The phase perturbation costs $o(1)$ in each Gaussian
sum uniformly in y by uniform distribution of irrational
rotation on intervals, bounding the contribution near the
one discontinuity and then using continuity elsewhere.
On the two intervals $[0,\alpha),[\alpha,1)$ the function
is respectively $8\cdot2^u,6\cdot2^u$. Its left limit
at each right endpoint is 12. Its integral is $7/\ln2$.

Let $b=293/2000$ and $w=12\cdot2^{-b}$. The set $W>w$
is the last b units of length in each interval. Using
$W d_j\le w d_j+2(W-w)_+$ and the decreasing Gaussian
weights gives, uniformly for failing $y\le2^{2M}$,
$$
 \begin{split}
  \sum_{j\ge0}D_j W(u)d_j
   &\le\frac1\kappa\left(.586w+2\int_0^1(W-w)_+\right)+o(1)\\
   &=\frac{48(1-2^{-b})}{\kappa\ln2}+o(1).
 \end{split}
$$
Here $4b=.586$, the weighted sum of the error $\log y$
in (2) costs $O(M/\sqrt L)$ by parts, and the rotation
averaging is as in FOUR §2. The lower bound for the
sum with $f_j$ instead of $d_j$ is consequently
$$
             \frac{7-72(1-2^{-b})}{\kappa\ln2}+o(1).
$$
The numerator exceeds $1/25$ by the exact inequality
$300^{2000}>2^{293}271^{2000}$.
Finally the outside factor $\mu/M$ times the harmonic
sum of failures in $(2^M,2^{2M}]$ tends to
$\mu(\ln2)d_E$. This gives the lower bound in (1).
For the upper bound use $f_j\le1$ with the integral
of W instead.

## 2. An alternative on one interval

With $m=m(X)$ fixed throughout the sum, put
$$
             H(X)=\frac1{\ln2}\sum_{X<x\le2X}
                            \frac{f(z_m(x))}{x}.
$$
Then
$$
                \frac{d_E}{20}\le\liminf H(X)\le
                   \limsup H(X)\le\frac{d_E}2 .                   \tag{3}
$$
To see this let $D(t)$ denote the average through t with
this same m, dividing by t. The argument of FOUR (2)
applies uniformly for $X\le t\le2X$, since the bounded
change $\log t-\kappa m=O(1)$ disappears at the normal
scale. Use a common M and the same Gaussian weights to
$o(1)$ as before. The phases are
$\{\log y-\log t-\gamma m+\gamma j\}$. In particular
$D(2X)-D(X)=o(1)$. By partial summation
$$
       (\ln2)H(X)=D(2X)-D(X)+\int_X^{2X}D(t)\,\frac{dt}t .
$$
In the integral each factor $2^{\{\cdot\}}$ is averaged
over one full rotation, giving $1/\ln2$ in H. Now
(2) gives a lower score average of
$1-\tfrac32(.586)>.1$ against the decreasing Gaussian
weights up to $o(1)$ after normalization, while one is
an upper bound. The same outside factor as before yields (3).

The finite inequalities and the arithmetic for both
choices of interval are checked by [check_pair.py](check_pair.py).

## 3. Why keep both endpoints?

Here is a limitation of (2) even with the averaged
phase of FOUR. Use a uniform phase u advancing by
$\alpha$ and weight $(\ln 2)2^u$. The following stationary
example obeys the residue transitions modulo eight
and has mean clock cost below .586. It gives no
strict lower bound at **one** phase offset for any
centered score vanishing at one.

Place exponent three on $A=[.77,1)$, exponent two on
$B=[\alpha,\alpha+.124)$ and one elsewhere. The
predecessor set
$$
       C=[\kappa-.23,\kappa)\cup[0,.124)
$$
is disjoint from $A\cup B$. Assign residues 5 on A,
1 on B, 3 on C and 7 elsewhere. Indeed an odd state
congruent to 3 gives successor 1 modulo four at
exponent one, and 7 gives successor 3 modulo four.
Residue one with exponent two and five with exponent
three admit all the successors used here. Cost
$a-1$ has mean $.584$ under the unweighted rotation.
As in [EIGHT](EIGHT.md), the slack gives a bounded
initial error for the .586 budget.

Let $t=2^{.77}$ and $v=2^{.124}$. By integration the
weighted masses are
$$
        p_5=2-t,\quad p_3=v+1/3-2t/3,\quad
        p_7=5t/3-5v/2+1/6.
$$
Since $1.705<t<1.706$ and $1.089<v<1.090$, $p_5$
is the largest. Mix in the constant-seven model with
weight $p_5-p_7$ and the alternating residues three
and one with weight $2(p_5-p_3)$, keeping the original
model with weight one before normalization. Use
uniform initial position independent of u for the
alternating model. The exponents are respectively
constant one and alternating one and two. The
weighted masses at 3, 5, 7 now agree, annihilating
all the indicated scores. This obstruction concerns
only those constraints, without the second endpoint
or a realization by a single positive trajectory.
