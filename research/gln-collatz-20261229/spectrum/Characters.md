# A single terminal height and a continuous family of phase tests

**PROPOSED.** We turn the linear rank obstruction into one for a
family of real symmetric forms. The estimates are uniform even for
arbitrarily late times. No conjectural number theory is used.

Use the shortcut of [Deadline](Deadline.md) and the same $N,t$.
Set $z=e^{2\pi i\theta}$ and $d(y)=y-1$ for odd positive y,
$y-2$ for even positive y. Form the real Hankel matrix
$$
 H(\theta)_{ij}=2-z^{d(T^t(i+j+1))}-z^{-d(T^t(i+j+1))},
     \qquad 0\le i,j<N.
$$
The entries lie in $[0,4]$ and vanish identically exactly for terminal
states in the standard cycle. No integer test for $y>2$ has to be
applied to the frequencies. A uniform phase averages the matrix to twice
the deadline miss matrix. Convexity alone does not give conclusions
on the count of eigenvalues at individual phases.

## 1. Cost of a miss

If some launch through N misses by time $t\ge\lceil\log_2 N\rceil$,
then for fixed $\alpha>0$ the measure of $\theta\in[0,1)$ with
fewer than $\gamma N$ eigenvalues below $-N^{-\alpha}/2$
is at most
$$
 \frac{1}{(2\alpha+1)(1-256\gamma)}+o(1)
              \qquad(0<\gamma<1/256).                         \tag{1}
$$
In particular for $\gamma=1/512$ and $\alpha=4$ at least
$7/9-o(1)$ of all phases exhibit at least $N/512$ directions of
this size of negativity. The same bounds hold for the positive tail.
The estimates are uniform in t and the locations of all terminal
heights. Without a magnitude threshold both signs occur at least
$(1/256-o(1))N$ times outside a set of phases of measure $o(1)$.

**Proof.** First regard z as an indeterminate. Reduce the entries
modulo two in the rational function field $\mathbb F_2(z)$.
The observable is nonzero at every $y>2$ since the two distinct
monomials cannot cancel. By [Deadline (1)](Deadline.md) choose
a minor of size $r=\lceil N/128\rceil$ whose determinant P is a
nonzero integer Laurent polynomial. Keep the same minor at every phase.
Factoring the polynomial and using
$\int_0^1\log|e^{2\pi i\theta}-w|\,d\theta=\log^+|w|$ gives
$$
                     \int_0^1\log|P|\,d\theta\ge0.              \tag{2}
$$
This is the height input. The degree of P never enters. Zeros have
measure zero and logarithmic singularities are integrable.

Write $m(\theta)$ for the number of eigenvalue magnitudes greater
than $N^{-\alpha}$, capped at r. The product of the r largest
singular values dominates $|P|$ by the norm of the r-th exterior
power. Using the squared Frobenius bound $16N^2$ gives
$$
  \log |P|\le
      [m/2-\alpha(r-m)]\log N + O(N)
$$
with an absolute error by $m\log(N/m)\le N/e$ and the convention
at $m=0$. Integrate and use (2) to obtain
$$
 \int (r-m)\,d\theta\le \frac{r/2+O(N/\log N)}{\alpha+1/2}.
$$
By [the pairing estimate](Inertia.md) both counts at threshold
$N^{-\alpha}/2$ are at least $m/2-O_\alpha(\log^2 N)$.
On the indicated exceptional set one has
$r-m\ge r-2\gamma N-O_\alpha(\log^2 N)$. Thus the exceptional
measure is at most
$$
               \frac{1}{(2\alpha+1)(1-256\gamma)}+o(1).        \tag{3}
$$

For the unthresholded statement set the magnitude cutoff at
$\exp(-\sqrt N)$ in the same proof. The integral of $r-m$ is then
$O(\sqrt N\log N)$. The pairing costs $O(\sqrt N\log N)$, so
Markov's inequality gives the claim, for example with an exceptional
set $O(N^{-1/4}\log N)$ and a loss of $O(N^{3/4})$ directions.

## 2. Testing just a band, or the whole symbolic future

For any interval of phases of positive length b, take
$\gamma=1/512$ and $\alpha>1/b$. The estimate forces a positive
measure of witnesses inside that interval. A sufficient upper for
full Collatz is thus a one-sided approximation on one fixed band
along one sequence with N tending to infinity, with symmetric rank
less than $N/512$ besides a positive semidefinite part, up to norm
$N^{-\alpha}/2$. There is no upper established by this argument.

An alternative uses only finite parity tests. Let $s_i(y)$ be the sign
of the i-th departure, +1 for odd and −1 for even, starting at $i=0$.
Choose K and form the entries from
$$
   a_z(y)=\sum_{j=0}^{K-1}(z^{j+1}+z^{-j-1})
                                  (s_j(y)+s_{j+1}(y))/2 .
$$
This is real on the circle. It is nonzero modulo two as a Laurent
polynomial whenever there is a repeated parity in the first $K+1$
departures. For $x\le N$ one has
$T^t x+1\le(3/2)^t(N+1)$ by the two branches.
Thus $K=\lceil\log_2(N+1)+t\log_2(3/2)\rceil$ suffices.
Indeed, the two fully alternating words of length $K+1$ are those of
1 and 2. Each fixed parity word of that length determines one residue
modulo $2^{K+1}$ by successive binary lifting. Here the actual state
is smaller than $2^K$.

For $K\le N^b$, $b>0$ fixed, the proof applies with entry bound
$2N^b$. Replace the factor $1/(2\alpha+1)$ in (1) by
$(b+1/2)/(\alpha+b+1/2)$ from the Frobenius estimate. The symbolic
test therefore accommodates polynomial deadlines. A single phase,
especially $z=1$, need not work. The qualification about a fixed
positive-measure band is essential to this deduction.
