# A positive deformation forces the lower slope below the geometric slope

**Proposed written theorem.** Use the fields, labels and operators
of [algebraic slopes](ALGEBRAIC_SLOPES.md). Suppose, as there,
that F is transcendental and the dilation family is algebraically
dependent. Assume we have a formal deformation with a possibly
different rational clock $\beta=p/h>\gamma=\log_2 3$, having the
following properties.

* The deformation on sufficiently late dilations and their
  rotations fixes A and specializes to the original tuple at
  $t=0$. It intertwines rotations and sends $DF_i$ to
  $\sigma^i Z_i$, where $Z_i=DF+\sum_{x\text{ odd}}\Xi_{i,x}X^x$.
  The indices are $i\ge N$, $x\in m^{-1}\mathbb Z$, with
  $m$ prime to six, as in [THREE §1](THREE.md).
* The $\Xi_{i,x}$ satisfy (1) of
  [the positive cycle test](POSITIVE_CYCLES.md), some are nonzero
  and the only supported negative odd x lie in $(-1/3,0)$.

In particular polynomial relations over A are preserved, as is
nonvanishing of a specified polynomial at the tuple by reduction
at $t=0$. The rotations of any $Z_i$ have finite transcendence
degree over $k((W))$, $W=X^{1/m}$, as in THREE §2. Indeed one
may lift the rotations through $\sigma^i$ and split coefficients
after passing to series in $W^{3^i}$. The bounded negative
W-support of each $Z_i$ lets us use W as series variable.

**Claim.** The slope $\lambda$ of algebraic slopes §3 is strictly
below $\gamma$. Accordingly any instance having the deformation
above and a separable description of the form in
[CROSSING](CROSSING.md) must straddle $\gamma$.

## 1. A relation in the reverse direction

Suppose $\lambda>\gamma$. Choose a multiple n of h with
$b=\min(a_n,\beta n)>n\gamma$, writing $L_0=3^n$, $Q=2^b$. By definition
$F_n\in A M^{2^b}$. Also M is separable algebraic over
$A(\rho_\zeta F:\zeta\text{ of 3-power order})$ by successively
using the second identity of algebraic slopes (2), which solves
separably for each next dilation from rotations of the preceding
one. Consequently
$$
              F_n\text{ is separable algebraic over }
                A\big((\rho_\zeta F)^{2^b}:\zeta\big).             \tag{1}
$$
Only finitely many terms are needed for the polynomial witness
and the nonzero partial in the first variable.

Write $\theta$ for coefficientwise $2^p$-th root on $k((t))$,
and $\tau$ for the ordinary square. Use the perfect closure of
this field and its automorphism
$$
       \vartheta=\theta^{n/h}\tau^{\beta n-b},
                   \qquad \Xi_{i+n,x}=(\vartheta\Xi_{i,x})^Q .     \tag{2}
$$
Here $\beta n-b\ge0$ by the choice of b.

There is a supported positive address with unbounded forward
trajectory by [the positive cycle test](POSITIVE_CYCLES.md).
Choose an odd address on such a trajectory and fix its phase i.
All subsequent coefficient computations will use this one phase.
Write $u_x=\Xi_{i,x}$.

Apply $\sigma^i$ to (1), replace F by DF and use the deformation.
As in [THREE §3](THREE.md#3-a-separable-coefficient-recursion),
the replacement preserves separability by the Artin–Schreier
formula $DF_j=F_j+F_j^2+E_j$ with algebraic error. More
explicitly, the later replacement is in the field of the later
old variable over A, while each earlier old variable to the
power Q is separable over its replacement to that power. Pass
to the variable $V=W^{3^i}$, splitting coefficients if needed.
The relation is now separable in $Z_{i+n}(V^{L_0})$ over
$k((V))$ with finitely many other variables $Z_i(\zeta V)^Q$.
Here $Z(V)$ denotes substitution in the W-coordinate and all
rotation factors are in k.

Apply $\vartheta^{-1}\tau^{-b}$ on coefficients, fixing V.
The new first series $U_0$ at exponent $L_0 m x$ has coefficient
$u_x$ up to addition of a scalar in k for odd x. Each of the
other series at exponent $Q m x$ has coefficient
$\vartheta^{-1}u_x$ up to scalar multiplication and addition
in k for odd x. The nonzero first partial survives.

## 2. Coefficient recursion and separability

Because $Q>L_0$, solving for the first series now yields a
strict contraction. There is a finite list B of nonzero $u_y$
at odd addresses containing the chosen escaping entry, such that
every $u_x$ for positive x is a polynomial over k of degree
$O(1+x)$ in the first $O(\log(2+x))$ **backward** shifts
$\vartheta^{-j}$, $j\ge0$, of a fixed finite list of rational
functions of a bounded number of backward shifts of B.

For detail, use the implicit recursion in THREE §3 with the
series just constructed. After truncation at fixed sufficiently
large $l_0$ in the first variable and $l_j$ in the others,
a coefficient at $L_0 m x$ in the first variable costs
$O(1+x)$ scalar factors from fixed prefixes and an inverse
scalar. Other factors belonging to the j-th truncated tail at
index v use an address $x'$ with $Q m x'=v+l_j$.
Their v indices sum to at most $L_0 m x$. For v large we have
$v+l_j\le (1+\epsilon)v$ with $(1+\epsilon)L_0/Q<1$.
For bounded v include the finitely many entries in B and
count them in the scalar cost. Induction on $m x$ now gives
a linear degree bound, as in THREE §4, with no powers in the
new factors beyond $\vartheta^{-1}$. The largest next index
is at most a fixed fraction of the previous one above the
finite starting range. This proves the bound on shifts. Even
addresses follow by powers, and all negative odd addresses
can be included in B.

Set
$$
       K_*=k(\vartheta^{-j}u_x:j\ge0,\ x\in m^{-1}\mathbb Z)
            = k(\vartheta^{-j} B:j\ge0).
$$
We claim $\vartheta^{-1} K_*=K_*$. For any nonzero $u_y$ with
odd y follow the trajectory through qn odd steps, stopping
immediately after the last one. Write a for its total length
and $x_q$ for the endpoint. The coefficient rules give
$$
               u_{x_q}=(\vartheta^q u_y)^{2^{bq-a}}.             \tag{3}
$$
To see this, start at phase $i+qn$, use (2) q times, then take
one square root for each step. This finishes at phase i.
There are infinitely many odd steps since the address is
nonzero and becomes positive after at most one odd departure.

Taking $q=1$ puts $u_y^{2^b}$ in $\vartheta^{-1} K_*$.
It follows that $K_*^{2^b}\subset\vartheta^{-1}K_*$ and
$K_*((V))/(\vartheta^{-1}K_*)((V))$ is purely inseparable.
Yet $U_0$ is separable over the latter field by §1, since every
other series in the relation belongs to that field.
Reading off coefficients proves the claim, just as in
[CROSSING §3](CROSSING.md#3-separability-removes-the-coefficient-field-obstruction).

## 3. Separating cycles before the height argument

For each entry of B whose address eventually enters a cycle,
the coefficient has a finite $\theta$-orbit. Indeed on a
cycle repeated to restore its phase the number of steps is
$\beta$ times its odd count by the t-order in (1) of
POSITIVE_CYCLES. The coefficient upon return is just a positive
power of $\theta$ applied to the original one. Transport back
through a finite prefix preserves periodicity under $\theta$.
This argument concerns individual cycles and does not presume
periodicity of the entire support.

Let $C_0$ be generated over k by those finite orbits, taking
$C_0=k$ if there are none. Choose a sufficiently long finite
initial segment of the backward shifts of B and adjoin it to
$C_0$ to obtain a finitely generated field E. We can arrange
$$
                           \vartheta E\subset E                    \tag{4}
$$
and include in E all the fixed rational functions used by §2.
Indeed $\vartheta B\subset K_*$ by the equality just proved.
Also $\vartheta C_0\subset C_0$ by $\beta n-b\ge0$.

Use a function field height H on E **relative to** $C_0$.
For instance work on a normal projective model of
$E\overline{C_0}$ over $\overline{C_0}$ and restrict the
pole-divisor degree to E, as in THREE §6. Set $H(0)=0$.
The height vanishes on elements algebraic over $C_0$,
is at least one on every other element, scales exactly under
positive powers and is unchanged by inversion. A polynomial
of degree D over k has value of height at most D times the
sum of the heights of the arguments. If the relative field
has transcendence degree zero the next conclusion already
holds, and no height is needed at this step.

We claim that every entry of B is algebraic over $C_0$.
Otherwise for $s\ge0$ put
$$
                   D_s=\max_{u\in B} H(\vartheta^s u)\ge1 .
$$
The lower bound holds since $\theta$ preserves $C_0$ and
taking binary powers preserves transcendence over it.
Cycle entries have height zero. It suffices to estimate
the other entries, which have escaping trajectories since
a deterministic orbit in this lattice with a repeated
state is eventually periodic.

## 4. Forward paths force contraction

For each escaping y in B, with notation as in (3), one has
$$
               (1+x_q)2^{a-bq}\le (L_0/Q)^q\exp(o(q)),\qquad
                       \log(2+x_q)=O(q+1).                        \tag{5}
$$
For positive y the exact value is
$$
         x_q=y\, 3^{nq} 2^{-a}\!
                   \prod_{v}\left(1+\frac1{3v}\right),
$$
where v runs over the odd departure addresses. These tend to
infinity since there is no repetition and only finitely many
addresses in each bounded interval. Thus the logarithm of the
product is $o(q)$ by averaging. A negative odd starting address
becomes positive at the first step and changes only a constant
factor. This proves (5), using $x_q\ge1/m$.

Apply $\vartheta^s$ to (3). For $s\ge C_1(q+1)$ all the
arguments of the polynomial from §2, after shifting, belong
to E by (4) and (5). Their heights are bounded by a fixed
multiple of $\max_{0\le v\le s}D_v$, and only $O(q+1)$
distinct arguments occur. The degree bound gives
$$
      H(\vartheta^{s+q}u_y)\le C_2(q+1)(1+x_q)2^{a-bq}
                               \max_{0\le v\le s}D_v.              \tag{6}
$$
If the exponent in (3) is negative, apply the height to the
equivalent equality with the binary power on the opposite
side. Thus (5) and (6) give
$$
           D_{s+q}\le (L_0/Q)^q\exp(o(q))
                                  \max_{0\le v\le s}D_v .
$$
The constants and the little-oh bound are uniform over the
finite list of escaping entries. For one sufficiently large
fixed q the factor is below one, giving a global bound on
$D_s$ by induction. Now arbitrarily large q give a contradiction
to $D_{s+q}\ge1$. This proves the claim about $C_0$.

## 5. Absolute heights

Since B is algebraic over $C_0$, each entry has finite orbit
under $\theta$. Indeed the coefficients of a polynomial over
$C_0$ witnessing this algebraicity are all periodic under
$\theta$, including their finitely many scalar constants from
k. A common iterate therefore permutes the finite root set.

Use instead the absolute function field height on E over k.
For $c=\beta n-b\ge0$ we now have
$$
         c_1\,2^{cs}\le H(\vartheta^s u)\le c_2\,2^{cs}
                   \qquad(s\ge0,\ u\in B)                         \tag{7}
$$
for positive constants $c_1,c_2$. In fact the orbit under
$\theta$ is finite, and each original nonzero coefficient
is nonconstant in t. If needed adjoin the finite orbits to E
before choosing the height. Property (4) persists.

Apply (6) with this height to the chosen escaping entry of B,
bounding the right side by (5) and (7). After dividing by
$2^{cs}$ it gives
$$
                   c_1 2^{cq}\le (L_0/Q)^q\exp(o(q)).
$$
This is impossible. The hypothesis $\lambda>\gamma$ has been
excluded. Equality is impossible by rationality of $\lambda$.
