# A single translation can prescribe the first integer target for an exponential interval

**PROPOSED written theorem**, using the linear synchronization
theorem in [LINEAR.md](LINEAR.md). Use the shortcut
$T(x)=(3^e x+e)/2$ on rationals with odd denominator, where
$e=x\bmod2$ is the parity of the numerator in lowest terms.

There is an absolute $c>0$ such that for **every sufficiently
large** P, writing $K=\lfloor cP\rfloor$, there is a single raw
clock $s\le 2P$ with the following property. Pick any integer
$1\le n\le 2^K$ and any real $u\in[-1/2,1/2]$. There is a rational
$\delta$ with
$$
      \delta=a/3^P,\quad 3\nmid a,\quad \nu_2(a)=K,\qquad
                        u<\delta<u+2^{-P/4}                         \tag{1}
$$
such that **simultaneously for every integer $1\le h\le 2^K$**,

* $h+\delta$ has the same first K shortcut parities as h,
* all the paths have merged by time $P/64$,
* at time s they first visit n, with exactly P odd departures.

The clock depends only on P. The translation may depend on P, n
and u. In particular for $u=0$ this is one exponentially small
positive perturbation of the entire block of integers, on an
exactly specified denominator. The same statements hold for small
negative perturbations by choosing $u=-2^{1-P/4}$. Compare the
two rational starts with prescribed sum and common target in
[PR 226](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_c/SYNCHRONOUS_POSITIVE_PAIRS_AT_EVERY_REAL_BINARY_POINT.md).
The construction here uses translations, arbitrary full
denominator levels and a real approximation by a finite correction
sum.

## 1. A common binary residue

Write $\delta=2^K z$ with z odd. First include all starts
$h=0,\ldots,2^K$, using zero for bookkeeping. For each, the first
K parities from $h+\delta$ are the ordinary parities from h.
The state at time K is
$$
                         3^{Q_K(h)}z+T^K h ,
$$
where $Q$ counts odd departures. This follows by induction from
the affine shortcut formula. On putting $z=1+2x$, one more step
leaves an affine arm $3^a x+b$ with its actual grade a, where
$a\le K+1$ and $0\le b\le\exp(O(K+1))$. Indeed
$T^K h+1\le(3/2)^K(h+1)$. By LINEAR there is one residue of
$\delta$ modulo $2^J$ with valuation K on which all these arms
agree at time J, $K+1\le J\le C(K+1)$, including agreement of
grades. Choose c so small that $J\le P/64$ for large P.

Let Q be the common grade. On this residue the common endpoint
has the form
$$
              Y(\delta)=a_0\delta+b_0,\qquad
              a_0=3^Q/2^J,\qquad b_0=B/2^J
$$
with integral $B\ge0$. Here $a_0,b_0\le(3/2)^J$, by using the
arm with $h=0$ for the intercept and bounding its additive term
by $(3/2)^J-1$. The arm $h=1$ gives $b_0\ge a_0$. Conversely
for **any** 2-adic integer y the parameter
$$
                     \delta=(2^J y-B)/3^Q                        \tag{2}
$$
belongs to the chosen residue, since $3^Q$ is odd.

## 2. Steering a positive rational with a prescribed denominator

Let $R=P-Q$, $Y_*=b_0+a_0/2$ and
$$
          M=\left\lceil\log_2\big(3^R(Y_*+1)\big)\right\rceil .
$$
Thus $R\ge63P/64$ and
$R\log_2 3\le M\le R\log_2 3+J+3$. The desired clock is $s=J+M$.
Fix n and u as in the statement, write $Y=Y(u)>0$ and put
$$
                    z_0=2^M n/3^R-Y .
$$
We have $1\le z_0< 2^{J+K+4}$.

For a word e of length M with R ones, put
$Q_i=\sum_{j<i}e_j$ locally in this section and define
$$
  C(e)=\sum_{i<M}\frac{e_i 2^i}{3^{Q_{i+1}}},\qquad
                       y=\frac{2^M n}{3^R}-C(e).                 \tag{3}
$$
This y follows the word and lands at n at time M. Indeed,
inverting the bit b sends t to $(2t-b)/3^b$, a 2-adic
integer of parity b whenever t is 2-adically integral.
Iterating gives (3). We choose e to make $C(e)$ slightly
less than $z_0$.

At each bit b read so far use the real update
$z'=(3^b z-b)/2$. After i bits the remaining correction
error is $2^i z_i/3^{Q_i}$ by telescoping.

1. Insert zeroes until $1\le z<2$. This takes at most $J+K+4$
   zeroes.
2. Insert $R-1$ ones, each time inserting a single zero after
   the one if the new z reaches 2. This keeps $1\le z<2$
   after each such group. A one sends $z<2$ to a value
   below $5/2$, so each inserted zero leaves $z<5/4$.
   Each later one multiplies $z-1$ by $3/2$ until the next
   zero. Hence at least four ones separate consecutive
   insertions, since $(3/2)^3/4<1$.
3. Call the current prefix length j. Append either zero or one
   **extra zero**, then the last one, then d zeroes to reach
   length M. Both choices fit since
   $j\le (5/4)(R-1)+J+K+5$ and $M\ge R\log_2 3$.
   Choose the number $b\in\{0,1\}$ of extra zeroes so
   $2^d n\not\equiv 2\bmod3$. The two d choices are
   consecutive, so this is always possible.

The final correction after the j-prefix, in the prefix's
remaining units, is $2^b/3$. Consequently
$$
       0<y-Y=z_0-C(e)=\frac{2^j}{3^{R-1}}
                                 (z_j-2^b/3)
                    <\frac{2^{j+1}}{3^{R-1}} .                  \tag{4}
$$
At the last odd departure the input is $(2^{d+1}n-1)/3$,
of exact denominator three by the choice of d. Each previous
inverse odd step raises the denominator exponent by one and
each inverse even step preserves it. Thus y has exact denominator
$3^R$. In particular all states before the last odd departure
are nonintegral. The remaining states are $2^d n,\ldots,n$.

## 3. Joining the two words

Apply (2) to this y. Since $2^J$ is a unit modulo three and
$R\ge1$, the reduced denominator is exactly $3^{R+Q}=3^P$.
The binary residue already ensures the valuation in (1).
By (4),
$$
  0<\delta-u
     <2^{2J+K+8}(2^{5/4}/3)^R
     <2^{-P/4}
$$
for large P, using $K\le J\le P/64$. All required starts are
positive. The initial J steps end at y with Q odd departures,
so no earlier state can have been integral. The last R odd
departures and d final even steps give exactly the claimed
first visit. Finally $s\le P\log_2 3+2J+3<2P$.

For each fixed integer h one can therefore approximate h in
both the real and 2-adic topologies by starts reaching 1, or by
starts first visiting any prescribed positive integer at the
same clock. This can be done simultaneously on the growing
interval above, even for a hypothetical exceptional ordinary
start. The proof gives no conclusion about the unperturbed
integer at $\delta=0$. In particular passing to real and
2-adic limits of successful trajectories would require a
further argument.
