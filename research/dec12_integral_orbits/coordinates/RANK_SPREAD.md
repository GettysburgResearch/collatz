# Sharp linear spread at exponential resolution

The following is a written theorem for **every** simple odd path. It allows
arbitrarily large one-step valuations, and the starting value can grow
exponentially with the number of steps. The dependence on the resolution
and on the number of algebraic frequencies is sharp. The proof is
ineffective. It uses the $p$-adic Subspace Theorem.

Write $\gamma=\log_2 3$. All logarithms below are base two. Let

$$
  3x_i+1=2^{h_i} x_{i+1},\qquad
  T_i=\sum_{k<i} h_k,\qquad 0\le i<n
$$

with $h_i\ge1$ integral and $x_0,\ldots,x_n$ pairwise distinct positive
odd integers. Fix $\epsilon,\delta>0$.

* **Integers.** Let $q$ be any integer at least $2^{\epsilon n}$. If
  $\log x_0\le(1+\epsilon-\delta)n$, the path takes at least $cn$
  distinct values modulo $q$.
* **Algebraic rotations.** Fix $d\ge2$ and real algebraic
  $\theta=(\theta_1,\ldots,\theta_{d-1})$ such that
  $1,\theta_1,\ldots,\theta_{d-1}$ are linearly independent over
  $\mathbb Q$. If
  $\log x_0\le(1+(d-1)(\gamma+\epsilon)-\delta)n$,
  at least $cn$ boxes of radius $2^{-\epsilon n}$ in the sup metric
  on $(\mathbb R/\mathbb Z)^{d-1}$ are needed to cover
  $\{\theta x_i\}_{i=0}^n$.

Here $c>0$ depends only on the fixed parameters, including $\theta$ in
the second case. Both conclusions survive discarding $cn$ positions,
upon decreasing $c$. In particular, these are deterministic conclusions
on every initial segment of a putative escape, for *any* fixed
$\epsilon>0$.

The thresholds are sharp at linear order. Take

$$
               x_i=2^{n+1-i}3^i q-1\quad(0\le i\le n).
$$

These states are strictly increasing with all $h_i=1$. For the integer
example take $q=\lceil2^{\epsilon n}\rceil$, giving one residue. For
the rotation example put $N=\lceil 2^{1+\epsilon n}3^n\rceil$.
Pigeonholing $0,\theta,\ldots,N^{d-1}\theta$ modulo one into $N^{d-1}$
boxes gives $1\le q\le N^{d-1}$ with
$\max_\ell\|q\theta_\ell\|_{\mathbb R/\mathbb Z}\le1/N$. Hence
one box about $-\theta$ suffices at the stipulated radius.

The argument is related to the [signed scalar sum
method](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/SPANS.md)
and the scalar two-order rank estimate in
[Short Blocks §1](https://github.com/GettysburgResearch/collatz/blob/85e0e791ee2021a2570f1882660a49d38cb4b568/research/integer-fibres-20261212/cycles/SHORT_BLOCKS.md).
The present input is a cover with completely arbitrary labels. We first
produce exact vector identities from repeated labels, then keep track of
the rank of *all* prefixes. A rank loss at a cut in the real estimate
is paid for by a gain in binary divisibility. This is how the gain
$(d-1)\gamma n$ survives large valuation drops.

## 1. Setup for a contradiction

It suffices to rule out sequences $n\to\infty$ with $\log x_0=O(n)$
and only $r=o(n)$ labels on the path, such that equal labels imply

$$
 q\mid x_i-x_j\qquad\text{or, respectively,}\qquad
 \max_\ell\|\theta_\ell(x_i-x_j)\|_{\mathbb R/\mathbb Z}
                  \le 2^{1-\epsilon n}.
$$

One may give each omitted position a private label. A failure of a
uniform positive linear bound gives such a sequence by taking the
fraction tending to zero. We prove a stronger necessary condition on a
subsequence. Partition all but $o(n)$ steps into a bounded number of
disjoint consecutive blocks, as specified below. Write $t$ for the
sum of the $h_i$ on these blocks. Then

$$
 \begin{array}{ll}
 \log x_0\ \ge\ t+\log q-o(n) & \text{in the integer case},\\
 \log x_0\ \ge\ t+(d-1)(\gamma+\epsilon)n-o(n)
                      & \text{in the rotation case}.
 \end{array}                                                     \tag{1}
$$

Since $t\ge n-o(n)$ these inequalities suffice. The scalar case will
use $d=1$ throughout the proof. In that case $\log q=O(n)$ by the
existence of a repeated label, simplicity, and $x_i+1\le(3/2)^i(x_0+1)$.

The basic clock estimate, uniform on every subinterval $[u,v]$, is

$$
 T_v-T_u=\gamma(v-u)+\log x_u-\log x_v+O(\log(n+1)).
                                                               \tag{2}
$$

Indeed, the correction is a sum of $\log(1+1/(3x_i))$, bounded using
distinctness and the harmonic series. In particular $T_n=O(n)$.

## 2. Local repetitions give exact homogeneous vectors

Choose a small fixed $\eta>0$. It suffices to take
$\eta<\min(1,\epsilon)/(200(D+1))$, where $D$ is the degree of
$\theta_1$ in the rotation case, and $D=1$ otherwise.

After passage to a subsequence there are blocks $[s_j,e_j]$,
$j=0,\ldots,J$ in increasing order, for fixed $J$, with the following
properties. The steps in a block are $s_j\le i<e_j$.

1. Each block contains $\gg n$ steps, and the complement of their
   union contains $o(n)$ steps.
2. Within a block, every window of at most $2r+2$ steps has total
   cost $\sum h_i\le\eta n$.
3. The first and last $2r+2$ steps in each block have cost $o(n)$.

For details, take a weakly convergent subsequence of the bounded
measures $n^{-1}\sum_{i<n}h_i\delta_{i/n}$ on $[0,1]$. Mark 0, 1,
and all atoms of the limit having mass at least $\eta/2$. Delete small
disjoint neighborhoods of the marked points, with interior boundary
points of mass zero. For any fixed such choice the complementary
intervals, rounded inwards to the path grid, satisfy 2 eventually.
Otherwise a subsequence of shrinking windows would converge to a
point of mass at least $\eta$, by testing on each fixed closed
neighborhood of that point. The same argument at the boundaries
gives 3 for the fixed choice. Now let the neighborhoods shrink
sufficiently slowly along a diagonal subsequence so that 2 and 3
persist. This gives 1 as well.

For $u\le v$ write $B_{uv}=2^{T_v-T_u}$, $G_{uv}=3^{v-u}$ and

$$
 C_{uv}=\sum_{k=u}^{v-1}3^{v-1-k}2^{T_k-T_u},\qquad
 B_{uv}x_v=G_{uv}x_u+C_{uv}.
$$

At each position $i$ of a block, choose $r+1$ consecutive positions
entirely on one side of $i$, including $i$, within the block. Pick a
repetition $u<v$ in this window. Set

$$
 Q=B_{uv}-G_{uv},\quad P=C_{uv},\quad
 R=Qx_u-P=B_{uv}(x_u-x_v).
$$

Both $Q$ and $R$ are nonzero. Transport this relation to $i$, obtaining
$R_i=Q_i x_i-P_i$ by the following rules.

| Order | $R_i$ | $Q_i$ | $P_i$ |
| --- | --- | --- | --- |
| $i\le u$ | $B_{iu}R$ | $G_{iu}Q$ | $B_{iu}P-Q C_{iu}$ |
| $i\ge v$ | $G_{ui}R$ | $B_{ui}Q$ | $G_{ui}P+Q C_{ui}$ |

For window cost $H$, the absolute values of $Q_i,P_i$ and of the
integer multiplier of $x_u-x_v$ in $R_i$ are all at most $2^{10H+O(1)}$.
This follows immediately from $v-u\le H$ and the displayed formula
for $C$. Thus $q\mid R_i$ in the integer case. In the rotation case
there are integers $M_{i\ell}$ with

$$
            |\theta_\ell R_i-M_{i\ell}|
                       \le2^{10H-\epsilon n+O(1)}.                \tag{3}
$$

On adjacent positions in a block consider the integer

$$
 F_i=3Q_{i+1}R_i-2^{h_i}Q_i R_{i+1}
      =-3Q_{i+1}P_i+2^{h_i}Q_iP_{i+1}-Q_iQ_{i+1}.
$$

Its size is at most $2^{25\eta n+O(1)}$. In the integer case it is
divisible by $q$, so vanishes for large $n$. In the rotation case it
satisfies $\|\theta_1 F_i\|\le2^{25\eta n-\epsilon n+O(1)}$.
For nonzero $k$ one has
$\|k\theta_1\|\gg |k|^{1-D}$ by evaluating its integral minimal
polynomial at the nearest rational with denominator $|k|$ and using
the mean value theorem. Our choice of $\eta$ forces $F_i=0$.
By (3) the corresponding integers
$3Q_{i+1}M_{i\ell}-2^{h_i}Q_iM_{i+1,\ell}$ are now smaller than
one in absolute value, hence zero.

Consequently, the rational vectors

$$
 V_i=\frac{R_i}{qQ_i}\quad(d=1),\qquad
 V_i=\frac{(R_i,M_{i1},\ldots,M_{i,d-1})}{Q_i}\quad(d\ge2)
$$

have denominators dividing $|Q_i|$, nonzero first coordinate and
satisfy the **exact** equations

$$
                   3V_i=2^{h_i}V_{i+1}                            \tag{4}
$$

within each block. At each block endpoint, $|Q_i|,|P_i|\le2^{o(n)}$,
and in the rotation case the errors in (3) are $\le2^{-\epsilon n+o(n)}$.
Moreover $x_i\ge2^{c' n}$ at all these endpoints for some $c'>0$.
In the integer case this follows from $|R_i|\ge q$, and in the
rotation case from (3), $R_i\ne0$ and the same polynomial lower bound.

## 3. Prefix vectors and sizes

Choose $Z=\prod_i |Q_i|$ over the block endpoints. Then
$Z=2^{o(n)}$ and every endpoint $ZV_i$ is integral. Use the notation

$$
 \begin{array}{rlrl}
 p_j &= T_{s_j}-T_{s_0}, & p'_j &= T_{e_j}-T_{s_0},\\
 L_j &= s_j-s_0, & L'_j &= e_j-s_0,\\
 a_j &=p_j-\gamma L_j, & b_j &=p'_j-\gamma L'_j,\\
 t_j &=p'_j-p_j, & D_j &=p_j-p'_{j-1}\quad(j\ge1).
 \end{array}
$$

Thus $t=\sum t_j$. The $D_j$ are the costs in the intervening
short intervals. Put $H_0=\log x_{s_0}\le\log x_0+o(n)$. By (2)
and the endpoint bound, all $a_j,b_j$ are at most $H_0-c'n/2$ for
large $n$. Define vector prefixes and differences by

$$
 Y_j=Z2^{p_j}3^{-L_j} V_{s_j}
     = Z2^{p'_j}3^{-L'_j} V_{e_j},\qquad
 X_0=Y_0,\quad X_j=Y_j-Y_{j-1}\quad(j\ge1).
$$

The two expressions for $Y_j$ agree by (4). They give, coordinatewise,

$$
                    v_2(Y_j)\ge p'_j,\qquad
                    v_3(Y_j)\ge-L_j.                              \tag{5}
$$

All real size bounds below allow a factor $2^{o(n)}$. For $d=1$
put $q_*=q$, otherwise put $q_*=1$. We have

$$
 |X_0|_\infty\le 2^{H_0}/q_*,\qquad
 |X_j|_\infty\le 2^{a_j}/q_*\quad(j\ge1).                        \tag{6}
$$

Indeed for $j\ge1$, factor $Z2^{p'_{j-1}}3^{-L_j}$ out of $X_j$.
The remaining vector is
$2^{D_j}V_{s_j}-3^{s_j-e_{j-1}}V_{e_{j-1}}$. In its first coordinate
the terms involving $x$ give $C_{e_{j-1},s_j}/q_*$. This has size
$\le2^{D_j+o(n)}/q_*$ since that interval has only $o(n)$ steps.
The endpoint terms $P_i/Q_i$ obey the same bound after multiplying
by their coefficients and dividing by $q_*$. The other coordinates,
if present, follow from (3). We will also use the real linear forms
$E_{j\ell}=Y_{j,\ell+1}-\theta_\ell Y_{j,1}$. The terminal endpoint
of each block gives

$$
                 |E_{j\ell}|\le 2^{b_j-\epsilon n+o(n)}.           \tag{7}
$$

## 4. Rank estimates at the three places

Regard the tuple of $X_j$ as one vector in $\mathbb Q^{d(J+1)}$.
Pass to a subsequence lying in a fixed rational subspace $W$ of
smallest possible dimension $k$ among subspaces containing infinitely
many samples. Regard $X_j,Y_j$ also as lists of coordinate forms on
$W$. All ranks of rational lists are unchanged on extending to the
reals.

The $d$ initial forms $X_0$ are independent modulo **all** the forms
$X_j$, $j\ge1$. Indeed the samples divided by their first coordinate
converge to $((1,\theta),0,\ldots,0)$ by (3), (6) and the endpoint
lower bound, with $(1)$ in the scalar case. Any rational relation
must therefore have zero initial coefficients. In particular each
$Y_j$ has rank $d$, and each group of $d-1$ forms $E_{j\ell}$ is
independent modulo all the differences $X_j$, $j\ge1$.

Let $r_j$ be the rank increase on adding the $Y_j$ in forward order
and $s_j^*$ the rank increase in reverse order. Write $c_{j-1}$ for
the dimension of the intersection of the spans of $Y_i$ with $i<j$
and $i\ge j$. Use $c_{-1}=c_J=0$. Then

$$
 r_0=d,\qquad r_j+c_{j-1}\ge d,\qquad
 s_j^*-r_j=c_{j-1}-c_j.                                          \tag{8}
$$

The inequality follows by considering $Y_j$ alone, and the identity
by subtracting consecutive dimension formulas for the intersections.

At 3 choose a forward greedy basis among the $Y_j$, and at 2 a
reverse greedy basis. By (5) the combined base-two logarithm of their
absolute-value products is at most

$$
 \begin{split}
 \gamma\sum r_j L_j-\sum s_j^* p'_j
 &= -\sum_{j>0} r_j a_j-\sum_j r_j t_j
                          -\sum_{j>0} c_{j-1}(D_j+t_j)\\
 &\le -\sum_{j>0} r_j a_j-dt-\sum_{j>0} c_{j-1}D_j.              \tag{9}
 \end{split}
$$

For $d=1$ the forward greedy basis in the $X_j$ at infinity has the
same rank increases $r_j$. By (6) and (9) the log product over all
three places is at most

$$
       H_0-t-k\log q-\sum_{j>0} c_{j-1}D_j+o(n).                 \tag{10}
$$

For $d\ge2$ give the initial $X_0$ forms weight $H_0$, later $X_j$
forms weight $a_j$, and the $E_{j\ell}$ weight $b_j-\epsilon n$.
These are logarithmic upper bounds up to $o(n)$ by (6) and (7).
The forward basis in the $X_j$ alone has weight
$W_0=dH_0+\sum_{j>0}r_j a_j$. Choose a minimum-weight basis from
the full list, with weight $W_\infty$. We claim

$$
 W_0-W_\infty\ge
 (d-1)\left(H_0-b_J+\epsilon n+\sum_{j>0}(a_j-b_{j-1})_+\right)
           -\sum_{j>0}c_{j-1}(a_j-b_{j-1})_+.                   \tag{11}
$$

To prove this, fix a level $\lambda<H_0$ and call forms of weight at
most $\lambda$ cheap. Cut the ordered blocks before each $j>0$ for
which $b_{j-1}\le\lambda<a_j$. No cheap difference crosses a cut.
Within each resulting group, retain the cheap members of the forward
$X$ basis. If the group ends at a cut, add the $d-1$ error forms at
its last block. In the final group do this if
$b_J-\epsilon n\le\lambda$. All the added forms are cheap. Within
each group the resulting list is independent, by the independence
modulo differences proved above. Its forms are in the span of the
$Y_i$ of that group.

Joining these groups from left to right loses at most $c_{j-1}$
dimensions at the cut before $j$. Thus the rank of the cheap forms
exceeds the number of cheap forms of the forward basis by at least

$$
  (d-1)\mathbf1_{b_J-\epsilon n\le\lambda}
   +\sum_{j>0}(d-1-c_{j-1})\mathbf1_{b_{j-1}\le\lambda<a_j}.
$$

Selecting forms greedily in increasing order of weight gives a basis
whose cheap count at every level equals the cheap rank. Integrating
the difference of cheap counts up to $H_0$, an upper bound on all
weights, proves (11).

Finally $0\le(a_j-b_{j-1})_+\le D_j$, and

$$
 -b_J+\sum_{j>0}(a_j-b_{j-1})_+
 \ge -\sum_j(b_j-a_j)=\gamma\sum_j(e_j-s_j)-t.
$$

Thus the intersection terms in (11) are covered by the last term
of (9). Adding (9) to $W_\infty+o(n)$ proves the log product over
the three places is at most

$$
                 H_0-t-(d-1)(\gamma+\epsilon)n+o(n).              \tag{12}
$$

## 5. Applying the Subspace Theorem

Use [Schlickewei's $p$-adic Subspace Theorem, in Evertse's notes,
Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf)
with $k$ independent forms in $k$ variables at each of
$\infty,2,3$. Its conclusion for primitive integral vectors with
product at most the maximum norm to a fixed negative power is
containment in finitely many proper rational subspaces.

More explicitly, use a fixed basis of $k$ rational coordinate forms
among the $X_j$ to identify $W$ with $\mathbb Q^k$. All selected
forms have algebraic coefficients at infinity and rational coefficients
at the two finite places. There are finitely many choices, so pass to
one fixed triple of bases. Multiplying by $3^{L_J}$ makes the sample
coordinates integral, by the first expression for $Y_j$, without
changing the product. Dividing by the common gcd makes the sample
primitive and can only decrease the product. The maximum norm is
$2^{O(n)}$. If (1) fails by a fixed linear margin, (10) or (12) gives
a product $\le2^{-c''n}$ on a subsequence for some $c''>0$. The
theorem contradicts the minimality of $W$. For $k=1$ the same
contradiction follows directly because the primitive vector is
$\pm1$. This proves (1).

In (10) one can even retain $k\log q+\sum c_{j-1}D_j$ in place of
$\log q$. By (8) this is at least
$\log q+\sum_{j>0}\min(\log q,D_j)$. Thus even the large costs omitted
from $t$ incur a charge up to $\log q$ each.

The conclusion concerns exponential resolution. It does not give a
positive fraction of any prescribed fixed residue, an average
valuation above $\log_2 3$, or termination.

## 6. Formal scope

With Lean 4.36.0 and Mathlib,
`lean -DwarningAsError=true RankSpread.lean` checks the following
parts in [RankSpread.lean](RankSpread.lean).

* `glue` checks the exact-modulus cancellation in §2.
* `binary_gain` sums the rank identities (8) to get the cost
  improvement at 2 in (9). The theorem indexes each cut by the
  block immediately to its right.
* `join_groups` bounds the rank lost on joining the cheap groups
  of §4, using just monotonicity and submodularity of rank. In
  this application the full lists at each cut span the $Y$ forms
  on either side. Include all the selected forms on their own
  sides in those lists, which leaves the spans unchanged.
* `weight_gain` obtains (11) from the threshold counts for integer
  weights. The finite real list follows by approximating its distinct
  weights in order by rationals, shifting a common lower bound to
  zero and clearing denominators, then taking limits.

The real linear algebra application, asymptotic steps and external
Subspace Theorem remain written arguments.
