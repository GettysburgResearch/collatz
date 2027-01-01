# Every convergent time weight below two thirds exposes the dyadic poles

**Explore · PROPOSED, unconditional.** Use $G_k(t,u)$ from
[MovingPoles](MovingPoles.md) for any fixed odd $k$. We study
the variable $u$ indexing the initial integer. The point here
is that summing **all** later times at a fixed complex weight
cannot cancel the leading singularities of the first row
with a given pole.

Let $\zeta$ have order $2^l$, $l\ge1$, and put
$$
     c_l(\zeta)=4^{-l}\sum_{j<2^l}3^{Q_l(j)}\zeta^j .
$$
Then for $|t|<2/3$,
$$
       \lim_{r\uparrow1}(1-r)^2G_k(t,r\zeta)
                 = c_l(\zeta)\frac{t^l}{1-t}.                      \tag{1}
$$
The convergence is locally uniform in $t$. Consequently any
nonzero finite linear combination with constant coefficients
of the functions
$$
      \left.\partial_t^a G_k(t,u)\right|_{t=t_j}
$$
at distinct pairs $(a,t_j)$ with $0<|t_j|<2/3$ has the
unit circle as a natural boundary in $u$.

By the row formula of MovingPoles the radial limit of the row at
time $m$ is zero for $m<l$, and equals
$4^{-m}\sum_{j<2^m}3^{Q_m(j)}\zeta^j$ for $m\ge l$. At $m=l$
this is nonzero by the primitive root argument there.
On lifting any residue $j$ to $j,j+2^m$ in the next row, the
old letters agree and the two appended parities are complementary.
The numerator thus multiplies by $1+3=4$, so the value stays
constant. Equivalently the slope defines a consistent probability
law on the binary residues with independent parity letters of
bias $3/4$. The pointwise bound
$|T_k^m(n)|\le(3/2)^m(n+|k|)$ allows termwise limits after
multiplication by $(1-r)^2$ on every smaller closed time disk.
This proves (1), including local uniformity and hence the
differentiated identities.

For a linear combination the coefficient multiplying $c_l$
is an exponential polynomial in $l$ with bases $t_j$.
At each base, the largest derivative used has strictly largest
polynomial degree and a nonzero leading coefficient. Such a sum
cannot vanish for all sufficiently large $l$. For instance its
ordinary generating function has a pole at the reciprocal of
each base, of order one more than the corresponding degree,
by differentiating the geometric series. The primitive roots
at the remaining unbounded levels are dense, proving the claim.

The direction is important. These singularities are present even
if every trajectory converges. They do not prove a natural boundary
for the **time** series at any particular starting integer.
That question is addressed separately in [Boundary](Boundary.md).
