# Computing strict record masses by random branching

**Explore · PROPOSED, source-qualified.** This uses the strict
record estimates of [Flux][flux] and gives a randomized
algorithm for the centered mean of [Centering](Centering.md).
The original sum has exponentially many launches. The
algorithm estimates it in polynomial time, with absolute
error $o(1)$ in probability. No effective rate in Centering
(6) is claimed. The argument does not settle boundedness
of the sequence.

## 1. Incoming mass

Use the notation of Centering. We first approximate
$yH_t(y)$ for $y>2$ from a tree grown backwards. This
works uniformly with additive error $t^{-B}$ for any fixed
$B>0$, except with probability $t^{-B}$, in time polynomial
in $t+\log y$ for large $t$. Write $K=t^A$ with sufficiently
large fixed integer $A$ depending on $B$.

From a particle $v$ consider each positive predecessor
$u$, namely $2v$ and also $(2v-1)/3$ when integral.
Independently produce $\lfloor v/u\rfloor$ children
at $u$ plus a Bernoulli variable with mean the fractional
part of $v/u$. There are at most three children. Start
at $y$. Discard a proposed child if the new path to $y$
does not end at a strict record. Also discard if **any**
segment of this path has final value greater than $K$
times its initial value. Keep the entire path for these
tests. Prefixing a step cannot repair either defect.

By telescoping the expected number of particles on any
allowed path from $x$ to $y$ is $y/x$. Without the
expansion restriction the mean population at depth $i$
is exactly $yH_i(y)\ll1$, since every suffix of a strict
record is strict at its end.

## 2. Bias

For the first strict crossing $S(w)=T^{\sigma(w)}w$ of
Flux §1 there is an absolute $a>0$ with
$$
       \sum_{S(w)=v,\ \sigma(w)=r}\frac v w
                     \ll e^{-ar}\qquad (v>2,\ r\ge1).             \tag{1}
$$
Indeed the first-crossing score satisfies
$0<11r-20Q_r\le11$, so at most one grade $q=Q_r$ is
possible. For $R=2^r/3^q\ge 2^{\lambda r}$,
$\lambda=1-(11/20)\log_2 3>0$, Flux (6) locates $w$ in
an interval of length $O(R)$ with $w\gg Rv$. In the
first $h=\lfloor\lambda r/2\rfloor$ steps the grade is
at least $11h/20$. The parity bijection on complete
periods of length $2^h$ gives at most
$O(R e^{-h/200}+2^h)$ possibilities by the fair binomial
tail. This proves (1), for example with
$a=\lambda/500$.

Split a full strict record path at all intervening
records. Each complete segment decreases by Flux (5),
and each individual step increases by a factor at most
two. Thus a violation of the expansion restriction forces
at least one inter-record gap $r>(\log_2 K)/2$ by
removing the complete record segments from the ratio.
For a gap starting at date $i$ the total discarded
weight, summed over the value $v$ at the end of the gap,
is at most
$$
 y\sum_{v\to y}\sum_{S(w)=v,\ \sigma(w)=r} H_i(w)
   \ll e^{-ar}\,yH_{t-i-r}(y)\ll e^{-ar}.
$$
Here $v\to y$ denotes incoming strict records of length
$t-i-r$, including length zero. Each possible path
decomposes uniquely once the two dates are specified.
Summing over $i,r$ gives bias $O(t e^{-a(\log_2 K)/2})$.
In particular $A$ can make this $o(t^{-B})$.

## 3. Second moment and cost

From any retained particle at $v$, condition on its
ancestry. The expected number of descendants a further
$s\le t$ inverse steps away is bounded by a polynomial
$U(t,K)$ uniformly in the ancestry and $v$. In fact
sum $v/x$ over the corresponding starts $x$. If
$v\le 2tK$ use all $1\le x\le 2^s v$, at cost
$O(v(1+t+\log v))$. Otherwise every intermediate
value is at least $v/K$. At fixed grade $q$ put
$R=2^s/3^q$. The ordinary product formula gives
$$
     1\le Rv/x\le\exp(sK/(3v)).
$$
Thus $x\gg Rv$ and $Rv-x\le RtK/3$. Also
$R\ge1/K$ by $Rv\ge x\ge v/K$. The grade contributes
$O((1+RtK)/R)=O((1+t)K)$, with at most $t+1$ grades.
For instance we may take $U=C(1+t+K)^4$.

For the population $N_t$ count ordered pairs of distinct
final particles by their last common ancestor. From each
ancestor there are at most six ordered pairs of different
children. Conditional on the paths through those children
their subtrees are independent, with expected final sizes
at most $U$. As each generation has expected size $O(1)$,
$$
                     \mathbb E N_t^2\ll 1+tU^2.
$$
A terminal observable bounded in absolute value by $t^d$
can likewise be summed over the particles, paying factors
$t^d,t^{2d}$ on bias and second moment. For this extension
choose $A$ large enough for the increased bias.

Average independent runs in a sufficiently large polynomial
number by Chebyshev's inequality. The expected number
of particles per run through depth $t$ is $O(1+t)$.
Tests and rational coin sampling use polynomial expected
bit cost per particle. Indeed the integers have
$O(t+\log y)$ bits, and rejection from a binary interval
for a uniform residue needs fewer than two attempts
in expectation. Cap the aggregate work at a sufficiently
large polynomial by Markov's inequality, counting an
overrun as failure. Choosing the exponents with slack
gives the assertion of §1, including the extension.

## 4. Consequences for ordinary clocks

For any fixed $B>0$, estimate the two positive statistics
$M(n),F(n)$ of Centering §2 to absolute error at most
$n^{-B}$ except with probability at most $n^{-B}$ for
large $n$. Use these steps.

1. Scan $2<y\le n^C$ with fixed $C$ sufficiently large.
   By Flux (3) the omitted mass even with the factor $n$
   is $o(n^{-B})$. Determine terminal membership by
   checking for a strict record above 2 after date zero
   through $C_0(1+\lfloor\log_2 y\rfloor)$, where
   $C_0>1/\log_2(1/\kappa)$ in Flux (5). No later
   record above 2 can exist. Test the first visit to 1
   through $n$ on the retained list.
2. Use §§1–3 at depth $t=n$ to estimate $yH_t(y)$
   with error and failure probability at most
   $n^{-B-C-4}$. By Flux §1 the difference between
   $yH_t(y)$ and $yH(y)$ is smaller than every fixed
   power of $1/n$ uniformly.
3. Divide by $y$ and sum with the prescribed multipliers,
   using the union bound. These tests all have polynomial
   bit cost, including sums rounded with enough guard bits.

The same procedure through $2n$ computes the main term
of Centering (6) to this accuracy for its explicit cap.
To compute the constant $C_*$ up to $o(1)$, keep only
terminals hitting by $n$, using $V_y=\gamma^2 H(y)/(4\mu^2)$
and replacing $D_y$ by $\langle d\rangle_{n,y}$ with
the notation of Centering (7). This replacement and the
finite cutoffs together cost $o(1)$ by dominated convergence
in that estimate. Here $y\le n^C$ and $x\le2^n y$ so
$|d|\ll_C n$. Use the bounded observable extension of §3
with extra polynomial accuracy. All logarithms required
to inverse polynomial precision are computable in polynomial
time by binary scaling and a convergent series on $[1,2]$.
Taking $B\ge3$ and applying Centering (6) proves the
randomized approximation to $L_n$.

Alternatively enumerate the full inverse trees deterministically
at depth $\lceil n^\epsilon\rceil$ for any fixed positive
rational $\epsilon$ in place of the depth $n$ used for the
incoming weights and moments. The same proofs apply since
the convergence of $yH_t(y)$ beats every fixed inverse power
of $t$, and the first centered moment still converges pointwise
with the same domination. This gives deterministic
$2^{O_\epsilon(n^\epsilon)}$ bit cost. Neither construction gives
a certified bound at a particular finite date without
quantifying the asymptotic inputs.


For $L_n$ alone, direct randomized sampling with launch
weights proportional to $1/x$ also works, by the bounded
cap. For instance draw an octave uniformly among $n$
octaves and then a uniform integer $x$ in the chosen
octave, correcting by the ratio of its lower endpoint
to $x$. A further result of §§1–3 is uniform
control at **specified endpoints**, where sampling
positive launches directly can be expensive. In particular
$yH(y)$ on units is bounded below by a fixed positive
constant. Thus §1 with the uniform convergence of Flux
gives relative error $t^{-B}$ there too, using slack
in the power, even for very large $y$.

## 5. Counting and sampling first visits at a prescribed grade

Fix $b>0$ prime to three and constants $B,D>0$. Consider
the finite row
$$
   \mathcal A_{m,j}=\{x\ge1:\tau_b(x)=m,\ Q_m(x)=j\},
   \qquad |j-m/2|\le D\sqrt m,\qquad R=2^m/3^j .
$$
For all sufficiently large $m$ there is a randomized
polynomial bit cost algorithm estimating its size to
relative error $m^{-B}$ except with probability at most
$m^{-B}$. There is also a polynomial cost sampler with
total variation distance at most $m^{-B}$ from the
uniform law on the row, counting failure as an extra
symbol. These are asymptotic claims with constants
depending on $b,B,D$.

First observe
$$
                |\mathcal A_{m,j}|/R\gg_{b,D} m^{-1/2}.           \tag{2}
$$
Use cutoff $L\ge\max(2,b)$ satisfying Flux (4). The
preceding estimates on records ending above $L$ still
apply. Choose the least $r$ with $y=2^r b>L$. Then $y$
is a unit terminal, its first visit to $b$ takes $r$
even steps, and any incoming strict record to $y$ at
date $m-r$ and grade $j$ produces a member of the row.
The sum of $1/x$ on these incoming records is
$\gg_{b,D} m^{-1/2}$.

Indeed unroll the grade recurrence of Flux (7) as in
Centering §3. With $h=m-r$, an insertion at any fixed
time $i$ is smoothed by $h-i$ fair bits. By the binomial
local limit theorem each fixed inserted atom contributes
its mass times
$\sqrt{2/(\pi h)}\exp(-2(j-h/2)^2/h)+o(h^{-1/2})$
uniformly in the specified range, with the atom's mass
also multiplying the error. Insertions through $h/2$
are dominated after multiplication by $\sqrt h$ by
a constant times their summable total variation. Later
ones are negligible by the superpolynomial decay.
The resulting coefficient is $H(y)>0$. Each such $x$
has $x/R\gg_b1$ by Flux (6), proving (2).


Now sample uniformly from $[1,\lfloor Rb\rfloor]$ in
the integers. Every member of the row is in this range
by the ordinary product formula. Its test is exact and
costs polynomial time by simple forward iteration.
By (2) the acceptance probability is $\gg_{b,D} m^{-1/2}$.
Repeat independently, stopping after a sufficiently
large polynomial number of trials. The first accepted
launch is exactly uniform conditional on acceptance.
The empirical acceptance frequency times $\lfloor Rb\rfloor$
gives the count estimate by Chebyshev's inequality, again
with sufficiently many trials.

### A direct alternative for strict records

Even when the prescribed endpoint $y>2$ is arbitrarily
large, we can sample **strict records** at central grades
for a unit $y$ in time polynomial in $m+\log y$.
The same relative counting and total variation errors
apply, uniformly in these units. The local limit argument
above applies with $h=m$ and $yH_m$ in place of the
incoming weight, uniformly by Flux (7). Its coefficient
$yH(y)$ is bounded below on units. By Flux (6) all
launches satisfy
$$
          \max\{c_0 Ry,R(y-C_0)\}\le x\le Ry
$$
for fixed explicit positive constants, by bounding the
finite geometric sum of reciprocal states. One may
take $C_0=100$ and $c_0=2^{-100}$ at cutoff 2 by Flux
(5)–(6), since $\kappa=(10/3)^{11/20}/2<0.98$.
Thus there are $\gg_D R/\sqrt m$ launches at the grade
in an interval with $O(R)$ integers. Use the same
uniform proposal restricted to this interval.

In fact this gives a short alternative to §§1–3 even
away from central grades for **additive** error. Loop
over the $O(m)$ grades with $11m-20j>0$, so $R\ge1$.
On each proposal return zero for a failed record or
grade test. Otherwise return the interval cardinality
times $y/x$. The latter is uniformly bounded since
$x\ge c_0 Ry$. Sum these unbiased estimates and average
independent repetitions. This attains the same additive
guarantee as §1 with no tree. In all these direct
algorithms one can limit the work for unbiased uniform
integer draws by a polynomial and charge any excess
to the allowed failure probability. Thus the branching
construction gives a second method that shares prefixes
of inverse paths across different depths. Polynomial
sampling of a single row does not require it.

## 6. Finite checks

[check_branching.py](check_branching.py) compares exact inverse
trees with the direct interval proposals at six endpoints,
including two above $3^{45}$, at depths 7 and 10. All
142 strict records agree. An illustrative cutoff $K=2$
would discard 38, each with the required gap from §2.
These finite checks give no asymptotic error estimate.

[flux]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/FLUX.md
