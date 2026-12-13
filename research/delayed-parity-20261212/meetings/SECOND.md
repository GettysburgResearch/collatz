# A second scale for independent meetings

**PROPOSED written theorem.** Use the shortcut map
$T(2u)=u,\ T(2u+1)=3u+2$ and all notation of [ROWS](ROWS.md),
in particular
$$
 L=\log_2 X,\qquad \gamma=\log_2 3,\qquad \alpha=1/\gamma,\quad
 \mu=1-\gamma/2,\quad t_*=L/\mu,\quad s_*=\gamma\sqrt{t_*}/(2\mu).
$$
Draw x and y independently and uniformly from $1,\ldots,X$ and
take $n=\lfloor t_*\rfloor$. Compute the finite number
$$
   J_X=s_*\Pr(T^n x=T^n y\ge3)
       =\frac{s_*}{X^2}\sum_{w\ge3}
                \left(\#\{x\le X:T^n x=w\}\right)^2.
$$
Then
$$
 \boxed{\displaystyle
   \lim_{X\to\infty}J_X=
    \begin{cases}
      0 & \text{if every positive start reaches one},\\
      \displaystyle\frac1{4\sqrt\pi}
          \sum_{C\ {\rm escaping}}\int_0^1 W_C(v)^2\,dv
        & \text{if there is an escape but no extra cycle},\\
      +\infty & \text{if there is an extra cycle}.
    \end{cases}}                                                   \tag{1}
$$
The middle expression is finite and strictly positive in its case.
This distinguishes the three possibilities by the *same* statistic.
The inputs are [ROWS](ROWS.md), including its dependencies, and the
component and first-visit results cited in [AFFINE](AFFINE.md).
We never require the affine comparison for this note.

In particular, to prove positive Collatz it suffices to exhibit
even a subsequence $X\to\infty$ with $J_X\to0$. To exclude
extra cycles it suffices to have a bounded subsequence.
Neither estimate is proved here. A finite-sample lower
bound merely from the diagonal $x=y$ tends to zero.

## 1. Uniformly in all observation dates

Fix $r\ge2$, take r independent starts, and give each arm its own
nonnegative integer end date $n_i$. Require that all r endpoints
agree, and each path through its end date has no repeated state.
This is equivalent to the endpoint being a first visit on each path.
Write $P_y(n)=\Pr(r_y(x)=n)$ and $u_i=(n_i-t_*)/s_*$. We claim
$$
 \boxed{\begin{split}
  s_*^{r-1}\sum_{y\ge1}\prod_{i=1}^r P_y(n_i)
     &=
      \left(\int_0^\infty\prod_{i=1}^r\phi(u_i-w)\,dw\right)
         \sum_{C\ {\rm escaping}}
             \int_0^1\prod_{i=1}^r W_C(v+\alpha n_i)\,dv+o(1).
 \end{split}}                                                       \tag{2}
$$
In fact the sum on the left can omit every periodic state and
any fixed finite set of other states. The error is uniform over
the date vectors. The only large coherent contributions with this
first-visit restriction come from the **forward** paths of
the least members of escaping components.

For fixed Z discard targets with $m_y>Z$ on the left.
By ROWS (1) on $r-1$ arms and $\sum_y P_y(n_r)\le1$ on
the last, the cost **after scaling** is $O_A((1+\log Z)^{-A})$.
Every remaining target is on a forward trajectory of some
$z\le Z$. There are finitely many such trajectories.
The ultimately periodic ones contain only finitely many
distinct states, and in each escaping component C represented
here the targets contain the full ray $z_j=T^j m_C$, $j\ge0$,
and at most finitely many other states. All bounded-size lists
of targets cost $O_Z(1/s_*)$ after scaling by ROWS (1).

Fix one of these escaping components and use the signed clock
of ROWS, writing $a_C(t)=\Pr(x\in C,\tau(x)=t)$. We have
$$
        \sup_{n\ge0}\sum_{j\ge0}|P_{z_j}(n)-a_C(n-j)|
                      \ \longrightarrow\ 0 .                     \tag{3}
$$
Indeed the first term everywhere is bounded by the second,
with the difference supported on starts missing $z_j$.
For $j<R$ fixed use ROWS (2), giving $O(R/s_*)$.
For $j\ge R$ the starts then miss $z_R$, and the constraints
$\tau=n-j$ are disjoint. The cost in the limit is at most
$d_C-\delta_{z_R}$, tending to zero by AFFINE (3).
Use (3) in the product, bounding the other $r-1$ terms by
$O(1/s_*)$. Then replace each $a_C(n_i-j)$ by
$$
 s_*^{-1}\phi(u_i-j/s_*)\,W_C(\alpha n_i-\alpha j-\log_3 X).
$$
This also costs $o(1)$ after scaling by the sum-norm conclusion
of ROWS §4, with the same bound on the other factors.

For clarity, the remaining averaging in $j\ge0$ is uniform
even when some $u_i$ diverge. The Gaussian product
$g(w)=\prod_i\phi(u_i-w)$ has bounded integral and variation
on the positive half-line, uniformly by the Gaussian bounds.
Partition the integers from zero into consecutive blocks of
length $H=\lfloor\sqrt{s_*}\rfloor$. Freezing $g(j/s_*)$
on each block costs $O(H/s_*)$ by variation after summing
with weight $1/s_*$. The product of the translated profiles
belongs to a compact family of continuous functions on
the circle. Its mean along each block differs from its
circle integral by $o(1)$ uniformly, by irrational rotation
and finite approximation. The frozen Gaussian mass is
bounded and tends to its corresponding integral with
uniform $o(1)$ error by the same variation estimate.
This yields exactly the term for C in (2). Finally let
$Z\to\infty$, using $W_C\ll d_C$ and $\sum_C d_C=1$.
This proves (2).

## 2. No monitoring needed for (1)

When there is no extra cycle, the only periodic states are
one and two. Every path ending above two has been simple.
Apply (2) for $r=2$ at the same date, omitting one and two.
The integral becomes $\int_{-\infty}^0\phi(v)^2\,dv=1/(4\sqrt\pi)$.
The profile bounds give the desired positivity and finiteness
if there is any escape. If an extra cycle exists, take a point
on it. Its hitting density is positive by [TAO (2)](../harmonic/TAO.md)
and [TARGET](../trace/TARGET.md). The first-visit normal law there
gives limiting probability half that density of hitting it by n.
Thus the probability of being on this cycle as a set stays bounded
away from zero. Cauchy–Schwarz over its finitely many points gives
a positive lower bound for the meeting probability. This proves (1).

For any dates with $(n-t_*)/s_*\to u$ finite or $+\infty$,
including dates much later than the critical one, the same
three conclusions hold with the integral in (1) replaced
in its scalar factor by $\int_{-\infty}^u\phi(v)^2\,dv$.
One can also keep the first-visit restriction of §1 to
measure just the escape contribution even in the presence
of extra cycles.
