# The second arm at a cyclic target has a singular limiting real law

**PROPOSED written theorem, source-qualified.** At a single early
clock, fixing longer and longer prefixes of the second fair arm
has a strong effect on the density at a positive cycle. Its fair
average stays positive. The density for a typical prefix tends to
zero in probability, and all its moments above one diverge.
The observation length can grow arbitrarily slowly or quickly.
We also identify, as a finite measure, the limiting real coordinate
of the second arm at this target. It is carried by a countable union
of compact null sets.

We use [CYCLE_PROFILE](../occupation/CYCLE_PROFILE.md), including
its notation and all its inputs. Other local references below are
to the same
[revision](https://github.com/GettysburgResearch/collatz/tree/9e145f0b1f90364135b6e0bf36bed56c1281067d/research/dual-trace-20261213/occupation).
In particular we use the compact null support assertion of
[PR229, ANNULUS §3](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/ANNULUS.md)
with the extension in
[SIDES §2](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/SIDES.md).
The analytic conclusions here are written arguments.

## 1. The statements

Let D be an odd point of a positive cycle C of least next-odd period p
and shortcut period t. Put
$$
 \gamma=\log_2 3,\quad \omega=2-\gamma,\quad
 \lambda=t/p,\quad \Delta=t-\gamma p,\qquad
 \gamma<a<b<\lambda .
$$
Take integers $ag\le n\le bg$ and let $g\to\infty$.
Write $v=n-\gamma g\bmod\Delta$ on the real circle of length
$\Delta$. For $D=1$ we have $p=1$, $\lambda=2$, $\Delta=\omega$.

Let U and V be independent stationary fair arms, on
$\mathbb R\times\mathbb Z_3$, driven in both coordinates by the
same bits within each arm. A word w in outermost-first order has
length k, count $d=q(w)$ and numerator $C_w$, so conditioning
U on the prefix w gives
$$
      U_w=(C_w+3^d U')/2^k,\qquad
      f_w(x)=2^k3^{-d}f((2^k x-C_w)/3^d)
$$
with fresh stationary $U'$ and the displayed real density.
Here f is the left-continuous stationary real density, zero on
nonpositive arguments. With $J_{n,g}^w(D)$ the continuous density
of $V+2^{-n}3^g U_w$ at $(D,D)$, the empty word gives the original
$J_{n,g}(D)$. Define $z_l(u)=D u 2^{v-\Delta l}$ and
$$
  F_D^w(v)=\sum_{l\in\mathbb Z}\int z_l(u) f_w(z_l(u))\,d\mu_D(u),
                                                                  \tag{1}
$$
where $\mu_D$ is the weak limit of the harmonic first-hit measures
in CYCLE_PROFILE §2. It is atomless of mass
$(\omega\ln 2)d_C/2>0$ with compact null support in $[c_D,1]$.
Here $d_C$ is the natural density of the basin, positive by the
ordinary density result used in [COCYCLE](COCYCLE.md) applied
to a unit point of the cycle. The functions in (1) are continuous
by the same argument as CYCLE_PROFILE (3), since
$0\le f_w\le 2^k f$ pointwise by real stationarity. They all have
mean $\omega d_C/(2\Delta)$.

For each fixed w we have, uniformly over the stated clocks,
$$
                    J_{n,g}^w(D)=F_D^w(v)+o(1).                   \tag{2}
$$
For almost every infinite fair word, along its successive prefixes
w the functions $F_D^w$ are eventually nonconstant. In fact their
$L^s$ norms tend to infinity for every $s>1$, and tend to zero for
$0<s<1$ using the usual integral power in this range. Thus there
is oscillation even with a single sufficiently long fixed prefix
chosen along such a word. This does not imply nonconstancy of
the unconditioned profile.

For **any** $k=k(g)\to\infty$, take w uniformly at length k. Then
uniformly in n,
$$
  \boxed{\displaystyle
     \mathbb E_w\left[ J^w_{n,g}(D)^s\right]
      \longrightarrow
       \begin{cases}
         0 & 0<s<1,\\
         +\infty & s>1 .
       \end{cases}}                                                \tag{3}
$$
The expectation at exponent one is $F_D(v)+o(1)$, bounded above
and bounded away from zero, by (2) for the empty word and strict
positivity of f. In particular for every fixed $\epsilon>0$ the
fraction of prefixes with $J^w_{n,g}(D)>\epsilon$ tends to zero.

Here is the singular law behind these results. On infinite words
let $\Pi_{n,g}$ be the finite measure assigning cylinder w the
weight $2^{-k}J^w_{n,g}(D)$. This defines the version at the
specified target and leaves the total target density in the mass.
Let $R_j=C_{w|j}/2^j$ be the real coordinate of its j-letter
prefix, and $R_\infty=\lim_j R_j$ in $[0,\infty]$. Then along
every sequence with $v\to v_0$,
$$
    (R_\infty)_*\Pi_{n,g}\ \Longrightarrow\ \Xi_{v_0}=\sum_{l\in\mathbb Z}
            (z_l)_*\big(z_l f(z_l)\,\mu_D\big),                    \tag{4}
$$
where the $z_l$ on the right use $v_0$. This limit has mass
$F_D(v_0)$ and is singular with respect to Lebesgue measure.
Dividing each side by its mass gives a probability statement.
The convergence also holds with $R_{k(g)}$ in (4).
Convergence on fixed cylinders alone would not justify the
infinite-coordinate assertion, so we prove a tail estimate in §4.

## 2. The negative-index expansion with a prefix

Write $W_j^w(x)$ for the density of $V+2^{-j}U_w$ at $(x,x)$.
All finite prefix versions have continuous densities. For example
multiply $V+2^{-n}3^g U_w$ by $2^{n+k}$ if $n+k\ge0$ and
expand that many letters of V. The remaining laws have two
coefficients that are powers of three. Factor out the smaller
power as in [LATE_ARRIVAL §1](../occupation/LATE_ARRIVAL.md).
For $n+k<0$ instead expand $-n-k$ letters of $U'$.
Mixture identities are pointwise by continuity. In particular
$W_j^w\le 2^k W_j$ and the cylinder assignments of §1 are
consistent. The same domination on every unfinished prefix
of V gives the stopped identity of that note,
$$
             J^w_{n,g}(D)=\sum_{x:S^g x=D} W^w_{n-L_g(x)}(x)
                                                                  \tag{5}
$$
over positive odd x.

For $r\ge k$ put $s=r-k$ and $\beta^w_r=W^w_{-r}$. Expanding s
letters y of the fresh arm gives the exact formula
$$
   \beta^w_r(x)=2^{-s}\sum_{|y|=s}
          h_{d+q(y)}(x-2^s C_w-3^d C_y).                          \tag{6}
$$
Here $h_j$ is the integer lift of
[PHYSICAL_PAIR](../occupation/PHYSICAL_PAIR.md). We need a
uniform version of CYCLE_PROFILE §§3–4. For any fixed $B>0$,
allow $k\le B\log_2 r$ and w arbitrary at this length. At
fixed r in (5), replacing $\beta^w_r(x)$ by
$2^{-r} f_w(x/2^r)$ on the test
$$
            S^g x=D,\qquad L_g(x)=n+r                              \tag{7}
$$
costs $O_{A,B,D}(r^{-A})$ in the sum for every A, uniformly in
n and g. The same bound holds on mixing these replacements with
any nonnegative weights of total at most one. In particular
it holds for an unnormalized prefix event.

We detail the uniformity. The Fourier transform of (6) at
$\theta\bmod1$, with $e(x)=\exp(2\pi i x)$, is
$$
  e(2^s C_w\theta)\sum_i A_{s,i}(3^d\theta)\,
                          \widehat h_{d+i}(\theta),\qquad
  A_{s,i}(z)=\mathbb E_y\mathbf1_{q(y)=i} e(z C_y).
$$
Use the arcs of [LAUNCH_PROFILE §3](../occupation/LAUNCH_PROFILE.md)
at length r with $m=\lfloor r^{1/20}\rfloor$, $M=3^m$.
The circle squared norm of each A is $2^{-s}p_s(i)$, unchanged
by multiplying the argument by $3^d$. Here $p_s$ is the fair
binomial law. At $|i-s/2|\le\sqrt s\log s$ we have
$d+i=r/2+O_B(\sqrt r\log r)$. Thus the replacement by
$\psi_m(a')\varphi(3^{d+i}z)$ on the arc at
$\theta=a'/M+z$ and zero elsewhere works with any inverse power
by [REPEATED_CARRIES](../occupation/REPEATED_CARRIES.md) and
LAUNCH_PROFILE §1. The arc width constant is chosen according to
the desired power. The binomial tails permit the same replacement
in circle norm on summing the other counts. The resulting error
is $O_{A,B}(2^{-r/2}r^{-A})$ in circle $L^2$ since
$2^{k/2}\le r^{B/2}$ and $\sum_i\sqrt{p_s(i)}\le\sqrt{s+1}$.

On this arc the result is the transform at $(2^r z,a')$ of
$$
              (R_w,\ 2^r Z_w+Z'\bmod M),
$$
where $(R_w,Z_w)=U_w$ and $Z'$ is an independent stationary
trit coordinate. The error is at most $2\Pr(i+d<m)=2^{-r+o(r)}$,
by expanding at the r-th letter. In particular the factor
$3^d$ on $C_y$ in (6) is necessary. Use the truncated, smoothed
density $G_r^w$ for this pair exactly as in LAUNCH_PROFILE §2,
retaining at least m ones in the first $32m$ letters including w.
Its supremum and real derivative are bounded by
$O(2^k(1+m))$ and $O(2^k(1+m)2^{r/20})$. Indeed the unsmoothed
truncated density is bounded by $2^k$ times the unconditioned
one. The omitted probability is at most $2^k 3^m(2/3)^{32m}$.
The proof of its (6) still gives every inverse power for the
squared Fourier error. For the omitted event its signed real
density is bounded by $2^k\|f\|_\infty$ at each trit frequency.
For real translations condition on the retained $32m$ letters,
which include w for large r, so the remaining law is a fresh
affine copy of f. These observations also show that the trit
average of $G_r^w$ differs from $f_w$ in real $L^1$ by less
than any inverse power. Fourier inversion and Parseval give
$$
      2^{-r}\sum_{x\in\mathbb Z}
       |2^r\beta^w_r(x)-G_r^w(x/2^r,x\bmod M)|^2
                                         \ll_{A,B} r^{-A}.
$$

Apply the trit removal of CYCLE_PROFILE §4. The test (7) is
known from $(Q_l,T^l)$ with $l=\lfloor r/4\rfloor$ on
$2^{r/2}\le x\le 2^r r^H$ for large r, since no first hit of D
is possible that early and $n+r>l$ here. Restrict to this range
using $\beta^w_r\le 2^k\beta_r$ and $f_w\le 2^k f$ and taking H
sufficiently large. The derivative and supremum losses above
are harmless powers of r. Finally the sampled real density
$f_w$ uses the grid of mesh $2^{-s}3^{-d}$ in the argument of
f. Apply [RAPID_LAW §3](../occupation/RAPID_LAW.md) with
$L=\lfloor r/4\rfloor$ on a polynomial interval there,
discarding the indicated dyadic exclusions and adjoining cells.
Negative arguments contribute zero and a cell meeting zero can
be discarded. The affine scaling and all polynomial factors
are absorbed by increasing the inverse power. This proves
the stated replacement.

For fixed w, apply (5). The nonnegative indices and the finitely
many $1\le r<R$ have vanishing contribution for any fixed R by
domination and CYCLE_PROFILE §§3,5. For $r\ge R$ sum the
replacement above, with error $O_{w,D}(1/R)$. The grade sum of
CYCLE_PROFILE §5 now uses $f_w$ in place of f. Its bound (9)
is multiplied by at most $2^k$, and $f_w$ has at most countably
many discontinuities, so the same weak-limit argument applies.
Sending R to infinity proves (2).

## 3. Cylinder limit and its real law

Let $P$ be the fair product measure on one-sided words. By (1)
and stationarity, the weights $2^{-k}F_D^w(v_0)$ define a finite
measure $\Pi_{v_0}$ on this space. Equation (2) gives weak
convergence $\Pi_{n,g}\Rightarrow\Pi_{v_0}$ along the stated
subsequence by cylinder approximation. There is an explicit
mixture for the limit. For $x>0$ give a cylinder w probability
$$
                       P_x(w)=2^{-k}f_w(x)/f(x).
$$
These probabilities are consistent by the pointwise stationary
equation for f, and $f(x)>0$. From (1),
$$
                  \Pi_{v_0}=\int P_x\,d\Xi_{v_0}(x).               \tag{8}
$$
We check $R_\infty=x$ almost surely under $P_x$ at **every**
$x>0$. Positivity of the argument of f gives $R_k<x$.
Fix $\alpha=5/8$. For words of count $d>\alpha k$,
$$
          \sum_{d>\alpha k}\binom{k}{d}3^{-d}
                           \ll e^{-c k}
$$
for some $c>0$ by the binary entropy bound
$H_2(5/8)<(5/8)\gamma$. Their contribution to $f(x)P_x$
costs the same by boundedness of f. At a given smaller d and
$R_k\le x-\epsilon$, the arguments
$(2^k x-C_w)/3^d$ are spaced by at least $3^{-d}$ by distinctness
of the fixed-count numerators, and are at least
$\epsilon 2^k/3^d$. Consequently the contribution to $f(x)P_x$
is at most $C/(1+\epsilon 2^k/3^d)$ by summing the decaying
envelope of f with the factor $3^{-d}$. Since $\alpha\gamma<1$,
summing gives a quantity tending to zero for every fixed
$\epsilon>0$. Monotonicity of $R_k$ proves the assertion.
In particular (8) gives $(R_\infty)_*\Pi_{v_0}=\Xi_{v_0}$.
Since $P$ gives $R_\infty$ the absolutely continuous density f,
$\Pi_{v_0}$ is singular with respect to P.

## 4. Tightness of the real tail at the actual target

Here we justify the interchange needed for (4).
Let $E_k$ denote $q(w)>\alpha k$ on the first k letters. We claim
$$
         \lim_{K\to\infty}\limsup_{g\to\infty}
          \sup_{ag\le n\le bg}\Pi_{n,g}\left(\bigcup_{k\ge K}E_k\right)=0.
                                                                  \tag{9}
$$
To see this, first estimate the negative-index weight of an
event E on k letters, $\beta_r^E(x)=\sum_{w\in E}2^{-k}\beta_r^w(x)$.
Uniformly for all k and $r\ge1$,
$$
             \sum_{x>0,\ x\ {\rm odd}}\beta_r^E(x)
                        \ll (1+(k-r)_+) P(E).                     \tag{10}
$$
For $k\le r$ this follows from (6) and the bounded masses
of all the $h_i$. For $k>r$ fix w and expand $k-r$ letters
y of V. The probability of y cancels the volume scaling by
$2^{-(k-r)}$. Put $i=q(y)$, $j=\min(i,d)$. For each surviving
summand the input to $h_{|i-d|}$ is the integer
$$
                    (2^{k-r} x-C_y-C_w)/3^j .
$$
At fixed i this integer determines y uniquely by reduction
modulo $2^{k-r}$, using distinctness of the numerators modulo
that power at fixed count, and then determines x. Thus the sum
at each i is bounded, giving (10). The same expansion with V of
length $n+k$ and $C_w$ multiplied by $3^g$ gives
$\Pi_{n,g}(E)\ll(1+n+k)P(E)$, in particular $R_\infty<\infty$
almost everywhere for each fixed n,g here.

In (5) the nonnegative indices and $1\le r<R$ cost $o(1)$
for each fixed R even for the whole union, by positivity and
the unconditioned early-clock argument. For $r\ge R$ choose
a fixed B so large that the bound (10), summed over
$k>B\log_2 r$ with $E=E_k$, is $O(r^{-3})$. This is possible
by the exponential binomial tail.

For $K\le k\le B\log_2 r$ use the replacement of §2. Its errors
summed over all these k and $r\ge R$ cost $O_D(1/R)$, taking
power four. For a given k the new real density is
$$
         f_{E_k}=\sum_{w\in E_k}2^{-k} f_w
           \ll \min\{e^{-c k},(1+x)^{-2}\}\qquad (x>0).
$$
This follows from the entropy estimate of §3 and
$f_{E_k}\le f$. Thus
$x f_{E_k}(x)\ll e^{-c k/4}\min(x,x^{-1/2})$ by interpolation.
For each x in (5) there is only one r. At first-hit grade q we
have, exactly as in CYCLE_PROFILE (7),
$$
     x/2^r=D u_x 2^{h+(\lambda-\gamma)q},\qquad h=n-\lambda g .
$$
Here $u_x\in[c_D,1]$ and $\sum_{q(x)=q}1/x$ is bounded
uniformly in q. Therefore summing the real replacement
$2^{-r}f_{E_k}(x/2^r)$ over all the allowed r and x costs
$O_D(e^{-c k/4})$ by the geometric sum over q. Sum over
$k\ge K$ and take first $g\to\infty$, then $R\to\infty$,
then $K\to\infty$. This proves (9).

Off the union in (9),
$$
             R_\infty-R_K\le\tfrac12
                     \sum_{j\ge K}(3^\alpha/2)^j .
$$
Test by bounded Lipschitz functions, use convergence at fixed K
and then (8)–(9). This proves both versions of (4).

## 5. Typical prefixes and oscillation

We give the argument for (3) so that no convergence rate in (2)
is needed. On length k cylinders the random variable $J^w_{n,g}(D)$
is the density of $\Pi_{n,g}$ relative to P at that resolution.
Its $s$-th moment for $0<s<1$ decreases with k by conditional
Jensen. On any sequence of clocks, extract a subsequence with
$v\to v_0$. The upper limit along it is bounded by the same
moment at any fixed depth for $\Pi_{v_0}$ by (2). Those moments
tend to zero by singularity. In detail, for every $\epsilon>0$
one may take a finite union E of cylinders with
$P(E)<\epsilon$ and $\Pi_{v_0}(E^c)<\epsilon$, by regularity.
At every finer depth the moment is at most
$\epsilon^{1-s}\|\Pi_{v_0}\|^s+\epsilon^s$ by Jensen on E and
its complement. This proves the first limit uniformly. For
$s>1$ the second follows by interpolation with any exponent
below one and the uniform positive lower bound on the mean.

Finally fix one infinite word whose prefixes satisfy
$R_k\to R\in(0,\infty)$ and $3^{q(w)}/2^k\to0$, as happens
P-almost surely. Its conditional real laws $f_w(x)\,dx$ tend
weakly to the point mass at R. Unfolding (1) on the circle
gives for every continuous periodic test H,
$$
 \int_0^\Delta H(v) F_D^w(v)\,dv
     =\frac1{\ln 2}\int\!\int_0^\infty
         H\!\left(\log_2\frac{x}{D u}\right)
                       f_w(x)\,dx\,d\mu_D(u).
$$
Hence the measures on the left converge weakly to the image
of $\mu_D/\ln2$ by $u\mapsto\log_2(R/(D u))\bmod\Delta$.
This is a nonzero singular measure on a compact null set.
Apply Jensen on arbitrarily small open neighborhoods of that
set and their complements, then interpolate as before, to obtain
the assertions after (2). Since $\Delta=t-p\log_2 3$ is irrational,
the tested integer clocks increasingly densely sample this circle
for each fixed prefix as g grows.

Equivalently, for a fixed word the Fourier coefficient of (1)
at harmonic $b'\in\mathbb Z$ is
$$
 \frac1{\Delta\ln 2}
   \left(\int (D u)^{i\xi}\,d\mu_D(u)\right)
   \left(\int_0^\infty x^{-i\xi} f_w(x)\,dx\right),
            \qquad \xi=\frac{2\pi b'}{\Delta\ln 2}.
$$
The first factor in parentheses is nonzero at some nonzero
harmonic because the logarithmic image is singular. The second
approaches a unit complex number along the typical prefixes just
used. For the empty word, proving a common nonvanishing harmonic
remains an open step. The conditional estimates do not determine
the basin density or exclude further positive cycles or escapes.
