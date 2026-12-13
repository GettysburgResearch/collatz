# Recovering additive relations from short records on a near return

**PROPOSED written theorems.** On a segment of an odd Collatz
trajectory with heights in $[S,CS]$, C fixed, sample at a suitable
lag $q$ of size at most a fixed power of $\log S$. A record of
$O(\log\log S)$ bits at each of polynomially many columns in
$\log S$ then determines the initial integer. Even short additive
relations among such records must be exact on the launches.
There is a related restriction on the **unmarked** integers
without observing either clock. The conclusions apply to arbitrary
segments satisfying the hypotheses and do not rule out a cycle
or an escape.

The argument of
[PR 236, RECOVERY](https://github.com/GettysburgResearch/collatz/blob/d1c4f0c90b6afaf8a60ac5ab49dc7ed3c1eda974/research/dec12_integral_orbits/rectangles/RECOVERY.md)
identifies the launch with a much smaller *total* number of observations
in its long-lag regime. Its differencing requires high precision
when the number of columns is large. Here the focus is on very
short observations, including at much smaller lags. The Hankel
construction in
[PR 242, GRID](https://github.com/GettysburgResearch/collatz/blob/5e88fc0be43237fa4ee48393c0bdaef0f699f1ea/research/critical-20261213/escape/GRID.md)
is useful but its final rational-root step relies on growth of
the geometric sequence. Here the ratio can be **arbitrarily close
to one from either side** within the stated range. The substitute
is to control every exterior power of a companion matrix at once
and use a weighted product of integer resultants.

All unspecified logarithms are natural.

## 1. Record and conclusions

Take positive odd integers
$$
 2^{a_t}x_{t+1}=3x_t+1,\quad a_t\ge1,\qquad
 S\le x_t\le CS,\qquad 0\le t\le2Jq,
$$
where departures are taken before the final date and $S$ is
sufficiently large. Write $K=2\log S$. Use any positive integers
$q,m$ with
$$
 \lambda=3^q/2^m,\quad B=-\log|\lambda-1|,\quad
 64\log K\le B\le K/128,\qquad q\le e^{2B},
$$
and take
$$
 J=\left\lceil10^7\left(\frac K B+
                    \frac{K^2\log K}{B^3}\right)\right\rceil,\quad
 1\le C\le e^{B/8},\qquad
 e^{9B}\le M\le e^{K/8},\quad M\in\mathbb Z .
$$
Put $g=\lceil\log_2 C\rceil+3$ and observe
$$
 R_j=2^{g+G_{jq}-jm}x_{jq},\qquad
 G_t=\sum_{i<t}a_i,\qquad 0\le j\le2J .
$$
The records are the residues $R_j\bmod M$. Their multipliers
are integers bounded by $48 C^2$.

* Take any finite collection of the above segments with the same
  parameters, indexed by $i$. For integer coefficients with
  $\sum_i |u_i|\le e^B$,
  $$
    \sum_i u_i R^{(i)}_j\equiv0\pmod M\quad(0\le j\le J)
                \quad\Longrightarrow\quad
                  \sum_i u_i x^{(i)}_0=0.                          \tag{1}
  $$
  This includes equality of two launches from their records.
* Let $E$ denote the forward shift in $j$, and set
  $F(X)=\prod_{i=1}^h(X^{d_i}-1)$, where $d_i\ge1$ are integers,
  $\sum d_i\le J$, $h\le B$ and $hB\le K/8$. The empty product
  is allowed. Write $\operatorname{dist}$ for ordinary distance.
  Then for **each** such filter,
  $$
    \max_{0\le j\le J}
      \operatorname{dist}((F(E)R)_j,M\mathbb Z)>e^{4B}.              \tag{2}
  $$
  In particular the records cannot even be within $e^{3B}$
  modulo M of a polynomial of degree less than $h$ on $0,\ldots,2J$
  for any allowed $h\ge1$. Here one uses $d_i=1$ and the sum of
  the absolute coefficients at most $2^h$. Likewise one may test
  any periodic template of period at most J using a single factor.
* Without the multipliers we still have
  $$
     \max_{0\le j\le J}
        \operatorname{dist}(x_{jq},M\mathbb Z)>e^{3B}.              \tag{3}
  $$
  Thus a whole progression of the specified samples cannot have
  a common long string of zero digits, or of maximal digits, in
  the positions between scales $e^{3B}$ and M when M is a power
  of the digit base. The endpoint formulation is (3).

For $M=2^n$, one can supply instead the multiplier per column
and the next $n$ valuations, if available. Indeed equal valuations
give $2^{\sum a_i}\mid3^n(x-x')$ for the two column entries,
and $\sum a_i\ge n$. In (1) the records themselves can be
computed by solving the affine congruence for the given word.

For example, choose $q\le\lceil K^{128}\rceil$ by Dirichlet
approximation to $\log_2 3$ with $\lvert q\log_2 3-m\rvert
\le1/\lceil K^{128}\rceil$. Then $B\ge128\log K-O(1)$ and
$B=O(\log K)$ by the elementary separation estimate in
[LOG](https://github.com/GettysburgResearch/collatz/blob/5e44c772f02353a9682e7af53a12a54b722dcb2d/research/pointwise-20261213/sorted/LOG.md).
For the upper bound use $q\le m\le 2q$ and take reciprocals
of numbers close to one. With this choice and M the first
power of two at least $e^{9B}$, one has
$$
 n=O(\log K),\qquad J=O(K^2/(\log K)^2),\qquad 2Jq=K^{O(1)} .
$$
Only this example invokes the separation estimate. No Diophantine
type is assumed in the assertion for prescribed $q,m$.

## 2. A geometric sequence cannot stay this close to integers

The following lemma uses only the stated $K,B,J,\lambda$.
There is **no** integer sequence $z_0,\ldots,z_J$ such that
$$
 |z_j-D\lambda^j|\le\epsilon=e^{-4B}\quad(0\le j\le J),\qquad
                   1/2\le |D|\le e^K .                             \tag{4}
$$
Indeed $J\le K^3$ for large K and $1/2\le\lambda^j\le2$
throughout. Put $u=\max(0,\log|D|)$.

### A rational recurrence

Write $L=\lfloor J/2\rfloor$. The leading Hankel determinants
$H_s=\det(z_{i+j})_{0\le i,j<s}$ obey
$$
           |H_s|\le s!\,(1+2s|D|)\epsilon^{s-1}
                            \qquad(1\le s\le L).                   \tag{5}
$$
This follows by multilinearity in the columns, with at most one
geometric column since the main term has rank one. The same bound
holds for any selected columns so long as the indices remain
available. For $s\le L$, the log of the prefactor is at most
$u+5s\log K\le u+sB/8$. Thus the last nonzero leading
determinant $H_r$ in this range satisfies
$$
          1\le r\le 2+u/(3B)\le K/B,\qquad r<L .
$$
Existence uses $z_0\ne0$.

There is a monic polynomial $P_0$ of degree r over the rationals
with $(P_0(E)z)_j=0$ for $0\le j<L$. To check this, solve for
its lower coefficients on the first r rows using $H_r\ne0$.
If the first failure were at $t<L$, replace columns
$j=t,t-1,\ldots,r$ in the matrix for $H_{t+1}$ by the prescribed
combination of columns $j-r,\ldots,j$. The upper right block
vanishes and the bottom right block has zeros above its
anti-diagonal and the first failure on that diagonal. This gives a
nonzero determinant beyond r, impossible.

### All exterior powers

Clear denominators to obtain $P=A P_0$ primitive in
$\mathbb Z[X]$ with $A>0$. Write $\alpha_i$ for its complex
roots with multiplicity. We claim
$$
      \log\mathcal M(P)\le 12K/J,\qquad
      \mathcal M(P)=A\prod_i\max(1,|\alpha_i|).                    \tag{6}
$$

Let $v_j=(z_{i+j})_{0\le i<r}$, $V=[v_0,\ldots,v_{r-1}]$,
and let T be the companion matrix taking the first $r-1$
basis vectors to the next ones and the last one to the negatives
of the lower coefficients of $P_0$ in ascending order. For
$n=L-r\ge J/4$, the recurrence gives
$$
          V T^n=[v_n,\ldots,v_{n+r-1}] .
$$
Every square minor of $T^n$ is, up to sign, the determinant of
V with some columns replaced by selected shifted columns, divided
by $H_r$. This follows by factoring out V on the left and
expanding along the unchanged identity columns. The numerator
is an integer of absolute value at most $e^{2K}$ by (5).

For clarity, use the usual absolute values $|p|_p=p^{-1}$,
extended to a splitting field locally at each prime p. For each
$k=0,\ldots,r$, the matrix of the $k$-th exterior power has these
minors as entries. Its eigenvalues are all the $k$-fold products
of roots raised to power n, by triangularization. At infinity
its spectral radius is at most $2^r e^{2K}/|H_r|$ by row sums.
At p it is at most $|H_r|_p^{-1}$, by applying the eigenvector
equation at a coordinate of greatest magnitude. The empty product
also satisfies these bounds. Maximize over k **separately** at
each place. The maximum before taking the n-th power is the product
of the local $\max(1,|\alpha_i|_v)$.

At p the latter product is exactly $|A|_p^{-1}$. Indeed the
maximum coefficient norm of P is one by primitivity, and this norm
is multiplicative. To see multiplicativity, scale each polynomial
by a largest coefficient, then reduce modulo the maximal ideal and
multiply two nonzero polynomials over the residue field. Now multiply
the bounds at all places. The determinant cancels by the rational
product formula, giving $\mathcal M(P)^n\le2^r e^{2K}$ and (6).

### Separating the roots from one

Put $\delta=e^{-B}$ and
$$
     H=\left\lceil 128 K\log K/B^2\right\rceil,\qquad
                    w_h=1-h/(H+1),\quad 1\le h\le H .
$$
Here $1\le H\le K$ for large K. For every complex z,
$$
  \sum_{h=1}^H w_h\log |1-z^h|
     \le 1+\log(2H)+H^2\log^+|z| .                                \tag{7}
$$
A zero inside the log gives the upper bound automatically.
For $|z|\le1$ use $\rho=e^{-1/H}$.
The inequality $|1-v|\le\rho^{-1/2}|1-\rho v|$ for $|v|\le1$
follows by squaring. Its total cost at $v=z^h$ is $1/4$.
For every $a\ge1$,
$\sum_h w_h\operatorname{Re}(z^{ha})\ge-1/2$
by the nonnegative Fejér kernel on the circle and the harmonic
minimum principle inside. Expanding $\log|1-\rho z^h|$ now
costs at most $-\tfrac12\log(1-\rho)$ in the sum, proving (7).
For $|z|>1$ apply the same result to $1/z$.

Every root of P **other than 1** satisfies
$|1-\alpha_i|>2\delta$. Indeed roots of unity of order at most H
other than 1 satisfy this by their spacing. Remove from P all
factors for roots of unity of order at most H, with multiplicity.
The remaining polynomial has integer coefficients and leading
coefficient A by monic division. Each resultant with $X^h-1$,
$1\le h\le H$, is a nonzero integer, so the remaining roots satisfy
$$
         h\log A+\sum_i\log|1-\alpha_i^h|\ge0 .
$$
If one of those roots were within $2\delta$ of 1, then
$|1-\alpha_i^h|\le4h\delta$ there, giving at most $-HB/4$ in
the weighted sum. Using (7) on all the others and (6) gives
$$
     0\le -HB/4+3(K/B)\log K+12 H^2 K/J<0 .
$$
Indeed the second term is at most $3HB/128$, and the last
is at most $HB/16$ by the choices of H and J.

All roots consequently have $|\lambda-\alpha_i|\ge\delta$,
including the exact root 1 when present. Apply the recurrence
at zero and (4) to obtain
$$
     |D|e^{-Br}\le |D P(\lambda)|
                     \le e^{-4B}\|P\|_1
                     \le e^{-4B}2^r \mathcal M(P).
$$
This contradicts $r\le2+u/(3B)$ and (6). For example the log of
the left side is at least $2u/3-2B-\log2$, while that of the
right is at most $-4B+(2+u/(3B))\log2+12K/J$. This proves the lemma.

## 3. From samples to the lemma

For $0\le j\le2J$ the exact formula gives
$$
 2^{G_{jq}-jm}x_{jq}
   =\lambda^j x_0\prod_{i<jq}(1+1/(3x_i))
   =\lambda^j x_0+O(CJq).
$$
The left side lies in $[S/2,3CS]$ for large K since
$Jq\ll K^3 e^{2B}=o(S)$. The multiplier after including $2^g$
is therefore integral and at most $48C^2$, and
$$
             |R_j-2^g x_0\lambda^j|\le e^{3B}.                    \tag{8}
$$
Here $C^2Jq\le e^{B/4}K^3e^{2B}$ absorbs the absolute constant.

If (1) fails, the integer sequence
$z_j=M^{-1}\sum_i u_i R^{(i)}_j$ satisfies (4), with
$D=z_0$ a nonzero integer of magnitude at most $e^K$.
This follows from (8) since $e^{4B}/M\le e^{-5B}$.

If (2) fails, take $z_j$ to be a nearest integer to
$(F(E)R)_j/M$. Then (8) gives (4) with
$D=2^g x_0 F(\lambda)/M$, since
$(e^{4B}+2^h e^{3B})/M\le e^{-4B}$.
For the size check, each nonempty factor satisfies
$\delta\le|\lambda^{d_i}-1|\le1$, the upper bound using $J\delta=o(1)$.
Consequently $|D|\ge e^{K/2-K/8-hB}\ge e^{K/4}$ and $|D|\le e^K$.
Finally (3) follows from (2) for the empty product because
$48C^2\le e^B$.

**First gap.** When observations vary freely from one sample to
the next, their a priori number of possibilities can far exceed
the number of launches. Neither (1) nor (2) bounds this variation
well enough to contradict long residence in a band. The example
with a polynomial lag needs many more columns than an argument
using only the total number of bits would justify.

## Finite controls

Run `python3 -B check_short_records.py` for exact rational checks of
the recurrence, the minor identities, the integer resultants and
sample congruences. Run `lean -DwarningAsError=true ShortRecords.lean`
with Lean 4.36.0 and Std. The file checks the divisibility for
shared words, the error bound for a product of shift differences
and the recurrence inequality after clearing denominators.
The Hankel argument, analytic bounds and asymptotic use remain
written arguments.
