# A conditional cutoff on every interval of sparse powers

**CONDITIONAL throughout on the announced effective Subspace
Theorem (ES) below.** This assumption is unnecessary for the
separate [bound on the number of scales](SPANS.md) or the
consequent [unconditional lower bounds](RUNS.md). The announced
theorem would also give a location for the last exceptional scale
and a quantitative bound that improves as a function of the
allowed coefficient cost. It would not imply universal descent
by this argument.

Use base-two logarithms and projective logarithmic heights
$h_2=\log_2 H$. For integer $K\ge2$, real $0<\epsilon\le1$, set
$$
      N(K,\epsilon)=
            2^{(256(K+1))^{4K+120}\epsilon^{-6}(\log(2/\epsilon))^7}.                     \tag{1}
$$
Here is the conclusion. Suppose there are at most K nonzero
terms
$$
        X_i=z_i2^{a_i}3^{-b_i},\qquad
        0=a_1\le\cdots\le a_k\le3n,\quad |b_i|\le3n,
$$
where all the parameters are integers. Require all prefix sums
to be nonzero. If $1\le p\le3n$ and $v_2(\sum X_i)\ge p$,
then for $n\ge N(K,\epsilon)$ we must have
$$
                     \sum_i\log|z_i|>p-\epsilon n.                 \tag{2}
$$
The two exponent lists need not have the same ordering. Neither
the signs of the coefficients nor the gaps between exponents
are restricted.

For instance the first n odd departures in [RUNS §1](RUNS.md)
must have at least K interruptions if
$n\ge N(K,\epsilon)$ and $\log(X_0+1)\le(1-\epsilon)n$.
The same proof as RUNS gives the variable-period conclusion of
that note at **every** $n\ge N(K,1/5)$ under the conditions
there. In particular, with the size hypothesis of RUNS, every
such interval requires at least
$c\log\log n/\log\log\log n$ interruptions, or at least that
many power pieces when the individual periods are $\le n^\theta$
for fixed $\theta<1$. Take K equal to the integer part of this
expression with a sufficiently small absolute c. The bound
$N(K,1/5)\le n$ follows by taking two logarithms. The higher
unconditional lower bound on a long prefix from a fixed start
in RUNS adds over many scales and has a different scope.

## 1. The announced input and its status

The [December statements, described in §VI.13 here](https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/)
are statements without proofs. We use only the following special
case of EffectiveSubspace.lean as transcribed there. See also
[Goel, Theorem 2.1](https://hexagonmath.org/pdf/2612.01123v1),
whose argument likewise takes the announcement as an input.
No proof of ES, formal or informal, is being asserted here.

Take $r\ge2$, $S=\{\infty,2,3\}$ and use $r+1$ nonzero rational
forms in r variables, taking r linearly independent ones $L_{vi}$
at each place. Put $h_L=\max h_2(1,\text{coefficients})$ over the
forms and take integral $u\ge1$. Define
$$
 B(r,u)=2^{(16(2r+2))^{3r+70}\,2^7 u^6
                 (\lfloor\log(2u)\rfloor+1)^7}.
$$
For $x\ne0$ rational in dimension r, assume
$$
 \prod_{v\in S}\prod_{i=1}^r
                  \frac{|L_{vi}(x)|_v}{\|x\|_v}
                           \le H(x)^{-r-1/u},\qquad
 h_2(x)> B(r,u)(6+h_L).
$$
Then there is a nonzero integer vector y with
$$
        y\cdot x=0,\qquad
        \log\|y\|_\infty\le4^r(r+1)^2(2+h_L).                    \tag{ES}
$$
Here the norm is the coordinate maximum. The constants 6 and 2
round up after changing natural logs to binary and taking a
primitive representative of y. Repeated forms can be counted
as extra slots. The integer parameter in the transcription is
$u-1$.

A small linear relation need not be the vanishing of a subsum.
In particular one cannot simply apply ES once and stop. The next
basis argument is what lets us iterate without losing either
the first exponent or the saving in (2).

## 2. A coordinate basis that retains the first term

Let $V\subset\mathbb Q^d$ be any rational subspace containing a
vector Y with **no nonempty vanishing subsum**. Restrict the
coordinate forms $f_i$ to V, and put $F=\sum_i f_i$. There is
a basis of the dual consisting of coordinate forms, including
$f_1$, in which F has a nonzero coefficient at $f_1$.

Indeed take any coordinate basis containing $f_1$. Connect two
basis positions if some original coordinate has nonzero entries
in both. On the connected component of 1 there must be a nonzero
coefficient of F. Otherwise all the coordinates supported in
that component, including $f_1$, would sum to zero on V, by
the definition of edges. Evaluate at Y.

Choose a shortest path from 1 to a position with nonzero
coefficient. If its length is positive, choose for each edge
an original coordinate witnessing the edge. Each chosen
coordinate on the path uses only its two consecutive path
positions among the path vertices, since a third one would
shorten the path. Starting at the far end, replace the last
basis vector on the path by the witness of the last edge.
Solving for the replaced vector shows that the coefficient
of F at the preceding vertex becomes nonzero, while all earlier
vertices remain zero. The earlier witnesses have zero entry
at the exchanged vertex, so their expansions are unchanged.
Work backwards to 1. This proves the basis assertion.

## 3. Proof of the cutoff

Suppose (2) fails. Use [SPANS §2](SPANS.md) with margin
$\epsilon n$ in place of $n/5$. Its signed selection works
with arbitrary b. It supplies a nonempty list of length
$d\le K$ after subtracting the initial binary exponent and
relabeling,
$$
 Y_i=z_i2^{e_i}3^{-b_i},\quad e_1=0,\quad
 0\le e_i\le3n,\quad |b_i|\le3n,\quad
 v_2(F(Y))\ge L,\qquad
 \sum_i\log|z_i|\le L-G,\qquad G=\epsilon n/K ,
$$
where $L\le3n$ and no nonempty subset sums to zero. Keep this
same list for the rest of the proof. Its original vector Y
has $h_2(Y)\le16n$, by clearing $3^{3n}$. Also
$$
              h_2(1,F(Y)/Y_1)\ge L-v_2(z_1)\ge G,                \tag{3}
$$
since the ratio is nonzero and its reduced numerator is divisible
by $2^{L-v_2(z_1)}$.

Start with $V=\mathbb Q^d$. At each stage we have independent
integer equations defining V and vanishing on Y, with coefficients
of absolute value at most $2^D$, initially $D=0$. Choose a basis
as in §2. Write r for its size, x for the selected coordinates
of Y, with $x_1=Y_1$. The restriction of F in this basis is a
rational row A. By Cramer's rule,
$$
                   h_2(1,A)\le M:= 4K^2(1+D).
$$
In detail, solving for the omitted coordinates uses the same
nonsingular minor of order $d-r$, with all replaced determinants
bounded by $(d-r)!\,2^{(d-r)D}$. Sum at most d terms and include
the basis coordinates. By applying A to primitive integer
coordinates proportional to x, (3) gives
$$
              G-M-\log K\le h_2(x)\le16n.                         \tag{4}
$$
Rank one already contradicts this once the left side is positive.

At rank $r\ge2$, use the coordinate forms except that at two
replace the first form by A. The basis assertion ensures their
independence there. Before normalization the product in ES is
at most
$$
 \prod_{i\ \mathrm{selected}} |z_i|\,
              \frac{|F(Y)|_2}{|Y_1|_2}
                      \prod_{i\ \mathrm{selected}}|z_i|_2
        \le 2^{-L}\prod_i|z_i|\le 2^{-G}.                          \tag{5}
$$
The powers of two and three cancel in the coordinate products,
and $|Y_1|_2=|z_1|_2$. At places outside S the selected
coordinates are integral, so the normalization divides by
at least $H(x)^r$. Take $u=\lceil20K/\epsilon\rceil$.
By (4), $h_2(x)/u\le G$, proving the required product estimate.

Provided the size condition holds, ES supplies a new equation
in the selected coordinates. It is independent of the previous
ones, since the selected forms are independent on V. Intersect
with its kernel and repeat. The equations can be kept with
$$
  D_{\rm next}\le D+4^K(K+1)^2(2+M),\qquad
                 1+D_{\rm next}\le 2^{12K}(1+D).
$$
There are fewer than K such steps. In particular at every stage
$M\le 2^{16K^2}$. For explicit verification of the size condition
put $T=\log N(K,\epsilon)$. Since $u\le21K/\epsilon$ and
$\lfloor\log(2u)\rfloor+1\le 8(K+1)\log(2/\epsilon)$,
$$
 \log B(r,u)\le T/4,\qquad
 16K^2+10+\log(K/\epsilon)<T/4 .
$$
For the first inequality bound the first base by $32(K+1)$
and absorb $2^7(21K)^6(8(K+1))^7$ into the remaining powers
of $256(K+1)$. It follows at $n\ge2^T$ that
$G-M-\log K>B(r,u)(6+M)$ at every rank, using the same
upper bound at rank one. The rank therefore decreases down
to the contradiction noted after (4). This proves (2).

## 4. What changes for fixed K

For fixed K let
$$
 \epsilon=C_K\frac{(\log\log n)^{7/6}}{(\log n)^{1/6}} .
$$
For sufficiently large $C_K$ and n we have $\epsilon\le1$
and $n\ge N(K,\epsilon)$ by direct substitution. Thus on
an interval of n odd departures with fewer than K interruptions,
$$
          \log(X_0+1)>
                n-O_K\left(n(\log\log n)^{7/6}/(\log n)^{1/6}\right).
$$
When $\log(X_0+1)>n$ this is automatic. In the other case
$p\le3n$ as required. The leading coefficient one is sharp:
$X_0=2^{n+1}-1$ gives n successive single halvings.
The estimate deals only with sparse patterns and the announcement
is an explicit extra hypothesis. Neither the cutoff nor the
last estimate is used to justify an unconditional result.

## Formal boundary

[Basis.lean](Basis.lean) verifies the basis-selection step of
§2 over the rationals, including preservation of the prescribed
coordinate and all row evaluations under each pivot. See
Erasure.Basis.basis_selection. The input table is any expression
of the original coordinates in an initial coordinate basis
containing the chosen position. Its rows on the basis itself
are unit rows. The Lean proof uses only the nonvanishing subsum
condition on one vector in the family. The height accounting,
rank iteration and the applications to trajectories are written
arguments. ES is not claimed as a checked lemma.
