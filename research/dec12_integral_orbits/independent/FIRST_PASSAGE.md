# Fixed targets and the first hit of an imbalance level

**PROPOSED written theorem.** Use the shortcut map $T(2x)=x$,
$T(2x+1)=3x+2$ and write $U_t=2Q_t-t$ for its cumulative odd
count minus even count. Starting at an endpoint y, read a candidate
tape **backwards**, with a one adding 1 to the reverse count and
a zero subtracting 1. Stop on the first hit of $k\ge1$. An inverse
one is allowed only at $y\equiv2\bmod3$, where it gives $(2y-1)/3$.
An inverse zero doubles. Give a word w of length n with q ones
weight $A_w=3^q2^{-n}$. Write $y_w$ for its inverse source.
On ordinary positive integers each legal word is a genuine path
and $y_w$ is positive. On $\mathbb Z_3$ only ternary legality is used.

Let K sum the weighted branches for a first hit of 1. The physical
words here are exactly $1w$ with w Dyck, as in [CATALAN](CATALAN.md).
The first hit of k gives $K^k$ since the steps have size one.
Put $p_k(n)=\Pr(\tau_k=n)$ for a fair simple walk started at zero.
The first hit is almost surely finite and
$$
 p_k(n)=\frac{k}{n}\,2^{-n}\binom{n}{(n+k)/2}
                 \quad(n\ge k,\ n\equiv k\bmod2),                    \tag{1}
$$
with zero elsewhere. We set $p_0=\delta_0$.

### Results

* At every ternary y, $K^k1(y)$ tends to the same H as the
  successive Syracuse cylinder densities $\rho_j(y)$, allowing
  infinity. At every point with $H(y)<\infty$,
  $$
     \sum_{k\ge0}|K^{k+1}1(y)-K^k1(y)|\le C(1+H(y)).                 \tag{2}
  $$
  In particular H is finite at every positive integer.
* At each fixed such y, with $b\le B\log(2+k)$, one has
  $$
  \sum_{n,r\bmod 3^b}\left|
    \sum_{\substack{w:\ \tau_k=n\\y_w\equiv r\bmod3^b}} A_w
            -p_k(n)\frac{H(y)}{3^b}\right|\longrightarrow0.          \tag{3}
  $$
  Here and below the date n in this notation runs through **all**
  nonnegative integers. Only the residue r is taken modulo $3^b$.
  The notation $\tau_k=n$ for a word includes legality at y.
  The full unbounded time is retained in sum norm.
* Replace $A_w$ by $A_w H(y_w)$ and $H(y)3^{-b}$ by
  $H(y)\int_{r+3^b\mathbb Z_3} H\,dm_3$, with $m_3$ Haar
  probability. Then (3) still holds. Dividing by $H(y)>0$
  gives the clock and trits on the canonical inverse path.
  [Ordinary levels](LEVELS.md) treats the distinct natural weights.

The main estimate in the proof is the uniform first-passage estimate
(7) at strict record endpoints. The full conclusion (3) is for
each fixed y and does not give a uniform estimate at moving endpoints
of unbounded H.

The analytic input is [CATALAN (3)](CATALAN.md), based on
[Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562).
The strict record, cut and trit trace are adapted from
[PR 231, RECORD_CONES](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
and [TERNARY_TRACE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md).
We give the details for this particular transfer and both stopping
rules. For comparison [PR 222, CATALAN_LAST_EXITS](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/wild/CATALAN_LAST_EXITS.md)
gives the elementary kernel and conservation at ordinary last exits.

## 1. A killed walk with a movable target

Use a second score $D=22t-35Q_t$. Call a reverse word strict if
**every** nonempty reverse prefix has $D>0$. Equivalently the
endpoint is the first maximum of D in physical order. Keep the
empty word. If $F_w(x)=A_w x+\beta_w$ is the physical affine
map, every strict word satisfies
$$
        A_w\le e^{-\gamma n},\qquad
        0\le\beta_w\le C_0=\frac{1}{2(1-e^{-\gamma})}<200,\qquad
        \gamma=\log2-\tfrac{22}{35}\log3>0.0025 .
$$
Indeed the intercept is a sum of half the preceding reverse
partial products at reverse ones. The numerical inequalities follow
by the logarithm series, or from $3^{22}/2^{35}<(399/400)^{35}$.

Let g be a bounded Lipschitz function on $[0,C_0]$ with both norms
at most one, with any fixed larger bound allowed by scaling.
For a ternary endpoint z define
$$
 B_z(k,n;g)=
     \sum_{\substack{w\ \text{strict at }z\\ \tau_k=n}}
                           A_w g(\beta_w).
$$
Put $B_z(0,n;g)=g(0)1_{n=0}$. Define
$L_z(n,q;g)$ by using instead all strict words of length n and
grade q, without imposing a hit. All these coefficients are
locally constant in z. We prove that for a bounded linear
functional $\Lambda_z$ on these tests,
$$
 \begin{aligned}
 \lambda_z(g)&:=\Lambda_z(g)=
       \lim_{n\to\infty}\sum_q L_z(n,q;g),\\
 \left|\sum_n B_z(k,n;g)-\Lambda_z(g)\right|
                          &\ll_A (1+k)^{-A},                       \tag{4}\\
 \sum_n|B_z(k,n;g)-p_k(n)\Lambda_z(g)|&\ll (1+k)^{-1}.             \tag{5}
 \end{aligned}
$$
The constants are uniform in z. The trit version below also
retains a growing number of source digits.

At fixed k, keep the distance j to the target, starting at k.
Rule out any earlier hit, include the current first hit at
$j=0$ and remove hits before the next update. Write $V^k_n(j)$
for the resulting strict mass, including g. The grade at this
entry is $q=(n+k-j)/2$. Let P give each row $j\ge1$ weight
$1/2$ at its two neighbors and give row zero no entries. Define
$$
 E^k_0=V^k_0,\qquad E^k_n=V^k_n-V^k_{n-1}P.
$$
Similarly put
$$
 E^\infty_n(q)=
 L_z(n,q;g)-\tfrac12 L_z(n-1,q;g)-\tfrac12 L_z(n-1,q-1;g),
$$
using zero for impossible entries. For $k>n$, no hit has occurred,
so $E^k_n(j)=E^\infty_n(q)$ at matching indices. In both cases
$$
       \sum_n(1+n)^A\|E_n\|_1\ll_A1.                               \tag{6}
$$

Here is the argument including the boundary. For a nonempty
strict cell first use ordinary positive z. Put $R=1/A_w$ at its
specified length and grade. Sources lie in an interval of length
at most $C_0R+1$ in $[1,\infty)$ because
$x=(z-\beta_w)R$. Each source is counted once by forward
determinism. For a bounded mean-zero source residue test modulo
$3^b$, $b\le B\log(2+n)$, the cell sum against $A_w g(\beta_w)$
is $O_{A,B}((1+n)^{-A})$.

To prove this last assertion, first suppose $D\le n/1000$. In the
first $l=\lfloor n/1000\rfloor$ physical bits the score is
strictly below the final D, so the proportion of ones is at least
$0.59$ for large n. This costs $O(Re^{-cn}+2^l)$ sources by
the binary parity bijection on full periods and the binomial
tail. Since $R\ge e^{\gamma n}$, even the normalized unsigned
count is exponentially small. Otherwise let
$l=\lfloor n/44000\rfloor$. Every initial D through l is
strictly below the final D. Thus membership in the strict cell
depends on the true $T^l x$, the grade at l and the subsequent
tape. For $j>0$ the further restriction on the reverse walk is
exactly $\min_{0\le i\le n}U_i>-j$ in physical order.
Formula (3) of CATALAN covers that minimum through l and hence
the test. Apply it on each subinterval of length $\ge\sqrt R$,
using the trivial bound on shorter pieces. Partial summation
allows g since $\beta_w=z-x/R$ on the cell. For a first hit
at $j=0$ the physical condition is $U_i>0$ at all **positive**
dates. Strip the first physical bit, necessarily one. On the
rest the minimum including the initial zero must be nonnegative.
The odd inverse from u additionally needs $u\equiv2\bmod3$.
A mean-zero test $\psi(x)$ becomes
$1_{u\equiv2\bmod3}\psi((2u-1)/3)$ of mean zero modulo $3^{b+1}$,
defined by zero elsewhere. The remaining word is strict, and
the full final D is already prescribed and positive. Removing
the first bit changes the multiplier by a fixed factor and the
intercept by an additive constant at the given grade.
The preceding estimate therefore also covers $j=0$.
For $L_z$ use the same argument with no U restriction.

For (6), extend an old live cell by one reverse bit. An even
step has weight $1/2$. An odd step has weight $3/2$ and requires
the source trit 2. Replacing its indicator by $1/3$ costs the
signed estimate just proved. There is a further exponentially
small error from changing $\beta$ by at most half the previous
multiplier and using the Lipschitz bound. A forbidden extension
due to the D test can only be odd from an old score at most 13,
covered by the small-score unsigned estimate. The U killing has
already been included in P. There are at most $n+1$ nonzero
entries at date n. This proves (6), also for arbitrary trits
by taking positive integer representatives at sufficient depth.

## 2. The fair hitting-time comparison

Summing over the grade in the free recursion proves that
$\Lambda_z(g)=\sum_{n,q}E^\infty_n(q)$ exists with arbitrarily
small polynomial tails. In the killed recursion every unit of
mass inserted at j contributes exactly one unit to the sum of
future hits. Indeed a fair walk hits zero almost surely, by
stopping on $\{0,M\}$ and letting $M\to\infty$. More precisely
$$
 B_z(k,n;g)=\sum_{r\le n,j} E^k_r(j)p_j(n-r).
$$
This follows by iteration, including $p_0$ for a boundary insertion.
All summed expressions are justified by (6). The two sources
agree up to dates $r<k$ after the change of indices, giving (4).

For the clock error, the reflection formula up to the final
step gives (1). With p zero at negative times, one has for
$j\ge2$
$$
 \sum_n|p_j(n)-p_{j\pm1}(n-1)|\ll1/j .
$$
For the minus sign, shift n by one and put $a=j-1$.
On the support of $p_a(n)$ the ratio $p_{a+1}(n+1)/p_a(n)$
equals $(a+1)n/[a(n+a+2)]$. The absolute error is bounded in
expectation by $1/a+(a+2)\mathbb E(1/\tau_a)$. In fact
$\mathbb E(1/\tau_a)\le2/(a(a+2))$. To see this, write
$u=\mathbb E r^{\tau_1}$, $0<r<1$. A first step gives
$u=r(1+u^2)/2$ and $\mathbb E r^{\tau_a}=u^a$. Integrate
$u^a\,dr/r$ from 0 to 1, or
$u^{a-1}(1-u^2)\,du/(1+u^2)$ after substitution, and drop
the denominator. The plus sign follows from
$2p_j(n)=p_{j-1}(n-1)+p_{j+1}(n-1)$.

For $r\le k/2$ each reachable j at date r is obtained by r
unit changes starting at k, always at distance at least $k/2$
from zero. Thus $\|p_j(\cdot-r)-p_k\|_1\ll r/k$ there for
large k. The remaining terms are controlled by (6).
This proves (5). Applying the signed estimate of §1 directly
on the hit cells of dates $n\ge k$ gives, with
$B_z(k,n;g,r)$ restricted to $z_w\equiv r\bmod3^b$,
$$
 \boxed{\quad
   \sum_{n,r\bmod3^b}
     |B_z(k,n;g,r)-p_k(n)3^{-b}\Lambda_z(g)|
                 \ll_B(1+k)^{-1},\qquad b\le B\log(2+k).
 \quad}                                                            \tag{7}
$$
The polynomial number of residue tests is absorbed by increasing
the power in the signed bound. All constants in (4), (5), (7)
are uniform in z.

## 3. Removing the strict condition

Write $\Lambda(z)=\Lambda_z(1)$. This continuous function vanishes
on nonunits and is bounded below by an absolute positive constant
on units. For the vanishing, only pure halving words are available.
For the lower bound, Haar averaging assigns every length-n word
mass $2^{-n}$ by ternary legality, so the mean of $\Lambda$ equals
the probability that the fair D walk stays strictly positive
at all positive dates. This is positive. Its steps $22,-13$
have positive mean, so $\mathbb E e^{-\eta D_1}<1$ for small
positive $\eta$. A sufficiently long initial run of even steps
makes the sum of the subsequent failure probabilities less than
one by the exponential Markov bound. Some unit cylinder therefore
has a uniformly positive lower bound. From any unit z, $e-1$
even inverse steps followed by one odd inverse enter this cylinder
for some bounded $e\ge2$, by the primitive-root calculation in
CATALAN §4. This prefix is strict and allows any further strict
word. The event has multiplier $3\cdot2^{-e}$, giving the
uniform lower bound.

Let $\mathcal N(y)$ consist of legal words a at y whose physical
prefixes all satisfy $D\le0$, including the empty word.
For $a\ne\varnothing$,
$$
             h_a=2Q(a)-|a|\ge 9|a|/35>0 .
$$
Set $h_{\varnothing}=0$. Each physical path has a unique
cut at the **first maximum of D**, giving a strict initial piece
followed by $a\in\mathcal N(y)$. If the full word has $U_i>0$
on all positive physical dates and net k, the initial piece
first hits $k-h_a$ in reverse. Conversely all those choices work
because U on every nonempty prefix of a is positive. In particular
the case $h_a=k$ requires an empty initial piece. With
$B_z(k)=\sum_n B_z(k,n;1)$, the exact identity is
$$
          K^k1(y)=
          \sum_{\substack{a\in\mathcal N(y)\\ h_a\le k}}
                             A_a B_{y_a}(k-h_a).                     \tag{8}
$$
Here $B_z(0)=1$. For the unrestricted mass $W_n(y)$ of all
length-n words the same cut gives
$$
 W_n(y)=\sum_{\substack{a\in\mathcal N(y)\\|a|\le n}}
                          A_a\sum_q L_{y_a}(n-|a|,q;1).
$$

Let $J(y)=\sum_{a\in\mathcal N(y)} A_a$ and put
$H(y)=\sum_{a\in\mathcal N(y)} A_a\Lambda(y_a)$.
Then $H\le C J$ and $J\le C(1+H)$. To see the second inequality,
remove the first physical letter of any nonempty a, always a one.
The remaining word has every physical D at most 13. Cut that
word at its first D maximum, leaving a strict piece b of final
score at most 13 followed by a member c of $\mathcal N(y)$.
The target $y_c$ is a ternary unit, since the inverse path
from it includes a division by three. The sum of all possible
$A_b$ at this target is bounded absolutely by the small-score
estimate in §1, including the empty piece. The removed letter
costs $3/2$. Sum over c and use the lower bound for $\Lambda$
on units.

If $J<\infty$, dominated convergence in the two cut formulae
gives $K^k1(y), W_n(y)\to H(y)$. The sum of absolute successive
differences of each sequence $B_z(l)$ with zero at negative l
is bounded uniformly by (4). Thus (8) gives (2). If $J=\infty$,
finite truncations and positivity give both limits equal to
infinity. The mean of H is one. Indeed at any fixed length d,
the Haar integral of $\sum_{|a|=d,a\in\mathcal N(y)} A_a$
is bounded by the fair probability of $D_d\le0$, exponentially
small in d. This permits passage to the limit in the formula
for $W_n$, whose mean is one at every n. Each term defining
H is continuous on a clopen domain extended by zero, so H
is lower semicontinuous.

To identify the Syracuse cylinder densities $\rho_j$, stop the
unrestricted inverse word instead at the j-th odd letter.
It has weight $3^j2^{-n}$, exactly the normalized probability
of that first j-gap word on its one legal trit cylinder. For
the corresponding strict mass at fixed grade j the value is
$\frac12\sum_n L_z(n,j;1)$, since after the final reverse odd
one may append any number of even letters with total factor two.
This formula also assigns one at $j=0$. At fixed j the sum
converges by the binomial bound on word counts times $3^j2^{-n}$.
Summing the free source at grade j over n gives the difference
of these stopped strict masses at j and $j-1$ (the preceding
mass is zero at $j=0$). Hence they tend uniformly to $\Lambda(z)$.
For the cut of an unrestricted stopped word, a nonempty initial
physical piece still begins with one, and a nonempty a necessarily
begins with one as well. The same cut formula therefore holds
with $Q(a)\le j$ and the stopped strict mass at grade $j-Q(a)$.
This gives $\rho_j\to H$ by the same domination or finite
truncation.

For positive ordinary y, $J(y)<\infty$ directly. A source x of a
word in $\mathcal N(y)$ has multiplier at most $y/x$ by positivity.
If $y$ is nonperiodic such a source occurs at most once. If y is
periodic, all visits after the first use a geometric multiplier
with ratio $\Delta_y<1$, since a lap has positive intercept
and fixes a positive y. For a word with $x\ge y^2$, the length
is at least $\log_2(x/y)\ge\frac12\log_2 x$. On a dyadic octave
$[X,2X)$ the first $\lfloor\frac12\log_2 X\rfloor$ bits thus
have proportion of ones at least $22/35$ for sufficiently large
$X\ge y^2$. A parity count on complete periods gives
$O(X^{1-c})$ possibilities for some $c>0$, so the sum over
distinct sources of $1/x$ is finite. This proves the assertion.

## 4. Time, source digits and the canonical inverse

For each fixed a in (8), (7) gives the claimed trit and time law
with the translated clock $p_{k-h_a}(n-|a|)$. The shift estimate
from §2 replaces this by $p_k(n)$ at cost $O_a(1/k)$, as
$0\le h_a\le |a|$ and these integers have equal parity.
The choice $b\le B\log(2+k)$ still works after increasing B
for that fixed a. The omitted tail over a has sum norm at most
a constant times the omitted part of J, uniformly in k, by (4).
This proves (3). There is no unproved limit exchange between
two infinite families of words.

By Fatou, $K H(y)\le H(y)$. If $K H(y)<\infty$, the bound
$K^k1\ll1+H$ from (8) and the bounded mass $K1$ from CATALAN
justify passing to the limit in $K(K^k1)(y)$. Thus $K H=H$
everywhere, also in the extended sense. The canonical inverse
at a point of finite positive H chooses a first-passage word w
with probability $A_w H(y_w)/H(y)$.

To prove the weighted version of (3), approximate H from below by
a nonnegative function F of finitely many trits with
$\int(H-F)\,dm_3<\epsilon$. Such functions exist by lower
semicontinuity and compactness, or by finite sums followed by
taking cylinder infima. Refine b to include these fixed trits.
Formula (3) with F inserted follows by multiplication and summation.
The omitted mass on the true side tends to
$H(y)\int(H-F)\,dm_3$ since the total with H is exactly H(y).
The same error on the model side is immediate. Letting $\epsilon$
decrease proves the result.

This argument concerns one **fixed** starting endpoint of the
inverse walk. It leaves open a moving endpoint whose limiting
density is unbounded, exactly the difficulty for a forward
escaping path.

## Finite proof and checks

[FirstPassage.lean](FirstPassage.lean) proves the existence and
uniqueness of the simultaneous cut in (8), the equivalence of hit
tests before and after the cut, the linear length bound on a,
and the empty initial piece in the case of equality. Its words
are chronological. [check_levels.py](check_levels.py) compares
direct ordinary enumeration with the cut, retaining source,
date, level, cut date and exact weight. It also tests the two
identities used for the fair hit law. Neither covers the
asymptotic estimates in Lean. From this directory run

~~~sh
lean -DwarningAsError=true FirstPassage.lean
python -X utf8 -B check_levels.py
~~~
