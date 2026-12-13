# An ordinary cutoff determinant with three distinct contributions

**Proposed research. The Collatz conjecture is open.** For
$T(2u)=u,\ T(2u+1)=3u+2$, truncate the positive integers at N.
For each reached exit value $y>N$ redirect the last edge into y to
the **smallest** launch in $[1,N]$ whose first exit is y.
The graph now consists of cycles with attached finite trees.
Keep the original departure weights $w_x=3x/(3x+1)$ at odd x,
$w_x=1$ otherwise. On a resulting cycle of length t let q be the
product of these weights. Define
$$
 B_N(z)=\prod_{\text{cycles after redirection}}
                   \frac{q-z^t}{1-qz^t},\qquad |z|<1 .
$$

We seek to evaluate this using two descriptions of the same finite
graph. The first distinguishes genuine cycles and simple escaping
paths. The second computes the contribution from short paths near
N by a limiting integral on residue classes. This extends the
grouped product for genuine cycles by retaining the edges through
the boundary. See [source pins and recovery](../../reports/dual-trace-20261213/INTAKE.md).

## A uniform estimate needed for comparison

Use also the version with only the smallest launch among paths of
at most L steps to each exit, ignoring exits that have none.
Within either selection, the paths to distinct exits are disjoint,
and the original map is injective on their union with the genuine
cycles. The last vertices map to distinct exterior integers. No
two vertices within one path can have the same successor, since
the path exits without repetition.

Put $\rho=\max(3^{3/5}/2,3/2^{8/5},3/4)<1$. In any octave
$X\le x<2X$, X a power of two, the number of selected states that
have at least h steps remaining up to and including the exit step
(count infinity for cycles), for $0\le h\le\log_2 X$, is at most
$4X\rho^h$. Indeed their h-step images are distinct. With at most
$3h/5$ odd steps each image is bounded by
$2X3^{3h/5}/2^h+(3/2)^h$, by summing the affine corrections.
For the other inputs sum $2^{\#\text{ odd}}$ over the whole octave.
Every length-h parity word occurs $X/2^h$ times by the unique
source residue modulo $2^h$, so the sum is $X(3/2)^h$.
The threshold $2^{3h/5}$ gives the other term.

In particular, writing $a_x=-\log w_x\le1/(3x)$, we get the
following estimate with an absolute implied constant, uniformly
in N and in the choice of selection above. For $R\ge1$ and integral
$H\ge1$,
$$
 \sum_{x\ge R,\ \text{remaining steps}\ge H} a_x
 \ll \rho^{\lfloor\log_2 R\rfloor}+(H+1)\rho^H .                 \tag{1}
$$
To prove this set $m=\lfloor\log_2 N\rfloor$. At octave $2^j$
all exits take at least $m-j$ steps because $T(x)\le 2x$.
Use $h=\min(j,\max(H,m-j))$ and sum the two bounds
$\rho^j+\rho^{\max(H,m-j)}$. This also gives a uniform bound
on the entire loss. Thresholding at $H=1$ alone would leave a
nonvanishing boundary term even in the absence of escaping orbits.

The target is an independent bound on the determinant after the
short-exit contribution is removed. The estimate above alone does
not give that bound.

## Limit theorem

For a genuine cycle C of the shortcut map let $p_C$ be its period
and $q_C=\prod_{x\in C}w_x$. Group escaping trajectories together
when they meet, with arbitrary time offsets. For each such component
E use its least positive integer $m_E$ and set
$$
 A=\sum_E\sum_{i\ge0} a_{T^i m_E}.
$$
All these paths are disjoint. Their union with the genuine cycles
is an injective forward system, so the octave argument with $h=j$
shows absolute convergence of A and of $\sum_C -\log q_C$.

There are nonnegative, effectively approximable numbers $b_t$
depending only on finite affine words, with exponentially decreasing
sum tails, such that locally uniformly on the open disk
$$
 \boxed{\displaystyle
 B_N(z)\longrightarrow
 e^{-A}\prod_C\frac{q_C-z^{p_C}}{1-q_C z^{p_C}}
 \exp\left(-\sum_{t\ge1}b_t\frac{1+z^t}{1-z^t}\right).}       \tag{2}
$$
At finite N the expression on the left is a finite Blaschke product.
One may also write it as a determinant quotient. Let P be the
zero-one outgoing matrix of the redirected graph, let W be the
diagonal weight matrix, and let J be diagonal with 1 on recurrent
vertices and 0 elsewhere. Then
$$
 B_N(z)=\det(I-J+JW)\,\frac{\det(I-zW^{-1}P)}{\det(I-zWP)} .
$$
Order the transient vertices by distance to the recurrent set.
Their triangular blocks give ones in the quotient. A directed
t-cycle gives $(1-z^t/q)/(1-qz^t)$ by the two possible
permutations. The prefactor restores q. We use $N\ge2$.

The last factor of (2) is singular inner. Its finite measure on
the circle puts mass $b_t/t$ at each t-th root of unity, summed
over t. Indeed the average of $(\zeta+z)/(\zeta-z)$ on these roots
is $(1+z^t)/(1-z^t)$. The middle factor is a Blaschke product by
$\sum_C p_C(1-q_C^{1/p_C})\le\sum_C -\log q_C$. Thus the boundary
modulus of the limit is $e^{-A}$ almost everywhere. This use of the
classical radial boundary theorem is optional for the real test below.
The radius of each zero records an entire lap weight per step.
The fixed factor of modulus below one records escape even though
no escaping path is a cycle of the original graph.

### The local term

Fix a depth L. For each y outside the interval with a first exit
path of length at most L select the smallest such launch. Let
$b_{N,L,t}$ be the sum of its path losses, over the selected paths
of length t. Use zero for absent lengths. The following finite
recipe gives $b_{L,t}=\lim_N b_{N,L,t}$.

Write $T_w x=G_w x+R_w$ for a chronological parity word,
$G_w=3^k/2^t$, $R_w=C_w/2^t$, $k=|w|_1$. For each
$r\bmod 3^L$ and $1<u<3/2$ keep all nonempty words of lengths at
most L satisfying
$$
  2^t r\equiv C_w\pmod {3^k},\qquad
  u< G_v\quad\text{for every nonempty suffix v of w}.
$$
Choose the lexicographic maximum $(G_w,R_w)$ among them. Count
nothing if there is no candidate. Put
$$
 b_{L,t}=\frac1{3^L}\sum_{r\bmod 3^L}
    \int_1^{3/2}\mathbf1_{\text{winner has length }t}\,R_w\frac{du}{u}.
                                                                    \tag{3}
$$
The integral is a finite sum of rational multiples of logarithms
of rational numbers.

In fact $y\le(3N+1)/2$. Integrality of $(y-R_w)/G_w$ is just the
congruence. It forces every intermediate state and the prescribed
parities by peeling bits from the input modulo two. Conversely
these conditions are necessary. At fixed L and large N positivity
is automatic. The inverse point for suffix v lies at most N
precisely when $u=y/N\le G_v+R_v/N$. Only boundedly many y are
near these finitely many endpoints. Off the endpoints the
largest slope wins for large N, with ties won by the largest
intercept. Equal slopes specify length and weight by unique
factorization, and equal intercepts then imply equal words by
the unique parity of the same inverse point. The loss is exactly
$-\log(1-R_w/y)=R_w/y+O_L(N^{-2})$, by the product of
$w_x=3^{x\bmod2}x/(2T(x))$. Riemann sums give (3).

### Passing from the local term to unrestricted least launches

The vectors $b_L$ have an exponentially fast limit in sum norm.
Here are details that also justify using (3) when the actual
cutoff path has no bound on its length.

At a fixed depth L the number of distinct y admitting **any**
path with at least L steps is at most $4N\rho^L+O(2^L)$.
Take one such path per y, use the state L steps back, and
apply the length-L argument to the interval $[1,N]$.
The images are distinct by construction. The small-count
images are bounded above by $N3^{3L/5}/2^L+(3/2)^L$.
For the rest, complete to binary periods to obtain at most
$(N+2^L)(3/2^{8/5})^L$ inputs. This count does not charge
every incoming path to a common y.

For $J\ge L$, if the selections of depths J and L differ, the
y in question must have such a long path. Let
$H=\lfloor L/128\rfloor$ for $L\ge128$. Each of the last H
states of a path is greater than $N/2^H$ whenever present,
and the sum of their losses is at most $2^{H+1}/(3N)$ by the
geometric sum. Thus the total cost of these ends on changed
exits, for either selection, is $O((2^{1/128}\rho)^L)+o_N(1)$
at fixed L. Here $2^{1/128}\rho<1$. The remaining states have
at least H steps left and, for fixed J, exceed $N/2^J$. Apply
(1), then let N tend to infinity. This proves
$$
 \|b_J-b_L\|_1\ll (2^{1/128}\rho)^L+(H+1)\rho^H.                 \tag{4}
$$
For an explicit majorant one can use
$8(2^{1/128}\rho)^L+8(H+1+2/(1-\rho))\rho^H$
by summing the two geometric series in (1) for each selection.
Therefore $b=\lim_L b_L$ exists and has the stated tails since
$b_L$ is supported through L.

### Interior paths and the limit in the disk

Write $F_t(q,z)=(q-z^t)/(1-qz^t)$. All factors have modulus
at most one in the disk. On $|z|\le r_0<1$,
$$
 |1-F_t(e^{-d},z)|\le\frac{1+r_0}{1-r_0}d,\qquad
 F_t(e^{-d},z)=\exp\left(-d\frac{1+z^t}{1-z^t}\right)
                  +O_{r_0}(d^2)                                  \tag{5}
$$
for $d\ge0$, by Taylor expansion near zero and boundedness
elsewhere. Differences of finite products are bounded by
summing individual differences. Consequently the depth-L
selection alone gives the last factor of (2) with $b_L$ in
place of b as N tends to infinity. Its largest individual
loss is $O_L(1/N)$.

In the unrestricted selection retain separately the paths
whose smallest launch is below a fixed R. Eventually they
are exactly the initial segments from $m_E<R$ of escaping
components. Indeed every bounded trajectory from below R
is eventually fully inside the cutoffs. Two escaping starts
in this finite set in the same component reach a common
point before exiting for all sufficiently large N. Distinct
components cannot have the same exit. Each retained path
length tends to infinity, so its factor converges locally
uniformly to $\exp(-\sum_i a_{T^i m_E})$. Omitting those
finitely many exit values in the truncated selection costs
$o_N(1)$ at fixed R,L.

Compare the other paths with depth L. Unchanged factors agree.
On changed exits use (5) and the same last-H estimate as in (4).
For earlier states in the unrestricted selection, every state
is at least R, since a smaller one would itself be a smaller
launch to that exit. Equation (1) now costs only the additional
$O_{r_0}(\rho^{\lfloor\log_2 R\rfloor})$. First send N to infinity,
then L and R to infinity. Finally the genuine cycles included at
cutoff N exhaust all cycles, with convergence by (5) and the
summable losses. This proves (2).

## Exact real comparison and open problem

Let $D_N$ denote the sum of $a_x$ on the recurrent vertices of
the redirected graph, including the source of each redirected
edge. Then
$$
 \boxed{\displaystyle
 \lim_N D_N-\sum_{t\ge1} b_t-\log(4/3)
    = A+\sum_{C\ne\{1,2\}} -\log q_C \ \ge 0.}                  \tag{6}
$$
This is (2) at zero since the standard cycle contributes $3/4$.
Every nonempty escaping component gives a positive summand at
least $\log(1+1/(3m_E))$ since its minimum is odd. Every extra
cycle has an odd vertex. Hence **one upper bound**
$\liminf_N D_N\le\log(4/3)+\sum_t b_t$ would settle both
alternatives. It remains open. Estimates (1) and (4) control
the universal term and the contribution from large states.
They give no upper bound excluding an extra contribution from
a fixed small state at arbitrarily large cutoffs.

[Local convergence and numerical checks](LOCAL.md) improves the
error for the limiting trit integrals and gives the replay commands.

## Formal scope

[Cutoff.packing](Packing.lean) proves a finite estimate for arbitrary
h, grade threshold k, window start s and number m of complete binary
periods. For any sublist of the window with distinct h-step images,
its length times $2^{k+1}$ is at most
$$
 m3^h+2^{k+1}\left\lfloor
 \frac{3^k(s+m2^h)+3^h}{2^h}\right\rfloor.
$$
Use $s=X=m2^h$ and $k=\lfloor3h/5\rfloor$ in an octave.
The proof counts two parity lifts together, proving the tilt sum and
the displayed bound. The graph selection, sums over octaves, analytic
limit and open estimate are written arguments outside Lean.

Replay `lean -DwarningAsError=true Packing.lean` with Lean 4.36.0 and
Std. The printed axiom list for packing on the original run was
`[propext, Classical.choice, Quot.sound]`.

[A second determinant with no boundary term](GRAM.md) uses a
rational matrix built directly from one-step edges. It separates
both types of failure by changing one scalar by $N^{-2}$.
[Signed-lattice test](transfer/LATTICE.md) examines individual starts.
[Adaptive binary boundaries](cuts/FINITE_ENTROPY.md) addresses
nonconstant invariant labels.
