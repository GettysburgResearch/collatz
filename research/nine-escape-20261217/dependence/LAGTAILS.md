# The size distribution of starts that merge at equal odd time

**D16, PROPOSED written proof.** We use [Shells](SHELLS.md)
and its inputs, in particular [Transfer](../nine/TRANSFER.md).
One elementary exponential estimate is taken from
[Gaussian §1](../../further-20261216/sieve/GAUSSIAN.md).
The stronger Gaussian estimate with its progression input is
unnecessary.

On any escaping component C choose an odd reference X. Continue
with odd states, lag $k(x)$, $D(x)=x/w(x)$, $B=\ln(4/3)$ and
$N_m(X)$ from Shells. Let
$$
 M_j=M_C(j)=\sum_{x\in C:\,k(x)=j}\frac1{D(x)},\qquad
 L_j=\min\{x\in C:k(x)\ge j\}.
$$
Only odd positive x are included. For a fixed integer k let
$$
 F_k(t)=\sum_{x\in C:\, k(x)=k,\ \ln x\ge t}\frac1{D(x)} .
$$
Thus $M_k=F_k(0)$. Finiteness, the limit zero of $M_j$ at
positive infinity and a power bound in $L_j$ are already in
[Slices](../nine/SLICES.md). This note relates the **size tail
on one fixed slice** to the masses on the slices farther out.

**Theorem.** For $0<\epsilon<1/2$ and all sufficiently large t,
uniformly in the component and the lag,
$$
  M_{k+\lceil(1+\epsilon)t/B\rceil}
    \ll_\epsilon F_k(t)
    \ll_\epsilon M_{k+\lfloor(1-\epsilon)t/B\rfloor}
                              +e^{-c_\epsilon t},                 \tag{1}
$$
where $c_\epsilon>0$. In particular the following are equivalent.
$$
\begin{array}{ll}
\text{(i)} & \displaystyle \lambda_*=\liminf_{j\to\infty}\frac{\ln L_j}{j}>0,\\[4pt]
\text{(ii)} & M_j\ll e^{-c j}\text{ for some }c>0,\\[2pt]
\text{(iii)}& \displaystyle
             \sum_{x\in C:\,k(x)=k}x^{-s}<\infty
        \text{ for some }s<1\text{ on any one fixed slice},\\[4pt]
\text{(iv)} & \displaystyle \limsup_{m\to\infty}
                    \frac{\log_2 N_m(X)}m<1.
\end{array}                                                       \tag{2}
$$
One slice in (iii) suffices, and in that case the same s can
be taken sufficiently close to one on **all** fixed slices.
This is a dichotomy on the full component. Growth along the
reference trajectory alone need not control the smallest state
of a large lag, since a different path may merge very late.

In fact
$$
      \limsup_m\frac{\log_2 N_m(X)}m\ge\frac B{B+\lambda_*}.     \tag{3}
$$
If $\lambda_*=0$, this forces $N_m=2^{m-o(m)}$ on a subsequence
though $\sum 2^{-m}N_m$ converges. There is a test for every
logarithmic moment, for any fixed $p>0$,
$$
 \sum_{m\ge1}m^p 2^{-m}N_m(X)<\infty
       \quad\Longleftrightarrow\quad
                 \sum_{j\ge1}j^{p-1} M_j<\infty .                \tag{4}
$$
We give no exclusion of either alternative in (2).

## 1. A tail of record states

Call z a record if $A_i(z)<\sigma i$ for all positive i, with
$\sigma=7/4$. Define the decreasing tail
$$
       R_j=\sum_{\substack{z\in C\ \mathrm{record},\ 3\nmid z\\
                           k(z)\ge j}}1/D(z).
$$
We will use
$$
              M_j\asymp R_j,\qquad
              L_j^{-1}\ll R_j\ll L_j^{-c}                      \tag{5}
$$
for absolute positive constants, where c may be small.

For clarity, the identity [Slices (7)](../nine/SLICES.md) can
be proved by a cut on each **infinite** path. From any x in
slice j take the last maximizing d of $A_d(x)-\sigma d$ over
$d\ge0$. The expression tends to minus infinity by boundedness
of $2^{A_d}3^{-d}\Phi^d x$ and $2^\sigma>3$.
Then $z=\Phi^d x$ is a record, $k(z)=j+d$, and the d gaps
read backwards from z satisfy the weak cone $E_d$ of Shells.
Conversely any such cone word at any such record gives exactly
this last maximum. The weight of its source is
$$
                         1/D(x)=3^d 2^{-S_d}/D(z).               \tag{6}
$$
So the mass is $1/D(z)$ times the corresponding $H_d(z)$
from Shells §2 when summed over these words.

Every unit record in $R_j$ contributes at least a constant times
its weight by (7) of Shells. The upper bound by a constant times
$R_j$ holds at first for sources prime to three, since the
successors of any odd x are units and the $H_d$ are uniformly
bounded. A nonunit source always maps to a unit in slice $j+1$,
and at a prescribed target the sum of the predecessor weights
is at most twice its weight, by summing $3\cdot 2^{-a}$ over
the allowed single parity of a. This gives the full upper bound
in (5) since $R_{j+1}\le R_j$.

The reciprocal sum over **all** odd records $z\ge U$ is
$O(U^{-c})$. Indeed in $[2^l,2^{l+1})$ their first l shortcut
bits have at least $\lfloor l/\sigma\rfloor$ ones. Count using
the parity bijection and the exponential binomial tail since
$1/\sigma>1/2$. This proves the last part of (5). For the
other direction apply the last-maximum cut to the unit
$y=\Phi L_j\le2L_j$. Its record z is also a unit, of lag at
least j, and $D(z)=3^d 2^{-A_d(y)}D(y)\le D(y)$ since
$A_d(y)\ge\sigma d$. As $D(y)\ll y$, this proves (5).

## 2. How far out the record lies

We record the only estimate on deviations required here.
For every fixed $\delta>0$,
$$
 \sum_{|u-2d|\ge\delta d}U_d(u,z)\ll_\delta e^{-c_\delta d}
                            \qquad(d\ge1).                       \tag{7}
$$
To see this, take $1/\sigma<\beta<\log_3 2$. Write the inverse
gaps as an outward binary word, each gap giving $G_i-1$ zeros
followed by one. At every positive prefix of length l the number
q of ones satisfies $\beta l-q>0$, by the cone at completed gaps.
Thus $U_d(u,z)$ is bounded by the strict cell at time u and
grade d of [Gaussian §1](../../further-20261216/sieve/GAUSSIAN.md).
For $|u-2d|\ge\delta d$ the grade proportion is bounded away
from $1/2$, so its elementary estimate (3) gives exponential
decay in u, summable for $u\ge d$. Alternatively for $u>8d$
the crude bound $3^d\Pr(S_d\ge u)\le9^d(2/3)^u$ suffices.

Apply the record cut to a point of slice k. We have
$$
        \ln x=\ln z+Bd+a(S_d-2d)+\ln w_d(x),                    \tag{8}
$$
where $a=\ln2$ and $\ln w_d(x)$ lies in an absolute bounded
interval by Shells §1. For the lower bound in (1), retain
unit records with $d\ge(1+\epsilon)t/B$. For a sufficiently
small fixed $\delta>0$ depending on $\epsilon$, the central
part $|S_d-2d|<\delta d$ gives $\ln x\ge t$ by (8).
By Shells (7) and (7) here, this retains a uniformly positive
cone mass at each such record. Use (5) for the lower bound.

For the upper bound first discard records with
$\ln z\ge\epsilon t/4$, at cost exponentially small in t by
the reciprocal estimate and uniform boundedness of $H_d$.
The terms with $d\ge(1-\epsilon)t/B$ now cost at most a
constant times the upper $M$ term in (1) by the cut and (5).
For all remaining d we need
$S_d-2d\ge3\epsilon t/(4a)$. This is impossible at d zero.
At $d\ge c'_\epsilon t$ use (7), since $d\le t/B$. For
smaller d use the crude geometric bound in (7), choosing
$c'_\epsilon>0$ sufficiently small. Both give an exponentially
small cost after summation against the bounded sum of the
record weights. This proves (1).

## 3. Consequences for power sums and identities of offsets

By (5), (i) and (ii) are equivalent. By (1) these are equivalent
to exponential decay of $F_k(t)$ in t for any fixed k. Since
$D(x)\asymp x$, this is exactly (iii), by summing over unit
intervals in $\ln x$ in one direction and Markov's inequality
in the other. At lag zero we have $D(x)=2^m D(X)$ on the class
counted by $N_m$, so (iii) there is equivalent to (iv) by
the root test and finiteness of the negative part. Also for
$p>0$ the integral of $p t^{p-1}F_k(t)$ is exactly the sum
of $(\ln x)^p/D(x)$ on slice k. Using the two comparisons in
(1) with one fixed $\epsilon$ proves (4) at $k=0$.

Finally take $u=L_j$, $y=\Phi u$ and $d=k(y)\ge j+1$. Use
the central inverse words of Shells (8) at y and depth d.
Every source x then has lag zero and
$$
    D(x)=(4/3)^d D(y)=2^m D(X),\qquad
    am=Bd+\ln D(y)-\ln D(X)\le Bd+\ln L_j+O_X(1).
$$
The integer m is common to all the sources by (5) of Shells,
and it tends to infinity. Each source contributes to $N_m$
and there are $\gg (4/3)^d/\sqrt d$ of them. Take j along a
subsequence approaching $\lambda_*$ and use $d\ge j$ to prove
(3).

The [checker](check_shells.py) tests the cut on finite lists
with endpoint conventions and the finite weight formula.
The proof concerns an arbitrary hypothetical escape. The
affine identities it forces compare launches on that component.
They provide no multiplicative dependence at the original launch.
