# How many ordinary balanced paths end at a prescribed integer?

**PROPOSED written theorem.** For the shortcut map $T(2x)=x$,
$T(2x+1)=3x+2$, read the parities in chronological order. Write
$U_t=2Q_t-t$, where $Q_t$ is the number of ones among the first
$t$ departures. A Dyck word has $U_t\ge0$ on all prefixes and
ends at zero. Let $C_m=\binom{2m}m/(m+1)$ and define
$$
 D_m(y)=(3/4)^m\#\{x>0:T^{2m}x=y,\ \text{the tape is Dyck}\}.
$$
There is a continuous nonnegative function $\Theta$ on $\mathbb Z_3$,
of additive Haar mean one, such that **uniformly for every positive
integer $y$**
$$
 \boxed{\quad D_m(y)=\frac{C_m}{4^m}\left(\Theta(y)+O(m^{-1})\right),
 \qquad c\,1_{3\nmid y}\le\Theta(y)\le C\,1_{3\nmid y}.\quad}       \tag{1}
$$
In particular every sufficiently large $m$ works simultaneously
at all ternary units. For a Dyck word legal at $y$ the source is in
$((y-1)(4/3)^m,y(4/3)^m]$. Even when $y$ varies, one has an
asymptotic for the count at this **single exact endpoint**.

The same $\Theta$ governs the last-exit inverse kernel. Let
$K_m(y)$ be $(3/2)(3/4)^m$ times the number of positive sources
with tape $1w$ ending at $y$, for $w$ Dyck of length $2m$. Then
$$
 K_m(y)=\tfrac12 D_m(y)+O_A((1+m)^{-A}),\qquad
 \sum_{m\ge M} K_m(y)=\frac{\Theta(y)}{\sqrt{\pi M}}+O(M^{-3/2}).
                                                                    \tag{2}
$$
All estimates below with subscript A are for every fixed $A>0$.
In particular the inverse kernel is bounded on bounded functions.
It preserves continuity on $\mathbb Z_3$ by uniform convergence.
Here a branch contributes its affine slope, before any further
weight by a density of ordinary predecessors.

### Dependencies and scope

The analytic input is the positive renewal estimate in
[Tao, Proposition 7.3, (7.10)](https://arxiv.org/pdf/1909.03562).
The proof below adapts
[PR 233, MARKED §§1–4](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/MARKED.md)
and the signed-source method of
[PR 231, RECORD_CONES §§1–4](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
At zero drift the early barrier cannot be ignored even for typical
grades. The observation below keeps the entire minimum during mixing.
The heat kernel is killed at $-1$, so its first surviving moment is
linear in the distance from that boundary.
[PR 222, CATALAN_LAST_EXITS](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/wild/CATALAN_LAST_EXITS.md)
uses this same family $1w$ for a single escaping component. Its
comparison is stated in §6 below.

## 1. Mixing with the minimum retained

For $V$ uniform on any $H$ consecutive positive integers and
$m=\min(t,\log_2 H)$, we claim that
$$
 \left\|\mathbb E\left[\psi(V)
    \delta_{(T^t V,\,Q_t(V),\,\min_{0\le i\le t} U_i(V))}\right]
     \right\|_1\ll_{A,B}(1+m)^{-A}                                 \tag{3}
$$
for every $|\psi|\le1$ of mean zero modulo $3^b$, provided
$1\le b\le B\log(2+m)$. Here $B$ is fixed, the logarithm without
subscript is natural, and the norm sums absolute masses.

Sample independent gap lengths $G_i$ with probability $2^{-g}$
for $g=1,2,\ldots$ in reverse chronological order. The physical
tape consists of the blocks $10^{G_i-1}$ in the opposite order.
Let $S_j=\sum_{i\le j}G_i$, $Z_j=\sum_{i\le j}3^{i-1}2^{-S_i}$
and $M_j$ be the minimum of U on the physical tape of the first
j gaps, including both ends. Concatenation of two tapes with
marks $(u_i,m_i)$ of final height and minimum respectively has mark
$(u_1+u_2,\min(m_1,u_1+m_2))$. Thus the length, total and minimum
on each of two pieces determine the overall mark.

Interchanging gaps 1 and 2 replaces $110$ by $101$ or conversely.
Both have final height one and minimum zero. **Every such swap
preserves the minimum on the whole tape**, irrespective of the
preceding height. This applies also to the mark of any piece
delimited at gaps if the swap stays inside it.

We give the Fourier details for the extra $b$ trits to record the
dependence on the allowed modulus. For $N$ gaps, a primitive
character $\chi$ of conductor $3^h$ with $h\asymp N$ and
$h\le N+B'\log(2+N)$, and any bounded function $|v|\le1$ of
$(S_N,M_N)$, we have
$$
         |\mathbb E\,\chi(Z_N)v|\ll_{A,B'} N^{-A}.                  \tag{4}
$$
For $N\ge h$ keep the first h gaps and fix all later ones.
These later terms vanish modulo $3^h$. For $N<h$ append
$h-N$ dummy gaps. Pair consecutive gaps in the h-list from the
outside inward and reveal pair totals. Reveal all entries
except the order in pairs of sum three lying wholly inside
the retained list. Those orders are independent fair choices,
and v is fixed. A pair of sum three at index j contributes the
factor $3^{2j-2}2^{-S_{2j}}$ times either 5 or 7 to the series.
Tao's Lemma 7.2 and Proposition 7.3 apply to the h-list. A pair
intersecting an omitted position loses at most one factor
$\exp(-\epsilon^3)$ in the nonnegative white-point majorant.
The loss is bounded by $\exp(\epsilon^3\max(0,h-N))$, polynomial,
absorbed by taking the power in (7.10) larger. This proves (4).

For n gaps keep $(S_n,M_n)$ and replace the top b trits of
$Z_n\bmod 3^{n+b}$ by independent uniform trits, retaining the
first n. The cost in sum norm is $O_{A,B}(n^{-A})$ for
$b\le B\log(2+n)$. To see this, compare each level
$n<h\le n+b$ with the uniform lift from $h-1$. Stop the gaps
at the first j with $S_j\ge r=\lfloor h\log_2 3\rfloor$.
Except on probability $O_L(h^{-L})$ we have
$$
          j\le .9h,\qquad r\le s=S_j\le r+C_L\log h,\qquad
                           Z_j\le h^{C_L}.
$$
These follow from a binomial tail in the fair-bit realization,
a geometric tail, and a finite square-root moment of
$Z_\infty$ by subadditivity and
$\sqrt3/(2\sqrt2-1)<1$. For large h this stop precedes n.
One can also discard $S_n>4n$ at exponentially small cost
when summing over the retained total marks.

Fix j, s and the minimum on the stopped part in that good set.
The subprobability P of $Z_j\bmod 3^h$ in this cell has largest
atom at most $h^{O_L(1)}3^{-h}$. The integers $2^sZ_j$ are
distinct within the cell. After subtracting the last term
$3^{j-1}$, successive 2-adic valuations recover the remaining
powers of two, since the exponents $s-S_{j-1},\ldots,s-S_1$
increase strictly. These numerators are at most $3^h h^{O_L(1)}$,
and each word has mass $2^{-s}\le 2\cdot3^{-h}$.

For each length sum and minimum of the remaining gaps the residue
measure is a convolution of P and that restricted law of
$3^j2^{-s}Z_{n-j}$. Only primitive frequencies remain upon
subtracting the lift. Their second factor has conductor
$3^{h-j}$ with $h-j\ge .1h$ and $(h-j)-(n-j)\le b$.
By (4), Parseval and Cauchy–Schwarz, the difference has sum norm
at most
$$
           O_F(h^{-F})\left(3^h\sum_z P(z)^2\right)^{1/2}
                            \ll_F h^{-F+O_L(1)}.
$$
There are polynomially many cells and marks on the retained
range. The omitted submeasures cost at most twice their total
mass at each comparison. Choosing L and then F sufficiently large
proves the lift estimate. The same proof allows any fixed
constant in place of B.

Now sample an odd input uniformly on an interval of D successive
odd integers starting at $z_0>0$. Take n complete odd gaps
with $n\le(\log_2 D)/10$. At total $s\le4n$ a given word has
probability $2^{-s}+O(1/D)$. Indeed the first parity is fixed,
and the remaining $s-1$ parities and next odd parity specify
one class of the input index modulo $2^s$ by the odd slopes.
The probability of $s>4n$ is $O(e^{-cn}+2^{4n}/D)$ by the same
binary periods. Given the word, the odd endpoint $Y$ is uniform
among odd values congruent to $Z_n\bmod3^n$ in
$$
       3^n2^{-s}[z_0,z_0+2D)+Z_n.
$$
This follows by solving $x=2^s(Y-Z_n)/3^n$ and the difference
$2\cdot3^n$ between successive legal outputs. Integrality forces
every intermediate inverse to be integral because an uncancelled
factor of three persists. The translation by $Z_n\le (3/2)^n$
moves only a bounded number of these values across the boundaries.
Removing it and using the independent gap law thus costs
$O(e^{-cn}+2^{4n}/D)$ in sum norm. Given s and the lifted trits
one can now sample Y using only the first n trits, and recover
$x\bmod3^b$ from $2^s(Y-Z_n)/3^n$. The uniform extra trits make
this class uniform independently of the observed marks and Y.

Finally put $n=\lfloor m/20\rfloor$ and split the original
population by $V=2^a x$ with x odd. Values $a>n$ cost
$O(2^{-n}+1/H)$. For each remaining a the odd range has
$D=H2^{-a-1}+O(1)$, so the preceding comparison applies.
The complete gaps finish by time $a+4n\le t$ outside the
discarded events. The initial zeros, marked gaps and remaining
true trajectory from Y determine all three observations in (3).
The residue of $2^a x$ is still uniform in the comparison law.
This proves (3), absorbing bounded m by increasing the constant.

## 2. The exact half-line recurrence

For a length n word write $k=n-2Q_n$. Require
$U_n=-k=\min_{0\le i\le n}U_i$. In reverse order, with even
giving $+1$ and odd giving $-1$, this means remaining nonnegative
and ending at $k\ge0$. Let $V_y(n,k)$ be the number of sources of
the word family ending at y, times
$$
       A_{n,k}=3^{(n-k)/2}2^{-n}=e^{-\nu n}3^{-k/2},
          \quad \nu=\log2-\tfrac12\log3>0.
$$
Use zero for impossible cells, including negative k. Set
$V_y(0,0)=1$. The alphabet here is in shortcut steps.

A word in the cell has at most as many ones as zeros on every
suffix. Its affine constant $\beta$ in $y=A_{n,k}x+\beta$ satisfies
$0\le\beta\le 1-(3/4)^{Q_n}<1$. In fact, each one has at least
as many subsequent zeros as the number of ones from that one
to the end. Its contribution for r later ones is at most
$3^r/2^{2r+2}$. Summing proves the claim. Thus all sources lie
in $((y-1)/A_{n,k},y/A_{n,k}]$. Apply (3) on this whole interval.
For every bounded mean-zero test in (3) the same normalization
$A_{n,k}$ gives
$$
       A_{n,k}\left|\sum_{x\ \mathrm{in\ cell}}\psi(x)\right|
                        \ll_{A,B}(1+n)^{-A},                         \tag{5}
$$
with $b\le B\log(2+n)$. Indeed the number of integers differs
from the interval length by at most one and m is comparable to n.
At this step the exact endpoint, total and minimum are all needed.

Let P be the transition matrix of the simple walk on the
nonnegative integers killed at $-1$, giving both neighbors
mass $1/2$ before killing. Write V as a row and define
$$
 E_y(0,k)=1_{k=0},\qquad E_y(n,k)=V_y(n,k)-(V_y(n-1)P)(k)
                  \quad(n\ge1).
$$
The last reverse even step contributes $\frac12 V_y(n-1,k-1)$.
From the preceding cell at $k+1$ the odd step is legal precisely
at sources $u\equiv2\bmod3$, and has factor $3/2$. Therefore
$$
  E_y(n,k)=\tfrac12 A_{n-1,k+1}
       \sum_{u\ \mathrm{in\ preceding\ cell\ at}\ k+1}
                   (3\,1_{u\equiv2\bmod3}-1).
$$
For an impossible preceding cell the right side is zero.
By (5), since there are at most $n+1$ cells,
$$
 \sup_{y>0}\sum_{n\ge0,\ k\ge0}(1+n)^B |E_y(n,k)|<\infty
                          \quad\text{for every }B>0.                \tag{6}
$$

## 3. The coefficient at the boundary

Define
$$
              \Theta(y)=\sum_{r,l\ge0}(l+1)E_y(r,l).
$$
The series converges absolutely and uniformly by (6), since
$l\le r$. One may equivalently take the limit of
$\sum_k(k+1)V_y(n,k)$, with errors smaller than every power
of $1/n$, since $P(k+1)=k+1$ in the sense that the function
$k\mapsto k+1$ is harmonic for P including at zero. In particular
$\Theta\ge0$.

Each reverse word with $q$ odd steps is legal on precisely one
class modulo $3^q$ of y. Even inverses double and the odd
inverses take $v$ to $(2v-1)/3$. At each new trit the slope
on the unused trits is a unit. At positive ordinary y, integral
inverses always remain positive. Thus the quantities at dates
through n are locally constant functions of $y\bmod3^n$, and
uniform estimates extend to the trits by ordinary representatives.
In particular $\Theta$ is continuous, with variation on any
depth-n cylinder $O_A((1+n)^{-A})$. Integrating $V_y(n,k)$
against Haar measure gives $P^n(0,k)$, since each word then
has weight $2^{-n}$. Hence $\int\Theta=1$.
At multiples of three only the all-even path survives, so
$\Theta$ vanishes there.

For n and k of the same parity, uniformly in y and $k\ge0$,
$$
 V_y(n,k)=2\sqrt{\frac2\pi}\frac{k+1}{n^{3/2}}
         \left(\Theta(y)+O\left(\frac{(1+k)^2}n\right)\right)
                       \qquad(n\ge1).                              \tag{7}
$$
To justify the expansion, insert
$V_y(n,k)=\sum_{r\le n,l}E_y(r,l)P^{n-r}(l,k)$.
Terms with $r>n/2$ have arbitrarily small polynomial tails.
For $u=n-r\ge n/2$ the reflection formula gives
$$
 P^u(l,k)=p_u(|k-l|)-p_u(k+l+2),\qquad
 p_u(a)=2^{-u}\binom{u}{(u-a)/2},
$$
where impossible terms vanish. On the proper parity lattice
$p_u(a)=\sqrt{2/(\pi u)}(1+O((1+a)^2/u))$ for $a\ge0$.
This follows by Stirling at 0 or 1 and telescoping the successive
binomial ratios for $a\le\sqrt u$, and by unimodality beyond.
For $0\le a\le u$ one has
$p_u(a)-p_u(a+2)=2(a+1)p_u(a)/(u+a+2)$, and both terms vanish
when $a>u$. Sum this identity in steps of two from $|k-l|$
through $k+l$. The sum of $a+1$ is exactly $(k+1)(l+1)$.
It follows that
$$
 P^{n-r}(l,k)=2\sqrt{\frac2\pi}\frac{(k+1)(l+1)}{n^{3/2}}
                  \left(1+O\left(\frac{(1+k+r)^2}n\right)\right).
$$
The parity condition holds since $l\equiv r\bmod2$ on the support.
Using (6) proves (7). Setting $k=0,n=2m$ gives (1) except for
the lower bound on units.

## 4. Uniform positivity and the first-passage kernel

There is a unit cylinder where $\Theta$ exceeds some fixed $c_0>0$.
For any unit y choose a uniformly bounded $e\ge2$ such that
$z=(2^e y-1)/3$ lies in that cylinder. Indeed 2 generates the
units modulo every power of three by
$v_3(4^{3^a}-1)=a+1$, proved inductively by cubing.
The inverse starting with $e-1$ even steps then one odd step
remains nonnegative and ends at height $e-2$. Concatenate any
Dyck inverse at z. Hence
$$
 V_y(2m+e,e-2)\ge 3\cdot2^{-e} V_z(2m,0).
$$
Taking the limit by (7) proves
$(e-1)\Theta(y)\ge 3\cdot2^{-e}\Theta(z)$, as required.
For (2), after a Dyck inverse one needs a further legal odd
inverse, which is the residue test in (5). Its multiplier is
$3/2$. This proves the first assertion. The second follows
by Stirling and summation. Each fixed finite inverse operator
preserves continuity on the trits by the clopen branch domains.
The same tail bound for its action on a bounded function, times
its supremum norm, proves the continuity assertion in the
introduction.

## 5. Prescribing initial parities and trits at a fixed endpoint

Condition on the uniform finite family counted in $D_m(y)$,
where $3\nmid y$. Let p be a prescribed physical parity prefix
of length $d\le B\log(2+m)$ and height $k=2Q_d-d$.
If its prefixes all have nonnegative height, its probability is
$$
  \Pr_y(p)=2^{-d}(k+1)\left(1+
                O_B\left(\frac{(1+d)^2}{m}\right)\right).            \tag{8}
$$
It is zero otherwise. The main term is the simple walk conditioned
to stay nonnegative by its positive harmonic function $k+1$.
A further prescription $x\equiv r\bmod 3^b$, for
$b\le B\log(2+m)$, multiplies this main term by $3^{-b}$ with
the same relative error, uniformly over r.

Indeed, the remaining word belongs to $V_y(2m-d,k)$.
At its source u the prescribed prefix can be inverted precisely
on a single class modulo $3^{Q_d}$. Under that condition the
extra prescription on x fixes another b trits of u. All positive
integer inverses are positive and unique. Use (5) for this
class and multiply by $3^{Q_d}/2^d$ to convert the count to
$D_m$ normalization. All powers of three in this argument cost
at most a polynomial, so the arbitrary-power error in (5) is
sufficient even for relative errors. Now divide by (1) and
apply (7) at $(2m-d,k)$ to obtain (8).

## 6. The unresolved inference

For a hypothetical escape the successive last exits from levels
of U use words $1w$ with $w$ Dyck. Since their slopes are
$(3/2)(3/4)^m$, their average m on the forward path has upper
limit at most $\log(3/2)/\log(4/3)$, using summability of
reciprocals of distinct orbit sites as in PR 222. Formula (2)
gives an infinite mean of m in the slope-weighted inverse column
at **each** ternary unit. The natural backward law instead
weights each predecessor x by the density of its precursor set
relative to that of y. These ratios may depend on both endpoints.
The estimates do not transfer the infinite mean to the forward
path. Even a uniform rate in (1) for all targets leaves that
distinction. This note neither rules out escape nor excludes
a nonstandard positive cycle.

## Finite replay

From this directory, with Lean 4.36.0 and Mathlib
[fc4f59e5](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842)
on the Lean path, run

~~~sh
lean -DwarningAsError=true Catalan.lean
python -X utf8 -B check_catalan.py
~~~

[Catalan.lean](Catalan.lean) checks the word-swap identity, a
duplicate-free inverse enumeration equivalent to the ordinary
terminal-minimum condition, the stronger affine enclosure from §2,
the exact cell recurrence and its linear moment identity before
normalizing by $2^n$. It does not formalize the Fourier or limiting
arguments. [The integer check](check_catalan.py) tests the inverse
rows, a complete period of endpoint trits through depth 14 and a
separate forward enumeration at depth 12 for targets at most 24.
These checks are independent of the asymptotic proof.
