# Giving the predictor complete late trajectories of nearby or distant inputs

**Explore · PROPOSED · source-qualified.** We combine
[Probes (P9)](Probes.md) and the ordered approximation in
[Joint](Joint.md). Both the prediction problem and the
shortcut map are those in Probes. No limit on computation
after receiving the advice is needed.

## 1. Statement

Use the uniform base V with n free bits, $N=2^n$,
$\kappa=(\log n)^{-.45}$ and
$$
      r\le(\log n)^{.40}, \qquad
      t_*=\lfloor(1-\kappa/10)n/\lambda\rfloor,\qquad
      \lambda=1-\tfrac12\log_2 3 .
$$
Choose **in advance** r positive integers $A_i$ depending
arbitrarily on n. Give an observer the following as free
classical advice, evaluated for $x_i=A_i+V-N$.

* The exact integer $T^{t_*} x_i$, the number of odd steps
  to that date and the whole subsequent trajectory.
* Every first visit to any positive target below
  $N^{\kappa/20}$, including its time and odd count, and
  the answer “never” on misses.

The observer may also use $o(n)$ individual bit queries on
V in expectation, including quantum bit queries, choosing
its algorithm after reading the advice. Let $B_n(V),p$
be **any one** of the tests and limiting probabilities in
Probes §1, on a fixed power $a\ge2$. Its probability of
correct prediction is at most
$$
                              \max(p,1-p)+o(1).                   \tag{O7}
$$
Indeed with no further queries the conditional probability
of the answer 1 given the entire advice tends to p in
mean absolute error. In particular the observer may know
the fate of V itself and of a growing family of its
translates, with completely unrestricted spacing. Infinite
advice here allows an arbitrary function of the specified
data, even if that function would not be computable.

The restriction to late observations matters. Revealing
the entire trajectory from time zero would include the
input. No adaptivity in the choices of translates is claimed.

## 2. An approximation of every advice-dependent rule

Cap queries first at $o(n)$. For any fixed advice reply y
the probability of predicting one is a $[0,1]$-valued
polynomial $P_y(V)$ of degree $o(n)$ in the base bits by
Probes §4. Define a default constant on unavailable replies,
and extend the capped procedures to every base bit string
for a fixed reply. By Probes §3 the log cyclic Fourier
cost of each polynomial is $o(n)$ uniformly.

Put $G(V)=P_{y(V)}(V)$ with the true advice. We will
approximate G by a cyclic polynomial H with
$$
              \|H-G\|_2=o(1),\qquad
                    \log(2+\|\widehat H\|_1)=o(n).               \tag{O8}
$$
For each of the r translated starts apply the block
truncation of [Ordinary](Ordinary.md) with d equal to n.
Each marginal is uniform, so all discarded-mass and
binary estimates apply directly. As in [Separation §1](Separation.md)
the number of blocks per arm is $O(1/\kappa)$ and
$\log M_K=n^{1/25+o(1)}$. The log count of prescribed
vector sequences is $n^{1/25+o(1)}$ as an upper bound.
The probability of any truncation or an early visit on
any arm is $o(1)$ by the marginal bounds and a union
bound. No independence of these arms is used.

Now use the ordering argument of [Joint §2](Joint.md)
with $J=O((\log n)^{.85})$ tests in total,
$\rho=\kappa/100$, and exponents equally spaced inside
$(1/13,1/7)$. The parameter ratios are at least
$\exp(c(\log n)^{.15})$, sufficient to absorb the previous
log supremum bounds even after the losses in $\rho$.
The individual norm bounds (O6) hold in $L^2$ on V itself
because each marginal is uniform. Thus on a prescribed
vector sequence the ordered replacements cost at most
$O(\exp(-c n^{1/13}))$ in $L^2$, by bounding the
preceding factors in supremum norm, the next difference
in $L^2$, and later exact indicators by one.

In detail (O6) displays a first moment, but its proof
transfers the squared error of the binary projection.
The preceding ceiling comparison is between indicators
equal off a set of probability $O(\exp(-c n^{1/4}))$,
so the square root of that error still suffices.

For a given sequence and prospective terminal vector the
reply is fixed by forward iteration, taking first visits
only on this later part. Use the corresponding polynomial
$P_y(V)$ as multiplier, with arbitrary default on invalid
endpoints. This piecewise function is bounded by one, so
the error argument applies without modification. It has
log Fourier cost $o(n)$ since it is a sum over at most
$(2+N^{.12\kappa})^r$ tuples, each with a product of r
interval tests and a polynomial of uniform log cost $o(n)$.
Here $r\kappa=o(1)$. The log cost of all block polynomials
is $O(r\kappa n)+o(n)$ by (O6) as used in Separation.
Multiplying and summing over sequences gives H. With
the exact indicators instead, the sum equals G off the
discarded set, and is bounded by one everywhere, since
at most one vector sequence agrees. This proves (O8).

The norm of H is at most $1+o(1)$, so by (P9)
$\mathbb E H(B_n-p)=o(1)$. Use (O8) and Cauchy–Schwarz
to get the same conclusion for G. The prediction and
expected-query conclusions follow as in Probes. For
the conditional assertion choose G to indicate a positive
conditional difference from p. The unconditional difference
also tends to zero, so both parts tend to zero in mean.

This proof even permits the retained intermediate grades
and offsets as additional advice, using a default symbol
on discarded inputs. It does not supply a predictor with
fixed advantage or prove convergence.
