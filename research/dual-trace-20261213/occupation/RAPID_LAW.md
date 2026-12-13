# Rapid convergence on the integer grid, without level averaging

**Proposed written theorem.** Keep the notation and dependencies
of [INTEGER_LAW](INTEGER_LAW.md). Its conclusion (1) holds with
error $O_{A,\epsilon}(S^{-A})$ for **every** $A>0$. Moreover one
has, uniformly in $S^\epsilon\le k\le S-S^\epsilon$,
$$
     \boxed{\displaystyle
      \sum_{D\in\mathbb Z}
       |h_S(D)-3^{-S} f(D/3^S)\rho_k(D)|
                          \ll_{A,\epsilon} S^{-A}.}                  \tag{1}
$$
Here f is the pointwise real density from
[PR 229, DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md),
$\rho_k$ the density of the stationary trit law on the first
k digits relative to the uniform measure. Using the actual
values of f at rational arguments allows summing its functional
equation before taking a limit. The other new inputs are
[REPEATED_CARRIES](REPEATED_CARRIES.md) and a truncation of
[WHITE_EPOCHS](../labels/WHITE_EPOCHS.md).

## 1. Extra trits with the full elapsed time retained

In INTEGER_LAW (4), the sum-norm error is
$O_{A,\delta}(s^{-A})$ for $1\le r\le s^{1-\delta}$ with
$0<\delta<1$. This more limited unmarked version of
[PR 233, OVERHANG (1)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/OVERHANG.md)
has a short proof by stopping the argument of WHITE_EPOCHS
early.

Indeed in that note's (1) take $n-1-b$ gaps instead of $n-1$,
with $0\le b\le n^{1-\delta/2}$. Use the test of the total
of the retained gaps. The black regions and coordinate system
are unchanged at the retained pairs. Stop the iteration of
§6 as soon as fewer than $n^{1-\delta/4}$ pairs remain
in the full list. Every epoch used is entirely in the
retained list, since even just after the last such epoch
at least $n^{1-\delta/4}/20$ pairs remain up to rounding.
There are $\gg_\delta \log n$ complete epochs. The conditional
mean of the exponential majorant on each can be made smaller
than any fixed positive constant for n large, so all inverse
powers still follow. Unused pairs in the retained list may be
ignored in this majorant.

Apply [INVERSE_EXCESS §1](../labels/INVERSE_EXCESS.md) with
$m=s$, modulus $Q=3^{s+r}$ and $M=3^s$. The good prefix
conditions still hold because $\log_2 Q=(\log_2 3+o(1))s$.
The subtraction now keeps precisely the orders $3^{s+i}$
for $1\le i\le r$. After the prefix of k gaps with $k\le0.9s$
the order is $3^{s-k+i}$ and $s-k$ gaps remain. Apply the
preceding paragraph at $n=s-k+i$, $b=i-1$, retaining the
suffix clock. The single Parseval estimate over the union
of these orders costs the same polynomial factor
$\sqrt{Q2^{-l}}$ as there, since the prefix clock l was
chosen relative to this Q. Summing over prefix and terminal
clocks as in that note proves the assertion.

## 2. Application to the stopped expansion

First [LAUNCH_PROFILE (2)](LAUNCH_PROFILE.md) now has error
$O_A(l^{-A})$ for every A, with exactly the same profile
$G_l$ and $m_l=\lfloor l^{1/20}\rfloor$. Indeed apply
REPEATED_CARRIES (1) with exponent larger than $A+5$ in its
Fourier comparison. Decrease the constant c defining the arc
width there to the allowed value. The large trit and real
tails still cost every inverse power, and the sum of the
square roots of the binomial probabilities costs only
$O(l^{1/4})$ before squaring. No part of the profile itself
depends on c.

We can now apply the argument of INTEGER_LAW §3 at the
single level $s=S$. Here are the changes to the bounds.
Fix a desired exponent A and take the real cutoff $B=S^b$
with b sufficiently large that $B^{-1}+B^{-\eta}\le 2S^{-A-2}$,
using the tail exponent there. Its estimate (7) holds per
length with every inverse power in place of $S^{-\sigma}$,
at cost $B^{1/2}$. The injectivity needed for this bound
already holds at this fixed s. Thus the $O(\sqrt S\log S)$
lengths cost an arbitrarily small inverse power. The trit
replacement now uses §1 with
$r=\lceil (3S)^{1/20}\rceil$, including the length, hence
also costs every inverse power after multiplying by
$O((1+B)(1+r))$. All the remaining errors of that section
already have this property for any fixed polynomial B.
We get
$$
    \sum_D |h_S(D)-3^{-S} F(D/3^S)\rho_{k_0}(D)|\ll_A S^{-A},
    \qquad F=f*K_{2S},\qquad k_0=\lfloor S^{1/10}\rfloor.          \tag{2}
$$
There is no need for the propagation in INTEGER_LAW §4.
Its §5 then gives the claimed improvement of the product
law at every allowed k.

## 3. Removing the cell average of the real density

For completeness we justify the rate in replacing a real
cell average by the value at a specified rational in that cell.
The $L^1$ translation bound alone would not justify this step.
For large integer L partition $[0,\infty)$ into dyadic intervals
of length $2^{-L}$. Outside the intervals where
$\lfloor2^L u\rfloor$ has at most $L/3$ binary ones, the
following bound holds whenever $|u-u'|\le 2^{-2L}$:
$$
                          |f(u)-f(u')|\ll_A L^{-A}.                \tag{3}
$$
To avoid a boundary issue in (3) also exclude the immediate
neighbors of the exceptional intervals, and the cell at zero.
The estimate is uniform over the remaining cells.

In fact use DENSITY (2)–(3) with
$P_L(u)=2^L\Pr(u-2^{-L}<R\le u)$. In the series for
$f(u)-P_L(u)$ the terms with count $q>L^{1/4}$ cost
$O_A(L^{-A})$ by that note. For $q\le L^{1/4}$ and $i\ge L$
the integer $\lfloor2^iu\rfloor$ retains at least $L/3$ ones.
An offset with q ones in the defining word has binary weight
at most $q^2$. Thus the difference p in DENSITY §1, if
nonnegative, is at least $2^{\lfloor L/5\rfloor}$ for large L.
The sum over i at these p is exponentially small by the
positive-p bound there, namely at most the sum over
$k\ge \lfloor L/5\rfloor$ of
$C(q^2+k+1)^2 3^{q/2}2^{-k/2}$. This applies to $u'$ as well.
Finally $P_L$ has Lipschitz constant at most
$2^{L+1}\|f\|_\infty$. This proves (3).

Use $L=\lfloor S^\epsilon/4\rfloor$ and the cells of length
$h=3^{k-S}\le2^{-2L}$. Work first on $[0,S^B]$ for any
fixed large B. The total length of the dyadic exclusions and
their neighbors is $O_B((1+S^B)e^{-cL})$ by the binary
binomial tail on each unit interval. Enlarging these by
one mesh h on either side preserves this bound up to constants.
Consequently even the number of h-cells meeting an exclusion,
times h, is this small. For $D=3^k j+a$, $0\le a<3^k$,
the probability in the improved product law is
$$
      3^{-S}\rho_k(a)\ h^{-1}\int_{jh}^{(j+1)h} f(u)\,du .
$$
Summed over a, the prefactors on one cell total h. Use (3)
on good cells and boundedness on bad cells. Outside $[0,S^B]$
use $f(u)\ll(1+u)^{-2}$ and the same total per cell, taking
B large. The grid and the integrals vanish below zero.
This proves (1), including the possible zero grid point.
