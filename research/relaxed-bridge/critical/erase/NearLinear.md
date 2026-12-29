# Exact ordinary first visits on a nearly linear bit budget

**Explore · PROPOSED.** This supersedes the adjustment budget of
[Placement](Placement.md). The new proof is elementary. It uses
no unproved inverse supply, Fourier density or arithmetic estimates
from other notes. In particular the fixed-row estimate below follows
from a permutation of finitely many ternary residues. The unknown
starting point argument comes from [Oversampling](Oversampling.md)
and is included here in full.

## 1. Result and boundary

Let $T(2v)=v$, $T(2v+1)=3v+2$ and count one shortcut per step.
Write $\tau_z(w)$ for the first date at which $T^j w=z$ or infinity,
and $Q_S(w)$ for the number of odd departures strictly before date $S$.

**Theorem.** For every fixed $A>1$ there is a constant $C_A$ with
the following property. For every positive integer $M$ and residue
$s\bmod M$ one can choose an integer
$$
                    1\le J\le C_A\log^A(2M)
$$
such that for **every positive odd $z$ prime to three**, and every
integer $S\ge C_A\log^A(2M)$, there is a positive integer $w$ with
$$
        w\equiv s\bmod M,\qquad \tau_z(w)=S,\qquad Q_S(w)=J .    \tag{1}
$$
The full time with multiplications and halvings counted separately
is $S+J$. The exponent $1$ would be optimal in order of magnitude.
For $m\ge2$, $M=2^m$, $s=-1\bmod M$, the first $m$ departures are all
odd. They increase strictly, so any first visit to 1 requires
$J\ge m$.

More precisely write $M=2^m 3^v q$ with $(q,6)=1$, take
$0\le s<M$ and set $p=Q_m(s)$, $u_*=T^m(s)$ and $D=3^{p+v}q$,
extending $T$ to zero. There are fixed positive integers $b,u$
and positive constants $c,C$ depending only on $A$. For any
integers $n,R,S$ with
$$
       n\ge C\log^A(2M),\qquad R\ge1,\qquad
       S\ge un+C(m+R+1),
$$
one can take $J=p+2+bn$ and find at least
$$
              c\,(3^b)^n/D
$$
distinct witnesses to (1) in the range
$$
              (1-2^{-R})\,2^S z/3^J\le w<2^S z/3^J.             \tag{2}
$$
The stated theorem follows by taking $R=1$ and the least permitted
$n$. The constants can be enormous. The result prescribes a
congruence, not an individual starting integer. It does not prove
ordinary Collatz.

## 2. Blocks and a Fourier estimate

A block consists of $b$ positive gaps of total $u$. Specify it by
the remaining lengths
$$
     u=E_0>E_1>\dots>E_{b-1}>E_b=0,\qquad g_i=E_{i-1}-E_i.
$$
Set $P=3^b$, $Q=2^u$, with $u$ much larger than $b$. Associate
the two digits
$$
     a=\sum_{i=1}^b3^{i-1}2^{E_i},\qquad
     d=(a-3^{b-1})/2=\sum_{i=1}^{b-1}3^{i-1}2^{E_i-1}.
$$
Dividing by two here avoids a common parity resonance. Put
$e(t)=\exp(2\pi i t)$ and $\|t\|=\operatorname{dist}(t,\mathbb Z)$.

We will choose a law on the blocks with each atom of mass at
most $P^{-2}$. Its normalized digit transform is
$f(z)=\mathbb E e(dz)$. Use circle paths of length $n$ with
centered representatives $z_j\in[-1/2,1/2)$ and errors
$$
                e_j=P z_{j+1}-Q z_j\in\mathbb Z
                       \qquad(0\le j<n).
$$
There are $P$ choices at each step. Write $k$ for the number of
nonzero errors, and $w_{\rm path}=\prod_{j=1}^n |f(z_j)|$.

**Claim.** For any sufficiently large integer $H$ we can choose
$b$ large in terms of $H$, then $u$ arbitrarily large in terms
of both, so that for some absolute $\lambda>0$,
$$
       \sup_{n,z_0}\sum_{\text{paths from }z_0}
                   w_{\rm path}\exp(\lambda H b k/u)<\infty.    \tag{3}
$$
The upper bound can depend on all fixed parameters.

## 3. Two uniform residue choices

Take $b\ge8$, $h=b-4$. Reserve the last three variable positions.
Set $E_{b-1}=1$ or 2 with equal probabilities. At each
$i=b-3,b-2$ choose independently
$$
 E_i=L_i+2t_i,\quad 0\le t_i<P,\qquad
 L_{b-2}=3,\quad L_{b-3}=3+2P,
$$
with uniform $t_i$. These choices are independent of the
earlier positions $1,\ldots,h$, all of which exceed $R_0=4P+2$.
This ensures the block mass bound.

Consider one of the two uniform positions $i$. After subtracting a
constant its contribution to $d$ is
$$
   d_i F(t_i),\qquad d_i=3^i 2^{L_i-1},\qquad
   F(t)=(4^t-1)/3.
$$
Here $F$ permutes the residues modulo $P$. Indeed
$v_3(4^r-1)=1+v_3(r)$ for $r\ge1$, by first cubing successively
and then raising to a power prime to three. Hence differences
$F(t)-F(t')$ have the same ternary valuation as $t-t'$.
With $g(y)=P^{-1}\sum_{t=0}^{P-1}e(F(t)y)$ this gives
$$
                    \sum_{P y'=Q y\bmod1}|g(y')|^2=1 ,
$$
by expanding the square and summing over the $P$ shifts by $1/P$.
Thus products of these squares also have row sum one.

Mapping a path to $y_j=d_i z_j\bmod1$ preserves the path relation.
At a fixed initial $z_0$, each mapped path has multiplicity at most
$3^i$. Indeed the terminal $z_n$ ranges exactly once over the $P^n$
solutions of $P^n z_n=Q^n z_0\bmod1$, by coprimality (two paths
with the same terminal have differences killed both by powers of
$P$ and by powers of $Q$). Thus a fixed $y_n$ allows at most
$\gcd(P^n,d_i)\le3^i$ terminals. Consequently
$$
           \sum_{\text{paths from }z_0}
                \prod_{j=1}^n|g(d_i z_j)|^2\le 3^i .           \tag{4}
$$
The two positions together by Cauchy–Schwarz bound the row sum
of the product of their transforms in absolute value. It remains
to obtain the exponential factor in (3) from the other positions.

## 4. Detecting a range of binary scales

Let $F_*(z)$ denote the transform of all positions other than
$b-3,b-2$, including the independent last flip at $b-1$.
We choose the first $h$ positions by mixing three rules with
probability $1/3$ each. We show, with an absolute $\lambda_0>0$,
$$
          |F_*(z)|\le1-\lambda_0 H b/u
             \qquad\text{if }\|z\|\ge 1/(P+Q).                \tag{5}
$$
Write $\gamma=\log_2 3$, $G=H+10$, $D_i=(h-i)G$, and
$L=R_0+4bG+40$. All these are fixed before $u$ is taken large.
For a given $z$ as in (5), choose $0\le r\le u-1$ with
$x=2^r\|z\|\in[1/4,1/2]$. This is possible since $Q>P$.

### Middle scales $L\le r\le u-L$

In the first rule draw $Z$ uniformly from
$[R_0+1,u-2-D_1]$ on integers and use
$$
                 E_i=Z+D_i+\epsilon_i\quad (1\le i\le h)
$$
with independent fair bits $\epsilon_i$. These are strictly
ordered. Conditional on $Z$ the absolute transform includes
the factor
$$
                 \left|\cos\big(\pi 3^{i-1}2^{Z+D_i-1}z\big)\right|
$$
for each $i$. Consider the shifts
$$
        Z_{i,t}=r-\lfloor(i-1)\gamma\rfloor+t+1-D_i,
             \qquad 4\le t\le H+3 .
$$
All are in the allowed interval by the choice of $L$. They are
pairwise distinct. For successive indices $i$ their ranges
move up by at least $G-2$ while each consists of $H$ integers.
The magnitude of the phase before multiplying by $\pi$, using
the centered $z$, is
$$
                   2^t x\,2^{\{(i-1)\gamma\}} .
$$

For every fixed $t\ge4$ and $x\in[1/4,1/2]$ the set
of $\theta\in[0,1)$ with $\|2^t x\,2^\theta\|\ge1/8$ has
measure at least $1/4$. Indeed with $Y=2^t x\ge4$, at least
$Y/2$ of the length in $[Y,2Y]$ lies that far from the
integers (use $\lfloor Y\rfloor$ full periods), and the
Jacobian for $\theta$ is at least $1/(2Y)$. The set is a
union of a bounded number of intervals for fixed $t$.
The fractional parts of multiples of the irrational $\gamma$
are uniformly distributed, with discrepancy tending to zero
uniformly in intervals by approximation on a fixed fine grid.
Thus for $b$ large in terms of $H$, at least $h/8$ indices
work for each $t$, uniformly in $x$. For each corresponding
shift the cosine has absolute value at most $\cos(\pi/8)$.
There are at most $u$ shifts to sample from, so even including
the mixing probability this gives (5), for example with
$\lambda_0=(1-\cos(\pi/8))/48$.

### Ends of the scale range

For both other rules pin $E_i=R_0+1+h-i$ for $2\le i\le h$.
For the second rule choose $E_1=e$ or $e+1$ with equal odds at
$e=R_0+h+1$. On $\|z\|\ge 2^{-L-2}$ the product
$$
     |\cos(\pi 2^{e-1}z)|\,|\cos(\pi3^{b-2}z)|
$$
is bounded strictly below one by compactness and coprimality.
These factors come from the first and last flips. The bound
depends only on $b,H$, so after mixing it gives (5) when $r<L$
by taking $u$ sufficiently large.

For the third rule choose $e$ uniformly among the integers
$[u-L,u-2]$ and again flip $E_1$ between $e$ and $e+1$.
If $r>u-L$ and $r\le u-3$, use $e=r+1$. Then
$\|2^{e-1} z\|\ge1/4$. For $r\ge u-2$ take $e=u-2$.
Now $\|2^{e-1} z\|\ge1/16$ since $r\le u-1$.
Even after mixing this gives a loss bounded away from zero
in terms of $b,H$, again sufficient for large $u$.

This proves (5). Each nonzero path error other than possibly
the first forces one of its endpoints to have distance at least
$1/(Q+P)$ from an integer. Each such position accounts for
at most two errors. Thus (5) saves
$\exp(-\lambda_0 H b(k-1)/(2u))$ in the product. Combining
with (4) proves (3) with $\lambda=\lambda_0/2$.

## 5. Entropy paid at successive scales

We now choose $H$, then $b,u$, all depending only on $A>1$.
We claim, uniformly in positive odd $D$ with
$B=\max(1,\lceil\log_P D\rceil)$ and $n\ge(2B)^A$, that
$$
       \sum_{\substack{z_0\in D^{-1}\mathbb Z/\mathbb Z\\ z_0\ne0}}
             \quad\sum_{\text{paths from }z_0} w_{\rm path}
                            =o(1) \qquad(n\to\infty).            \tag{6}
$$
Take any probability on these paths and set $h_0=H(z_0)$,
using $H(\cdot)$ for entropy in natural units. The grid at
time $j$ has denominator $DP^j$, and $z_j$ determines $z_0$
by $P^j z_j=Q^j z_0\bmod1$ and $(Q,D)=1$. In particular $z_j$
is nonzero.

Write $\beta=Q/P$ and $\kappa=2\log P/\log\beta$. Starting at
date $j$, any full window of $l=\lceil\kappa(B+j)\rceil$ errors
determines $z_j$. Indeed solving the real recurrence backwards
leaves an interval of length
$\beta^{-l}<1/(DP^j)$. There must be at least one nonzero error
in the window because otherwise $|z_{j+l}|=\beta^l |z_j|>1$.
So if $r$ denotes the expected number of nonzero errors there,
subadditivity and the concavity of binary entropy give
$$
        h_0\le H(\text{window})\le r\log(e J' l/r)
                    \le r\log(e J' l),\qquad J'=2(P+Q),
$$
using $J'$ to bound the number of possible nonzero error values.

Take the full windows successively starting at zero, indexed by
$i=0,\ldots,t-1$. Denote their lengths by $l_i$. Then
$$
        \mathbb E k\ge t,\qquad
        \mathbb E k\ge h_0\sum_{i<t}1/\log(eJ' l_i).
$$
For bounded $B$ the sum diverges as $n$ increases since the lengths
grow at most geometrically. For $B\to\infty$ each new $B+j$ is
at most $1+2\kappa$ times the previous one. Put $a=\log(1+2\kappa)$.
There are at least $\lfloor\log(1+n/B)/a\rfloor$ windows and
$l_i\le 2\kappa B e^{ai}$. By integration,
$$
 \sum_{i<t}\frac1{\log(eJ' l_i)}
   \ \ge\ \frac1a\log\left(1+
             \frac{at}{\log(2eJ'\kappa B)}\right)
   \ \ge\ \frac{\log A-o(1)}a .
$$
In either case $t\to\infty$. Since $a\le8b\gamma/u$ for
$u\ge2b\gamma$, we can choose $H$ at the outset so large that
the last sum is eventually at least $2u/(\lambda H b)$.

If the sum in (6) is positive, use the path probability proportional
to $w_{\rm path}$. Write $c_0=\lambda H b/u$ and let $C_1$ bound
(3). Relative entropy against the row weights in (3), given $z_0$,
implies
$$
    H(\text{path}\mid z_0)+\mathbb E\log w_{\rm path}
                       + c_0\mathbb E k\le\log C_1 .
$$
The logarithm of the sum in (6) is therefore at most
$\log C_1+h_0-c_0\mathbb E k\le\log C_1-c_0t/2$. This proves (6).

## 6. All residues above a fixed low ternary word

Concatenate $n$ independent blocks with digits $a_i$ and set
$$
          X_n=\sum_{i=1}^n P^{i-1}Q^{-i}a_i,\qquad N=DP^n.
$$
Use $X_n$ modulo $N$ with the inverses of $Q$ taken there.
Its discrete Fourier transform at $l\bmod N$ has absolute value
$w_{\rm path}$ along
$$
          z_{n+1-i}=2l P^{i-1}Q^{-i}/N\bmod1,\qquad
                           1\le i\le n+1,
$$
by the expression for $a$ in terms of $d$. In particular $z_n$
determines $l$ and $z_0=2l Q^{-n-1}/D\bmod1$. By (6) the
sum of absolute coefficients for $D\nmid l$ tends uniformly to
zero. Fourier inversion gives, uniformly for all $t\bmod N$,
$$
      N\Pr(X_n=t\bmod N)
                  =P^n\Pr(X_n=t\bmod P^n)+o(1).               \tag{7}
$$

In fact the term on the right has a simple exact description.
Retain the randomness of just the position $b-3$ in every block.
Its normalized sum $\sum_{j=1}^n P^{j-1}Q^{-j} F(t_j)$
is uniform modulo $P^n$. The first differing normalized digit
forces a difference modulo the power of $P$ corresponding to its
index, so all $P^n$ choices are distinct. Multiplication by
$2d_{b-3}$ produces the uniform law on the multiples of
$3^{b-3}$ modulo $P^n$. After restoring the independent
remaining parts, the right side's main term is therefore
$$
            3^{b-3}\Pr(X_1=t\bmod3^{b-3}),
$$
since all later blocks vanish at that precision.
Fix a residue $a_0$ with positive mass in this last distribution.
It is a unit by the first summand in the digit. For every
$t\equiv a_0\bmod3^{b-3}$ we have
$\Pr(X_n=t\bmod N)\ge c/N$ for fixed $c>0$ and all sufficiently
large $n$ in (6). Since an entire block sequence has probability
at most $P^{-2n}$, this gives at least $cP^n/D$ distinct sequences.

## 7. Actual trajectories

From a positive odd $y$ use the ordinary inverse
$I_e(y)=(2^e y-1)/3$ when integral, with $e\ge1$. It gives an
odd positive integer returning to $y$ in $e$ shortcuts with
one odd departure. Set $H'=S-m-un$. Choose $1\le h'\le2\cdot3^{b-2}$
so that
$$
                 2^{h'}\equiv2^{H'}z-3-9a_0\bmod3^{b-1}.
$$
Such an exponent exists since the right side is a unit and two
generates the units, by the valuation identity in §3.

Put $g=H'-h'$. Increasing $C$ in the statement ensures
$g\ge4m+R+10b+40$. Take
$$
       a'=I_{h'}(I_g z)=(2^{H'}z-2^{h'}-3)/9
                                  \equiv a_0\bmod 3^{b-3}.
$$
Both letters are legal by the displayed congruence, first reduced
modulo three. Since $\log D\ll\log(2M)$ the assumed lower bound on
$n$ ensures the range of (6) and the threshold in §6 after another
increase of $C$. Use any of the guaranteed sequences with
$$
                X_n\equiv a'-P^n Q^{-n}u_*\pmod{DP^n}.
$$
Composing its inverse letters from $a'$ gives
$$
                  v'=Q^n(a'-X_n)/P^n\equiv u_*\pmod D.
$$
Indeed a single block sends $y$ to $(Qy-a)/P$.
All letters are legal since a nontrivial ternary denominator could
only grow and the final output is integral. Set
$$
                w=s+2^m(v'-u_*)/3^p .
$$
This is integral in the required class modulo $M$. The parity
prefix of length $m$ is that of $s$, so $T^m w=v'$ by the
affine formula. Reversing the letters proves the claimed clock
counts. The sequences give distinct starts because the forward
odd-return gaps are determined by $w$.

## 8. First visits and size

An inverse letter increases its input by a factor at least $2^e/6$
(in the sense of a lower bound on the ratio, which can be below
one). Thus $a'\ge 2^g z/18$. Each block at least doubles its
input by $Q/6^b\ge2$, and every intermediate odd state is at
least the block input divided by $3^b$. These and $I_g z$
all exceed $z$. In forward time the intervening even values
precede a halving chain to the next odd state and exceed it.

At input $y$ the inverse letter loses a relative fraction
$2^{-e}/y$ against its linear term. The sum of these losses
is at most
$$
                   7\cdot2^{-g}+\sum_{j=0}^{n-1}
                             \frac{b3^b}{2^j a'}.
$$
Writing $u_*=3^p 2^{-m}s+\Delta$ gives
$0\le\Delta\le(3/2)^m$ by direct expansion. Hence
$w=2^m(v'-\Delta)/3^p$ loses a further fraction
$\Delta/v'\le18(3/2)^m2^{-g}$. The sum of all losses is at most
$2^{-R}$ by the chosen lower bound on $g$. This proves (2).
Also $w/2^m=(v'-\Delta)/3^p>z$, so the initial $m$ steps avoid
$z$ too, completing (1).

## 9. Why this fixed block estimate stops above linear cost

One cannot simply replace the growth condition in (6) by
$n\ge C\log D$ with the same block law. In fact even for this
particular family the obstruction requires order at least
$(\log D)\log\log D$ along a subsequence for uniform (6).

Take $D=Q^l-P^l$ with $l$ large. It is odd and prime to three.
There is a periodic path
$$
             z_j=P^{l-1-j}Q^j/D,\qquad 0\le j<l.
$$
On wrapping, $Pz_0-Qz_{l-1}=-1$, and every other error is zero.
The values are distinct nonzero grid points, all positive and
at most $(1+o(1))/Q$. The normalized digits in §2 lie in
$[0,0.3Q]$ for sufficiently large $u$. Indeed the first summand
is at most $Q/4$, and in the middle rule successive summands in
the first $h$ positions have ratio at most $3/2^{G-1}$, while
the later contributions are fixed in size independently of $u$.
In the two other rules all terms after the first are bounded
independently of $u$. Hence $|f(z_j)|\ge\cos(0.3\pi Q z_j)$
by projecting the arc onto its central direction. Since
$\sum_{j<l}(Qz_j)^2=O(1)$ by geometric growth, the product over
one period is bounded below by some constant $a_*>0$ independent
of $l$, using $-\log\cos t=O(t^2)$ away from $\pi/2$.

All $l$ rotations contribute to the sum in (6), giving a lower
bound $l a_*^{1+n/l}$ for the sum (take $a_*<1$). Uniform
decay would force $n=\Omega(l\log l)$ on this family. This
is a failure of the absolute Fourier bound. It says nothing
against positive support for each residue, especially with
variable block totals.

## 10. Diagnostics

Run [check_near.py](check_near.py) with Python 3 and assertions
enabled. It checks 88,572 entries in the permutations of §3 and
782,217 terminal-grid coordinates. For $h=512$ and $t=4,5,6$
the exact sweep in §4 finds at least $370,372,369$ active
indices respectively over the full real interval for $x$.
A small version with $b=4$, $u=340$, two blocks and no sliding
probes tests (1) and (2) on 72 actual first visits found by a
two-block search. These diagnostics concern finite arithmetic.
The asymptotic guarantee depends on the proof above.
