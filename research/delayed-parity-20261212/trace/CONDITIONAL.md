# How much randomness is needed in a translation?

**PROPOSED written theorem.** For the agreement function
$A_j$ of [SHIFTS](SHIFTS.md) let
$$
        S_n(Y)=\sum_{j\ge n} w_{n,j}\,j^{3/4}A_j(Y),\qquad
                      \sum_j w_{n,j}^2=1
$$
with deterministic real weights and Y Haar uniform on the
binary integers. The same translation Y is used at every date.
Let $\mathcal F_l$ denote its residue modulo $2^l$.

**Leaving a few high bits free.** For any integers
$0\le l_n\le n$ with $n-l_n\to\infty$, and any bounded
continuous f,
$$
 \boxed{\displaystyle
    \mathbb E[f(S_n(Y))\mid\mathcal F_{l_n}]
                   \longrightarrow \mathbb E f(\sqrt V\,Z)
                                   \qquad\text{in }L^2,}          \tag{1}
$$
where Z is standard normal and V is as in SHIFTS. Thus at
one date n we can fix all except an arbitrarily slowly
growing number of the top bits of the translation and
still obtain the normal law for a typical fixed residue.
For that date, if only boundedly many bits are left, a
conditional law has bounded support size and cannot have
this continuous limit in probability.

**Leaving a short interval free.** Write $U_n=n^{3/4} A_n$.
For fixed real t let $L=\lfloor 2^{n+1}3^{-(n+t\sqrt n)/2}\rfloor$,
and put $\overline U_n(Y)=L^{-1}\sum_{0\le r<L}U_n(Y+r)$.
Then for every bounded continuous f,
$$
 \boxed{\displaystyle
    \frac1L\sum_{0\le r<L}
            f(U_n(Y+r)-\overline U_n(Y))
                   \longrightarrow \mathbb E f(\sqrt{V(1-\Phi(2t))}\,Z)
                                    \qquad\text{in }L^2.}         \tag{2}
$$
Here $\Phi$ is the normal distribution function as in
[WIDTH](WIDTH.md). The random center has limiting law
$\mathcal N(0,V\Phi(2t))$. At the critical width $t=0$
the two variances are equal. Both assertions are averaged
over Y. There is no claim of uniformity in the fixed residue
in (1) or in the starting point in (2).

## 1. Two samples from the same conditional law

Let $R,R'$ be iid random shifts, independent of Y. For
(1) take them Haar on $2^{l_n}\mathbb Z_2$. Given Y, the
two samples $Y+R,Y+R'$ are conditionally independent with
the required law. For (2) take them uniform integers in
$[0,L)$. Center each observation at the same $\overline U_n(Y)$.
For the desired $L^2$ conclusions it suffices that the two
observations tend jointly to independent copies of the
claimed limit, by expanding the square. Complex-valued
tests can be handled by their real and imaginary parts.

As in SHIFTS §1 we first truncate to $\mathcal R_j(C)$
with C fixed. Each shifted point is still Haar and
conditional expectation is a contraction in mean square.
Thus the truncation errors in the two samples are
arbitrarily small in mean square in the successive limits
$n\to\infty$, $C\to\infty$. For infinite date lists take
finite truncations with omitted squared weight $o(1)$
before applying the Gaussian lemma.

We use the following observation for either sampling rule.
Condition on the two shifts, leaving Y Haar. Every real
linear combination of the two truncated samples has
coefficients of magnitude $O_C(n^{-1/4})$ at the frequencies
of SHIFTS §2, for a fixed combination. This holds also
after subtracting a conditional mean taken over a shift,
since it only multiplies a coefficient by a number of
modulus at most two in the centered sample. If the
conditional variance tends in probability to a constant,
the combination has the corresponding normal limit by
the lemma there. Indeed from any subsequence pass to
one with almost sure convergence of the variance, apply
the deterministic lemma for almost every pair of shifts
and use bounded convergence on characteristic functions.

## 2. Random high bits

For (1) the individual conditional variances over Y for the
truncated samples both tend to $V_C$ of SHIFTS §3. Their
conditional covariance is
$$
       K(R-R')=\sum_{j,k,c} \rho_{j,k,c}\,
                      e\left(c3^k(R-R')/2^{j+1}\right),\qquad
       \rho_{j,k,c}=w_{n,j}^2j^{3/2}|P_j(c3^k)|^4,
$$
where $j\ge n$ and $(k,c)$ range over the rectangle.
The masses have bounded total, and
$\rho_{j,k,c}\ll w_{n,j}^2/\sqrt j$.
To evaluate the squared mean of K over the shifts, collect
equal characters on $2^{l_n}\mathbb Z_2$. Different dates
remain distinct by their exact orders $2^{j+1-l_n}$.
For fixed j and c the exponents k in any one class agree
modulo $2^{j-1-l_n}$ for large n, by the order of 3 modulo
$2^a$ for $a\ge3$, which is $2^{a-2}$ by repeated squaring.
There are $O_C(1+\sqrt j\,2^{l_n-j})$ such k.
Each collected mass is therefore at most
$$
                    O_C(n^{-1/2}+2^{l_n-n})=o(1).
$$
By orthogonality $\mathbb E|K|^2$ is at most the largest
mass times the total, hence tends to zero. Section 1 and
the Cramér–Wold criterion now give independent normals for
fixed C, then (1) by removing the rectangles.

## 3. Random low digits at the critical width

For (2) write $k_0=(n+t\sqrt n)/2$. In the truncated Fourier
sum for $U_n$ call the terms with $k\le k_0$ low and those
with $k>k_0$ high. The conditional mean is the low part at
Y up to $O_C(n^{-1/4})$ uniformly by [WIDTH (3)](WIDTH.md).
The low part at $Y+R$ differs from the low part at Y by
the same order, deterministically. Indeed the phase
increments are $O_C(3^{k-k_0})$ and sum geometrically.
The use of an integer part for L changes none of these
bounds. Thus for the two centered samples we need only
the high parts at $Y+R$ and $Y+R'$.

Each conditional variance over Y tends to $V_C-W_C(t)$ of
WIDTH (4). The conditional covariance is K as in §2, with
$j=n$, $w_{n,n}=1$, restricted to $k>k_0$. Write $h=c3^k$.
On averaging $|K|^2$ over $R,R'$, a pair of distinct h and
$h'=c'3^{k'}$ contributes the product of the two masses times
$$
       \left|\mathbb E_R e((h-h')R/2^{n+1})\right|^2
                \ll_C 3^{-2(\max(k,k')-k_0)}.                    \tag{3}
$$
Indeed $|h-h'|\gg_C 3^{\max(k,k')}$ by the bounded primitive
multipliers. If the powers are separated by more than
$\log_3(2C)$ this follows by size, and otherwise by
divisibility by $3^{\min(k,k')}$ and distinctness.
The differences are below $2^n$ for large n. Now apply
the geometric sum and the definition of L. The double
sum of the bounds in (3) over exponents above the cutoff
is bounded. Since each mass is $O(n^{-1/2})$, this costs
$O_C(1/n)$ off the diagonal. The diagonal costs
$O_C(n^{-1/2})$. Thus again $\mathbb E|K|^2=o(1)$.
By §1 and $V_C-W_C(t)\to V(1-\Phi(2t))$ we obtain (2).

The same proof gives joint convergence of the two centered
observations with the center to **three independent normal
variables**. The low and high parts have zero covariance
over Y by disjoint Fourier support, even with the shifts
held fixed. The limiting law of the center agrees with
WIDTH (1).
