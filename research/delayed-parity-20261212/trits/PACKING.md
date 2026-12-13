# How many dyadic outputs from arbitrary integer seeds?

**PROPOSED written theorem.** Take either affine letter
$F_e(z)=(3^e z+e)/2$ with no parity restriction and write $F_w$
for composition in chronological order. For a positive integer a let
$$
    U_n(a)=\{F_w(a): |w|=n\}\cap [1,4)
                     \cap \{u/2^n:u\text{ odd}\}.
$$
The first letter must disagree with the parity of a. Every
subsequent letter doubles the exact denominator. Uniformly in
the number m of seeds, as $n\to\infty$,
$$
 \boxed{\displaystyle
   \max_{a_1,\ldots,a_m\ge1}\Big|\bigcup_i U_n(a_i)\Big|
       \ \asymp\ 2^n\min\{1,m^{1/3}n^{-1/6}\}=:\mathcal N.}      \tag{1}
$$
Fix any bounded range of real w, put
$$
     H=n/2+w\sqrt n,\qquad M=\lfloor 2^n3^{-H}\rfloor ,
$$
and choose the seeds independently uniformly in $[M,2M)$.
The expected size in (1) has the same order, uniformly in
that range. In fact for $L\ge1$,
$$
 \Pr\big\{\big|\bigcup_i U_n(a_i)\big|<\mathcal N/L\big\}
                         \ll 1/L.                                \tag{2}
$$
Thus one seed can have order $2^n n^{-1/6}$ outputs, and
order $\sqrt n$ seeds suffice and are necessary for a positive
fraction of the grid. This is an extremal result. By
[PR 232, DYADIC_CORES](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYADIC_CORES.md)
the union over **all** seeds up to $\exp(o(n))$ has order
$2^n n^{-1/2}$. In the escaping case of
[PR 232, BRIDGES](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/BRIDGES.md)
the orbit selects its own large states. Our lower bound for
independent seeds gives no lower bound for that selection.

**Inputs.** For the deterministic upper bound we use
DYADIC_CORES (3), (6) and hence its cited class theorem.
For the lower bound we use [TAO (1)](../harmonic/TAO.md),
[PROGRESSIONS (1)](../local/PROGRESSIONS.md) and a refinement
of the one-sided method in [EDGE §1](../local/EDGE.md).
Write $T(2x)=x,\ T(2x+1)=3x+2$,
$Q_i$ for the grade (odd count) of i shortcuts,
$\pi_i(r)=2^{-i}\binom ir$ and
$\nu=\log2-(\log3)/2>0$.

## 1. Upper bound by grade deficit

The grid in (1) has $O(2^n)$ points. For $m\le\sqrt n$ set
$$
    D=\lceil(\sqrt n/m)^{2/3}\rceil,\qquad H_a=\log_3(2^n/a).
$$
For a word of grade q,
$F_w(a)=3^q2^{-n}a+B_w$ with $B_w=F_w(0)\ge0$, so we must have
$q<H_a+\log_3 4$. The grades $q>H_a-D$ therefore cost at most
$O(2^n m D/\sqrt n)=O(2^n/\sqrt D)$ words together.

Group the rest by $l\le H_a-q<2l$, for $l=D,2D,4D,\ldots$
up to $(\log_3 2)n$. Cut each word at $s=n-l$ letters.
At that date the part from a in the affine formula is
at most $2^l3^{-l}\le1$. For each grade q the fair-word
intercept $B_s$ of the prefix satisfies
$$
                 \mathbb E[\sqrt{B_s}\,1_{Q_n=q}]\ll n^{-1/2}.   \tag{3}
$$
Here and below $Q_n$ on a word counts its ones. Indeed expand
the intercept as a sum of contributions, one for each odd
letter of the prefix. A letter i places from the end of the
prefix contributes at most half the slope of the following i
letters. The square root of that slope has expectation
$\rho^i$, where $\rho=(1+\sqrt3)/(2\sqrt2)<1$. Given those
$i+1$ bits, the remaining $n-i-1$ bits supply the grade
constraint with probability $O((n-i)^{-1/2})$. Sum the
bounds using subadditivity, splitting at $i=n/2$.
Consequently the words with $B_s>e^{\epsilon l}$ at this l
cost at most $O(2^n m l e^{-\epsilon l/2}/\sqrt n)$ in all,
summable within the desired bound for every fixed $\epsilon>0$.

All the other prefix states, from **every** seed, are positive
dyadics below $2e^{\epsilon l}$ of exact denominator $2^{n-l}$.
The number of possible outputs from this common grid in l more
letters is
$$
                              O(2^n/\sqrt l)                     \tag{4}
$$
for $\epsilon$ sufficiently small. To see this, use a fixed
integer $H_0$ large enough that
$\rho_0=(1+\sqrt{3+1/H_0})/(2\sqrt2)<1$. If the state enters
$[0,H_0)$ at or before date $\lfloor l/2\rfloor$ after the cut,
the final value is in $\bigcup_{l/2\le j\le l}K_{n,j}(H_0)$
in DYADIC_CORES. This union has bound (4) on the entire line
by (3), (6) there. The other paths from any one state have
fair probability $O(e^{\epsilon l/2}\rho_0^{\lfloor l/2\rfloor})$
by contraction of the square root while above $H_0$.
There are $O(2^{n-l}e^{\epsilon l})$ states to test with
$2^l$ words each, giving an exponentially small remainder
relative to $2^n$. This proves (4). Summing geometrically in l
proves the upper bound in (1).

## 2. A relative one-sided grade estimate

Let $Z$ be any binary integer and a uniform in an interval
of M consecutive integers. Put $p_{s,r}(Z)=\Pr_a(Q_s(Z+a)=r)$.
Suppose $K\ge1$ and
$$
                       \log(M3^r2^{-s})\ge K.
$$
Then uniformly, for every $A>0$,
$$
 \begin{split}
       p_{s,r}(Z)&\ge\pi_s(r)-C_A K^{-A}/\sqrt{s+1},\\
       \mathbb E_Z |p_{s,r}(Z)-\pi_s(r)|
                       &\ll_A K^{-A}/\sqrt{s+1}                   \tag{5}
 \end{split}
$$
where the second assertion uses Haar Z. The factor
$1/\sqrt{s+1}$ allows $K$ to grow arbitrarily slowly.

Use the fair interval recursion of EDGE §1. We give details of
the change in the stopping rule. Match Z by a sufficiently large
ordinary representative modulo $2^s$ and start with a half-open
interval of width M. At a prefix of length i and grade b the
real affine image has width $W=M3^b2^{-i}$. Use its integer
points with equal probabilities. With $t=s-i$ letters remaining,
stop if $\log W<K/2+\nu t/2$. Otherwise a step may be replaced
by a fair choice between the two affine image intervals with
uniform integer laws for testing the remaining grade, with
absolute error $O_B((K+t)^{-B})$ for every B. Indeed the
even branch is exact up to rounding. The odd branch prescribes
class 2 modulo 3 on its image. Drop the class by TAO (1) if
$t-1$ is at least a quarter of the binary logarithm of the
image integer count. At shorter times use the period
$2^{t-1}$ of the remaining grade and coprimality to three,
giving error $O(2^{t-1}/W)$. The rounding cost is $O(1/W)$.
It suffices to prove (5) for K larger than an absolute constant,
as the lower bound for bounded K follows by nonnegativity.

Replace remaining probabilities at stops by zero for a lower
bound. Errors are needed only at prefixes capable of reaching
grade r. Their total fair probability at length i is at most
$C(t+1)/\sqrt{i+1}$ by the binomial maximum. Sum the local
errors over t with $B>A+4$, using
$\sqrt{(s+1)/(i+1)}\le\sqrt{t+1}$. Finally, a stopped path
reaching the target needs a suffix of length t whose log slope
is at least $K/2-\nu t/2$. Since the log increments have
mean $-\nu$, this costs $O(e^{-c(K+t)})$ under the fair law
by a small positive exponential moment. For each fixed suffix
the required prefix grade costs another $O(1/\sqrt{i+1})$.
Sum over t to obtain the first bound in (5). The parity
bijection gives $\mathbb E_Z p_{s,r}=\pi_s(r)$, hence the
second bound.

## 3. A band of usable representations

For the lower bound take $m\le\lfloor\sqrt n/D_0^{3/2}\rfloor$
for a sufficiently large fixed $D_0$, and D as before. Larger m
can be thinned to this range, changing $\mathcal N$ by at most
a constant factor. Use
$$
 \begin{split}
          l&=40D,\quad s=n-l,\quad I=[H-2D,H-D],\\
          I'&=\{r:H-3D\le r+l/2\le H\}.
 \end{split}
$$
Thus $D_0\le D\le 2n^{1/3}$ and $\log(M3^r2^{-s})\ge D$
for all $r\in I'$ when n is large.

For each $a\in[M,2M)$ retain words giving the required outputs
of exact denominator, with $Q_n\in I,\ Q_s\in I'$. They have
fair probability $\gg D/\sqrt n$. In fact at each grade in I
require the first bit to disagree with a and the last J bits
to be zero except for the last two ones, for a large fixed J.
Together with the specified grade this costs probability
$\asymp_J1/\sqrt n$ by the central binomial estimates.
The conditional square-root moment of $B_{n-J}$ is bounded
independently of J for all sufficiently large n depending on J.
Indeed apply the calculation in (3) to the first $n-J$ letters
at the adjusted grade, dividing by the probability of that
grade with prescribed first bit, $\gg1/\sqrt n$ with constant
uniform for bounded w. Now
$$
       F_w(a)=3^{Q_n}2^{-n}a+\tfrac54+9\,2^{-J} B_{n-J},
                  \qquad 3^{Q_n}2^{-n}a\le 2\cdot3^{-D}.
$$
Choosing J large gives the desired real interval with
conditional probability at least a half. The extra prefix
restriction loses at most $O(e^{-cD}D/\sqrt n)$ since failure
requires the last l bits to deviate in count by more than D,
and the first s bits still have to supply the grade.
Choose $D_0$ large after J.

Identify the word with the parity word from binary Haar X.
Make a further cut by requiring
$$
                 p_{s,Q_s(X)}(X-a)\le 8/\sqrt n ,                \tag{6}
$$
using $[M,2M)$ in (5). This is a condition on the seed and
prefix alone. Averaged over a, the loss in word probability is
$\ll_A D^{-A}D/\sqrt n$ for every A. Indeed $Z=X-a$ is Haar
independent of a. For each $r\in I'$ the loss is bounded by
$\mathbb E_Z[p_{s,r}1_{p_{s,r}>8/\sqrt n}]$, bounded by
twice the sum norm in (5) since $\pi_s(r)\le 4/\sqrt n$.

Consequently except with probability $O_B(n^{-B})$ for every
B the seeds together supply at least $c2^n mD/\sqrt n$
retained representations. For $m\le n^{1/4}$ use Markov on
the total loss with $D\ge n^{1/6}$. For larger m use Hoeffding
on the independent losses per seed, each bounded by
$CD/\sqrt n$, taking $D_0$ large enough that the mean loss is
at most half the available margin.
## 4. Coincidences of the representations

Let E count ordered pairs of retained representations at the
same output, including the diagonal. We claim
$$
                        \mathbb E E\ll 2^n mD/\sqrt n.           \tag{7}
$$
At fixed seed and grade each output has at most one representing
word, since the affine intercept specifies the input residue
modulo $2^n$ by the parity bijection. Orient the pair of grades
as $q,q-h$ with $0\le h\le D$, multiplying the bound by two.
Given seeds $a,b$ and X producing the first word, the only
possible other word comes from
$$
                         Y=3^h(X-a)+b .                         \tag{8}
$$
Indeed equality of outputs implies that substituting Y into
the other word gives $T^n X$, integral at two. A word with
integral result at two must be the parity word, by the exact
denominator rule. Conversely grades differing by h and
$T^nY=T^nX$ imply equality. For the upper estimate we may
drop the latter condition.

Conditional on the seeds and the first s binary digits of X,
the remaining digits of each arm are marginally fresh, as
the multiplier in (8) is odd. Thus with $r_1=Q_s(X)$,
$r_2=Q_s(Y)$ the required final difference h has probability
at most
$$
                  C\exp(-c(r_1-r_2-h)^2/l)                      \tag{9}
$$
by Hoeffding on the final l letters of each arm. Their
independence is unnecessary. If the joint probability at every
$r_1,r_2\in I'$ is $O(1/n)$ with the cuts (6), summing (9)
costs $O(D^{3/2}/n)$ for each h and hence
$O(D^{5/2}/n)$ per ordered seed pair, in units of $2^n$.

For distinct seed **indices**, condition on $Z=X-a$. The
seeds are independent of Z and each other, and $Y=3^h Z+b$.
The two cuts (6) give exactly the joint upper estimate just
used. Thus these pairs cost $O(m^2 D^{5/2}/n)$ in those
units, within (7).

For a single seed $b=a$ the case $h=0$ is diagonal. For
$h\ge1$ set $3^h-1=2^e U$ with U odd, so $e=O(\log(2h))$
by factoring repeated differences of squares. Given X, the
values of Y from (8) as a varies agree with X modulo $2^e$.
Writing $d=Q_e(X)$, the states $T^eY$ form a progression
of M terms of odd step $J=3^d U$ in an interval of length
$M J$. Use representatives of X sufficiently large to make
this interval positive. By PROGRESSIONS (1), testing grade
$r_2-d$ at horizon $s-e$ we may replace the progression by
the entire interval with error $O_A(n^{-A})$ for all A.
Indeed $\log J=O(D)$, $\log(MJ)=\nu n+O(\sqrt n)$ and
$s-e=n-O(D)$, meeting its hypotheses. The terminal width is
$$
   M J 3^{r_2-d}2^{-(s-e)}
                     =M(3^h-1)3^{r_2}2^{-s}\ge\exp(D)
$$
and by (5) the conditional probability of $Q_s(Y)=r_2$ given X
is at least
$$
              \pi_{s-e}(r_2-d)-O_A(D^{-A}/\sqrt n).
$$
Its average given X modulo $2^e$ is exactly that binomial
mass, since (8) is an odd affine substitution fixing that
residue for every a. Thus the average **positive** surplus
above the binomial is $O_A(D^{-A}/\sqrt n)$. Multiplying by
$1_{Q_s(X)=r_1}$ and averaging gives a joint upper bound
$C/n$ plus nonnegative errors whose **sum over $r_1$** is
$O_A(D^{-A}/\sqrt n)$ for each $r_2$. We dropped both
cuts (6) for this estimate. Using (9) on the main term
and summing the errors over $r_2$ and h gives an extra
$O_A(D^{2-A}/\sqrt n)$ per seed, acceptable in (7).

Finally $\mathcal N\asymp 2^n mD/\sqrt n$ in our range.
Cauchy–Schwarz bounds the union from below by the square
of the representation count divided by E. Apply (7) and
Markov together with §3 to get (2) for $L\le n^2$. For
larger L every seed has at least
$c2^n D/\sqrt n$ words **before** (6) and each output has
multiplicity at most $D+1$ at that seed. This supplies
$\gg 2^n/\sqrt n$ points and (2) is automatic for $L>n^2$.
Taking L a sufficiently large constant proves the expected
lower bound and completes (1).
