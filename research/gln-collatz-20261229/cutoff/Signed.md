# A six-step merger gives full uniqueness on invariant laws

**Explore · PROPOSED · elementary.** This strengthens the atomic
result of [Torsion](Torsion.md). Write $T(2x)=x$, $T(2x+1)=3x+2$
on the binary integers. For a **finite signed** T-invariant Borel
measure $\mu$, form the arrays
$$
        J_l(\mu)=\pi_l P_{l-1}\cdots P_1\Omega_*\mu
$$
of Torsion (8). Here $\pi_l$ projects to residues modulo $2^l$,
and $\Delta_l$ keeps the difference from the uniform lift of
the preceding projection.

**Theorem.** The data $\Delta_l J_l(\mu)$ at all sufficiently
large l determine $\mu$ up to a multiple of binary Haar measure.
The full $J_l(\mu)$ at all sufficiently large l determine
$\mu$ uniquely. This includes its entire nonatomic part. In
particular different subsequential limits in Torsion (6) cannot
give the same limiting array. If all those measurements converge,
the orbit measures in (6) converge weakly by compactness.

We prove injectivity first for the part of the observation that
discards the parity bit. This is the place where invariance matters.

## 1. A missing scalar

Write $D(x)=2x$, $B(x)=6x+1$ and $\phi(x)=9x+2$. Thus
$\Omega D=B$, $\Omega B=B$, $TD=I$ and $TB=\phi$.
Suppose $\Omega_*\mu=0$. Pull back the even restriction of
$\mu$ by D to a measure $\alpha$. Since B is a bijection onto
the odd set we have
$$
     \mu=D_*\alpha-B_*\alpha=\alpha-\phi_*\alpha .                \tag{S1}
$$
The second equality is T-invariance. Since $\phi$ preserves
parity, $\mu$ has zero mass on each parity, and hence
$\alpha$ has total zero. Put $\alpha_l=\pi_l\alpha$ and
$\mu_l=\pi_l\mu$. Thus $\alpha_1=(c,-c)$.

There is **at most one** lift at each step from $\alpha_{l-1}$
to $\alpha_l$, for $l\ge2$. Indeed
$$
  \mu_l(2x)=\alpha_{l-1}(x),\quad
  \mu_l(6x+1)=-\alpha_{l-1}(x),\quad
  \alpha_l(\phi x)-\alpha_l(x)=\mu_l(\phi x).                    \tag{S2}
$$
Here the arguments are reduced at their indicated precisions.
The permutation $\phi$ cycles through each parity. In fact
$\phi^j x-x=(9^j-1)(4x+1)/4$, of valuation $1+v_2(j)$
for positive j, by squaring from 9 and summing an odd number of
odd terms for the odd multiplier. Thus the last difference
determines the values up to a constant on each parity. The lift
condition fixes the two constants.

The particular entries needed are
$$
 \begin{array}{c|rrrrrr}
    l &1&2&3&4&5&6\\ \hline
    \alpha_l(46\bmod 2^l)&c&0&0&0&c/2&3c/4 .
 \end{array}
$$
For reproducibility, start the two partial sums with $a(0)=a(1)=0$.
On each parity start at its least element and repeatedly set
$a(\phi x)=a(x)+\mu_l(\phi x)$ until just before returning.
On parity i add $(\alpha_{l-1}(i)-a(i+2^{l-1}))/2$ to all its
values, since the two lifts of i sum to $\alpha_{l-1}(i)$.
This is the entire finite computation in
[check_signed.py](check_signed.py), which also checks every
difference and lift equation with rational arithmetic for $c=1$.

## 2. Killing the scalar by total variation

The two trajectories
$$
 \begin{array}{c|rrrrrrr}
   &0&1&2&3&4&5&6\\ \hline
    &46 &23 &35 &53 &80 &40 &20\\
    &416&208&104&52 &26 &13 &20
 \end{array}
$$
have initial values related by $\phi$ and have three and one
odd departures respectively. Replacing 46 by $46+64z$ changes
the second start by $9\cdot64z$ and preserves both parity lists
through the six departures. Each final value changes by $27z$.
Thus $T^6 x=T^6\phi x$ on the entire cylinder
$C=46+64\mathbb Z_2$.

Use $\|\ \|$ for total mass of the variation. By disjointness
and bijectivity onto the two parity classes in (S1),
$\|\mu\|=2\|\alpha\|$. But pushing the other expression of (S1)
through six steps, the restriction of $\alpha$ to C cancels
exactly. By invariance,
$$
      2\|\alpha\|=\|\mu\|
       =\|(T^6)_*\alpha-(T^6\phi)_*\alpha\|
       \le 2\|\alpha\|-2|\alpha|(C).
$$
This forces $\alpha_6(46)=0$, so $c=0$. Uniqueness of the lifts
proves $\alpha=0$, and hence $\mu=0$.

This step excludes a formal solution of the finite difference
equations by using a property of actual finite measures. No
bound on disagreement of two typical long trajectories is needed.

## 3. Recovering the other stages

Apply the result to differences of two laws. Suppose all high
$\Delta_l J_l(\mu)$ vanish. By Torsion (9), the signed measure
$P_1\Omega_*\mu$ then has a locally constant Haar density.
Write $\xi=\Omega_*\mu$ and $U(y)=3y+2$, so $P_1=I+U_*$.
Since U is a Haar-preserving bijection on the binary integers,
the singular part $\zeta$ of $\xi$ satisfies
$U_*\zeta=-\zeta$. Thus $(U^2)_*\zeta=\zeta$.

In the coordinate $y+1$ this square is multiplication by 9.
On each set $y+1=2^h v$ with h fixed and v in a fixed odd
class modulo 8, its reduction at each higher precision is
a single cycle. Indeed $v_2(9^j-1)=3+v_2(j)$, so all lifts
of that class belong to one orbit. Invariance makes the
restriction a multiple of Haar there, which must be zero by
singularity. This leaves just $y=-1$, fixed even by U, where
the negative sign forces zero as well. Thus $\xi$ is absolutely
continuous.

Both T and $\Omega$ take absolutely continuous measures to
absolutely continuous measures and singular ones to singular
ones, since they are affine with nonzero slopes on each parity
class. Therefore the singular part of $\mu$ is itself invariant
and is killed by $\Omega_*$. Sections 1–2 show it vanishes.
The only absolutely continuous invariant measures are multiples
of Haar, by the parity shift argument of Torsion §4, also valid
for signed measures. Conversely Haar gives constant entries
at every level since $\Omega$ gives uniform odd residues and
each remaining branch permutes the odds. A single total
$\sum_a J_l(\mu)(a)=2^{l-1}\mu(\mathbb Z_2)$ fixes the multiple.
This proves the theorem.

The argument separates limiting orbit laws from one another.
It gives no reason that the data of a nonempty failing family
vanish. In particular weak convergence of all its measured
statistics alone would be insufficient.
