# Keeping two independent forms when the mismatch gaps vary

**PROPOSED written result.** Let the two positive integer
shortcut paths, U, K and s be as in [PAIRS](PAIRS.md).
In particular the paths are distinct at each of the K
departure dates. Put
$$
     \gamma=\log_2 3,\qquad c=\gamma-1,\qquad
     R=\frac{c+\sqrt{c^2+4c}}2=1.1113266\ldots .
$$
Then for every fixed $\lambda>R$
$$
                     s\ge\log_\lambda(K/U)-O_\lambda(1).           \tag{1}
$$
For rational $\lambda>R$ the constant is computable.
This gives a limiting coefficient
$\log_R\gamma=4.36325\ldots$ in front of
$\log_\gamma(K/U)$ as $K/U\to\infty$.

Hence on every primitive shortcut cycle, uniformly in all
nonidentity shifts, with notation as in [ROTATIONS](ROTATIONS.md),
$$
       s(p)\ge2\log_\lambda N
                    -2\log_\lambda\log_2 N-O_\lambda(1).           \tag{2}
$$
In particular $s(p)\ge(8.72650\ldots-o(1))\log_\gamma N$.
More generally [EFFECTIVE_ROTATIONS (2)](EFFECTIVE_ROTATIONS.md)
holds with its first entry replaced by
$$
        m\left(\log_\lambda N-\log_\lambda Z
                                 -O_\lambda(\log_2\log_2 Z)\right).
$$
For the deduction take $R<\lambda<\gamma$, since larger
values follow. Use (1) in place of (4) there, just as
in [PAIRS](PAIRS.md). If $s(p)\le 2\log_\lambda N$ this
first entry implies $m\le2$ for large N, so $m=2$.
Both half-laps start at log heights $O_\lambda(\log N)$
by ROTATIONS (4) when the first starts at a minimum.
Apply (1) on each half-lap to obtain (2). This improves
the asymptotic constant only. We make no claim of practical
thresholds or of excluding extra cycles.

[check_pairs.py](check_pairs.py) checks the numerical
constants by rational inequalities and the basis operations
for all retention and mismatch patterns with seven gaps.
These finite tests supplement the proof for arbitrary d.

The improvement over PAIRS comes from allowing arbitrarily
many gaps at once. We can skip the short ones, even when
this leaves adjacent observations with proportional leading
forms. The key accounting is that an observation either
enters an independent set or *replaces* a member of it.
The remaining real cost telescopes to the final set of at
most two members.

## 1. A bound for every fixed number of gaps

Use the notation of PAIRS §1, including its elementary (3).
Fix any $d\ge3$ and relabel any d successive complete gaps
$0,\ldots,d-1$ locally. Keep the original envelope
$V_i=U+c t_i$, where $t_i$ is the start date.
We claim that
$$
                    V_d\le 2 V_0+c(V_{d-2}+V_{d-1})                \tag{3}
$$
except for a computably bounded number of dyadic scales
$n\le V_0<2n$ with $n=2^j$, jointly over all paths and
positions. All constants in this step may depend on d.

Let $a_i$ count the agreements and terminal mismatch
in gap i. As before, $q_i$ counts its common ones before
the mismatch, $D_i=x_{t_i}-y_{t_i}$ and
$$
           P_i=\prod_{h<i}3^{q_h}2^{-a_h},\qquad
           Y_i=D_i/P_i\quad(0\le i<d).
$$
Let $A_i$ and $B_i$ be the products of the factors 3
from odd inputs at **mismatches only** on the two paths
over gaps $h<i$. Thus the two full multipliers from the
local start are $P_i A_i,P_i B_i$. Write
$$
                     v_i=(A_i,-B_i).
$$
Each entry is an integer of magnitude at most $3^d$.
For any $r\le j$ the affine maps from date $t_r$ give
$$
  Y_j=\frac1{P_r}
           \left(A_j\frac{x_{t_r}}{A_r}
                          -B_j\frac{y_{t_r}}{B_r}\right)
                +\frac{E_{r,j}}{P_j},
  \qquad |E_{r,j}|\le 2^{c(t_j-t_r)} .                             \tag{4}
$$
Indeed each affine constant term belongs to the interval
from zero to the indicated bound, by comparison with the
all-ones word.

Put $B_d=(4d+4)4^d$. Retain just the indices i with $a_i\ge B_d$.
The omitted lengths sum to at most $dB_d$. With at
most one retained index, $\sum a_i\le V_{d-1}+dB_d$
already implies (3) for $V_0\ge 10dB_d$. Suppose henceforth
there are b retained indices with $2\le b\le d$.
We work with these b coordinates of Y.

## 2. A triangular basis and the real cost

Process the retained indices in order. Keep a set I of
earlier indices whose $v_j$ are independent, initially
empty. Put $C_d=6\cdot3^{2d}$.

* If $v_i$ is independent of the current set, take the
  real form $L_i=Y_i$ and insert i. Then
  $P_i|L_i|\le2^{V_i}$.
* Otherwise express $v_i$ as a linear combination of
  those $v_j$. Clearing denominators gives
  $\sum_j b_j v_j=0$ on i and the used indices of I,
  with integral coefficients, $b_i\ne0$, and
  $\sum |b_j|\le C_d$. This follows by the $2\times2$
  minors in rank two and single entries in rank one.
  Let r be the earliest **used** index of I, so $b_r\ne0$.
  Take $L_i=\sum_j b_j Y_j$ and replace r by i in I.
  The new set is independent by the nonzero coefficient
  at r. By (4) the leading terms cancel and
  $$
               P_i|L_i|
                  \le\sum_j |b_j|(P_i/P_j)2^{c(t_j-t_r)}
                  \le C_d\,2^{V_i-V_r}.                           \tag{5}
  $$
  Indeed $P_i/P_j\le2^{c(t_i-t_j)}$ since the included
  common ones number at most $t_i-t_j$.

These forms are a triangular basis by the nonzero coefficient
at each new i. In both cases the log cost apart from
$\log_2 C_d$ is exactly the **change** in $\sum_{j\in I}V_j$.
Therefore
$$
        \sum_i\log_2(P_i|L_i|)
            \le V_{d-2}+V_{d-1}+d\log_2 C_d ,                     \tag{6}
$$
where the sum ranges over retained indices. The final set
has size at most two and V is increasing.

## 3. Finite places and exceptional scales

Use the coordinate basis at the finite places. As in PAIRS,
$$
          |Y_i|_2|Y_i|_3\le P_i 2^{1-a_i},\qquad
                   v_2(Y_i)=\sum_{h=0}^i a_h-1 .
$$
Between consecutive **retained** coordinates the valuations
increase by at least $B_d$. Consequently Y satisfies
no nonzero integral linear equation with coefficients
strictly smaller in magnitude than $2^{B_d}$.
In particular every form evaluation used above is nonzero.

For the product Q of all form evaluations in absolute value
at $\infty,2,3$, (6) gives
$$
   \log_2 Q\le V_{d-2}+V_{d-1}-(V_d-V_0)/c
                           +dB_d+d(1+\log_2 C_d).                \tag{7}
$$
A failure of (3) for $V_0\ge10dB_d$ thus gives
$\log_2 Q<-n$.

For fixed d all form systems are from a computable finite
list. Coordinates are integral away from two and three.
The log absolute values of all evaluations at the three
places are bounded in magnitude by a computable multiple
of n. Indeed $V_i\le2\gamma^d n$,
$\sum a_i\le2\gamma^d n/c$, and one can use the common
denominator $3^{\sum q_i}$ with numerator sizes bounded
by $C_d\,2^{2\gamma^d n}6^{\sum a_i}$.

Use [DYADIC §2](DYADIC.md) with $\tau=1$ exactly as
in PAIRS §3. This gives a computable bound on the number
of dyadic scales outside a proper rational space per
grid array, by [Evertse–Ferretti](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf)
Theorem 2.3. Here all forms have Euclidean height at most
$C_d$, so by EF Proposition 17.5 the exceptional space has
Euclidean height at most
$$
             C_d^{4^b}<2^{B_d}.
$$
As in PAIRS §3 it has a nonzero integral equation within
that bound by its primitive Plücker coordinates.
The retained Y cannot satisfy the equation. This proves
the asserted bound on exceptional scales in (3).

## 4. Sliding the d-gap bound

For any fixed $\lambda>R$, take d large enough that
$$
                \lambda^d\ge 2+c(\lambda^{d-2}+\lambda^{d-1}).
$$
This is possible since $\lambda>R>1$ and
$\lambda^2>c(1+\lambda)$. A strict inequality can be
found effectively for rational $\lambda$.

Use (3) on every d-gap window of the full sequence of
complete gaps. A failing window more than doubles V.
Among windows having the same starting index modulo d,
the failing ones have distinct starting scales since
they do not overlap in gaps. Thus there are at most
a computably bounded number of failing windows in total.
If $E_j$ counts the failures in the first j complete gaps,
induction gives
$$
                   V_j\le\gamma^{d+E_j}\lambda^j U .
$$
Use the elementary $V_j\le\gamma V_{j-1}$ for $j<d$
or on failure at j. Otherwise apply (3) ending at j,
monotonicity of E and the choice of d. Since
$U+c K\le\gamma V_s$, this proves (1).
