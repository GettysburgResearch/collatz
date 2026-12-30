# An absorbing trit kernel and the spacing of its largest eigenvalues

**Explore · PROPOSED, source-qualified.** We compute the limiting
trace of the zero-residue difference kernel when the expansion
over a lap stays away from one. At near-critical expansion the
same formula on **repeated calendars** determines the asymptotic
spacing of the largest eigenvalues in each sign sector. This
case includes putative positive ordinary cycles in a fixed
ratio strip. We use the hypotheses and notation of
[PairTrace][pt], including its two-logarithm input.

## 1. Two regimes

Let $g_i\ge1$ be integer exponents at $k$ dates, $n=\sum_i g_i$,
$D=2^n-3^k>0$, $\lambda=2^n/3^k$, $Q=(\lambda-1)^{-1}$.
Require the ratio of the largest to smallest prefix value
$2^{\sum_{i<j}g_i}/3^j$, $0\le j\le k$, to be at most a fixed $F$.
Run the reverse stochastic rounding kernel $K$ of [PairTrace §2][pt]
at **residue zero without pins**. Thus at each step in reversed
exponent order we round $2^g s/3$ to an adjacent integer with that
mean. The state $0$ is absorbing. Positive starts stay nonnegative
and the law commutes with sign reversal.

**Trace.** For any fixed $\delta>0$, uniformly for
$\lambda\ge 1+\delta$ as $k\to\infty$,
$$
 \boxed{\displaystyle
    \operatorname{tr}K
       =1+\frac1{\lambda-1}-\frac1{\lambda+1}+o_{F,\delta}(1)
       =\coth(\log\lambda)+o_{F,\delta}(1).}                    \tag{1}
$$
Here $\log$ is natural. For the single trit word counts $N_a$
of [GaussianTrace §1][gt], this gives
$$
          \frac1D\sum_{a\bmod D}(N_a-Q)^2
              = Q\frac{\lambda}{\lambda+1}+o_{F,\delta}(1).   \tag{2}
$$
Indeed $\sum_a N_a^2=3^k\operatorname{tr}K$ by [PairTrace (4)][pt]
and $\sum_a N_a=3^k$.

**Spectrum.** Put $S=\lceil F^2 kQ\rceil$ and restrict $K$
to rows and columns $1,\ldots,S$, obtaining $P$. Its eigenvalues,
in decreasing order with multiplicities, satisfy
$1\ge\eta_1\ge\eta_2\ge\cdots\ge0$. For $Q\to\infty$,
$$
 \boxed{\displaystyle
                 Q(1-\eta_j)\ \longrightarrow\ 2j
                         \qquad(j=1,2,\ldots\text{ fixed}).}    \tag{3}
$$
The negative sector gives a second copy. For reported ordinary
cycle implications, [GaussianTrace §1][gt] proves $Q\to\infty$
on any family of primitive positive cycles of unbounded length
and bounded ratio of largest to smallest odd state.

## 2. Gaussian law stopped at zero

Use $Z_j$ for the integer state, with $Z_0=s$, and
$B_j=2^{g_{k-1}+\cdots+g_{k-j}}/3^j$, $B_0=1$.
Write $Y_j=Z_j/B_j$ and
$$
  w_j=2/(9B_j^2),\qquad
  \sigma^2=\frac2{3k}\sum_{j=1}^k w_j .
$$
Both $\sigma$ and its reciprocal are bounded in terms of $F$.
For any fixed $A$, uniformly for $1\le s\le A\sqrt k$,
the distribution of $Z_k/\sqrt k$ on the **open positive ray**
is approximated on all intervals by the density
$$
 p_y(z)=
    \varphi_{\lambda\sigma}(z-\lambda y)
      -\varphi_{\lambda\sigma}(z+\lambda y),\qquad
     y=s/\sqrt k,\quad z>0,                                    \tag{4}
$$
up to additive $o(1)$ in interval probabilities.
Here $\varphi_b$ is the centered normal density of standard
deviation $b$. The remaining probability lies at zero.

To prove this, after $Z$ hits zero extend the normalized
martingale $Y$ by fresh independent symmetric increments
$\pm\sqrt{2w_j/3}$ at subsequent steps. Denote the extension
by $\widetilde Y$. Then
$$
 \frac1k\sum_{j=1}^k
        w_j{\bf1}_{Z_{j-1}>0}(I_j-2/3)\longrightarrow0
                       \quad\text{in probability},             \tag{5}
$$
where $I_j={\bf1}_{3\nmid Z_{j-1}}$. This is the discrepancy
of the normalized sum of conditional variances of the extension
from $\sigma^2$.

For detail on (5), apply the block proof of
[GaussianTrace §§2–3][gt] to the **original** absorbed process,
taking $R=(\log k)^{1/8}$ in (6) there. Its maximal bound
and the occupation bound (5) there hold for every starting
point. On the event of that maximal bound,
$0\le Z_j\le F(A+R)\sqrt k$. For blocks starting at times $t$
with $Z_t=0$ the summands of (5) vanish. A block straddling
absorption costs at most its length times a constant, and
only $O(l)$ such blocks occur on a path, with
$l=\lfloor(\log_3 k)/4\rfloor$. For all other positive starts
the bad-block estimate there applies directly. In more detail,
test the unmodified $l$-step sum of $w_j(I_j-2/3)$ with
threshold $\epsilon l$. The probability as a function of
$Z_t$ has mean $O(\exp(-c_{\epsilon,F}l))$ over one period
$3^l$ by the uniform residue experiment. If the last active
update was at most $H=\lceil C_0\log k\rceil$ steps earlier,
Cauchy–Schwarz with the active occupation bound gives $o(k)$
expected bad blocks even summed over the $H$ choices of delay,
as in that proof. The other case is absent for $t\ge H$ and
large fixed $C_0$, since $H$ exact updates ending positive
require $Z_{t-H}$ a positive multiple of $3^H$.
The initial $H$ times and paths failing the maximal bound
are negligible. The overlapping block average and then
$\epsilon\downarrow0$ prove (5).

The bounded-increment characteristic function argument of
[GaussianTrace §4][gt] now gives
$(\widetilde Y_k-s)/(\sigma\sqrt k)\Rightarrow\mathcal N(0,1)$
with uniform convergence of distribution functions.
For any positive interval $J$, the probability that
$Z_k/\sqrt k$ belongs to $J$ equals the probability that
$\lambda\widetilde Y_k/\sqrt k$ belongs to $J$ **minus** the
probability that it belongs to $-J$. Indeed the paths hitting
zero give equal contributions to the latter two probabilities
by symmetry after the hit, while all other paths end positive.
This proves (4).

## 3. The positive diagonal

Take $0<a<A$ fixed, and partition $[a,A]$ into equal pieces of
length $h$. For a piece $[y,y+h)$ write $I$ for the integers
in $[y,y+h)\sqrt k$. By (4),
$$
               K(s,I)=h\,p_y(y)+O_F(h^2)+o(1)
                                \quad(s\in I).                  \tag{6}
$$
The error tending to zero is for fixed $a,A,h$. By the trace
inequality [PairTrace (5)][pt] this yields the same lower bound
on the trace over $I$. For the upper bound let $s_*$ be the
least element of $I$. Nonnegative two-by-two minors give
$$
        K(s,s)K(s_*,(s,\infty))
                   \le K(s_*,s)K(s,(s,\infty)).
$$
By (4) the tail at $s_*$ is bounded below by a positive constant
depending on $a,A,F$ and the two tails differ by $O_F(h)+o(1)$.
Indeed the density in (4) is strictly positive for $y,z>0$,
and its integral on a ray has bounded derivatives in the
starting value and threshold. Thus summing gives the matching
upper bound of (6) with $O_{a,A,F}(h^2)$ instead.

Near zero the **whole** nonnegative interval through $a\sqrt k$
has trace at most $1+O_F(a)$ by [PairTrace (11)][pt] since the
number of distinct outputs in the common coupling is one plus
the number of surviving adjacent gaps. Zero itself contributes
one. Above $A\sqrt k$ the trace is
$O_{F,\delta}(\exp(-c_{F,\delta} A^2))$ for $A\ge1$ by
[PairTrace §6][pt], using $1-1/\lambda\ge\delta/F$.
Hence, letting $k\to\infty$ and the mesh go to zero before
sending $a\to0$ and $A\to\infty$,
$$
       \sum_{s>0}K(s,s)
              =\int_0^\infty p_y(y)\,dy+o(1)
              =\frac1{2(\lambda-1)}-\frac1{2(\lambda+1)}+o(1).
$$
All limits are uniform over the indicated compact parameter
ranges for $\lambda,\sigma$. Reflection and the contribution
of zero prove (1).

## 4. Real nonnegative spectrum

We include the linear algebra to distinguish the all-orders
positivity used here from the two-by-two inequality above.

Every minor of $P$ in increasing row and column order is
nonnegative. First check a single rounding step. The row of
an exact input has a singleton support. All other rows use an
adjacent pair with left and right weights from linear
interpolation. Group rows of a minor by identical support.
In any nonvanishing term of its determinant, distinct groups
must take their columns in order since their supports are
ordered up to common endpoints. Thus the column block of
each group is prescribed. A group of size more than two
cannot contribute. For size two the right weight is
increasing, giving a nonnegative block determinant. This
proves the claim on a single step, and Cauchy–Binet transfers
it to $P$ since only finitely many intermediate states are
reachable from its finite row set.

Here is a direct application of Perron–Frobenius. For
$0<\epsilon<1$, put $E_{ij}=\epsilon^{(i-j)^2}$ on the same
index set. All minors are strictly positive. After positive
row and column scalings this is a generalized Vandermonde
matrix $(x_i^j)$ on strictly increasing positive nodes
$x_i=\epsilon^{-2i}$. Each minor is nonzero since a nonzero
linear combination of $d$ distinct monomials has at most
$d-1$ distinct positive roots, by division by its lowest
power and Rolle's theorem. Its sign is constant on increasing
nodes and positive at $x_i=t^i$ for sufficiently large $t$,
by dominance of the identity term.

If $P$ has rank $r>0$, then for each $1\le d\le r$ every
minor of $EPE$ of size $d$ is positive by Cauchy–Binet,
since at least one such minor of $P$ is positive.
Thus the matrix of its $d$th exterior power is strictly
positive and has a simple positive leading eigenvalue strictly
larger in modulus than all others. Its eigenvalues are the
products of $d$ eigenvalues of $EPE$ taken at distinct indices
of the list with multiplicity, as one sees by triangularizing.
In particular there are $r$ nonzero eigenvalues of $EPE$.
In decreasing order of absolute value their first $d$ have
positive real product for every $1\le d\le r$. Hence all are
positive. Passing to $\epsilon\downarrow0$ proves the claim
for $P$, with zero eigenvalues allowed. The upper bound one
follows from the row sums.

## 5. Repetition determines the spacing

At any positive start $s>S$,
$$
                 Z_k\ge\lambda s-\lambda Fk>s
$$
since each normalized increment is bounded by $F$.
Consequently no closed path at lap times visits such a state.
No positive closed path touches zero. It follows for all
positive integers $m$ that
$$
                \operatorname{tr} K^m
                    =1+2\operatorname{tr} P^m.                 \tag{7}
$$

Suppose $Q\to\infty$ and $m/Q\to t\in(0,\infty)$. Repeating
the calendar $m$ times gives the very kernel $K^m$ at
residue zero. Its prefix ratios are bounded by
$F\lambda^{m-1}$, and $\lambda^m\to e^t$. Thus (1) and (7)
give
$$
      \sum_j\eta_j^m
                 \ \longrightarrow\
                \frac1{e^{2t}-1}=\sum_{j\ge1}e^{-2jt}.          \tag{8}
$$
Put $z_j=\eta_j^{\lfloor Q\rfloor}$. Applying (8) to positive
integer multiples of $\lfloor Q\rfloor$ shows that the
finite measures $\sum_j z_j\delta_{z_j}$ on $[0,1]$
converge in all moments, including mass, to
$\sum_{j\ge1}e^{-2j}\delta_{e^{-2j}}$. Polynomial approximation
gives weak convergence. On subintervals bounded away from zero
with endpoints outside the limit atoms one can divide by the
coordinate, obtaining convergence of point counts. These
integer counts eventually agree. It follows that
$z_j\to e^{-2j}$ for each fixed rank, proving (3).

**Boundary.** Formula (1) assumes a fixed separation of
$\lambda$ from one. The repetition in §5 gives (8) at
positive scaled times and does not prove an absolute $o(1)$
trace error for a single near-critical lap. All the kernels
here average trits. A particular deterministic path such as
the all-ones word can be exceptional, and no contradiction
to positive ordinary closure follows here.

[pt]: PairTrace.md
[gt]: GaussianTrace.md
