# An interval of biases for the two moment conditions

**Proposed computer-assisted theorem.** For **every** $p\in[.19,1/3]$
there is an even integer d such that
$$
       \sum_{x\in\mathbb Z[1/2]/\mathbb Z}|F_p(x)|^d<\infty,
          \qquad d H_2(p)>2(d-1)\gamma p,                       \tag{1}
$$
where $F_p$ is the transform of the law of the binary start
with iid Bernoulli-p shortcut parities as in [Six](SIX.md),
$H_2$ is binary entropy in bits and $\gamma=\log_2 3$.
The first bound is uniform on each of the intervals below
at the given d. The endpoints are included. In particular
the two moment requirements in an extension of the
[critical atom argument](../inverse/THERMAL.md) can be met
along this entire interval. Its assumption on inverse records
remains open.

Run [check_interval.py](check_interval.py) from this directory
with Python 3.10 or later, with assertions enabled. It builds
[the original mask calculator](certify_masks.cpp) using g++,
then uses integer and rational arithmetic. The geometry of
the packets, the mask algorithms and the pure-mask recurrence
are exactly those of Six §§2–5 and §7. We give the changes
of parameters and all additional inequalities below. No
Diophantine hypothesis is required.

| Lower p | Upper p | d | Power $\alpha$ | $100q$ | H | Upper cost in millionths |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| .331 | 1/3 | 6 | 6/5 | 46 | 3072 | 438172 |
| .329 | .331 | 6 | 6/5 | 46 | 3072 | 578501 |
| .328 | .329 | 6 | 6/5 | 46 | 3072 | 616249 |
| .314 | .328 | 8 | 4/5 | 46 | 2048 | 591551 |
| .305 | .314 | 10 | 3/5 | 43 | 2048 | 167962 |
| .297 | .305 | 12 | 3/5 | 43 | 2048 | 92554 |
| .293 | .297 | 14 | 2/5 | 43 | 2048 | 33645 |
| .285 | .293 | 16 | 2/5 | 43 | 2048 | 32872 |
| .270 | .285 | 20 | 2/5 | 40 | 2048 | 61689 |
| .250 | .270 | 32 | 2/5 | 37 | 2048 | 26797 |
| .230 | .250 | 60 | 1/5 | 34 | 2048 | 426 |
| .210 | .230 | 80 | 1/5 | 31 | 2048 | 449 |
| .190 | .210 | 140 | 1/6 | 29 | 2048 | 1 |

The entropy condition is tested by exponentiation at the
upper endpoint of each interval, since $H_2(p)/p$ decreases.
This arithmetic test is independent of the Fourier estimates.

## 1. Changing the probabilities in the old masks

Work on a table interval $[a,b]$. Put $f=3(1-a)/2$.
Each grade-k term of a mask of length t is the term at
$p=1/3$ times $(3p)^k(3(1-p)/2)^{t-k}$, at most $f^t$
as a multiplier. At length 12 use additionally
$$
  \rho=.366+\operatorname{TV}(\operatorname{Bin}(12,a),
                                  \operatorname{Bin}(12,1/3)).
$$
The sum of the grade magnitudes at any active phase is
at most $\rho$. Indeed the old bound is below .366 by
the original integer calculation. The new sum can increase
by at most the sum of the positive changes of the grade
probabilities. The binomial likelihood ratio is monotone,
so this sum for p is the maximum difference of the two
cumulative distributions, which increases as p decreases.
The code rounds $\rho$ up in units $10^{-15}$.

As in Six (8), for the dth power one needs column sums
of $G_{12}^{d-1}|P_{12,k}|$. They are bounded by the
same certified column sums for power six multiplied by
$$
                           f^{72}\rho^{d-6}.                     \tag{2}
$$
Use $f^{12}$ on each of the six factors present at power
six. At left index $h\ge21$ use the same grid bound as
at index 21. Indeed the grid cell test of Six §7 then
selects just the one cell touching zero on each side.
The right bound for $r\ge8$ already applies to all
larger indices.

## 2. The longer masks

Use $R_n,W_n$ as in Six §5 now at bias p. In (9) there
use the new $\rho$ and binomial law at p. For a lower
tail use the mean $aj$ and for an upper tail $bj$.
Take the same one-sided Hoeffding bounds and their
integer upper approximations from Six. Start at 22 with
$$
       R_{22}\le\min(\rho,.035 f^{22}),\quad
       W_{22}\le\min(\rho,.0075 f^{21})
$$
by monotonicity and the certified pure masks at 22 and
21, respectively. Up to $10^7$ use the mesh with step
$\max(1,\lfloor n/16\rfloor)$, always taking the best
bound from the preceding entries and (9). Between mesh
points use monotonicity. The script computes an upper
constant C, rounded up to hundredths and at least one, for
$$
                    \max(R_t,W_t)\le C t^{-\alpha},
                                 \qquad t\ge22 .                 \tag{3}
$$
Test each mesh interval using its right endpoint in the
comparison function.

To extend beyond the mesh set $i=\lceil q n\rceil$ and
$j=n-12$ in (9). The script checks
$\rho<.99 q^\alpha$, $i/j\le q+.0001$ for $n\ge10^7$,
and that each deviation used in (9) is at least $j/200$.
Thus the union tail is at most
$2\exp(-n/21000)\le .01 n^{-2}$ there, by checking at
the cutoff and monotonicity. Induction proves (3).

Use the better of (2) and the following bounds for the
dth powers of the boundary constants:
$$
 \begin{array}{ll}
     (W_h+.63(1-2a/3)^h)^{d-1} & h\ge12\quad\text{on the left},\\
      R_r^{d-1} & r\ge10\quad\text{on the right},\\
     (R_t+\exp(-2t/9))^{d-1} & t=\lfloor3r/2\rfloor\ge22
                                      \quad\text{on the right}.
 \end{array}                                                      \tag{4}
$$
The injections are those in Six (11)–(12). Use the old
pure bounds times $f^l$ at lengths $l<22$.
For the left error use
$$
 \mathbb E_p(D_h/3^{Q_h})=
         \frac p{3-4p}\big((2-4p/3)^h-1\big),
                  \qquad \pi p/(3-4p)\le.63 .
$$
For the right error the upper tail probability at p is no
larger than at $1/3$.

## 3. Keeping a sixth-power heat calculation

Let v be the majorizing recursion of Six (6) with coefficients
$1-p,p$ and boundary constants given by taking dth roots.
By Jensen $v^{d/6}$ is bounded above by the same averaging
recursion with boundary values equal to **sixth** roots
of the bounds (2), (4). Floors are charged separately as in
Six. Through row H take the maximum of the two affine updates
at $p=a,b$ at each site. This dominates all intermediate p.
Round all sixth roots and updates upwards in units $10^{-10}$.

For the infinite tail resume the linear update at the true
p, starting from the upper row at H. Use the squared energy
estimate of Six §6 with $p(1-p)$ in place of $2/9$. In
detail the drop in Z is at least $p(1-p)A_h$ in the
notation there. With $t=p(1-p)A_h/Z_h$ one still has
$A_h/(4E_h)\ge t$ and $3t(1-t)\le1-(1-t)^3$. The cost
from H inclusive is at most $Z_H^3/(3a(1-a))$.

For the future injected squared norms, on either side beyond
the last respective index n use the upper sum
$$
      U(n)=\int_n^\infty
              ((C+.01)x^{-\alpha})^{(d-1)/3}\,dx.
$$
Indeed use just the first two bounds of (4). On the left
the exponentially small perturbation is at most $.01 h^{-2}$
after H by a check at H and monotonicity. The integral is
finite in every row of the table. The script uses integer
power comparisons to round it up in units $10^{-15}$. With
$r_*$ the last right index at H take
$Z_H=E_H+U(H)+U(r_*)$. Add $U(r_*)^3$ for the later separate
floors. The calculated total including the earlier rows and
floors is strictly below one.

This bounds the dth power cost of the original recursion.
The omitted small levels contribute bounded norm, uniformly
on each interval. One may propagate each of these finitely
many sources separately by the unrestricted binomial kernel,
whose dth power sum over all times is uniformly bounded
by the binomial maximum. Thus the norm over all levels up to
any cutoff is bounded by a fixed fraction of itself plus
a constant, proving (1).
