# The largest geometric trit mass at every depth

**PROPOSED, including a finite integer certificate.** For the ordinary
geometric gap law and the laws with still shorter gaps, the largest
trit mass is at $-1$ at every depth. There is a uniform strict gap
to every other residue. The special point $-1$ and the use of a
finite interior coupled to a fourth-root upper bound are from
[rStation 354](https://rstation.ai/problems/collatz/papers/354).
That paper gives $1.450928<L_\infty<1.494950$ at $t=1/2$. We give
a comparison with all other trit residues and an integer check
giving $1.4616<L_\infty<1.468808$. In particular the coefficient
$2-L_\infty$ in the primitive-character lower bound cited there
exceeds $0.531192$. We make no priority claim.

## 1. Compare an arbitrary trit residue with $-1$

Write $F_a(w)=(3w+1)/2^a$ for $a\ge1$ on the ternary integers.
Take independent gaps $A_j$ of probabilities $(1-t)t^{a-1}$
at $a\ge1$, $0<t\le1/2$. At depth $q$ consider
$$
   \mu_{q,t}(z)=\Pr\left(\sum_{j=1}^q 3^{j-1}
              2^{-A_1-\cdots-A_j}\equiv z\pmod{3^q}\right),
   \qquad A_q(z,t)=(1-t)^{-q}\mu_{q,t}(z).
$$
The latter is the excess generating series of
[Reciprocity](../dual/RECIPROCITY.md). Set $M_q(t)=A_q(-1,t)$,
$A_0=1$. The all-ones prefix is always allowed at $-1$, so
$M_q$ increases, with the limit at $t=1/2$ denoted by $L_\infty$.

For all $q\ge1$,
$$
   \boxed{\qquad A_q(z,t)\le 0.907\,M_q(t)
                 \qquad (z\not\equiv -1\bmod 3^q).\qquad}        \tag{1}
$$
Only $L_\infty<1.4695$ will be needed here. Using instead the
weaker prior upper bound from rStation 354 gives the same proof
with $0.933$ in (1).

Proceed by induction on the depth. Nonunits have value zero.
An initial excess zero is possible only when $z\equiv2\bmod3$,
and the inverse step of gap $a$ is $(2^a z-1)/3$. In particular
$$
                   A_q(z,t)=t A_q(2z,t)
                              \quad(z\equiv1\bmod3).             \tag{2}
$$
First handle residues congruent to two. This will bound the
right side of (2) at the same depth as well.

Suppose $1\le h=v_3(z+1)<q$ and put $m=q-h$. Write
$z=F_1^h(\xi)$, so $\xi\not\equiv-1\bmod3$. The allowed inverse
prefixes of length $h$ are exactly those at $-1$, by congruence
modulo $3^h$. Their total weight is $M_h(t)$. After any prefix,
the remaining length $m$ contributes at most $M_m(t)$ by induction.
The all-ones prefix contributes $A_m(\xi,t)$. If $3\mid\xi$ this
is zero, and we have a bound of $(M_h(t)-1)M_m(t)$.

For $\xi\equiv1\bmod3$ the all-ones prefix contributes at most
$t M_m(t)$ by (2). A second prefix has **zero** continuation. Take
$h-1$ inverse steps of gap one and then a gap five. Its endpoint
is $16\xi+5$, divisible by three, and its prefix weight is $t^4$.
The other prefix weights have nonnegative coefficients, so
$$
 \begin{split}
  A_q(z,t)&\le [t+M_h(t)-1-t^4]M_m(t)\\
   &\le [1/2+L_\infty-1-1/16]M_q(t).
 \end{split}
$$
This proves (1) for the residues congruent to two. The remaining
units follow by (2), including at depth one where the only residue
congruent to two is $-1$. The proof is a comparison inside a fixed
finite trit space. It never represents the target $-1$ as a small
positive integer.

## 2. A rationally verified upper bound on the one exceptional value

We give details so the extra numerical precision does not depend on
the availability of an external data file. The method follows the
superharmonic comparison of rStation 354. We use one finite vector
computed by monotone iteration, an explicit 18-entry outer vector
and a common geometric remainder for all gaps past a cutoff.

For $y\ge2$, all integers, put
$$
      G(y)=\sum_{q\ge0} A_q(-y,1/2).
$$
The allowed negative inverse child is $-z$ with
$z=(2^a y+1)/3$ an integer. Every such child has $z\ge2$.
At $y=1$ omit just the loop $a=1$ and put $G(1)=L_\infty$.
Then $G$ is the least nonnegative solution, including infinite
values, of
$$
 G(y)=1+\sum_{a\ge1:\ z=(2^a y+1)/3\in\mathbb Z}
                                2^{1-a}G(z),                    \tag{3}
$$
with that omission. Indeed for $y\ge2$ this sums by first inverse
letter. At $y=1$ the length-$q$ prefixes are all ones or have
a first departure from the loop, after which they cannot return.
Taking the limit gives exactly (3). Equivalently the omitted-loop
tree sums all its finite paths, including the empty one. An upper
solution of (3) dominates every finite partial tree sum.

Use $H=65536$, $M=27$, $K=48$. Let $v_r$ be the 18 positive
numbers on the units modulo $M$ in [check_green.py](check_green.py),
specified by the vector C in tenths. Use the bound
$$
       U(y)=v_{y\bmod M}(y/H)^{1/4}
                   \quad(y>H,\ 3\nmid y),\qquad
       U(y)=1\quad(y>H,\ 3\mid y).
$$
For $1\le y\le H$ use the finite values $u_y$ described below.
The following checks are sufficient.

* For $y>H$ a unit, divide (3) by $(y/H)^{1/4}$ and bound the
  initial term by one. For a unit child use
  $v_{z\bmod M}((2^a+1/H)/3)^{1/4}$. For a nonunit child
  use one both inside and outside the finite range.
  The child formula for units applies also to a child in the finite
  range provided
  $u_z\le v_{z\bmod M}(z/H)^{1/4}$ for units $2H/3<z\le H$.
  These suffice since every child of $y>H$ exceeds $2H/3$.
  The parent residue modulo $3M$ decides admissibility and the
  child residue modulo $M$ simultaneously. The script checks each
  of the $54$ unit rows. The left bound must not exceed $v_{y\bmod M}$.
* In the finite range use the actual child at each included gap.
  Count a child beyond $H$ by $U(z)$ above. Require (3) with these
  upper values to be at most $u_y$ for each finite unit, with the
  omitted loop at $1$. A finite nonunit has no allowed child.
* In both tests take the included gaps $a\le K$. For larger gaps
  the omitted terms cost in total at most
  $4\max_r v_r\,2^{-3K/4}$. Indeed $z\le2^a y$, so the unit child
  costs at most $2^{a/4}\max_r v_r$ before the weight, also after
  dividing by the parent factor in the outer test. For a finite
  parent all omitted children are outside the finite range. The
  nonunit value one is covered by the same bound. Finally
  $\sum_{a>K}2^{1-3a/4}<4\cdot 2^{-3K/4}$.

All finite upper entries are in units of $10^{-9}$. The script
rounds each contribution upward, including each fourth root by two
integer square roots followed by adding one. The finite rows define
an increasing map on vectors of integers. Apply it 110 times to
zero, multiply the unit entries by $1+10^{-6}$ and round up. **Every inequality is
then checked anew**, including the comparison on the upper third of
the finite range. No convergence assumption on the iteration enters.
The reported minimum margin over the 54 outer tests is
$123461081/500000000$. The resulting upper bound is
$$
                 G(1)\le u_1=1468807251/10^9.
$$

## 3. A lower check and the interpretation at positive representatives

For a lower bound the same script follows the doubling cycle in
$$
       A_j(x,1/2)=\mathbf1_{x\equiv2\bmod3}
             A_{j-1}((2x-1)/3,1/2)+\tfrac12 A_j(2x,1/2).
$$
Start the remote term at zero, retain a full period after 64 warmup
steps, and round down in units of $10^{-9}$. The truncation and
rounding both give lower bounds at every step. The depth-thirteen
result is $M_{13}(1/2)\ge1461641813/10^9$.

For instance in the tilted law $t=1/4$ of [Mass](../dual/MASS.md),
$$
       \max_z h_q(z;2)=(9/4)^q M_q(1/4).
$$
Equation (1) separates the largest residue from every other one,
including the positive edge. Its odd representative is $2\cdot3^q-1$.
The gap in (1) is a fixed factor. A normalized atom moving along a
positive trajectory can be exponentially smaller than the largest
trit value before division by the square of the representative.
This leaves the escape question open.
