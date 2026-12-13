# Almost full rank modulo powers on a short piece of every odd path

**PROPOSED written theorem.** Use positive odd integers with
$2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$. Put $X=x_0$, $H=\log_2 X$,
$A_j=\sum_{i<j}a_i$. No condition on the future, on the maximum
state or on the absence of repeats is imposed. All logarithms here
are binary. The argument is elementary.

Take an integer $L\ge1$ and any h distinct dates j with $A_j\le L$,
$h\ge1$. Write M for the integer matrix with columns at these
dates, rows at primes $\ell>3$, and entries $v_\ell(x_j)$. Omit
the all-zero rows. For any integer $k\ge2$ we propose
$$
 \boxed{\quad H\ge64hL,\quad \log k\le H/(4h)
       \quad\Longrightarrow\quad
       \#\ker(M\bmod k)\le k^3 .\quad}                              \tag{1}
$$
In fact three explicit linear measurements distinguish all vectors
in each fibre, even over the ring $\mathbb Z/k$. For prime k this
gives rank at least $h-3$. Some consequences are as follows.

* On the entire piece up to $L=\lfloor\sqrt{H/128}\rfloor$,
  every prime $k\le 2^L$ has this rank bound.
* On the entire piece with $128L^2\log(H+2)\le H$, it holds for
  **all primes k**, and one can obtain the corresponding kernel
  size bound for every composite k as well.
* For a fixed prime k and large H at most three dates up to
  $L=\lfloor H/256\rfloor$ can be kth powers times an arbitrary
  product of powers of two and three. In this observation apply
  (1) to just four dates. The same conclusion holds at any prime
  $k\le 2^{H/16}$.

The long divisor argument in
[Lichtman, §§4–5](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf)
extracts primes of odd valuation after fixing a derivative. Here
we ask when an entire list of integer factors can *lose* the
corresponding prime information. We retain the complete list of
affine translates on a fixed branch. A logarithmic derivative
bounds how many terms of an algebraic expansion can cancel. This
uses no function field estimate. Compare the near-full **radical**
bound conditional on moving abc in
[PR 235, MARKS](https://github.com/GettysburgResearch/collatz/blob/0d1e6079cc6b1f26e60fcf65512e3a5a75982846/research/orbit-arithmetic-20261212/marks/MARKS.md).
Rank alone gives no such radical size.

## 1. A root strictly between denominator units

Here is a finite Runge argument for an arbitrary list of distinct
integers $0\le z_i\le Z$ with $Z\ge1$, indexed by $1\le i\le h$.
Let $0\le e_i<k$ be integers, some nonzero, with
$\sum_i e_i=kb$. Then for every integer W with
$$
                       W>2(hZk)^{2h}(2h)!                         \tag{2}
$$
the integer $\prod_i(W+z_i)^{e_i}$ is **not** a kth power.

To see this, expand at zero
$$
 F(t)=\prod_i(1+z_it)^{e_i/k}=\sum_{n\ge0}f_nt^n,\qquad
 P(t)=\sum_{n=0}^b f_nt^n .
$$
Use the branches equal to one at zero. By the binomial formula
$$
               k^n n! f_n\in\mathbb Z,\qquad |f_n|\le (hZ)^n .
$$
Indeed the absolute binomial coefficients for exponents between
zero and one are at most one, and there are at most $h^n$ weak
compositions of n into h parts, by assigning n labelled objects.
The product denominators divide $k^n n!$ by multinomial integrality.

F is not a polynomial. There is some $i$ with $e_i z_i\ne0$,
since only one $z_i$ can be zero and $0<\sum_i e_i=kb$.
The multiplicity at $-1/z_i$ in $F^k$ is then strictly between
zero and k. To bound the index J of the first nonzero coefficient
after b, put
$$
 D(t)=\prod_i(1+z_it),\qquad
 E(t)=\sum_i(e_i/k) z_i D(t)/(1+z_it).
$$
We have $DF'-EF=0$. The polynomial $DP'-EP$ has order exactly
$J-1$ at zero by applying the operator to $P-F$, since $D(0)=1$.
Its degree is at most $h+b-1$, hence $J\le h+b\le2h-1$.

Write $B=hZ$. At $1/W$ the term $f_J/W^J$ cannot be cancelled
by the later terms. Indeed their absolute sum is at most
$2(B/W)^{J+1}<1/(k^J J! W^J)$ by (2). It follows that
$$
 0<|W^bF(1/W)-W^bP(1/W)|
           \le 2B^{b+1}/W<1/(k^b b!).
$$
But $W^bP(1/W)$ is rational with denominator dividing $k^b b!$.
Thus $W^bF(1/W)$ is not an integer. This proves the assertion.

## 2. The three measurements

Over the actual path put
$$
 C_j=\sum_{i<j}3^{j-1-i}2^{A_i},\qquad
             W=3^L X,\quad z_j=3^{L-j}C_j.
$$
Since $j\le A_j\le L$ these are integers. The $z_j$ are strictly
increasing by $C_{j+1}/3^{j+1}=C_j/3^j+2^{A_j}/3^{j+1}$.
They lie in $[0,6^L]$ by the geometric series, and
$$
             W+z_j=2^{A_j}3^{L-j}x_j.                             \tag{3}
$$
For a vector e on the selected dates use the measurements
$$
         \sum_j e_j,\qquad
         \sum_j A_j e_j,\qquad
         \sum_j (L-j+v_3(x_j))e_j\pmod k.                        \tag{4}
$$
The $v_3$ term matters at an initial multiple of three.

If $Me=0\bmod k$ and (4) vanishes, take representatives
$0\le e_j<k$. Equation (3) makes $\prod_j(W+z_j)^{e_j}$ a
positive integer with all valuations divisible by k, hence a
kth power. Its degree in W is divisible by k. We can use (2)
with $Z=6^L$, since the log of its right hand side is at most
$$
     1+2h\big(\log h+L\log6+\log k+\log(2h)\big)
                      \le 1+12hL+H/2 < H .
$$
Here $h\le L+1$ gives $\log h\le L$ and $\log(2h)\le2L$.
The lemma forces $e=0$. This proves injectivity of (4) on
each fibre and gives (1).

## 3. Large primes and longer pieces

For the first consequence of (1), use $h\le2L$ when $L\ge1$.
For the second, assume $h\ge4$ and select an $(h-3)$-row,
$(h-3)$-column minor with odd determinant by (1) at $k=2$.
Every column has sum at most $H+L$ since $x_{i+1}\le 2x_i$.
The determinant has absolute value at most $(H+L)^h$ by
Hadamard. For $\log k>H/(4h)$ this is smaller than k, using
$4h^2\log(H+L)<H$ under the stated second hypothesis. Thus
the minor is nonzero modulo each such prime. For each prime
separately a unit minor of order $h-3$ modulo that prime
also works over its powers. Fixing the other three coordinates
leaves at most one solution on those columns. Multiply the
bounds by the Chinese remainder theorem. The case $h\le3$
is immediate.

A simple weighted consequence concerns a moving set S of B
primes. For fixed prime k, take dates for which all prime
exponents outside $S\cup\{2,3\}$ are divisible by k. In any
initial window $L$ satisfying the hypotheses of (1) at
$h=B+4$, there are at most $B+3$ such dates. Indeed on these
dates M modulo k has at most B nonzero rows. The same proof
works with any prescribed B-dimensional subspace of the
valuation vectors modulo k.

For instance at fixed B,k take a finite path of N states
starting at $x_0$, with no floor condition. The selected dates
satisfy
$$
                     \sum_{\rm selected}\log x_i
                           \ll_{B,k} N+\log x_0 .                 \tag{5}
$$
Start each window at the first unused state X. When H is large
take $L=\lfloor H/(64(B+4))\rfloor$, using all available
dates with accumulated clock at most L. For bounded H take
one date. A window costs $O_{B,k}(1+H)$ in (5), since the
states have log at most $H+L$. Except in a final window this
is charged to the accumulated clock through the jump to the
next window. Indeed that clock exceeds L, or is at least one
in the bounded case. The total clock is at most
$2N+\log x_0$ by
$a_i\le2+\log x_i-\log x_{i+1}$, and the last H is at most
$\log x_0+N$.

Thus on any fixed escaping path the selected dates have
density zero by raising the floor on its tail. On a cycle of
minimum s and odd period P there are $O_{B,k}(P/\log s)$
selected dates in each lap, by repeating laps and dividing
by the number of laps. There is no restriction on heights
above s in this deduction. This does not exclude an extra
cycle or escape with a sufficiently large supply of prime
classes.

## 4. Checks

Run `python3 -B check_classes.py` in this directory. The finite
tests construct actual trajectories on prescribed words, check
(3) and (4), and verify both Taylor separation bounds and
the resulting strict integer brackets at balanced products.
They include a case with cancellation in the first omitted
term. These checks do not verify the uniform estimates in (1).
