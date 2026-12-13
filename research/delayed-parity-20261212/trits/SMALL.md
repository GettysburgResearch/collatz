# Sharp small-class law and the third reciprocal moment

**PROPOSED written theorem.** For the finite physical affine
walk of [PR 230, MAXWELL][M], we give a cubic bound down to
individual classes and the sharp asymptotic at every growing
scale below $\sqrt n$. In particular we determine the
logarithmic divergence at the critical negative moment,
and the order and existence of leading coefficients beyond it.
The proof uses [CAPACITY](CAPACITY.md) with a random subset
of possible representatives.

## 1. Results

Use the product of the real line and the ternary integers
with Lebesgue times Haar measure m. Let
$D=[0,1)\times\mathbb Z_3$ and allow either affine letter
$F_e(x)=(3^e x+e)/2$ on both coordinates. Write
$$
       M_n=\sum_{|v|=n}1_{F_v(D)},\qquad S_n=\{M_n>0\}.
$$
Fix **any** seed $b=(x,z)\in D$. Take w a length-n fair
chronological word and write $M=M_n(F_w(b))$. Thus
$M\ge1$. All the following estimates and limits are
uniform in b.

* For $s\ge1$ and $n\ge1$,
  $$
               \Pr_b(M\le s)\ll (s/\sqrt n)^3 .                 \tag{1}
  $$
  For any $s\to\infty$ with $s/\sqrt n\to0$,
  $$
       \boxed{\displaystyle
          \Pr_b(M\le s)\sim\frac4{3\sqrt\pi}(s/\sqrt n)^3.}       \tag{2}
  $$
* There are functions $\lambda_j(b)\ge0$ such that for
  every fixed positive integer j,
  $$
         n^{3/2}\Pr_b(M=j)=\lambda_j(b)+o(1),\qquad
         \sum_{j\le s}\lambda_j(b)\sim \frac4{3\sqrt\pi}s^3
                            \quad(s\to\infty).                   \tag{3}
  $$
  The convergence to each coefficient has a power error
  depending on j. No positivity of an individual coefficient
  is claimed.
* For every fixed $r>3$,
  $$
   \boxed{\displaystyle
   \begin{aligned}
          \mathbb E_b(\sqrt n/M)^3&\sim\frac2{\sqrt\pi}\log n,\\
          n^{3/2}\mathbb E_b M^{-r}
                    &=\sum_{j\ge1} j^{-r}\lambda_j(b)+o(1).
   \end{aligned}}                                                 \tag{4}
  $$
  The sum is bounded above and away from zero uniformly
  in b, with constants depending on r.

For a seed uniform in D the endpoint has density $M_n$ with
respect to m since each letter has product Jacobian $1/2$.
Consequently
$$
   n^{3/2}\int_{S_n} M_n^{-2}\,dm
                \sim \frac2{\sqrt\pi}\log n,\qquad
   n^{3/2}\int_{S_n} M_n^{1-r}\,dm
           \longrightarrow \int_D\sum_{j\ge1}j^{-r}\lambda_j(b)\,dm(b)
                              \qquad(r>3).                       \tag{5}
$$
This resolves the critical and lower orders left as divergence
at the normalization in MAXWELL (2). These conclusions concern
the n-letter walk. They do not assert the same estimates
at a fixed number of accelerated gaps.

**Inputs.** We use the comparison in CAPACITY §§2–6, hence
[FUSION §4](../probe/FUSION.md), the class representation in
MAXWELL §1, and the weak Maxwell limit there including its
named inputs. We do not require the small-class estimate
of that paper or the beta law of BANDS.

## 2. Select each candidate with probability p

For clarity we give the representation used in MAXWELL.
For each integer d there is a unique
$h_d\in\mathbb Z[1/3]$ such that
$$
                 b_d=3^d b+h_d\in D ,
$$
using the same number on both coordinates. For $d\ge0$
take $h_d=-\lfloor3^d x\rfloor$. For $d=-k<0$ take
$h_d=j/3^k$ with $0\le j<3^k$ and $j\equiv-z\bmod 3^k$.
Two choices differ by an integer by ternary integrality,
and the real restriction makes this difference zero.
Write $x_d$ for the real coordinate of $b_d$.
Use a common Haar binary X and the shortcut parity words
of $X_d=3^dX+h_d$ with initial grades d. Arm zero generates
w and has initial grade zero. M is exactly the number of
d fused with zero by n, including zero. Here fusion means
equal shortcut states and equal shifted grades.
Indeed a covering word of grade q has required input
$3^d b+h$ with $d=Q(w)-q$ and $h\in\mathbb Z[1/3]$,
so must use $b_d$ by uniqueness. Its affine formula on
$X_d$ must then give the integral state from X, forcing
it to be the true parity word. Conversely fusion of the
affine formulas on X gives the same identity at the seed.

Independently of all these words choose a random subset
of $\mathbb Z$ by retaining each d independently with
probability p, $0<p\le1/2$. The center is always followed.
Label zero itself may be retained as a candidate. Let
$P_n$ be the probability of no fusion of the center with
any retained candidate by n, over the subset and X. Thus
$$
                       P_n=\mathbb E_b(1-p)^M.                   \tag{6}
$$
Use nearest retained grades around the center at date t,
with distances $u_t,v_t$ as in CAPACITY §1, taking
both distances zero at a tie. These nearest grades exist
almost surely since both half-lines have infinitely many
retained labels, and unshifted counts lie in $[0,t]$.
Set $V(u,v)=uv(u+v)$ and $B=p^{-2}$. We claim
$$
 \begin{split}
      \Lambda_p(b)&=\lim_t\mathbb E_b V(u_t,v_t)\ll B^{3/2},\\
      n^{3/2}\mathbb E_b(1-p)^M
               &=\frac{2}{\sqrt\pi}\Lambda_p(b)
                              +O(B^{3/2}(B/n)^c),\quad n\ge B    \tag{7}
 \end{split}
$$
for some absolute $c>0$. The expectation in the first
line includes the random subset.

## 3. Checking the comparison with the thinned list

We verify the changes needed in CAPACITY. Include the
random subset in the filtration at date zero. All arms
have fresh Haar tails marginally after conditioning on
that subset and the common binary prefix. The ordered
states of any pair at grade gap D satisfy the usual
identity with multiplier $3^D$ and ordinary integer
intercept c. Indeed for each prefix word of length t on arm d
the affine polynomial $F_{w_d}(3^d u+h_d)$ in the formal
variable u has slope $3^g2^{-t}$ at shifted grade g.
Subtract the two polynomials after scaling the lower
one by $3^D$, obtaining a constant evaluated equally
at u equal to X, x or z in the respective fields. The remaining offset is
$$
                         c=F_{w_i}(x_i)-3^D F_{w_j}(x_j)
$$
for the higher and lower arms i,j, respectively, with
prefixes $w_i,w_j$. This is in $\mathbb Z[1/6]$ by
cancellation of x, integral at three by using the
ternary seed coordinates in the identical cancellation,
and integral at two by the conditional binary identity.
This also proves the bound on $|c|/3^D$ by the sum of
absolute real prefix outputs. Their square-root moments
are bounded uniformly in all labels and seeds since
$0\le x_d<1$.

The distances obey, for $t\ge B,\ L\ge1$,
$$
                     \Pr_b(u_t+v_t>L\sqrt t)\ll e^{-c_0 L}.       \tag{8}
$$
Indeed take one retained label from each of
$[L\sqrt t/8,L\sqrt t/4]$ and its negative, when
available. The chances of missing one of these intervals
are $O(e^{-c_0p L\sqrt t})$. The choices depend only on
the thinning, so for their grades and the center we
can use the same marginal binomial estimates as in
CAPACITY (4). This proves (8), and in particular every
fixed moment of $(u_t+v_t)/\sqrt t$ stays bounded.

For $3t/2\le n\le t^{1+\xi}$ and $t\ge B$ use the finite
list of retained indices
$$
                         |d|\le 20\sqrt n\log^2 t.                \tag{9}
$$
At both dates t and n this list provides the nearest
grades and all ties except with probability smaller
than every inverse power of t. To check this, ask for
one retained index on each side with magnitude between
$4\sqrt n\log^2 t$ and $5\sqrt n\log^2 t$. The missing
probability is $O(\exp(-c_1\log^2 t))$ since $p\sqrt n\ge1$.
The unshifted counts on these arms and the center can
be required within $\sqrt n\log^2 t$ of half the date.
Outside (9) a competing arm would require an absolute
count deviation at least $|d|/2$. Sum the marginal
binomial bounds over those indices at both dates.
There is no need to bound the full list deterministically.

In CAPACITY §3 the same J successive blocks now give
at most $t^{\delta_0}$ classes at t with exceptional
probability $O_A(t^{-A})$ for every A. Indeed the
initial number to test in (9) is at most $t^2$ for
large t. The retained grade width in that proof
can be taken $50\sqrt n\log^2 t$, replacing
$\sqrt{n/t}\log t$ by $\sqrt{n/t}\log^2 t$ in the
conditional class estimate. This leaves the contraction
$t^{-\delta_0/2}$ unchanged. All real prefix moment
bounds used there are uniform here. These comparisons
hold also conditional on the chosen finite label list,
as the prefix bounds and the block proof use only
marginal counts and pairs.

Thus CAPACITY (8), (9) hold with $P_t$ from (6) and
$h_t=\mathbb E_b V(u_t,v_t)$. In the proof of (9) there,
the extra logarithm in the range can either be absorbed
in the powers or one can truncate at $O(\sqrt t\log^2 t)$
in the proof of CAPACITY (6), with the same power
error. On an omitted event with superpolynomially small
probability the actual potential now uses (8) and
Cauchy–Schwarz in place of the deterministic distance
bound. For the retained-list computation one can assign
zero potential when a side is missing, and on the good
ordering event both sides exist by the two neighbors
at the cut. All omitted expectation errors can still
be made $O_A(t^{-A})$. The summation in CAPACITY §5
uses (8) here only for moment bounds, available for all
$t\ge B$. It proves (7).
## 4. Determining the large-scale coefficients

We have
$$
                  p^3\Lambda_p(b)\longrightarrow 4
                                  \qquad(p\downarrow0)           \tag{10}
$$
uniformly in b. Fix $u>1$ and take $n=\lfloor u/p^2\rfloor$.
By MAXWELL the law of $M/\sqrt n$ tends to the probability
density $4x^2 e^{-x^2}/\sqrt\pi$ on $x>0$, uniformly in
the seed. Thus
$$
       \mathbb E_b (1-p)^M
           \longrightarrow
         \int_0^\infty e^{-\sqrt u x}\frac4{\sqrt\pi}
                                         x^2 e^{-x^2}\,dx .
$$
The integral times $u^{3/2}$ tends to $8/\sqrt\pi$
as $u\to\infty$ by substitution. Multiplying (7) by
$p^3$ and taking first p small and then u large proves
(10).

For (1) put $p=1/(2s)$. On $M\le s$ the variable
$(1-p)^M$ is bounded below by $1/2$. Apply (7) when
$n\ge4s^2$ and the trivial bound otherwise.
For the sharp asymptotic take $s\to\infty$, $s=o(\sqrt n)$.
For each fixed $y>0$ substitute $p=1-e^{-y/s}$ into
(7). By (10),
$$
       \frac{n^{3/2}}{s^3}\mathbb E_b e^{-yM/s}
                                \longrightarrow
                                    \frac8{\sqrt\pi\,y^3}.        \tag{11}
$$
These are the Laplace transforms of the limit measure
$4x^2\,dx/\sqrt\pi$ on $x\ge0$. To justify inversion,
weight the rescaled measures by $e^{-x}$ and push them
to $[0,1]$ by $x\mapsto e^{-x}$. Their total masses
and all integer moments converge by (11) with
$y=1,2,\ldots$. By polynomial approximation the
resulting finite measures converge weakly. Undo the
weight on any bounded interval, using absence of
boundary atoms of the limit. On $[0,1]$ in the
original x coordinate this gives exactly (2). All
limits apply to arbitrary sequences of seeds.

## 5. Fixed counts and negative moments

Define $a_{n,j}(b)=n^{3/2}\Pr_b(M=j)$. By (1),
$\sum_{j\le s}a_{n,j}\ll s^3$. From (7) the generating
functions on $1/2\le z<1$ have pointwise limits
$$
         \sum_{j\ge1}a_{n,j}(b)z^j
              \longrightarrow \frac2{\sqrt\pi}\Lambda_{1-z}(b).
                                                                    \tag{12}
$$
The same estimate with power error holds on $0<z<1/2$.
Indeed (7) extends to $1/2<p<1$ by taking $B=4$ in
its proof. The only use of $p\le1/2$ in that proof
was the choice of B ensuring $p\sqrt t\ge1$ and the
fixed lower bound on the starting scale. Larger p
improves the list-coverage estimate. Thus convergence
is $O(n^{-c})$ uniformly for $0\le z\le1/2$, with
both sides set to zero at z zero.

For fixed j take the j-th forward difference at zero
with step h, divided by $j!h^j$. For $jh\le1/4$ this
extracts $a_{n,j}$ to $O_j(h)$ by the uniform polynomial
coefficient bound, since all lower powers vanish.
Comparing n and $n'\ge n$ by (12) therefore costs at
most $O_j(h+n^{-c}h^{-j})$. Choose $h=n^{-c/(j+1)}$
for sufficiently large n. This proves the uniform
Cauchy estimate and hence the first assertion in (3)
with a power error. The limiting coefficients are
measurable and $\sum_{j\le s}\lambda_j\ll s^3$.
The second assertion in (3) follows by taking n
arbitrarily large after s in (2), using its sequential
uniformity. Explicitly, for each increasing sequence
of s choose n large enough for the partial coefficient
sums through s to differ by at most one and $n\ge s^4$.

For $r>3$ the coefficient sums with weight $j^{-r}$
converge uniformly by dyadic summation of (1).
Equation (3) at one sufficiently large fixed s gives
a positive uniform lower bound for the limit. At r
equal to three use
$$
             n^{3/2}\mathbb E_b M^{-3}
               =3n^{3/2}\int_1^\infty
                              \Pr_b(M\le s)\,\frac{ds}{s^4}.
$$
For fixed $0<\delta<1/4$ on
$n^\delta\le s\le n^{1/2-\delta}$ use (2) uniformly,
giving $(4/\sqrt\pi+o(1))(1/2-2\delta)\log n$.
The remaining portions up to $\sqrt n$ cost
$O(\delta\log n)$ by (1), and the tail beyond $\sqrt n$
costs $O(1)$. Let $\delta\downarrow0$ to get (4).
Integration over the seed proves (5).

[M]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/MAXWELL.md
