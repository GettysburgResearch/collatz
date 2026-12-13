# Mismatches on two paths which have not met

[PAIR_BASIS](PAIR_BASIS.md) improves the coefficients
below by retaining two independent linear forms.

**PROPOSED written result.** Let $x_t,y_t$ be two positive
integer paths for the shortcut
$$
     2x_{t+1}=3^{e_t}x_t+e_t,\qquad e_t=x_t\bmod2
$$
and likewise for y. Put $\gamma=\log_2 3$, $c=\gamma-1$
and $U=1+\max\{\log_2(x_0+1),\log_2(y_0+1)\}$.

If $x_t\ne y_t$ at all K departure dates $0\le t<K$, the
number s of parity mismatches there satisfies
$$
                  s\ge\frac32\log_\gamma(K/U)-O(1).                \tag{1}
$$
The constant is absolute and effective, with no claim of
practical size. The pair need not lie on one trajectory.
The elementary argument in [ROTATIONS §1](ROTATIONS.md)
gives coefficient one. The gain comes from comparing **up
to seven successive gaps** between mismatches. After
rescaling the differences, three successive values satisfy
a short approximate linear relation at the real place.
At the binary place, the valuations are separated by the
gap lengths. We use [Evertse–Ferretti](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf)
(EF), Theorem 2.3 and Proposition 17.5, as in [DYADIC §2](DYADIC.md).

**Cycle application.** For the primitive positive cycles of
[ROTATIONS](ROTATIONS.md), uniformly in all shifts
$0<p<N$, we obtain
$$
             s(p)\ge3\log_\gamma N
                       -3\log_\gamma\log_2 N-O(1).                 \tag{2}
$$
In [EFFECTIVE_ROTATIONS (2)](EFFECTIVE_ROTATIONS.md)
one may replace the first factor m by $3m/2$, keeping
the second entry of the minimum. For each fixed rational
$A>0$, beyond a computable threshold, $s(p)\le A\log_\gamma N$
forces the order $m\le 2A/3$ and
$$
           s(p)\ge\frac{3m}2
                 \left(\log_\gamma N-\log_\gamma\log_2 N-O_A(1)\right).
$$
Indeed in the proof there (1) here replaces its (4)
by the same estimate with coefficient $3/2$. For the
bounded-order conclusion, integrality of m and the resulting
first entry suffice. Then apply (1) here to all m arcs
as at the end of that proof. Take $A=3$ to deduce (2).
No numerical lower bound from a verified range of starts
is used. The thresholds here do not improve the finite
numeric estimates of ROTATIONS.

## 1. Consecutive gaps

A complete gap is a string of agreements followed by one
mismatch, counting the mismatch in the length. Number the
complete gaps starting at zero. Write $a_i$ for the length,
$t_i$ for its start and
$$
            V_i=U+c t_i,\qquad D_i=x_{t_i}-y_{t_i}.
$$
Also set $t_s$ equal to the time just after the last
mismatch (zero if none) and use the same formula for $V_s$.
Since the log height $\log_2(x+1)$ rises at most c per
step, log heights at the start of each gap are at most
$V_i-1$. If the initial agreement part has $q_i$ ones,
the difference just at the mismatch is
$3^{q_i}D_i/2^{a_i-1}$ and is odd. Hence
$$
            v_2(D_i)=a_i-1,\qquad
            a_i\le V_i,\qquad V_{i+1}=V_i+c a_i\le\gamma V_i .      \tag{3}
$$
A possible final string of agreements has length at most
$V_s$ since the states at its start are distinct and their
difference is divisible by the corresponding power of two.
It follows that $U+c K\le\gamma V_s$.

We call a gap large if $a_i\ge65536$. Consider any d successive
large gaps with $3\le d\le7$. Relabel them $0,\ldots,d-1$
locally, **retaining the original envelope** $V_i$, so that
local $V_0$ can be much larger than U. We claim
$$
          V_d\le 1.001 V_0+c(V_{d-2}+V_{d-1})                     \tag{4}
$$
except on a computably bounded number of scales
$n\le V_0<2n$ with $n=2^j$. The count holds jointly for
all paths and all occurrences. We do not bound the largest
exceptional j.

## 2. Two initial values and triangular forms

For the d gaps let
$$
      M_i=3^{q_i}/2^{a_i},\qquad
      P_i=\prod_{h<i}M_h,\qquad Y_i=D_i/P_i
                           \quad(0\le i<d),
$$
using local indices. The path multipliers over gap i are
$A_i M_i,B_i M_i$ where $(A_i,B_i)$ is $(3,1)$
or $(1,3)$ according to the mismatch direction.
The constant term of any shortcut word of length l lies
between zero and $(3/2)^l$, by comparing the branches on
nonnegative reals with the all-ones word.

Use the following d forms evaluated at Y at the real place.
Start with $L_0=Y_0$, $L_1=Y_1$. Then for $0\le i\le d-3$
put
$$
   L_{i+2}=
   \begin{cases}
       Y_{i+2}-4Y_{i+1}+3Y_i,& A_i=A_{i+1},\\
       Y_{i+2}-3Y_i,& A_i\ne A_{i+1}.
   \end{cases}
$$
These form a triangular basis. We have
$$
       |L_{i+2}|\le 5\cdot2^{c(a_i+a_{i+1})}/P_{i+2}.              \tag{5}
$$
Indeed multiply by $P_{i+2}$. In the first case the
linear terms from the two initial states at date $t_i$
cancel since both 1 and 3 satisfy $X^2-4X+3=0$.
In the second case $A_i A_{i+1}=B_i B_{i+1}=3$.
The difference of the two-step compositions' constant
terms costs at most $2^{c(a_i+a_{i+1})}$, where each
step here is a whole gap. In the first case the intermediate
difference costs at most $4M_{i+1}2^{c a_i}$ more, proving
(5).

Use coordinate forms at all finite places. At two and
three their product for coordinate i is
$$
         |Y_i|_2 |Y_i|_3
             =P_i |D_i|_2 |D_i|_3\le P_i 2^{1-a_i}.
$$
All coordinates are integral away from two and three.
Let Q be the product of the absolute values of all forms
at $\infty,2,3$, using the indicated basis at each place.
There are no zero evaluations, as seen also in §3 below.
From (5) and $|D_i|\le2^{V_i}$ we have
$$
 \begin{aligned}
   \log_2 Q
     &\le V_0+V_1+c\sum_{i=0}^{d-3}(a_i+a_{i+1})
                           -\sum_{i=0}^{d-1} a_i+4d\\
     &=V_{d-2}+V_{d-1}-(V_d-V_0)/c+4d .                            \tag{6}
 \end{aligned}
$$
This telescoping uses both terms of each adjacent pair.
Consequently a failure of (4) for $V_0\ge10^5$ implies
$\log_2 Q<-0.001 n$.

## 3. Exceptional scales

The binary valuations
$$
            v_2(Y_i)=\sum_{h=0}^i a_h-1
$$
increase by at least 65536 each time. Thus there is no
nonzero integral equation on Y with all coefficients
strictly below $2^{65536}$ in magnitude. The term of least
valuation would be unique. In particular none of the
chosen forms vanish.

The absolute logarithms of the form evaluations at
$\infty,2,3$ are bounded by $500 n$ in base two.
Indeed $V_i\le\gamma^7 V_0<26V_0$,
$\sum a_i<45 V_0$, and factoring out a common denominator
$3^{\sum q_i}$ gives integers of size at most
$8\cdot 2^{(26+45+72)V_0}$ for the forms. The denominator
is at most $2^{72V_0}$. These bounds also cover the
individual coordinates.

Apply the grid argument of [DYADIC §2](DYADIC.md) to
these rational bases in dimension d with $\tau=0.001$,
rounding the normalized logs upward in steps at most
$\tau/(12d)$. There are computably many arrays and form
patterns. For each, EF Theorem 2.3 gives a computable
count of dyadic scales on which $\log_2 Q<-\tau n$
can occur outside a single proper rational space T.
In this use all outside denominators are one. The EF
parameter in that argument is $2^{Cn}$ for a fixed
sufficiently large C and is distinct from the product Q
in (6).

By EF Proposition 17.5 and the bound following its
equation (2.21), the Euclidean height of T is at most
$6^{4^d}$ since the forms have Euclidean norms below six.
A proper rational subspace has a nonzero integral equation
whose largest coefficient is at most its Euclidean height.
Indeed, use the equation obtained by wedging a variable
vector with a primitive integral Plücker vector for T
and taking a nonzero coordinate form. Since
$6^{4^7}<2^{65536}$, Y cannot lie in T. Adding the finitely
many startup scales and summing over the grids, bases and
dimensions proves the claim (4).

## 4. Charging the gaps

Set $\rho=\gamma^{2/3}$. Partition the s complete gaps,
starting at zero, into blocks as follows. Take seven
successive large gaps when possible. Otherwise take the
initial run of at most six large gaps and the next small
gap. Finish with any remaining run of at most six large
gaps, which costs a bounded factor by (3).

A block is exceptional if (4) fails for any prefix of
three to seven large gaps of that block. In each such
case V more than doubles during the block by (4)'s
failure since $1.001+2c>2$. As V increases, the starting
dyadic scales of these exceptional blocks are distinct.
By §3 there are only computably many of them. Each costs
at most a factor $\gamma^7$.

For an ordinary block, its first j large gaps cost a
factor at most $F_j$ on V, where
$$
   F_0=1,\quad F_1=\gamma,\quad F_2=\gamma^2,\qquad
   F_j=1.001+c(F_{j-2}+F_{j-1})\quad(3\le j\le7).
$$
This follows inductively from (3) and (4).
We have $F_7\le\rho^7$ and $F_j\le\rho^{j+1}$
for $0\le j\le6$, with equality at $j=2$.
For instance, bounding $\gamma$ by $1.584<\gamma<1.585$
gives the following strict upper bounds. The comparisons
with the powers of $\rho$ can be made by cubing and
using the lower bound on $\gamma$.

| j | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|
| upper bound on $F_j$ | 3.398 | 4.459 | 5.597 | 6.884 | 8.302 |

Hence every ordinary block of b gaps, including any final
small gap in it, takes V to at most $\rho^b V+65536$.
The additive errors give a convergent geometric sum
after dividing by $\rho$ raised to the cumulative number
of gaps. Exceptional blocks and the unfinished run contribute
a computably bounded product of extra factors. We conclude
$V_s\ll \rho^s U$. Together with $U+c K\le\gamma V_s$
this gives (1).

The proof allows arbitrary traffic among the states before
the pair meets. It gives no upper bound on a meeting time
and no exclusion of escaping trajectories.
