# Inverse coding at every positive rational real address

**PROPOSED written theorem.** In [RAYS](RAYS.md) we fixed
the ternary address and sampled an inverse path. Here we fix
the **real** value, which may be any prescribed positive
rational. We show that the point modulo diagonal integers,
even after an unknown power of three, determines this value,
the power, and the entire path almost surely. The same Borel
set works at **every** positive rational real address.

The stationary almost sure coding in [PR 233, CODING][C]
leaves all the real addresses in this result outside its
guarantee. We use the same order idea as
[PR 226, ordinary calibrated decoding][R] and the two
finite merger tests of [RAYS §2](RAYS.md), with their
stated inputs. The analytic inputs are
[PR 229, DENSITY][D] and [SIGNED §§1–2](../angle/SIGNED.md),
including the rounded-path assumption there.

## 1. Laws at real addresses

Use $F_e(v)=(3^ev+e)/2$ with $e=0,1$, and
$T(v)=F_{v\bmod 2}(v)$ on rationals of odd denominator.
Let f be the left-continuous version of the stationary real
density from DENSITY. It vanishes at nonpositive arguments,
is comparable to $(1+v)^{-2}$ for $v>0$, is continuous off
the dyadic rationals and satisfies pointwise
$$
               f(v)=f(2v)+\tfrac13 f((2v-1)/3).
$$
For $y>0$ assign each outermost-first prefix w with q ones,
$F_w(v)=B_w+A_w v$, $A_w=3^q2^{-|w|}$, probability
$$
            \mathbb Q_y(w)=3^{-q}f((y-B_w)/A_w)/f(y).             \tag{1}
$$
These are consistent by the pointwise identity, and hence
define a path law. Write $W_t$ for the first t bits, $q_t$
for their count of ones, $V_t=(y-B_{W_t})/A_{W_t}$.
Conditionally on this prefix the remaining path has law
$\mathbb Q_{V_t}$.

Write $Z(\omega)$ for the ternary sum of the word. The
following proof also shows that the real sum equals y and
the ternary sum exists $\mathbb Q_y$-almost surely at each
positive rational y. With $\pi$ denoting the projection
modulo diagonal integers in $\mathbb R\times\mathbb Z_3$,
our result is a Borel restriction, conull under each
$\mathbb Q_y$, on which
$$
 \boxed{\displaystyle
    (j,y,\omega)\longmapsto 3^j\pi(y,Z(\omega))
          \text{ is injective},\qquad j\in\mathbb Z,\quad
                              y\in\mathbb Q_{>0}.}                \tag{2}
$$
In particular this is also a statement about **one trit
unit** for ordinary positive integers y. Almost surely,
$u=Z-y\ne0$. Its unit part $3^{-v_3(u)}u$ determines
$y,\omega,v_3(u)$ with a measurable inverse.

## 2. Clock comparison on a rational lattice

Let $L_k$ denote the position of the k-th one in inverse
order, $L_0=0$. For every positive real y there is almost
surely a first one, since $f(2^t y)/f(y)\to0$. Repeated
conditioning gives all $L_k<\infty$.

We claim the central limit theorem
$$
            \frac{L_k-2k}{\sqrt{2k}}\Longrightarrow N(0,1)       \tag{3}
$$
at each positive rational y. For a positive real input v
and a function h supported on positive arguments, set
$$
  P_{k,t}h(v)=3^{-k}\sum_{w} h((v-B_w)/A_w),
$$
summing over words stopped at the k-th one with length t,
with the empty word at $k=t=0$. Thus
$P_{k,t} f(y)=f(y)\mathbb Q_y(L_k=t)$. In gaps the maps
are $v\mapsto(3v+1)/2^g$, $g\ge1$.

First suppose $y=m/R$ with m positive and R odd. Write
$X_D=\{u/D:u>0\text{ odd}\}$ for D odd. All contributing
inverse points in $P_{k,t}$ with $k\ge1$ belong to
$X_{R3^k}$. Each point x occurs at most once **over all t**
for this k and y. In fact inverse steps multiply the current
denominator by three, sending numerator a to $2^g a-D$
when the current denominator is D. The new numerator is
odd and positivity at the last inverse point implies
positivity throughout by forward application. In forward
order integrality at two forces all t parities, with
$T^t x=y$ and $Q_t(x)=k$. A second date with this same
pair is impossible since between them there would be
only halvings. We allow m even.

For fixed $A,C>0$ and h of integral zero, supported on
$(0,k^C]$, of supremum norm and total variation at most
$k^C$, the signed bound needed is
$$
                  \sum_t|P_{k,t}h(y)|\ll_{R,A,C}k^{-A}.          \tag{4}
$$
Here is the passage from SIGNED. Let $l=\lfloor k/10\rfloor$
and $D=R3^{k-l}$. Cut the first $k-l$ inverse gaps at
$z\in X_D$. By the uniqueness just proved, the left side
is at most
$$
             3^{-(k-l)}\sum_{z\in X_D}\sum_s|P_{l,s}h(z)|.
$$
This is bounded as in [SIGNED §2](../angle/SIGNED.md).
Indeed the real integral estimate there is independent
of D. The lattice cost from variation for $s\le4l$, with
normalization $2/D$, is at most
$2\cdot2^{4l}(R3^k)^{-1}\operatorname{Var}(h)$.
For larger s count the initial odd numerators in the
support at denominator $R3^k$. Their first $4l$ parities
after the initial odd step are fair on every complete odd
period modulo $2^{4l+1}$ because the denominator is odd.
This gives an exponentially small tail exactly as there.
The inverse and forward lattice identities still hold
with every denominator multiplied by R. Multiplication
by $R/2$ gives (4) for the chosen normalization.

Take a compactly supported bounded-variation probability
density $\phi$ on the positive half-line, extended by zero.
Put
$$
   \phi_g(v)=\tfrac13\phi((2^g v-1)/3),\qquad p_g=2^{-g}.
$$
Appending the innermost gap and applying (4) to
$\phi_g-p_g\phi$ gives
$$
  \sum_t\left|P_{k+1,t}\phi(y)-
              \sum_{g\ge1}p_g P_{k,t-g}\phi(y)\right|
                                   \ll_{R,\phi,A} k^{-A},          \tag{5}
$$
with zero extension to negative times. To justify summation,
keep $g\le C_A\log(2+k)$ and increase the power in (4).
For larger g, $\phi_g$ is bounded on an interval contained
in $(0,C_\phi2^{-g}]$. By uniqueness, its absolute contribution
summed over times is $O_{R,\phi}(2^{-g}+3^{-k})$ and it
vanishes when the upper endpoint is below $1/(R3^k)$.
The subtracted geometric tail is harmless since the row
mass of $P_{k,t}\phi(y)$ is bounded by the lattice sum.

Thus the rows are convolutions of the independent geometric
time laws with a signed sequence of rows summable in the
sum norm, starting with the row $\phi(y)$ at k zero.
The mass has a limit $c_\phi(y)$. Center at $2k$ and divide
by $\sqrt{2k}$. Each fixed time and grade shift in the
convolution has the same standard Gaussian limit, so
dominated convergence gives weak convergence to
$c_\phi(y)N(0,1)$.

Finally
$$
 \sum_t |P_{k,t}(f-\phi)(y)|\le
     3^{-k}\sum_{x\in X_{R3^k}} |f(x)-\phi(x)|
          \longrightarrow \tfrac R2\|f-\phi\|_1
$$
by Riemann sums, the stated continuity and the integrable
tail bound. Approximate f in $L^1$ by such $\phi$ and use
the exact row mass $f(y)$. This proves (3). For an even
denominator condition on sufficiently many initial bits
to remove its two-part and use (1) on the resulting finite
mixture. Inverting (3) by $q_t\ge k$ exactly when
$L_k\le t$ proves
$$
             \frac{q_t-t/2}{\sqrt t/2}\Longrightarrow N(0,1).      \tag{6}
$$
This holds under any fixed absolutely continuous change
of path law at y. It holds after conditioning on a fixed
prefix because $V_t$ there is again a positive rational.
Approximate the change of density in $L^1$ by functions
of finite prefixes.

## 3. Fair tests on average over raw dates

For a positive rational y fix an odd R such that the
denominator of $2^a y$ divides R for some fixed a.
Take $0<\delta<1/100$, $h=\lfloor\delta N\rfloor$.
For every single test E on h bits, applied at all the dates
$N\le t\le2N$ to the last h bits of $W_t$ in reverse order,
write $E_t$ for its event there. Then for large N
$$
   \boxed{\displaystyle
    \frac1N\sum_{t=N}^{2N}\mathbb Q_y(E_t,\ q_t\ge N/4)
       \le C_y\Pr_{\rm fair}(E).}                                \tag{7}
$$
The constant may depend on the fixed rational y. There is
no assertion of fairness at one prescribed date.

We first verify the needed path bounds for odd denominator,
so $a=0$. At a fixed grade k the inverse point $V_{L_k}$
belongs to $X_{R3^k}$ and has contribution
$3^{-k}f(V_{L_k})/f(y)$. Its forward parities agree with
the reversed letters. There is no multiplicity by §2.

Let $r=\lfloor k/4\rfloor$. The time $L_k-L_{k-r}$ is
the time for r genuine odd-to-odd steps from $V_{L_k}$.
On a full odd grid period the first k bits after the
initial one have the fair law. The weights $f(x)$ are
bounded by $C(1+x)^{-2}$, so the probability of any such
test is bounded by $C_y$ times its fair probability.
Indeed on each unit interval the number of periods plus
one is $O_R(3^k/2^k)$, and we sum the inverse-square majorant.
A binomial tail therefore gives, except on a summable
exception of size $O_y(e^{-c k^{.04}})$ at k,
$$
       |L_k-L_{k-r}-2r|\le k^{.52}.
$$
The tested upper endpoint is below k for large k. Summing
these estimates recursively along $k\mapsto k-\lfloor k/4\rfloor$
gives almost surely $L_k=2k+O_\omega(k^{.52})$. In particular
$|q_t-t/2|\le t^{.55}$ eventually. We also have
$0<V_t\le t^K$ eventually for an absolute K, since the
lattice sum for each fixed count $k\le t$ at date t gives
$$
       \mathbb Q_y(V_t>t^K)\ll_y (1+t)t^{-K}.
$$
For this bound use all positive numerators at denominator
$R3^k$ and the uniqueness of x for fixed date and count.
Since $B_{W_t}=y-A_{W_t}V_t$, the real mark tends to y,
and the count growth gives the ternary limit.

To prove (7), fix the count $N/4\le k\le 2N$ and now take
all dates t under consideration. For **this k**, every
$V_t$ belongs to the grid of all positive numerators at
denominator $R3^k$. Each grid point x contributes at
most once over all t. This is exactly the uniqueness
argument at the start of §2, now without requiring the
first chronological bit to be odd. Its contribution is
$3^{-k}f(x)/f(y)$. Its first h chronological parities
determine E, irrespective of the date. Dropping the
endpoint condition, bound the cost by $C_y\Pr_{\rm fair}(E)$
using full binary periods and the inverse-square majorant
as before, since $2^h\le3^k$. Summing over k proves (7).
In contrast, applying a separate unrestricted grid bound
at each date would lose the count of possible dates.

For an even denominator, first condition on the initial
a bits to obtain a fixed rational target of odd denominator.
This finite mixture preserves the eventual count and size
bounds, using a larger K if needed. For (7) use the same h
at the dates $t-a$, with the lower count bound $N/4-a$
and the upper bound $2N$. The same proof works.

## 4. When the unit parts agree

Consider two paths with fixed parameters $(j,y),(j',y')$
as in (2), satisfying equality there. Subtract a common
integer from j and $j'$ if necessary so both are nonnegative.
Take integer lifts Y and $Y'$ through as many trits of Z
and $Z'$ as needed. Equality in the quotient means
$3^j y-3^{j'}y'$ is an ordinary integer also equal to the
trit difference $3^jZ-3^{j'}Z'$. We can thus choose
arbitrarily large positive lifts with
$$
                   3^j(Y-y)=3^{j'}(Y'-y').
$$
For example start with representations to precisions
$M-j,M-j'$ and adjust the scaled lifts by multiples of
$3^M$, for M as large as needed.

Each prefix through the dates in question is legal at its
lift, with ordinary inverse states
$n_t=(Y-B_{W_t})/A_{W_t}$ and similarly $n'_t$.
These are positive and forward iteration reads the
prefix in reverse order. Define $D(t)=j+q_t-j'-q'_t$.
As in [RAYS §4](RAYS.md) we have the exact relation
$$
           n'_t=3^{D(t)}(n_t-V_t)+V'_t.                            \tag{8}
$$
Interchange the two paths to make the displayed exponent
nonnegative for the particular comparison. At each t
in $[N,2N]$ and for N sufficiently large on these paths,
the nonnegative exponent is $\le N^{.56}$ and the integer
offset is bounded by
$(1+3^{|D(t)|})(2N)^K\le\exp(2N^{.56})$.
The effective count difference after u chronological
steps is $D(t-u)$ in the chosen orientation.
A counted merger by h implies, by propagation inward,
$Y=Y'$, $j=j'$ and agreement of the first $t-h$ letters.
The scaled lift identity then gives $y=y'$ too.

Apply the second test of RAYS §2 with parameter N, so
the same test of h parities at each t. By (7) the expected
fraction of failures on dates with $q_t\ge N/4$ is
$O_y(N^{-1/4})$. On a geometric list of scales increasing
by a factor $1+\delta/10$ with upward rounding, the
fraction therefore tends to zero almost surely. The
count cutoff holds at all these dates eventually.
Consequently, for any two paths satisfying these
individual conclusions, a zero of D at a large date s
forces merger at some $t-h\to\infty$. Indeed choose N
on the list with $1.2N\le s\le1.8N$. Among the
$\gg_\delta N$ possible integers
$t\in[s+h/3,s+2h/3]$ there is one where both paths
pass the test. Equation (8) puts the other arm in
the tested family, and $t-s$ is a central tie date.
Thus infinitely many zeros imply agreement of the
entire triples. In any other case D must eventually
have one strict sign because each increment has modulus
at most one.

## 5. Excluding a strict eventual order

Use a joining with marginals absolutely continuous with
respect to $\mathbb Q_y,\mathbb Q_{y'}$, supported on the
displayed equality of (2). If disagreement has positive
probability, restrict to a positive-probability event of
one eventual strict order and disagreement already by
a fixed prefix length b, allowing disagreement in the
parameters too. The two marginal laws still satisfy (6).
The two centered counts on the same date, divided by
$\sqrt t/2$, are tight. In any subsequential joint limit
they are ordered, since the fixed label difference tends
to zero in this normalization, and have identical Gaussian
marginals. Hence they coincide almost surely. Therefore
$$
                         D(t)/\sqrt t\to0
                      \quad\text{in probability}.              \tag{9}
$$

Choose t independently uniformly in $[N,2N]$. For
$\epsilon>0$ apply the first test of RAYS §2 with
$G=\lceil\epsilon\sqrt N\rceil$ and
$H=\lceil\exp(2\epsilon\sqrt N)\rceil$. By (7) and the
eventual count bound, on each original path law the
probability of failure at the chosen date is at most
$C_{y,\delta}\epsilon+o(1)$, with the corresponding bound
at $y'$. On the restricted joining the upper probabilities
therefore tend to zero as $\epsilon\downarrow0$, after
taking the limit superior in N. This follows by truncating
the fixed marginal densities before sampling the date.
By (9) we have $|D(t)|\le\epsilon\sqrt N$ with probability
tending to one for each fixed $\epsilon$. By (8) the
offset then fits the smaller family as well. Complete
merger forces agreement through b, a contradiction.

To obtain a Borel restriction, mix the countably many
parameters with positive probabilities and take two
conditionally independent copies given the image in (2).
After restriction to any fixed parameter pair of positive
probability their marginal laws are absolutely continuous
as required. Thus they agree almost surely. The conditional
laws are point masses, giving a Borel inverse on a conull
set by the standard Borel disintegration theorem. Restrict
to the set where applying it recovers the original triple.
Intersect the sections over all integer j at each y, which
preserves full measure. A zero image would violate
injectivity by changing j. For integer y, the projection
equals $\pi(0,Z-y)$ and this proves the unit-part assertion.

This is disintegration of a stationary law at prescribed
real values. The arguments do not assign a random path to
the forward trajectory of a prescribed positive integer.

[D]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[C]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/CODING.md
[R]: https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/REAL_BOUNDARY_DETERMINES_THE_RAY.md
