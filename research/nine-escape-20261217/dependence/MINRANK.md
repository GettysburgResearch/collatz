# Rank from common divisors, including repeated prime powers

**D2, PROPOSED written theorem.** No abc, Vojta or effective
Subspace Theorem is used. Use binary logs. The result concerns
ordinary positive odd states
$$
  2^{a_i}x_{i+1}=3x_i+1,\qquad A_i=\sum_{t<i}a_t,
  \qquad x_0=X,\qquad C_i=2^{A_i}x_i-3^iX .
$$
Write $v(y)=(v_p(y))_p$ for the vector of **full** prime
valuations of a positive integer. No reduction to prime
indicators or radicals will be made.

For each fixed launch X, each fixed $0<\delta\le1$, any
$\delta N$ or more marked dates $i\in[1,N]$, and all sufficiently
large N, the vectors $v(C_i)$ on the marks have rank
$$
                    \gg_\delta N^{2/3}.                          \tag{1}
$$
One may first delete **any** $c_\delta N/\log(2N)$ prime rows.
In particular one can delete any set of total log weight at most
$c'_\delta N$, by $\prod_{j=1}^k p_j\ge k!$ for distinct primes.
The assertion holds in characteristic zero. For each choice of
data and deleted rows it also holds, with half the constant, in
all but $O_X(\log(2N))$ prime characteristics.

[Small states](SLOPERANK.md) strengthens (1) to
$\gg_{X,\delta}\max(N^{2/3},N/H)$ if $\log x_i\le H$
on the marks. The addition in the present note to [Scaling][S]
is a linear algebra estimate using entrywise **minimum** in
place of common support. Thus one can use the whole log size
of each integer as the column mass and log gcd as the overlap.
A separate count treats deleted rows. We give the full proof.
The general scaling idea is related to the design matrix arguments
cited in [Scaling][S]. We make no priority claim for the
matrix inequality.

## 1. Positive column scaling for an arbitrary matrix

Let M be a complex matrix with n nonzero columns. Give its rows
positive weights $w_p$. Suppose
$$
   h_i=\sum_p w_p|M_{pi}|\ge h>0,\qquad
   t_{ij}=\sum_p w_p\min(|M_{pi}|,|M_{pj}|)\le t
                                                        \quad(i\ne j).
$$
Then
$$
       \boxed{\qquad \operatorname{rank}M
           \ \gg\ \frac{n}{1+n(t/h)^2}.\qquad}                  \tag{2}
$$
The implied constant is absolute. In fact the rank is
$(1-o(1))n$ if $n(t/h)^2=o(1)$.

Drop zero rows. Scale the entries by $w_p/h_i$ and denote the
resulting matrix by D, $a_{pi}=|D_{pi}|$. Thus each column has
sum of moduli one and
$\sum_p\min(a_{pi},a_{pj})\le\epsilon=\min(1,t/h)$.

For positive column factors $c_i$, let
$\rho_p=(\sum_i c_i^2 a_{pi}^2)^{1/2}$. Minimize
$$
                 \sum_p\rho_p-\sum_i\ln c_i .
$$
Here $\ln$ is natural. A minimizer exists in the positive
orthant, since $\sum_p\rho_p\ge\max_i c_i$ and with bounded
maximum the objective tends to infinity at a vanishing coordinate.
At this point the derivative equations and their sum are
$$
           \sum_p\frac{c_i^2a_{pi}^2}{\rho_p}=1,
                   \qquad \sum_p\rho_p=n .                      \tag{3}
$$
The Gram matrix G on columns of
$(c_iD_{pi}/\sqrt{\rho_p})_{pi}$ has diagonal one and rank
equal to that of M.

### 1.1. Enough factors stay small

Write $C=\sum_i c_i$.
In row p put $b_i=c_i a_{pi}$, in decreasing order for this row
alone. For any integer $k\ge1$, the top k entries sum to at most
$\sqrt{k}\rho_p$. The rest sum to at most
$$
         \frac1{2k}\sum_{i\ne j}\min(b_i,b_j),
$$
since the ordered sum is $2\sum_i(i-1)b_i$.
Summing over rows and using
$\min(c_i a_{pi},c_j a_{pj})\le(c_i+c_j)\min(a_{pi},a_{pj})$
in the original indexing yields
$$
              C\le \sqrt{k}\,n+\frac{(n-1)\epsilon}{k} C.
$$
Take $k=\max(1,\lceil2(n-1)\epsilon\rceil)$.
Then $C\le2\sqrt{k}\,n$. For any $K>2$ the set
$I=\{i:c_i\le K\sqrt{k}\}$ has size at least $(1-2/K)n$.

### 1.2. The off-diagonal estimate

For $i\ne j$, weighted Cauchy–Schwarz with weights
$\min(a_{pi},a_{pj})$ gives
$$
  |G_{ij}|^2\le \epsilon\sum_p
          \frac{c_i^2c_j^2}{\rho_p^2}
                (a_{pi}a_{pj}^2+a_{pi}^2a_{pj}) .
$$
Rows with a zero entry on the pair contribute zero. On summing
over ordered distinct pairs in I, the first summand contributes
at most $\epsilon\sum_{i\in I}c_i^2$: indeed
$\sum_{j\in I}c_j^2a_{pj}^2\le\rho_p^2$ and
$\sum_p a_{pi}=1$. The other summand gives the same bound.
Cauchy–Schwarz on the eigenvalues of the principal Gram matrix
on I now gives
$$
 \operatorname{rank}M\ge
    \frac{|I|^2}{|I|+2\epsilon\sum_{i\in I}c_i^2}
     \ge\frac{(1-2/K)n}{1+2K^2\epsilon k}.                      \tag{4}
$$
Use $K=4$ for (2). If $n\epsilon^2=o(1)$ take K tending to
infinity slowly enough that $K^2(\epsilon+n\epsilon^2)=o(1)$.

## 2. Deleting primes without a radical estimate

Here is a general application. On at most N dates let $y_i$
be positive integers at strictly increasing integer clocks $A_i$
in an interval of length $C_0N$. Suppose
$$
       \log\gcd(y_i,y_j)\le L_0(A_j-A_i)\quad(i<j),
            \qquad \log y_i\ge h\ge1
                  \text{ on at least }\delta N\text{ marks}.
$$
The rank of the marked $v(y_i)$ over characteristic zero is
$$
              \gg_{C_0,L_0,\delta}\min(N,h^{2/3})               \tag{5}
$$
even after deleting any set of at most
$$
                 c_{C_0,L_0,\delta}\,
                     \frac{Nh}{h+N\log(2h)}                     \tag{6}
$$
prime coordinates.

For one prime p let $u_i=v_p(y_i)\log p$.
Two dates with $u_i\ge t>0$ are separated by clock at least
$t/L_0$ for $L_0>0$. Thus, with the obvious singleton bound
if $L_0=0$,
$$
 \sum_i\min(h,u_i)
  \le \int_0^h\min\left(N,1+C_0L_0 N/t\right)dt
  \ll_{C_0,L_0} h+N\log(2h) .
$$
The sum here is over all dates. Take the constant in (6)
sufficiently small that the joint loss summed this way over
deleted primes is at most $\delta Nh/4$. At least $\delta N/2$
marks have loss at most $h/2$. At each of these the **untruncated**
retained log mass is at least $h/2$, since even the truncated
mass before deletion was at least h.

Set $W=\min(N,h^{2/3})$. Partition the clock range into
half-open intervals of length W. Some interval contains
$n\gg_{C_0,\delta}W$ surviving marks and $n\le W+1$.
For the integer valuation matrix on them with $w_p=\log p$,
the sum of entrywise minima is at most $L_0 W$ for every pair.
Apply (2), using $n(W/h)^2=O(1)$. This proves (5) by equality
of complex and rational rank for an integer matrix.

## 3. The Collatz input

For $i<j$ the exact carry
$$
   F_{ij}=\sum_{i\le k<j}3^{j-1-k}2^{A_k-A_i}
$$
satisfies
$$
 2^{A_j-A_i}x_j=3^{j-i}x_i+F_{ij},\qquad
 C_j=3^{j-i}C_i+2^{A_i}F_{ij}.
$$
Also $0<F_{ij}<3^{A_j-A_i}$: put $d=j-i$,
$B=A_j-A_i$, and bound $A_k-A_i\le B-(j-k)$
to get $F_{ij}\le2^{B-d}(3^d-2^d)<3^B$.
Thus the gcd of the two states, or of the two offsets for
positive dates, divides $F_{ij}$, using that $C_i$ is odd.
This gives the clock hypothesis with $L_0=\gamma$.

Since $A_N\le 2N+\log X$ by $3x+1\le4x$,
one can use $C_0=3$ for large N at fixed X.
On at least $\delta N/2$ marks one has $i\ge\delta N/2$,
and $C_i=F_{0i}\ge3^{i-1}$. Take $h=\delta N/4$ and use
(5)–(6) to obtain (1), also for a trajectory with repetitions.
In fact the argument is uniform in X given the linear clock
bound alone.

For **states**, (5)–(6) apply directly to any $\delta N$ marks
with $\log x_i\ge h$, even on a finite segment with arbitrary
initial height subject to the stated total clock bound. For
$h\gg N\log(2N)$ the allowed number of deleted rows can be a
small constant times N. This is a cardinality condition, and we
do not infer robustness to arbitrary deletions of log weight
comparable with h when h is very large.

## 4. Prime characteristics

For the offsets the entries are $O(N)$ by $C_i<3^{A_i}$ and
the linear clock. If a nonzero integer minor of size d has
determinant D, then $\log |D|=O(d\log(2N))$ by Hadamard.
A rank drop below $d/2$ modulo a prime l implies
$l^{\lceil d/2\rceil}\mid D$: express every row outside a
basis modulo l in terms of that basis and subtract integer
lifts before taking the determinant. Thus at most $O(\log(2N))$
characteristics can suffer such a drop, as in [Scaling §3][S].
This also applies to the states if the largest log state is
bounded by a fixed power of N. It does not select or eliminate
the exceptional characteristics, in particular two.

The finite checks in [check_minrank.py](check_minrank.py)
exercise the overlapping prime powers and the scaling law.
The proof is written mathematics. A high rank on one orbit
is compatible with escape. No matching low-rank upper bound
from escape is known here.

[S]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/states/SCALING.md
