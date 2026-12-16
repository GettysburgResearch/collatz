# Full frequency support before specialization and its exact ternary cost

**PROPOSED.** Keep the ordinary excess counts $a_{q,k}$, their series
$A_q(z,t)$, and the centered time circle $e_q$ with polynomial $E_q$
of [Reciprocity](RECIPROCITY.md). Here z is **any** unit modulo $3^q$.
We prove that the uncentered generating function has the largest
possible denominator even after reduction at three. Centering keeps
both new families of temporal characters at each depth. The resulting
square matrix of space and time samples has a computed index at three.
A prime that cancels in the real specialization must occur in this
integer comparison.

## 1. A maximal denominator, also in characteristic three

Put $N=3^{q-1}$, $m=m_q=2N$, and define
$$
             R_q(z,t)=(1-t)^{q-1}(1-t^m) A_q(z,t).
$$
Then $R_q$ is in $\mathbb Z[t]$ of degree less than m, and
$$
 \boxed{\quad R_q(z,1)\equiv1,\qquad
   R_q(z,-1)\equiv
   \begin{cases}-z&q=1,\\ z&q\ge2\end{cases}\pmod3 .\quad}       \tag{1}
$$
Consequently no factor of the displayed denominator cancels, either
over $\mathbb Q$ or over $\mathbb F_3$. Indeed modulo three its only
roots are $1,-1$ and it has unit leading coefficient. Over the
rationals any canceled monic integer factor would survive reduction.

Integrality follows by induction from
$3A_q=C_q^++A_{q-1}/(1-t)$ and Reciprocity (3). This first gives a
polynomial over $\mathbb Q$, whose coefficients are integral from
the series at zero. The degree follows from Reciprocity (2) at
infinity. At $q=1$, $R_1$ equals t on residue one and 1 on residue
two. At $t=1$ the leading coefficient calculation in the proof of
Reciprocity (4) gives $R_q(z,1)=1$ modulo three. In fact the value
is exactly 1 over $\mathbb Q$ as well, by taking the uniform residue
limit of the first geometric letter as t increases to 1 in
$(1-t)^q A_q$.

Here are details at $-1$, working in characteristic three. Write
$u=1+t$, and let $\eta_q(z)$ be the value at zero of
$u^N A_q(z,-1+u)$. This is regular by polynomiality, since
$1-t^{2N}=2u^N-u^{2N}$. The base value is $\eta_1(z)=z$.
For $q\ge2$ compute
$$
 (1-t^m)A_q(z,t)=
        \sum_i(-1)^i(1-u)^i A_{q-1}(y_i,t),\qquad
           y_i=(2^{i+1}z-1)/3
$$
over $0\le i<m$ with $y_i$ integral at three. As in Reciprocity,
the $y_i$ run through all residues at depth $q-1$. The sign is
$(-1)^i=-z\bmod3$ throughout. Remove that sign for the moment.

The index-zero term of the binomial expansion gives
$(1-t)^{-(q-1)}$, of constant term $2^{-(q-1)}$. For $k>0$ take
$3^{s-1}\le k<3^s$. As in Reciprocity, $\binom{i}{k}$ is constant
on the fibers of $y_i\bmod3^s$ for $s\le q-1$. After grouping and
multiplication by $u^k$, the order at zero is at least
$k-3^{s-1}$. For $s>q-1$ it is strictly positive by the depth
$q-1$ denominator. Thus only $k=3^{s-1}$ can contribute. For
$s\ge2$, the coefficient $\binom{i}{3^{s-1}}$ runs through the
three trits once on each triple of lifts from depth $s-1$ to s.
This follows by the order of 2 modulo $3^{s+1}$ and the base-three
binomial formula. By induction $\eta_s(y)$ is a fixed multiple
of $y\bmod3$, including zero on nonunits. The contribution vanishes
on each triple.

For $s=1$ write $i=e+2j$ with e fixed in $\{0,1\}$. Since
$4=1+3$ we have $y_i=y_e+j\bmod3$. Thus the sum of
$i\eta_1(y_i)$ over the three residues is $2\sum_y y^2=1\bmod3$.
With the minus from $(1-u)^i$, this term contributes
$-2^{-(q-2)}$. Restoring the common sign, we get
$$
          2\eta_q(z)=-z\big(2^{-(q-1)}-2^{-(q-2)}\big)
                         =z\,2^{-(q-1)} .
$$
Multiplication by $2^{q-1}$ gives (1) and closes the induction.

For example, if $D=m+q-1$ then $(a_{q,i+j}(z))_{0\le i,j<D}$
has determinant prime to three. The denominator gives a monic
forward recurrence of length D valid from index zero. A nontrivial
dependence of these columns modulo three would give a shorter
recurrence, since the first D zero terms of a linear combination
of shifts make it identically zero. This contradicts the reduced
denominator. This Hankel matrix uses exact launch counts at sizes
up to $2D-2$ in excess time.

## 2. Both new frequencies and an integral mixed matrix

At $q\ge2$ write $l=m_{q-1}$, $n=m-l$, and
$$
           G(t)=1+t^l+t^{2l}=\Phi_N(t)\Phi_{2N}(t).
$$
Then
$$
       (1-t)^{q-1} E_q(z,t)
                =3 R_q(z,t)-G(t)R_{q-1}(z,t).                  \tag{2}
$$
The preceding level reads z modulo $3^{q-1}$. By (1) every
root of G gives a nonzero value of $E_q$. Hence the time row
has at least $n=4\cdot3^{q-2}$ nonzero modes, including both new
orders N and $2N$. Its least period is m.

Consider the integral lattice $L_q$ of functions on the units
of depth q with sum zero over each lift triple as in
[Mixed §2](../audit/MIXED.md). Define the square matrix $Y_q$ by
the following n columns in any integral basis of $L_q$,
$$
      e_q(\cdot,k+l)-e_q(\cdot,k)\qquad(0\le k<n).
$$
They have triple sum zero by centering. Then
$$
 \boxed{\quad
 |\det Y_q|=|\operatorname{Res}(G,E_q(1,\cdot))|,\qquad
 v_3(\det Y_q)=n-q+1 .\quad}                                   \tag{3}
$$
The local Smith orders are $q-1$ copies of zero and $n-q+1$
copies of one. In $E_q(1,\cdot)$ the first argument is the
endpoint one.

Indeed the recurrence for $C_q^+$, compared at dates differing
by l, shows each column is U applied to the previous one. Its
inhomogeneous term has period l. For the initial step one can
extend the recurrence to all integer dates by periodicity.
Represent a vector v by $\sum_{i=0}^{m-1}v(2^i)t^i$ modulo
$t^m-1$. The lattice consists precisely of multiples of $t^l-1$.
Division by this factor identifies it integrally with
$\mathbb Z[t]/G$, and U acts by $t^{-1}$. The first column,
before division, is $(t^{-l}-1)E_q(1,t)$ because its i-th spatial
coordinate is $e_q(1,i+l)-e_q(1,i)$. Thus after division we have
multiplication by $-t^{-l}E_q(1,t)$ on the basis of inverse powers.
The factor $-t^{-l}$ is a unit. This proves the resultant formula.

Over $\mathbb Z_3$ the two factors of G are comaximal by their
distinct roots modulo three. On each factor use (2). The class
of $R_q$ is a unit by (1). On $\Phi_{2N}$, $1-t$ is a unit, so
all orders are one. On $\Phi_N$ the class $\pi=1-t$ is a
uniformizer and $3$ is a unit times $\pi^{\varphi(N)}$, by
Eisenstein after translation. Here the multiplier is a unit
times $\pi^{\varphi(N)-(q-1)}$, since $\varphi(N)\ge q-1$.
Its cokernel is killed by three and has dimension
$\varphi(N)-(q-1)$ over the residue field. This proves the claim.

Another square matrix stacks all vectors $e_j(\cdot,k)$ in the
direct sum of the trit lattices for $1\le j\le q$, with
$0\le k<m_q$. At depth one include all three residues subject
to zero total sum. The depth-one determinant has absolute value
three. At each higher level subtract from the last $m_q-l$ columns
those l positions earlier, proceeding from the right. The upper
levels vanish in these differences. The new diagonal block is
exactly $Y_q$. The full determinant therefore has ternary order
$$
                    m_q-1-\frac{q(q-1)}2 .
$$
This matrix encodes many depths of the same counting rule.

## 3. The cost of a missing prime

Let $B_j=(4^{m_j}-1)/3^j$ and $P_q=B_q/B_{q-1}$ as in
[Poles](POLES.md), $q\ge2$. Let $D_i$ be the least common
denominator of $h_i$ and put $K_q=P_q/(D_q/D_{q-1})$. Then
$$
                        K_q\mid\det Y_q .                       \tag{4}
$$
Indeed $G(1/4)=3P_q/4^{2l}$. The specialization
$$
 h_q(1)-h_{q-1}(1)
    =\frac{(9/4)^q E_q(1,1/4)}{3(1-4^{-m})}
$$
at any $p\mid P_q$ shows that $E_q(1,1/4)$ vanishes modulo
$p^{v_p(K_q)}$ because $p\nmid 6B_{q-1}$. Evaluating the integral
resultant identity for $G,E_q(1,t)$ gives (4). In particular the
prime 163 missing at depth five in Poles has an integer witness
in this time matrix. Equation (4) is a divisibility, not an
equality. Other roots of G at auxiliary places need not be the
chosen specialization.

[check_time.py](check_time.py) with arguments
`--depth 7 --det 6` checks (1) and both new frequency
orders at every unit through depth seven. It also computes the
integer determinants, resultants and ranks modulo three through depth six,
using SymPy. These are checks of the algebra at finite depths.

The cost parameter has now been kept variable until specialization.
The cyclic ranks have been determined on the new frequencies. An
escape would still be detected by the small **nonnegative** excess
counts at a moving positive endpoint. The rank results apply
uniformly to all units and give no upper bound on those counts.
