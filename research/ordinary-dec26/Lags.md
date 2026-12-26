# A P-complete question on the displacement of one ordinary trajectory

**Explore · PROPOSED.** Fix the positive shortcut $T(2x)=x$,
$T(2x+1)=3x+2$. The input is **only an n-bit residue y** (leading
zeros count). We will specify a set of ordinary launches, fixed
independently of y. Exactly one launch X in that set satisfies
$$
                     T^n X-X\equiv y\pmod {2^n}.
$$
On this launch ask for $T^{2n-1}X\bmod2$.

**Claim.** This problem is P-complete under deterministic logspace
many-one reductions. One and the same rule for selecting launches
applies at every precision. It relates the two halves of their
departure words by copying two ordered lists of bits with different
delays. For **any** fixed $\epsilon>0$ the rule can be chosen with
maximum delay $O(n^\epsilon)$ at length n, measured within the two
lists of n departures. Only $O(n^\epsilon)$ of the n positions are
filled by constants. No bit is used twice.

There is no change of arithmetic during the trajectory. The extra
difficulty is in specifying the start **implicitly**. In ordinary
prediction X is supplied in binary. No reduction to that problem is
proved here.

## 1. One rule on all positions

Use a fixed integer $d\ge3$. Words are chronological. In an infinite
binary sequence v index a bit by its block $i\ge0$ of 15 and column
$j=0,\ldots,14$. Define a second sequence $\tau v$ as follows.

* Copy columns 8 and 13, in that order, to columns 1 and 2 in
  block $i+1+\lfloor i^{1/d}\rfloor$.
* Copy the remaining 13 columns in order to the remaining 13
  columns in block $i+1+\lfloor i^{2/d}\rfloor$.
* Fill unused positions by the corresponding column of U. To get U
  take $Z=001111101010000$ and place its columns 8 and 13 into
  columns 1 and 2 and its remaining columns into the rest in order.

In particular U begins 010, has weight seven and $\tau(Z^\infty)
=U^\infty$. Both block maps are strictly increasing and every bit
moves strictly later. A prefix of length n of $\tau v$ is defined
on just that prefix of v. The delay is $O(n^{2/d})$ and at most
that many positions remain unfilled in the prefix, by counting
input bits whose images lie in it. Choose $2/d\le\epsilon$.

Among $2^{2n}\le X<2^{2n+1}$ select exactly the starts whose first
$2n$ departures are
$$
                          (\tau v)\,v
$$
for some n-bit word v. Always truncate the first part to n bits.
Every v gives exactly one such integer, by the ordinary parity
bijection modulo $2^{2n}$. Its displacement modulo $2^n$ is
$$
                  \Phi(v)=E(v)-E(\tau v),                          \tag{1}
$$
where for one positions $i_1<\cdots<i_q$ numbered from zero we use
$E(w)=-\sum_{h=1}^q2^{i_h}3^{-h}$. This is the inverse parity
formula of [Adjacent](Adjacent.md). We use the **untruncated
rational sum** until the specified precision is taken. Substitution
of a short prefix's least residue for that sum can corrupt its high
digits.

When two inputs first differ at i, the first term of (1) differs by
$2^i$ modulo $2^{i+1}$, and the second agrees to that precision.
This proves existence and uniqueness for every y. It also gives
polynomial time inversion from the low end and membership in P.
The requested bit is exactly the last bit of v.

## 2. Which part of the word computes?

Use the six ordinary rows of [Two starts](TwoStarts.md). The
register at a current logical bit c with two previous bits a,b is
$s=b(1+a)$, updated to $s'=c(1+b)$. Put
$$
 p=(0,-31,-34),\quad A=(10364,9878),\quad
 B=2^{15},\quad M=3^7,\quad \rho=B/M .
$$
The identity and pair of departures needed here are
$$
 T^{15}(A_c+p_s+Bz)=692+p_{s'}+Mz,\qquad
            (e_8,e_{13})=(1-R(a,b,c),R(a,b,c)).
$$
Here $e_j$ is parity at date j and R is bit $4a+2b+c$ of 110.
Every such cell takes seven odd steps. At the very last cell use
$$
                  T^{14}(11+486(1-c)+p_s)\bmod 2=c
$$
for either c and all three s. These claims follow by direct iteration.

Take a [Rule 110 prediction](https://mural.maynoothuniversity.ie/id/eprint/15737/)
cone with $2t+1$ initial bits and unary $t\ge1$. Set
$$
 L=2t+2,\quad W=L+1,\quad H=L^d,\quad
 J=(t+1)W-1,\quad n=15(H+J+1).
$$
Make the first W logical bits two zeros followed by the cone.
Define $w_{i+W}=R(w_{i-2},w_{i-1},w_i)$, using two preceding zeros
at the beginning. At height h, columns $j\ge2h$ follow the
right-moving Rule 110 cone, since the previous row supplies
columns $j-2,j-1,j$. Thus $w_J$ is the desired center. Let f
agree on the first W bits and be zero from there through J.

The initial H blocks of v will be a fixed word P. Use $H-1$ copies
of Z, then Z with the first six zeros outside columns 8 and 13
changed to ones. There are seven eligible zeros. Its weight is
$Q=7H+6$, and both copied fast columns still match Z. The
corresponding first H output blocks of $\tau v$ are precisely
$U^H$. Moreover on output blocks H through $H+J$ the slower
columns still match U. Indeed even the altered block $H-1$ first
contributes slow columns at $H+\lfloor(H-1)^{2/d}\rfloor
\ge H+L^2-1>H+J$. The fast delay on every block from H through
$H+J$ is exactly W, since $L^d+J<(L+1)^d$. It follows that on
the first W active blocks the output is still U, and on later active
blocks the fast columns come from exactly W blocks earlier. There
is no row permutation or padding prescription depending on n in
the rule itself.

## 3. Supplying the displacement without evaluating the cone

For a word b on positions 0 through J put
$$
 D(b)=\sum_{i<J}\rho^i(A_{b_i}-692\rho)
         +\rho^J(11+486(1-b_J)).
$$
The reduction gives the n bits of
$$
 y=E(P)+2^{15H}3^{-Q}D(f)-E(U^{H+J+1})\pmod {2^n}.                 \tag{2}
$$
All word indices and floors of fixed-degree roots are logspace
computable by counters and integer comparisons. The rational
arithmetic takes a constant number of layers of polynomial-bit
iterated sums, products and divisions as in
[uniform arithmetic](https://doi.org/10.1016/S0022-0000(02)00025-9).
One can clear odd denominators and use the finite geometric series
for their inverse modulo $2^n$. The length is polynomial in t for
each fixed d.

To see why (2) works, consider the departure word v beginning with
P and followed by the $15(J+1)$ departures from a lift of $D(w)$.
Then $E(v)=E(P)+2^{15H}3^{-Q}D(w)$ modulo $2^n$.
Applying the cell identity successively cancels the constants
$-692\rho$, divides the unused tail by $\rho$ and updates the
register. This gives the stated pair of departures on each nonfinal
cell and gives last parity $w_J$ on the terminal cell.

Consequently the output block $H+i$ for $W\le i\le J$ has the pair
$(1-w_i,w_i)$ in columns 1,2. The only change from U when $w_i=1$
moves its first one from position 1 to 2, decreasing the local inverse
sum by $2/3$ and preserving all later ranks. In full precision
$$
\begin{aligned}
 E(\tau v)-E(U^{H+J+1})
   &=-2^{15H}3^{-7H}(2/3)\sum_{i=W}^J\rho^i w_i\\
   &=2^{15H}3^{-Q}\big(D(w)-D(f)\big),
\end{aligned}
$$
since $3^6(2/3)=486=A_0-A_1$. This cancels all unknown rows in
(1) and proves the reduction.

Run `python3 -B check_lags.py`. The replay solves for the two
residues bit by bit, reconstructs the **single** positive launch
and iterates it directly. It includes 46 complete reductions and
400 arbitrary lengths. The bit-by-bit inversion is a polynomial-time
algorithm. Using that inversion in a putative logspace reduction to
ordinary prediction would already require computing the hard bit.
