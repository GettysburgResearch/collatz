# The same label tensor over the reals and over finite rings

**PROPOSED, conditional on [Packets](PACKETS.md) and the indicated
variance inputs there.** The tensor here samples an ordinary interval
of consecutive integers. The bounds apply to modular approximations
with errors at different locations for every modulus. Characteristic
two needs a different argument: the two signs of a difference are
indistinguishable after reduction.

## 1. A shared tensor

Let $X$ be a large integer and let $F(i)=f(X+i)$ on
$\mathbb Z/X\mathbb Z$, where f is a Boolean orbit label. For
example use the indicator of reaching 1. Write $R=\log_2 X$,
$J=\lfloor2^{R/2}\rfloor$, $Q=F-E_JF$ in Packets notation.
The tensor and two real parameters are
$$
     T(i,j,k)=F(i+j+k),\qquad
     \Delta=\|Q\|_2^2,\qquad \beta=\max_\xi|\widehat Q(\xi)|^2 .
$$
All norms use normalized counting measure. By Packets (4),
$\beta\ll_\epsilon R^{-1+\epsilon}$ for every $\epsilon>0$.
If f is nonconstant, $\liminf\Delta>0$ under
[Arcsine](../renewal/ARCSINE.md) and the positive predecessor
density of [Boundary §2](../renewal/BOUNDARY.md). The quantitative
inequalities below for T need neither hypothesis, only the displayed
finite definitions. The index addition wraps at the ends of the
octave. There is no periodicity assumption about f on integers.

For a fit by r slices write $r_i,r_j,r_k$ for the numbers of
terms whose isolated factor is on each leg, with sum r. Each
i-slice is a vector on i times a matrix on $(j,k)$, and so on.
In the modular results use the ring $\mathbb Z/m\mathbb Z$,
$m\ge2$. The error $\delta$ there is the fraction of cells on
which the fitted value and the actual residue disagree.

* For a real or complex fit, with squared mean error e,
  $$
                         \Delta\le r\beta+4e .                  \tag{1}
  $$
* For $m\ge3$, with **any** designated leg k,
  $$
                \Delta\le (m^{r_k}+4m^{r-r_k})\beta+32\delta . \tag{2}
  $$
* For $m=2$, again for any designated leg k,
  $$
            \Delta\le 2^{r-r_k}\big(2(1+2^{r_k})\beta
                                              +16\delta\big).   \tag{3}
  $$

Thus on a nonconstant label, small enough fixed squared error costs
$\gg_{f,\epsilon}R^{1-\epsilon}$ real slices. At sufficiently
small fixed error over $m\ge3$ one has
$r\log m\ge (1-o(1))\log R$. For the binary bound choose
$r_k\ge r/3$. For example $\delta\le R^{-2/3}$ forces
$r\ge (1-o(1))\log_2 R$. At vanishing error **no fixed number**
of slices over any fixed finite ring in this list can suffice.

## 2. Real projections

Act on the last leg by $1-E_J$, of operator norm at most two.
This sends the target to $Q(i+j+k)$ and preserves the slice
budget. For each leg take the span of its isolated vectors in
the transformed fit. The product of the three orthogonal
projections onto the respective complements kills the fit.
The target has squared norm $\Delta$. Its orthogonal projection
onto an s-dimensional space on any one leg has squared norm at
most $s\beta$. Indeed it is diagonal in the orthonormal Fourier
bases with diagonal entries $\widehat Q(\xi)$, so each marginal
squared singular value is at most $\beta$. The three projections
commute and their combined discarded squared norm is at most the
sum of these three bounds. The remaining target has squared norm
at most $4e$, proving (1).

We will also use the following matrix statement for
$q(k)=Q(k)$ or a difference of two translates of Q. In the
first case let $b=\beta$ and in the second $b=4\beta$.
The squared norm captured by any s-dimensional row space in
the matrix $q(i+j)$ is at most $sb$, by the same Fourier
diagonalization. Equivalently for a space L of dimension s
$$
           \mathbb E_h\|\operatorname{proj}_L q(h+\cdot)\|_2^2
                                                     \le sb.   \tag{4}
$$

## 3. Different signs when the modulus is at least three

Partition k by the full list of its $r_k$ isolated coefficient
values. There are at most $m^{r_k}$ cells. Sample k uniformly
and $k'$ independently and uniformly inside the same cell. Both
are marginally uniform. Subtract the two fitted matrices at
these positions. The isolated k terms cancel. The resulting
matrix is a sum of $r-r_k$ matrix outer products, so has at most
$m^{r-r_k}$ distinct rows over the ring. Lift its entries to
$-1,0,1$ by the unique such representative where possible and
to zero otherwise. This is where $m\ge3$ is required. The
resulting real matrix still has at most that many distinct rows.
Outside the two error sets it equals the actual difference of
translates of F.

If the two slice error fractions are $e_k,e_{k'}$, the lifted
squared error is at most $4(e_k+e_{k'})$. Applying $1-E_J$
in the j direction and then (4) gives
$$
        \|Q(k+\cdot)-Q(k'+\cdot)\|_2^2
                   \le 4m^{r-r_k}\beta+16(e_k+e_{k'}).
$$
The expected within-cell variance is at most the expected left
side. The squared norm of the conditional mean of $Q(k+\cdot)$
given the cell is at most $m^{r_k}\beta$ **on average** by
applying the projection bound on k to the space of cell-constant
functions. The variance decomposition proves (2).

## 4. A binary rectangle with equal middle entries

Over the binary field let $(i,j,h)$ be independent uniform
indices. Write W for the event that the i-coefficient lists
coincide at $i,i+h$ and the j-coefficient lists coincide at
$j,j+h$. Then
$$
                     \Pr(W)\ge2^{-r_i-r_j}.                    \tag{5}
$$
Indeed condition on $i-j$. The two points $(i,j)$ and
$(i+h,j+h)$ are now independent uniform points on that
diagonal. Use the collision bound for at most $2^{r_i+r_j}$
colors.

On W add the four fitted values at the rectangle
$\{i,i+h\}\times\{j,j+h\}$ for each k, with multiplicities.
Only isolated k terms remain. At each k where all four fits
hold, putting $u=i+j$, the actual sum is
$$
                  F(u+k)+F(u+2h+k)\pmod2 ,
$$
since both middle values are $F(u+h+k)$. Interpret the fitted
sum as a Boolean function of the isolated k list. Given u,
the vector $F(u+2h+\cdot)$ is thus approximated by a vector
in the **fixed real space**
$$
     L_u=\operatorname{span}\{F(u+\cdot)\}
             +(1-2F(u+\cdot))\,\mathcal C ,
$$
where $\mathcal C$ is the space of real functions constant on
k-list cells. Indeed the real formula for XOR with a bit b is
$x+(1-2x)b$. It has values in $\{0,1\}$, so the squared loss
is at most the sum of the four error indicators, including
when W is used to restrict the sampling.

Apply $1-E_J$ on k and project onto the resulting space of
dimension at most $1+2^{r_k}$. The expected squared projection
error weighted by W is at most $16\delta$, using the four
unconditional uniform pairs of indices. The squared norm of the
target on W is $\Pr(W)\Delta$ in expectation. For the captured
part discard W and condition just on u. Then h is uniform and
$u+2h$ has density at most two relative to uniform, even if X
is even. Equation (4) bounds the captured part by
$2(1+2^{r_k})\beta$. Use (5) to obtain (3). No simultaneous
choice of clean rows or clean columns at the different primes
was needed.

## 5. Logical status

For the reach-one label these estimates give a criterion for
Collatz. Along **any** unbounded sequence of integer octaves,
existence of a fixed-ring bounded-slice fit to this label tensor
with disagreement fraction tending to zero would force the
label to be constant, hence one. If Collatz holds a single
constant slice suffices over every ring. The missing direction
is an upper construction for the actual label that uses global
invariance. The lower bounds also apply to many labels formed
by stopping at fixed heights, for which a nonconstant boundary
is entirely possible. Thus mere approximate invariance at high
launches cannot be expected to give that construction.
