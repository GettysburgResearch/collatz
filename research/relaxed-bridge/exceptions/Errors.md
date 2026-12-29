# Arithmetic of the ternary Fourier paths

**Explore · PROPOSED.** This is the arithmetic ingredient of
[Blocks](Blocks.md). We adapt the scale-counting argument of
[Cheng, Fang, Ma and Zhang, §§6–7][cfmz]. In our direction the
observable depth before a step comes from a *real* absolute
value. A different Subspace Theorem estimate is therefore needed.
The sole imported result in this file is the [Subspace Theorem for
$S$-integers, Bilu (2008), Theorem 2.5][st], used over the
rationals with $S=\{\infty,2,3\}$.

## 1. Paths and depths

Let $P=3^b<Q=2^u$, $\beta=Q/P$. Fix
$1/2<B<Q/(P+Q)$ and a threshold $\vartheta\in[1/2,B]$.
Use lifts $z_j\in[\vartheta-1,\vartheta)$ of a path of length
$n$ from Blocks. Define its errors and their index set by
$$
 e_j=Pz_{j+1}-Qz_j\in\mathbb Z,\quad
 J=\{0\le j<n:e_j\ne0\},\quad k=|J|.
$$
The absolute value of every error is at most $B(P+Q)<Q$.
Given the initial lift and the past errors, the next pre-step
lift $z_j$ is known. Thus the depth
$$
 d_j=\min\big\{n-j,\lfloor\log_\beta(B/|z_j|)\rfloor\big\}
$$
is known too, with depth $n-j$ at zero. When $e_j=0$, the depth
drops by exactly one. In particular the number of steps with
$d_j\le R$ is at most $(R+1)(k+1)$.

## 2. Many errors after a departure at large depth

Fix an integer $H>1+\log P/\log\beta$. For every integer
$K\ge1$, all sufficiently large integers $m$ have the following
property, uniformly in the paths and thresholds:
$$
      i\in J,\ d_i\ge Hm\quad\Longrightarrow\quad
               |J\cap[i+m,i+Hm)|\ge K.                           \tag{1}
$$
In particular, starting at zero with $z_1\ne0$, we have
$i=0\in J$ and $d_0=n$. Use disjoint intervals in (1) with
$m$ increasing by factors $H$. As $K$ is arbitrary this gives
$\min k/\log n\to\infty$ for those paths.

To prove (1) suppose it fails along $m\to\infty$. Subtract the
homogeneous solution on the specified interval, putting
$$
 w_l=z_{i+l}-\beta^l z_i,\qquad 0\le l\le Hm .
$$
Then $w_0=0$, $|w_l|\le2B$, and $P w_{l+1}=Qw_l+e_{i+l}$.
For large $m$, $|e_i|\le PB+QB\beta^{-Hm}<P$, and $e_i\ne0$.
Therefore
$$
         w_m=A/P^m,\quad A\in\mathbb Z,\quad
            A\equiv Q^{m-1}e_i\not\equiv0\pmod P .              \tag{2}
$$
Solving the recurrence from $m$ to $Hm$ yields
$$
 \left|w_m+
     \sum_{l=m}^{Hm-1}(e_{i+l}/P)\beta^{-(l-m+1)}\right|
                               \le 2B\beta^{-(H-1)m}.             \tag{3}
$$

There are fewer than $K$ nonzero summands after $w_m$. Pass to
a subsequence where their number, order and error coefficients
are fixed, and every consecutive difference of their exponents is
constant or tends to infinity. Combine runs of constant differences.
Each combined term has the form $x_j=c_j\beta^{-t_j}$ for a fixed
nonzero rational $c_j$ and the first exponent $t_j$ of its run.
Indeed to combine offsets from zero to $d$, multiply the proposed
coefficient by $P Q^d$. Modulo $Q$ this leaves the final error
times $P^d$, which is nonzero. Thus the resulting exponents are
between one and $(H-1)m$, and $t_{j+1}-t_j\to\infty$.
There must be at least one run, since otherwise (2) contradicts
(3) and $\beta^{H-1}>P$.

Apply the Subspace Theorem to the vector
$x=(w_m,x_1,\ldots,x_r)$ of $S$-integers. The numbers $c_j$
have denominators with primes only in $S$. At infinity use the
sum of all coordinates and the last $r$ coordinate forms.
At $2,3$ use all coordinate forms. These systems are independent
at each place. The product of all resulting absolute values is
at most
$$
                 C\beta^{-(H-1)m}P^m .
$$
Indeed (3) bounds the sum, $|w_m|_2 |w_m|_3\le P^m$, and the
product over places of each $|x_j|_v$ is constant because
$\beta$ is an $S$-unit. The projective height is at most
$\exp(C'm)$ by the bounds on $A,t_j$ and denominators.
The displayed estimate therefore meets the hypothesis
$\prod_{v,l}|L_{v,l}(x)|_v\le\operatorname{Height}(x)^{-\delta}$
for some fixed $\delta>0$ and all large $m$.

There must be a fixed nontrivial rational linear relation along a
subsequence. Its $w_m$ coefficient vanishes, since (2) gives
$v_3(w_m)\to-\infty$ while all $v_3(x_j)$ are bounded below.
Among the remaining nonzero coefficients the term of least index
dominates in the real norm by the diverging gaps. This is a
contradiction and proves (1).

## 3. Large depths have small total logarithmic cost

If $i<j$ lie in $J$ and $r=\min(d_i,d_j)$, then
$$
                    j-i\ge c r,\qquad
                 c=\frac{\log\beta}{\log(2Q)}>0 .               \tag{4}
$$
Indeed with $l=j-i$, the integer
$P^l z_j-Q^l z_i=\sum_{t=0}^{l-1}e_{i+t}P^tQ^{l-1-t}$
is nonzero. Divide by the power of $Q$ after the last nonzero
term and reduce modulo $Q$. Its absolute value is at most
$2BQ^l\beta^{-r}$. This proves (4).

We spell out the dyadic counting argument because a mere bound
$\sum_{i\in J}\log(2+d_i)=O(k)$ would lose the small constant
needed in [Packing](Packing.md). We need
$$
    T_R=\sup_{k\ge1}\frac1k\sum_{i\in J:\ d_i>R}\log(2+d_i)
                         \longrightarrow 0                      \tag{5}
$$
where the supremum is over all such paths, lengths, starts and
thresholds at fixed $P,Q,B$. Fix $K\ge1$ and put
$$
 g_r(a)=\min(K,|J\cap[a,a+r)|),\qquad
                 S_r=r^{-1}\sum_{a\in\mathbb Z}g_r(a).
$$
Then $S_r\le k$ and
$2r(S_r-S_{2r})=\sum_a(g_r(a-r)+g_r(a)-g_{2r}(a-r))$.
Each summand is nonnegative and equals $K$ if both halves
contain at least $K$ errors.

Use $r=2H^2 m$ with $m$ sufficiently large for (1).
For each $i\in J$ with $d_i\ge r$, all integers
$a\in[i+Hm,i+2Hm)$ give such a term. The two halves contain
respectively $[i+m,i+Hm)$ and $[i+2Hm,i+r)$.
By (4) each $a$ is counted for at most $1+1/c$ different $i$.
Writing $N_r=\#\{i\in J:d_i\ge r\}$ gives
$$
                 N_r\le C_H (S_r-S_{2r})/K
$$
with a constant depending also on (4) but independent of $K$.
Take $r_m=r_0 2^m$ along this progression with $r_0$ large enough
for the chosen $K$. We get $\sum_{m\ge0}N_{r_m}\le C_H k/K$.
For $l\ge1$, $lN_{r_l}\le\sum_{m<l}N_{r_m}$.
Thus summing the logarithms at depths above $r_l$ costs at most
$$
        N_{r_l}\log(2+r_0)+ C\sum_{m\ge0}N_{r_m}.
$$
The first term divided by $k$ tends uniformly to zero as $l\to\infty$
at fixed $K$. Then let $K\to\infty$. This proves (5).

## 4. Conditional entropy

Assume the start and $k$ are fixed. For any random path write
$h_j$ for the entropy of the conditional distribution of $e_j$
given the realized errors before $j$. Then
$$
       \sum_{j<n}\mathbb E[\mathbf1_{d_j>R}h_j]
                   \le \sigma(R) k,\qquad \sigma(R)\to0 .         \tag{6}
$$
The total entropy of all errors is $O(k)$ uniformly in $n$.

For (6) list the $k$ pairs $(d_j,e_j)$ at successive nonzero
errors, replacing each with $d_j\le R$ by a blank. Each blank
has weight one and every retained pair weight $(2+d_j)^{-2}$.
The sum of weights for a single entry is at most
$1+2Q/(R+1)$. By (5) each entire list has product weight at
least $\exp(-2kT_R)$. Its entropy is therefore at most
$k(2T_R+\log(1+2Q/(R+1)))$. At depth $>R$, given the past and
the list, the next error is determined. Indeed the next list
entry would have to show the present depth for that error to be
nonzero, and once one takes a zero step the depth drops.
By the chain rule, the left side of (6) is bounded by the entropy
lost when the list is revealed. This proves (6). Adding the at
most $(R+1)(k+1)$ shallow steps for one fixed large $R$ proves
the total bound for $k\ge1$. At $k=0$ the errors are deterministic.

[cfmz]: https://arxiv.org/html/2612.33422v1
[st]: https://www.numdam.org/item/AST_2008__317__1_0.pdf#page=7
