# Collision probabilities for the incoming law

**Empirical with an elementary bound for identical words.**
Let $\lambda$ be the measure of [Logarithmic](LOGARITHMIC.md)
and $m$ Haar. With independent $Y,Y'$ of this law put
$$
      Q_j=3^j\Pr(Y\equiv Y'\bmod3^j).
$$
These are the second moments of the finite trit densities
$3^j\lambda(y+3^j\mathbb Z_3)$ under m. They are nondecreasing,
and boundedness is equivalent by martingale convergence to a
square-integrable density. Even divergence would leave the possibility
of an integrable density open. See [PR 243, Meander][m] for the
reduction to the single cross term $y\equiv3x+1$.

## 1. Law and diagonal

Here bits are read outermost first. As shown in Meander §1, put
$R(t,j)=pt-j$ where j is the number of ones in t bits. The prefix
mass under the law producing Y is
$$
       \pi(W)\,{\bf1}_{R\ge0\ \text{throughout}}\ u(R(t,j)),\qquad
       \pi(W)=p^j(1-p)^{t-j},
$$
where u is the renewal count of ascending records for $-R$,
including the initial one at zero. Write $\mu_+$ for the mean
first ascending height. Summing the heights to first passage over
x, using overshoot at most $1-p$, gives
$x\le\mu_+u(x)\le x+1-p$ for $x\ge0$. Put $u(x)=0$ for $x<0$.
Let $t_k$ denote the position of one number k, starting at one.
Then
$$
 Y=\sum_{k\ge1}3^{k-1}2^{-t_k},\qquad
 p_g(t,j)=p(1-p)^{g-1}\frac{u(R(t+g,j+1))}{u(R(t,j))}
$$
where the latter is the conditional probability of a gap g to
the next one, starting at an allowed prefix. Zero bits cannot
violate the constraint.

The contribution to $Q_j$ from identical words through one number j
is $O(j^{-3/2})$. Indeed for a surviving word ending at $(t,j)$,
$3^j\pi(W)=e^{-cR(t,j)}$, $c=\log(3p/(1-p))$. Hence the diagonal
contribution at a given t is at most
$$
  e^{-cR(t,j)}u(R(t,j))^2
   \Pr_{\rm iid}(\text{survive through }t,\ \#1=j).
$$
The probability is $O((1+R(t,j))t^{-3/2})$. Split into thirds.
Survival in the first third costs $O(t^{-1/2})$, and the last
third in reverse has every partial sum of its R increments at
most the endpoint $R(t,j)$, costing $O((1+R(t,j))/\sqrt t)$.
These bounds follow by the stopping and correlation argument
in Logarithmic §3 for either sign and a barrier x. In detail, for
a centered walk W surviving below x to time k, the expectation
of $(-W_k)_+$ on survival is at most $2x+1$ by stopping at first
passage and bounding the positive part on survival. Positive
correlation gives the assertion. Conditional on the two outside
pieces the middle third must have a specified count, at cost
$O(t^{-1/2})$ by the binomial maximum. Now sum the exponential
times a polynomial over the nonnegative scores $pt-j$ for
$t\ge j/p$. This leaves the stated rate.

## 2. Two computations

[estimate.cpp](estimate.cpp) works over the full residue space.
Given a prefix with t bits and i ones, the next bit either leaves
the remaining trits in place or adds $2^{-t-1}$ in the lowest
remaining trit position and consumes one trit. Iterate backwards
from the j-th one using terminal weight u, assigning a factor
$1-p$ to a zero and $3p$ to a one, with a zero array at forbidden
states. Averages over the last trit give the projections to
smaller depths, subject to the same length cutoff.

[split.cpp](split.cpp) with [law.hpp](law.hpp) works on pairs.
After j ones in each word, denote the two partial addresses by
$B_1/2^a,B_2/2^b$, with a and b the current positions. In a
colliding pair use the integer
$$
            \Delta=(2^a B_2-2^b B_1)/3^j.
$$
After gaps g and h the updated integer must be
$$
       \Delta'=(2^{g+h}\Delta+2^{a+g}-2^{b+h})/3.
$$
Integrality depends only on $\Delta\bmod3$ and parities.
Each allowed transition carries weight $3p_g(a,j)p_h(b,j)$.
The numerator arithmetic uses GMP. Exact equality of the partial
addresses forces identical words. Indeed both B are odd, so
$a=b$. Removing the last summand and dividing by the known
power of three in that summand's formula, or just subtracting
$3^{j-1}2^{-a}$, reduces to the previous pair.

We propagate the mass of identical pairs by a deterministic
recursion on the clock. Distinct pairs can never return to that
component. At each step inject the first unequal gaps of a
previously identical pair, and reweight the existing distinct
pairs by their total allowed transition weights. Use a stratified
resample of the combined mass, and sample each next pair of gaps
conditionally on the allowed parities. In exact arithmetic without
cutoffs the expected unnormalized sum agrees with the full pair
recursion by conditioning step by step.

Both codes approximate $\mu_+u$ by backward propagation, killing on
negative R and using value $R+0.16$ at horizon H or past the side
boundary $R>\mathrm{cut}+7\sqrt t$. Divide by the value at zero.
For a starting point with $t\le\mathrm{cut}$ the absolute error
before this division in exact arithmetic is at most
$$
   0.24\left[\Pr_R(\text{survive }H-t)+H e^{-98}\right].
$$
Indeed the boundary value error is at most 0.24 by the overshoot
bound. Apply the iid bounded-increment tail bound at each later
time for the side boundary, and use the survival estimate of §1
for the first term. The simulation also cuts individual gaps at
48, allocates clocks through $\lceil j_{\max}/p\rceil+
\lfloor15\sqrt{j_{\max}}\rfloor+100$ before gaps, aborts on
out-of-range active particles, and discards diagonal entries below
$10^{-80}$. These approximations and floating-point effects are
**not** included in the sampling errors. The boundary estimate
alone gives no certified error for the reported second moments.

## 3. Results

The full-residue calculation used double precision. Its depth-18
run had total mass 1 to the ten displayed significant digits.
The pair calculation used 384 separately seeded runs of 32,768
particles. The last column is the sample standard deviation across
runs divided by $\sqrt{384}$. Values at different depths in one
run are correlated.

| Trit depth | Full residues | Pair estimate | Sampling SE |
| ---: | ---: | ---: | ---: |
| 1 | 1.521647 | 1.521647 | 0 |
| 12 | 2.788149 | 2.787902 | 0.000783 |
| 18 | 3.090861 | 3.089716 | 0.001280 |
| 32 | | 3.543028 | 0.002325 |
| 64 | | 4.065038 | 0.004037 |
| 128 | | 4.516763 | 0.007302 |
| 256 | | 4.858528 | 0.011964 |
| 512 | | 5.123371 | 0.019252 |
| 1024 | | 5.313977 | 0.029798 |
| 1536 | | 5.419957 | 0.038301 |

The increments from doubling the depth have decreased since depth
32. This is consistent with a finite limit and also with some
forms of slow divergence. A proof requires control of collisions
after the two words separate. The diagonal estimate does not give
such control.

Run locally from this directory, with a C++17 compiler, OpenMP
and GMP. The second full-residue run needs about 4.7 GB. For a
small comparison omit it and replace the four middle parameters
of the pair run by 18, 8192, 32 and 2. Define VERIFY when compiling
the pair code to assert exact divisibility and separation.
~~~sh
g++ -std=c++17 -O3 -march=native estimate.cpp -o estimate
./estimate 12 104 262144 .16
./estimate 18 140 750000 .16
g++ -std=c++17 -O3 -march=native -fopenmp split.cpp -lgmpxx -lgmp -o split
./split 1536 32768 384 4 3171 > pairs.txt
python -B results.py pairs.txt
~~~

[m]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/independent/MEANDER.md
