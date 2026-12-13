# A marked local limit for sparse first visits

**PROPOSED written theorem.** Use $T(2u)=u,\ T(2u+1)=3u+2$.
Set
$$
 L=\log_2 X,\quad\gamma=\log_2 3,\quad\alpha=1/\gamma,\quad
 \mu=1-\gamma/2,\quad\nu=\mu\log2,\quad
 t_*=L/\mu,\quad s_*=\gamma\sqrt{t_*}/(2\mu)
$$
for an integer $X\ge2$. Choose x uniformly on $1,\ldots,X$.
Fix any nonnegative nonincreasing summable sequence $d_i$.
Consider **every** target set A satisfying
$$
                  \#(A\cap[2^i,2^{i+1}))\le 2^i d_i^2
                             \qquad(i\ge0).                        \tag{1}
$$
We allow A to depend on X. For example (1) includes
sets with $\#(A\cap[1,Y])\le C Y/(\log(2Y))^{2+\epsilon}$
with fixed positive $C,\epsilon$.
It includes the family of *all singleton targets* and the
family of all subsets of any simple trajectory by the
octave estimate in [CURRENT §4](../harmonic/CURRENT.md).

Let $r_A(x)$ be the first date of a hit including zero,
infinity if absent. On a hit write $y_A(x)$ for the integer
reached, $q_A(x)$ for the number of odd departures up to the
hit and
$$
             V_A(x)=\frac{x3^{q_A(x)}}{2^{r_A(x)} y_A(x)} .
$$
Thus $c_*\le V_A\le1$ for an absolute constant, by the
simple-path bound of [ONE_GRADE §1](../renewal/ONE_GRADE.md).
For $y\in A$ use the center shift
$$
 m_y=\min\{x:y_A(x)=y\},\qquad a_y=r_A(m_y).
$$
Both depend on A. The minimum exists since y itself is
eligible. We make **no restriction on the size of the delay**
$a_y$.

## 1. Statement

There are positive measures $\omega_{A,y}$ on $[c_*,1]$
with no atoms, allowing zero measures, of total mass at most
one summed over y. For each fixed A and y these are the limits
of the unconditioned distributions
$\Pr_X(y_A=y,V_A\in\cdot)$ on hits.
Use
$$
 P_{y,n,q}(I)=\Pr_X(y_A=y,\ r_A=n,\ q_A=q,\ V_A\in I).
$$
Here n and q range over all integers, using zero for impossible
events. With $\phi$ the standard normal density let
$$
 \begin{split}
  U&=X3^q2^{-n}/y,\\
  G_{y,n,q}(I)&=(\log3)\,
        \phi((n-a_y-t_*)/s_*)\!
      \int_{I\cap(0,U]}\frac{v}{U}\,d\omega_{A,y}(v).
 \end{split}                                                       \tag{2}
$$
Write $\|\rho\|_I=\sup_I|\rho(I)|$ over intervals, allowing
all endpoint conventions. Then
$$
 \boxed{\begin{split}
  \sup_A\sum_{y\in A}\sup_n\sum_q
          \|s_*P_{y,n,q}-G_{y,n,q}\|_I &\longrightarrow0,\\
  \sup_A\sum_{y\in A}\sum_{n,q}
          \|P_{y,n,q}-s_*^{-1}G_{y,n,q}\|_I &\longrightarrow0,\\
  \sup_A\sum_{y\in A}
     \|\Pr_X(y_A=y,V_A\in\cdot)-\omega_{A,y}\|_I&\longrightarrow0 .
 \end{split}}                                                       \tag{3}
$$
Thus for the two clocks and the actual landing integer the
second line is an approximation in **sum norm**, and the
first is a separate local approximation in time.
For V we use interval distance. Total variation in V would
fail even on a single landing of positive limiting mass.
The omitted miss probability is
$1-\sum_{y\in A}\omega_{A,y}([c_*,1])+o(1)$ uniformly.

The power of two in the example following (1) is sharp in
the sense of [WINDOWS](WINDOWS.md). If instead $0\le d_i\le1$
is nonincreasing with divergent sum, even the third conclusion
can fail for a fixed A in the class. Indeed the hitting
probability in that example tends to one while the mass
at each fixed landing integer tends to zero.

This extends the one-center calculation of
[FIRST_HIT](../local/FIRST_HIT.md) to a sharp initial
interval, retaining the correction, and treats sets rather
than individual targets. Compare [FIRST](../trace/FIRST.md)
on the correction and [TARGET §6](../trace/TARGET.md)
on sparse fixed targets and quotient clocks.
The key input allowing (1) is [BARRIERS (2)](BARRIERS.md).
For fixed finite sets we use [ROWS §1](ROWS.md) and the
finite-label part of TARGET, with their written dependencies.
There is no assertion that a given start hits A.

## 2. Two facts about the approximants

For fixed n,y and any $c>0$, summing the kernels of (2) over q
on $c\le v\le1$ gives
$$
 (\log3)\sum_{q:\,U\ge v}\frac vU
          = B(\alpha n-\log_3 X+\log_3(yv)),\qquad
 B(u)=\tfrac32(\log3)3^{u-\lceil u\rceil}.
                                                                    \tag{4}
$$
In particular B is bounded and has circle integral one.
Also, for any finite signed difference $\rho$ on $[c,1]$,
$$
 \sum_q \left\|\mathbf1_{(0,U]}(v)\frac vU\,\rho(dv)\right\|_I
                                     \ll_c\|\rho\|_I.              \tag{5}
$$
Indeed partial summation bounds each by
$2\min(1,1/U)\|\rho\|_I$, and only $U\ge c$ need be
included. The sequence of U is geometric. Each center
may be shifted by a bounded amount at $o(1)$ cost in
both of the first two norms of (3), for bounded total
mass. This follows by the bounded Gaussian derivative
for the supremum, and by
$\sum_n |\phi((n-a)/s_*)-\phi((n-a-h)/s_*)|
\le |h|\int|\phi'|$ for an integer h in sum norm.
The Gaussian grid mass divided by $s_*$ is bounded
uniformly in the center.

By irrationality of $\alpha$, summing
$s_*^{-1}G_{y,n,q}(I)$ over $n,q$ gives
$\omega_{A,y}(I)+o(1)\omega_{A,y}([c_*,1])$ uniformly over
the phases, shifts, labels and intervals. Indeed the average
of B over an irrational rotation segment tends uniformly
in the initial phase to one. This follows for this function
of bounded variation from interval equidistribution.
Use blocks of length $\lfloor\sqrt{s_*}\rfloor$, freezing
the Gaussian on each with $O(s_*^{-1/2})$ total cost by
variation. For the same reason a scaled time window
$|n-a_y-t_*|\le D s_*$ gives the Gaussian mass of
$[-D,D]$ times $\omega_{A,y}(I)$ up to the same type of
$o(1)$ for each fixed D.

## 3. Fixed finite A, with two clock labels

Write $H_y=\{x:y_A(x)=y\}$ for this first-landing set.
For $x\in H_y$ abbreviate $t(x)=r_A(x)$, $g(x)=q_A(x)$,
$V(x)=V_A(x)$. Define measures
$$
 \begin{split}
 C_{n,q;y}&=\sum_{\substack{x\in H_y\\ t(x)=n,\ g(x)=q}}
                              x^{-1}\delta_{V(x)},\\
 D_x&=\frac{3\mathbf1_{x\equiv2\bmod3}}{2x-1}
            \delta_{(1-1/(2x))V(x)}-\frac1{2x}\delta_{V(x)}.
 \end{split}
$$
For $b\in A$ let $(y^+(b),t^+(b),g^+(b),V^+(b))$ be the
data at the first **positive-time** hit of A from b, omitting
the term if none. Let $\pi_n(q)=2^{-n}\binom nq$ with zero
outside $0\le q\le n$. The marked first-visit identity is
$$
 \begin{split}
 C_{n,q;y}={}&\frac{\delta_1}y\pi_n(q)
 -\sum_{\substack{b\in A\\ y^+(b)=y}}
      \frac{\delta_{V^+(b)}}b\,\pi_{n-t^+(b)}(q-g^+(b))\\
 &+\sum_{x\in H_y}D_x\,\pi_{n-1-t(x)}(q-1-g(x)).
 \end{split}                                                       \tag{6}
$$
Prepending an even step gives half the reciprocal row at
the previous date. Prepending an odd step adds one to the
grade and gives half the previous row at that grade offset
plus the discrepancy $D_x$. A prepended path is spurious
exactly when the newly included start already belongs
to A. Each such b contributes the displayed subtraction
at its first positive-time hit. Iterating this binomial
recurrence gives (6).

For every interval J inside $[2^i,2^{i+1})$ and every N,
$$
 \sum_{y\in A}\sum_{t,g}
     \left\|\sum_{\substack{x\in J\cap H_y\\t(x)=t,\ g(x)=g}}
                 D_x\right\|_I
                        \ll_{A,N}(1+i)^{-N}.                      \tag{7}
$$
Use [ROWS (3)](ROWS.md), labeling x now by $(y,t,g)$.
With $h=\lfloor i/4\rfloor$, the exception set for visits
before h has size at most $|A|2^h$. All other labels are
readable from $(q_h(x),T^h x)$. The number of these pairs
on the octave is $O(2^{(1-\epsilon)i})$ for some
$\epsilon>0$ by the count there, allowing a factor $h+1$
for the grade. Thus the dyadic subinterval argument proves
the same summed discrepancy over labels with individual
cutoffs, since [TAO (1)](../harmonic/TAO.md) keeps $q_h$.
For each label, V is a constant times x and the shifted V
is the same constant times $x-1/2$. Replacing their tests
by a common interval in x costs at most two boundary
points for that label. Absorb these by the label count,
replace $3/(2x-1)$ by $3/(2x)$ at summable cost, and
use partial summation. This proves (7).

Consequently there is uniform interval convergence as $Y\to\infty$
for
$$
 F_y(Y)=\frac{\delta_1}y-
          \sum_{\substack{b\in A\\y^+(b)=y}}\frac{\delta_{V^+(b)}}b
                  +\sum_{x\in H_y,\,x\le Y}D_x .
$$
The limit is $\nu\omega_{A,y}$ for a finite positive
atomless measure, as follows. Write
$D_y(Y,I)=\sum_{x\le Y,\,x\in H_y}x^{-1}\mathbf1_{V(x)\in I}$.
For integers $Y>\max A$ there is the exact identity
$$
 F_y(3Y)(I)=D_y(2Y,I)-\tfrac12D_y(Y,I)-\tfrac12D_y(3Y,I).
                                                                    \tag{8}
$$
The positive branch counts odd parents up to $2Y$, while
$\tfrac12D_y(Y,I)$ counts even parents. Adding the two
boundary terms corrects exactly the starts in A.
Integrate (8) with $Y=e^u$ up to $u=\log R$, allowing
$O(1/Y)$ rounding. Comparing each fixed-ratio shift with the
unshifted integral gives
$$
      \omega_{A,y}(I)=\lim_{R\to\infty}D_y(R,I)/\log R .
$$
Here the coefficient is $\log2-\tfrac12\log3=\nu$,
as in [FIRST §4](../trace/FIRST.md). Hence the uniform
distribution-function limit is nondecreasing, right
continuous and supported on $[c_*,1]$, so it gives the
claimed measure. Singletons have zero mass by (8).
Indeed only starts in $(Y,3Y]$ matter there, and at most
one start per label can have the specified V. Use the
octave count in (7). The total mass of $\omega_{A,y}$
is the natural density of $H_y$ by the finite-label
convergence in [TARGET §§5–6](../trace/TARGET.md).
Alternatively use its elementary one-step comparison on
the mark $\mathbf1_{H_y}$, invariant off the finite set A.
If every element of A is divisible by three, all hitting
sets lie in finitely many doubling chains and have density zero.


## 4. The initial interval at fixed finite A

The exact conversion is
$$
       P_{y,n,q}(I)=\int_{I\cap(0,U]}\frac vU\,d C_{n,q;y}(v).
                                                                    \tag{9}
$$
First work with $c_*\le U\le D$ for fixed $D>1$.
For fixed t,g, uniformly over the allowed n,q,
$$
 s_*\,\pi_{n-t}(q-g)
       =\frac{\log3}{\nu}\,\phi((n-t_*)/s_*)+o_{A,t,g,D}(1).
                                                                    \tag{10}
$$
Indeed $q=\alpha n-\log_3 X+\log_3(yU)$. This is the
bounded-shift binomial local calculation in [ROWS (7)](ROWS.md)
before summing the geometric series. In a bounded scaled
time window the standardized argument differs from
$(n-t_*)/s_*$ by $o(1)$ and $2s_*/\sqrt{t_*}=(\log3)/\nu$.
For dates with $|n-t_*|/s_*\to\infty$ use the Gaussian
binomial point bound. When $n<L/2$ the mass vanishes for
large X.

To use (10) in (6), for $x\in H_y$ in octave i,
$$
             s_*\,\pi_{n-1-t(x)}(q-1-g(x))
                               \ll_D\sqrt{1+i}.                   \tag{11}
$$
For $i\ge L/4$ this is trivial. Otherwise if the binomial
is nonzero, writing $k=n-1-t(x)$ one has
$$
       2^{L-k}\le X3^{q-1-g(x)}2^{-k}
                          =\tfrac23\,U x/V(x)\ll_D 2^i .
$$
Thus $k\ge L/2$ for large L and the binomial maximum suffices.
These weights are constant per label in (7), so (11)
justifies truncating to finitely many octaves before using
(10). The resulting uniform interval approximation is
$$
     s_* C_{n,q;y}
       =(\log3)\,\phi((n-t_*)/s_*)\,\omega_{A,y}+o(1).
$$
For a fixed finite target set $a_y$ is bounded and may
be inserted. Use (9) and partial summation. For each n
there are boundedly many grades with $c_*\le U\le D$.

The terms with $U<c_*$ have no mass. For $U>D$ the event
forces $x\le X/D$, so the total actual probability is
at most $1/D$. At a prescribed n and y its contribution
after scaling by $s_*$ has limiting upper bound $O(1/D)$
by [ROWS (1)](ROWS.md) at width $\lfloor X/D\rfloor$,
since a first arrival at A at y must be a first visit to
y. Here D is fixed as X grows. The approximant costs
$O(1/D)$ in both norms by the geometric sum. Letting D
grow proves the first line of (3).

For the second line use the first on a fixed bounded
scaled time window. The approximating masses there and
on its complement obey the Gaussian limits in §2.
Since the total probabilities for each y tend to the
masses of $\omega_{A,y}$ by §3, the same tightness after
centering holds for the actual probabilities. Increasing
the window proves the second line. Summing in $n,q$ and
using §2 proves the third.

## 5. Arbitrary A with the common envelope

Fix M and first apply the theorem to $B=[1,M]$.
For each landing z in B, append the actual path from z
until its first visit to A, or discard this landing on a miss.
If this additional visit occurs at y, with clocks h and j
and correction w, make the replacements
$$
                (z,n,q,v)\longmapsto (y,n+h,q+j,wv).
                                                                    \tag{12}
$$
The weights $c_*\le w\le1$ and both integer shifts
may depend on A. Denote the pushforward of the measures
$\omega_{B,z}$ by $\widetilde\omega_{A,M,y}$, collecting
all terms sent to the same y. Its support lies in $[c_*^2,1]$.

For the actual probabilities the pushed law can differ from
the true law only if $r_A<r_B$. Thus in the second and third
distances of (3) their difference costs at most
$2\Pr_X(r_A<r_B)$, uniformly small as M grows by
[BARRIERS (1)](BARRIERS.md). For the first distance the
cost is at most
$$
  2s_*\sum_{y\in A}\sup_n
       \Pr_X(r_A=n,\ y_A=y,\ r_A<r_B).                            \tag{13}
$$
Indeed once such an exceptional first y is fixed, all
remaining steps to the first B hit and thence to the next
A hit are deterministic. The new output, if present, has
a single fixed time shift from the exceptional time.
Sum over grades and use the triangle inequality after
taking the individual suprema. By BARRIERS (2) this tends
to zero uniformly in X and A as M grows.

For any fixed M the third approximation for B can also
be pushed by (12), with the same bound on its error.
Thus the unconditioned landing and V laws for A are Cauchy
in the summed interval norm as $X\to\infty$, uniformly in A.
For clarity, the approximating measures
$\widetilde\omega_{A,M,y}$ have finite support in **labels**
at fixed A and M. They are Cauchy as M grows by the same
comparison through the actual laws. Take uniform limits of
the distribution functions at each y. They define positive
atomless measures by continuity of the finite approximants,
and convergence is in summed interval norm by the Cauchy
property, passing to the limit first on finite label sets.
Comparison to the actual laws gives support in $[c_*,1]$,
the third conclusion of (3), and
$$
 \sup_A\sum_y\|\omega_{A,y}-\widetilde\omega_{A,M,y}\|_I
                                         \longrightarrow0 .       \tag{14}
$$

The push of the first two approximations for B in (3)
costs no increase in their errors. For (2), its U becomes
$wU$ under (12) since $w=z3^j2^{-h}/y$. The cutoff and
the integrand are therefore transported exactly.
The center shift $a_{B,z}+h$ differs from $a_y$ for A by
$O_M(1)$ uniformly in A. Indeed $z\le M$ reaches y as its
first visit to A, so $m_y\le z\le M$. For any two starts
from this finite list, their first-arrival time differences
are bounded over **all common targets**. If the paths meet,
choose one common vertex and its two arrival dates. Along
the common future the difference is constant except for
targets already in either finite prefix. Those contribute
only finitely many first-arrival differences. Take the
maximum over pairs. This is the compactness argument of
[FIRST_HIT §5](../local/FIRST_HIT.md), now for dates.

Changing the shifts costs $o_M(1)$ as X grows by §2.
By (5) and (14) the coefficients may then be replaced by
$\omega_{A,y}$ in both norms at a cost uniformly small as
M grows. Use (13) and its unscaled counterpart, take the
limit in X first and then in M. This proves (3).
No rate is claimed for the one-center approximation.
