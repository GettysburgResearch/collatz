# A Bessel law across scales of the stationary affine point

**PROPOSED written theorem.** Let $V=\mathbb R\times\mathbb Z_3$
with Lebesgue times ternary Haar measure and let $D=[0,1)
\times\mathbb Z_3$. Write $F_i(v)=(3^i v+i)/2$, $i=0,1$,
on both coordinates. The stationary pair X is obtained
from independent fair bits in the order **outermost first**.
Use the finite bounded-seed density of
[MOVING_RESIDUES §1](MOVING_RESIDUES.md),
$$
               H_j=\sum_{|w|=j}1_{F_w(D)}.
$$
All $H_j$ below are evaluated at the **same stationary X**.
Write $\mathcal R_s=|B_s|/\sqrt2$ for the norm of a
three-dimensional standard Brownian motion divided by
$\sqrt2$, started at zero.

For fixed $0<s_1<\cdots<s_r$ take integers $m_i/n\to s_i$.
We have
$$
 \boxed{\displaystyle
          \big(H_{m_i}(X)/\sqrt n\big)_{1\le i\le r}
                        \ \Longrightarrow\
                       \big(\mathcal R_{s_i}\big)_{1\le i\le r}.} \tag{1}
$$
There is convergence of all positive mixed moments, and
the limit is independent of X in the sense of joint weak
convergence with X. At a single scale s the density is
$$
          \frac{4u^2}{\sqrt\pi\,s^{3/2}}e^{-u^2/s},\quad u>0 .
$$
In [BOXES](BOXES.md) we transfer (1) to local averages of
the stationary law at X, in either coordinate and jointly.
[PROCESS](PROCESS.md) treats nested observations.

**Prior work.** For an endpoint sampled with the finite
density $H_j$, the single-length law of $H_j/\sqrt j$,
including negative moments, is
[PR 230, MAXWELL](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/MAXWELL.md).
We use its representation by binary arms, now with a
stationary seed and several lengths. See also
[POSTERIOR](../trits/POSTERIOR.md) on the interval
of possible grades and
[PR 212, Coalescing grade paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md)
for forward motion from a common date. Here we start
additional arms at **different dates**, keeping one
common final point. Our only asymptotic input for the
binary states is the pair comparison of
[FUSION §4](../probe/FUSION.md) and its dependencies.
We identify the law in the other time direction by
integrating a two-particle kernel backward. The
[finite controls](check_bessel.py) test the launch
identities and a discrete counterpart of (5).

## 1. Candidate words as arms

Let $X^{(j)}$ be the stationary tail after deleting the
first j outer bits, so $X^{(0)}=X$. Write $M=m_r$.
Starting at date zero with $X^{(M)}$, apply the bits
with indices $M,M-1,\ldots,1$ in this chronological
order. The real and ternary point at t is $X^{(M-t)}$.
Generate these chronological bits as the parities
of iterates of the shortcut map $\mathcal C$ on binary
Haar U independent of $X^{(M)}$. Put
$$
      U_t=\mathcal C^t U,\qquad Q_t(U)=
             \#\{\text{odd departures through t steps}\}.
$$
The parity bijection gives exactly the required fair bits.
After observing a prefix, $U_t$ is fresh binary Haar.

At $t_i=M-m_i$, set $Y=X^{(m_i)}$. For each integer d
choose the unique $h_d\in\mathbb Z[1/3]$ with
$$
                  Y_d=3^dY+h_d\in D .
$$
Here the expression can first be read over the real and
ternary fields. For $d\ge0$ subtract the integer part of
the real coordinate. For $d<0$ first add a suitable
diagonal multiple of $3^d$ to make the ternary coordinate
integral, then subtract an integer. The resulting
choice is unique since differences are integers and the
real interval has length one. Start an arm with
$$
         \text{binary input }3^d U_{t_i}+h_d,\qquad
         \text{position in V }Y_d,\qquad
         \text{initial grade }Q_{t_i}(U)+d .
$$
At each subsequent date use its own binary parity,
advance its binary state by $\mathcal C$, apply that
branch also in V, and increase the grade by that bit.
Call the original path the tagged arm, with grade
$Q_t(U)$. Arms fuse when their binary states and grades
agree. This agreement persists thereafter.

The number $H_{m_i}(X)$ equals the number of d whose
new arm has fused with the tag by M. Indeed for a
covering word v, its grade must be
$Q_M(U)-Q_{t_i}(U)-d$ for some d. Undoing v at X gives
$3^dY+h$ with diagonal $h\in\mathbb Z[1/3]$, hence
$h=h_d$. The same affine identity at $U_{t_i}$ gives
an integral binary endpoint. This forces v to be the
true parity word on the new arm by peeling the inverse
branches. Conversely equal final grades give equal
affine slopes in the common initial variable, and equal
binary states then give identical rational intercepts.
Evaluation at Y proves the covering claim. There is at
most one word for each d. This argument includes points
on boundaries with our half-open choice of D.

## 2. Absolute grade labels

Fix nonnegative integer powers $k_i$, writing
$k=\sum_i k_i$. In expanding $\prod_i H_{m_i}(X)^{k_i}$
the sum over d at date $t_i$ can be replaced by the
sum over **absolute initial grades** $a=Q_{t_i}(U)+d$
in $\mathbb Z$. This is a bijection for each tag, and
when a is fixed the required d is known at launch,
before revealing future bits. Repetitions are allowed.

For fixed labels, consider the probability that all
k arms have fused with the tag at M. Write
$$
                         x=(a-t_i/2)/\sqrt n
$$
for the scaled coordinate of each label at launch.
For that arm to fuse, the terminal grade of the tag
must be a plus a binomial count of length $m_i$.
Indeed the arm's initial binary state is Haar given
the past. The two marginal binomial tails, with no
independence needed, bound the joint fusion probability
by
$$
                  C\exp(-c\,\max_{\rm labels}|x|^2)              \tag{2}
$$
when $k>0$, since $M=O(n)$. This bound is integrable
in any fixed dimension. Thus after division by
$n^{k/2}$ the moment is a mesh sum of fusion probabilities
with mesh $1/\sqrt n$ in each label. It suffices to
give their pointwise limits whenever all scaled labels
converge. We may then integrate those limits by dominated
convergence on mesh cells.

## 3. Evolution of two extremes

Center each grade at date t by subtracting $t/2$ and
divide by $\sqrt n$. On the time scale n the tag starts
at zero and the first labels enter at time zero. More
generally, measure time from the common terminal date,
so the launches are at $-s_r,\ldots,-s_1$ in the limit.
At each launch add the prescribed scaled coordinates to
the current minimum and maximum, updating both extremes.

Between successive launches, or from the last launch
to zero, evolve **just the two extremes** as follows.
For an elapsed time $t>0$ put
$$
  g_t(x)=\sqrt{2/(\pi t)}\,e^{-2x^2/t},
                  \qquad F_t(x)=\int_{-\infty}^x g_t(y)\,dy .
$$
This use of $F_t$ for a distribution function will
only be in the kernel formulas. From ordered positions
$a\le b$ the new extremes $(x,y)$ have density on $x<y$
$$
     K_t^\circ(a,b;x,y)
        =g_t(x-a)g_t(y-b)-g_t(y-a)g_t(x-b),                       \tag{3}
$$
and on the diagonal $x=y$ they have density with
respect to dx
$$
          g_t(x-a)F_t(x-b)+g_t(x-b)(1-F_t(x-a)).                  \tag{4}
$$
Denote the full probability kernel by $K_t$. Its
marginals are the two indicated Gaussian laws with
variance $t/4$. The desired limit of the fusion
probability is the probability that the final extremes
are equal in this evolution.

Here are the checks for this reduction. At any launch
date, let the current grades of two arms be $A,B$ with
$B\ge A$. Their binary states have relation
$$
                  v_B=3^{B-A}v_A+c.
$$
Exactly the same relation holds for the positions in V.
This holds at launch by construction, and follows at
later times by the affine updates. The rational offset
has denominator supported on two and three. As it is
integral in both the binary and ternary fields, it is
an ordinary integer. Its magnitude divided by $3^{B-A}$
is at most the sum of the two absolute real positions.
These are bounded in probability at the finitely many
launch dates. For the tag this is stationarity, and for
the other arms their starting real positions are in
$[0,1)$ and their own bits are marginally fair,
conditionally at launch. The real square-root moment
is uniformly bounded by the contraction
$(1+\sqrt3)/(2\sqrt2)<1$ and subadditivity.

After exposing the common past the lower binary state
is Haar, since its affine coefficient on the fresh
tag state is an odd unit. Apply FUSION (6) conditionally
during the next interval, of length asymptotic to tn.
Initial grades are tight on the centered scale by
the marginal binomial laws. One can restrict to a
bounded range of scaled grades and a subexponential
bound on the normalized offsets with arbitrarily small
exceptional probability. The two-count comparison is
uniform there. The off-diagonal determinant gives
(3) by the binomial central limit theorem. Its diagonal
completion, obtained by subtracting the off-diagonal
first marginal from the binomial law, gives (4).
The diagonal probabilities converge as well. The
identical pair follows directly from the fair count.

For every pair, the probability of a tie during the
interval without fusion by the interval end is $o(1)$
by the proof of FUSION (6). Thus, with probability
$1-o(1)$, all pairwise orders at the start are
respected weakly at the end, since a crossing requires
a tie. Equal grades there imply actual fusion.
Only finitely many pairs and intervals are involved.
Therefore the two original extremes suffice at the end
of each interval before the next launches. The formulas
(3)–(4) are weakly continuous in the starting positions,
also at a coincidence, and the diagonal mass is continuous.
Successive conditional expectations now give the stated
recursion, using the diagonal mass at the final step.
More explicitly, on compact sets of scaled starting
positions the conditional kernel convergence against
a fixed bounded continuous test is uniform by the
sequential binomial limit, with the same property for
the final diagonal probability. The bounded exception
estimates permit iterating this convergence backward.

## 4. Integrating the levels in reverse order

For any $c<d$ the kernel in §3 satisfies
$$
 \Pr_{a,b}\{c<x\le y<d\}
                =\int_{u<a,\ v>b} K_t^\circ(c,d;u,v)\,du\,dv .   \tag{5}
$$
Indeed on the left use one minus the two marginal tails
plus the probability of $x\le c,\ y\ge d$. The latter
uses only (3). Both sides give
$$
 F_t(a-c)(1-F_t(b-d))-F_t(a-d)(1-F_t(b-c)).
$$
Thus an interval test on the two extremes moves backward
by the **off-diagonal** kernel on the interval endpoints.

To compute the integral from §2, replace the terminal
coincidence indicator by
$$
           \frac1\delta\int_{\mathbb R}
                      1_{\{z<x\le y<z+\delta\}}\,dz ,
                           \qquad \delta>0 .
$$
This is $(1-(y-x)/\delta)_+$ and decreases to the
indicator as $\delta\downarrow0$. For $\delta\le1$
it is integrable over the launch labels after taking
expectations. Indeed the final range is at least the
initial range of all labels and zero, minus twice
the sum over intervals of the maximum absolute
increment of either extreme. New labels can only
enlarge the range at their entry. The claimed lower
bound follows also by tracking an upper bound on
the minimum and a lower bound on the maximum from
the moment each label enters. The increment maxima
have Gaussian tails by the conditional marginals
of $K_t$, so a final range at most one gives an
integrable Gaussian tail in the maximum label.

Now apply (5) backward, exchanging integrals by
nonnegativity. Begin with $(z,z+\delta)$ at zero.
At the instant of each launch all its marks must
lie in the backward interval. Integration over their
coordinates gives the interval length to the power
$k_i$. The tag at $-s_r$ must lie in that interval
as well. By translation invariance integration over
z for this last requirement gives one more factor
of its length. Under (3) the lengths alone evolve
by the subprobability kernel
$$
         p_t(u,v)=\frac1{\sqrt{\pi t}}
                     \left(e^{-(u-v)^2/t}-e^{-(u+v)^2/t}\right)
                               \quad (u,v>0),                    \tag{6}
$$
by integrating the common location of the two ends.
Writing $s_0=0,\ u_0=\delta$, the integrated answer
before taking $\delta\downarrow0$ is therefore
$$
       \int_{(0,\infty)^r}\frac{u_r}{\delta}
             \prod_{i=1}^r
               u_i^{k_i}p_{s_i-s_{i-1}}(u_{i-1},u_i)\,du_i .      \tag{7}
$$

The factor $u_r/\delta$ telescopes, replacing
$p_t(u,v)$ by $(v/u)p_t(u,v)$. This is the transition
density of the radius of three independent Brownian
coordinates of variance rate $1/2$, as follows by
integrating the Gaussian density over a sphere of
radius v centered at distance u from the starting
point. Thus (7) is the desired mixed moment starting
at radius $\delta$. It tends to the moment starting
at zero by coupling the Brownian motions and using
Gaussian moments. The case $k=0$ is immediate. All
nonnegative integer moments have now converged, and
the limiting law is determined by them by its finite
exponential moments. Higher powers give uniform
integrability for all fixed positive real moments.
This proves (1).

## 5. Independence from the observed location

For fixed h and each $m_i\ge h$ we have
$$
                  H_{m_i}(X)\ge H_{m_i-h}(X^{(h)}).
$$
Indeed each representing word on the right can be
extended by the actual h outer bits. Both sides have
the same limiting expectation after scaling by
$\sqrt n$, by (1) already proved. Thus the scaled
differences tend to zero in first norm. The right-hand
vector is independent of those first h bits, and
has the same joint limit. Approximate X by its value
from the first h bits at seed zero, converging almost
surely as h grows. This gives the asserted joint
convergence with X. The same proof permits any fixed
bounded measurable function of the entire code, by
approximation with functions of finite prefixes.
