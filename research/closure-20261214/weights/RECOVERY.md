# Recovering a whole biased word from its intercept

**PROPOSED written theorem.** Observe the integer part and $M$
binary places of the real intercept, and $K$ low trits of the
ternary intercept of the same iid word. We give the optimal
success probability for recovering the **entire initial word**
of prescribed length, with a uniform error tending to zero.
In particular at $p=1/3$ the leading answer is the probability
of fitting between two binomial cutoffs. We also give the full
transition on almost every individual trit fibre and on almost every real fibre.

Use [SINGULAR](SINGULAR.md) and [PACKETS](PACKETS.md) including
the Subspace Theorem input of the latter. The statement on
individual fibres additionally uses [PR 237, TILTED][tilt] for
trits and [PR 232, REAL_TILT][real] for the real coordinate,
with their analytical inputs. Neither statement assumes
termination or a pointwise bound at ordinary trit targets.

## 1. Statements

Use bits $X_i$ that are independent Bernoulli-$p$, with
$0<p<1/\gamma$, $p\ne1/2$, $\gamma=\log_2 3$. Write
$$
 \begin{gathered}
 Q_n=\sum_{i=1}^n X_i,\quad S_n=n-\gamma Q_n,\quad
 B=\sum_{i\ge1}X_i3^{Q_{i-1}}2^{-i}\in\mathbb R\times\mathbb Z_3,
 \quad (Y,Z)=(B_\infty,B_3),\\
 h=H_2(p),\quad u=1-\gamma p,\quad r=\gamma p.
 \end{gathered}
$$
Let $P_n(M,K)$ be the optimal probability of identifying
$X_1,\ldots,X_n$ given
$$
                     (\lfloor 2^M Y\rfloor,\ Z\bmod3^K).
$$
The nonnegative integers $M,K$ may also be infinite, meaning
that the respective coordinate is given exactly. Optimal means
using a most probable word conditional on the observations,
breaking any ties in a fixed order.

**Both finite or arbitrary.** If $h>\max(u,r)$ then
$$
         \boxed{\displaystyle
           P_n(M,K)=\Pr(S_n\le M,\ Q_n\le K)+o(1)}                 \tag{1}
$$
uniformly over all the choices. This range includes $p=1/3$.
In particular for $M=un+x\sqrt n+o(\sqrt n)$ and
$K=pn+y\sqrt n+o(\sqrt n)$ the limit is
$$
 \left[\Phi\left(\frac{y}{\sqrt{p(1-p)}}\right)-
        \Phi\left(\frac{-x}{\gamma\sqrt{p(1-p)}}\right)\right]_+ .
$$
Here $\Phi$ is the standard normal distribution function.
The lower estimate in (1) holds without the condition on $h$.
If $h>r$ alone one has (1) at $K=\infty$, and if $h>u$ alone
one has (1) at $M=\infty$.

**Individual coordinates.** Write $P^Z_{n,z}(M)$ for the
optimal success probability under the conditional law given
$Z=z$, observing $M$ binary places of $Y$ and the integer part.
Write $P^Y_{n,y}(K)$ analogously given $Y=y$ and observing
$K$ trits. For each $\epsilon>0$ the following hold at almost
every value under the respective coordinate law:
$$
 \boxed{\begin{aligned}
   h>r:\quad&\sup_M|P^Z_{n,z}(M)-\Pr(S_n\le M)|
                            \ll_{z,\epsilon} n^{-1/2+\epsilon},\\
   h>u:\quad&\sup_K|P^Y_{n,y}(K)-\Pr(Q_n\le K)|
                            \ll_{y,\epsilon} n^{-1/2+\epsilon}.
 \end{aligned}}                                                   \tag{2}
$$
The probabilities on the right use an ordinary binomial count
of bias $p$, independently of the specified coordinate.
In particular the first gives the limit
$\Phi(x/(\gamma\sqrt{p(1-p)}))$ at
$M=un+x\sqrt n+o(\sqrt n)$. These are almost-everywhere
assertions with no conclusion for a prescribed exceptional
address or a specified ordinary integer. With both analytical
inputs of (2), the error in (1) in the two-sided range is
$O_\epsilon(n^{-1/2+\epsilon})$.

## 2. Separation of shifted tails

We use two consequences of the preceding notes. The first is a
uniformity detail of SINGULAR.

**Small shift.** For some constants $\delta,c>0$, take any
$L$ large and
$$
           F(z)=3^d z+C,\quad |d|\le\delta L,\qquad
              d\in\mathbb Z,\quad C\in\mathbb Z[1/3],\qquad
              F\ne\mathrm{id}.
$$
For every joint measure on two streams dominated marginally by
the original bit law, the mass on which the intercepts differ
after this change by at most $2^{-L}$ in the real coordinate
and agree to $L$ trits is $O(e^{-cL})$, uniformly in these maps.

Here are the checks in that proof. The prefix lengths there
are zero and the integer $M$ clearing denominators away from
three is one, also for the inverse. No bound on the real size
of $C$ is needed. In the notation of SINGULAR use
$n_*=\lfloor L/3\rfloor$ in place of n. The errors in its (5),
in either orientation, have real magnitude at most
$2^{n_*-L}3^{|d|}$ and trit valuation at least $L-n_*-|d|$,
so are adequate for $|d|\ll L$ with sufficiently small constant.
Its candidate count has the same bound with $|k|=|d|$ and
$a=1$. The fixed block sizes, real tests and probability costs
in §§5–6 of SINGULAR are independent of $d$ because $a=M=1$.
Take $|d|\le\eta n_*$ for the small $\eta$ there, to keep the
scan within $2n_*$ as in §6.2 (decrease $\eta$ if necessary).
Finally take $\delta$ small enough to absorb the factor
$e^{\lambda |d|}$ in (8) of that proof. These choices give
the assertion.

**Large shift.** Let $d$ be a large positive integer.
For any $A>0$ there is $C_A$ such that, for
$L\ge C_A\log(2+d)$, the same joint measure assigns mass
$O_A(d^{-A})$ to
$$
  |Y_1-3^d Y_2-j|\le2^{-L},\qquad
  v_3(Z_1-3^d Z_2-j)\ge L \quad\text{for some }j\in\mathbb Z .     \tag{3}
$$
The subscripts here distinguish the two streams. In particular
there is no payment per possible integer $j$.

To prove this, use the circle coordinate
$V_z(B)=-zY+\{zZ\}_3$ modulo one from PACKETS §5.
Take $l=\lceil C\log_2(2+d)\rceil$ with $C$ to be chosen.
Use a small fixed $\epsilon>0$,
$s=\lfloor(p-\epsilon)l\rfloor$ and
$H=\lfloor2^{(1-(2\gamma+2)\epsilon)l}\rfloor$.
As in that section, there is a nonnegative polynomial $F$
of degree at most $H$, with mean at most $2^{-c_1 l}$ and
Fourier coefficient sum at most $2^{O(l)}$, satisfying
$$
   F(x)\ge1/2 \quad\text{for }\|x-V_{3^{-s}}(B_1)\|\le1/(10H)
$$
except on a set of first-stream probability $O(2^{-c_2 l})$.
In detail, use centers from prefixes of $l$ bits with count
within $\epsilon l$ of $p l$ and sum the normalized squared
Dirichlet kernels of PACKETS. The extra tail condition
$Y(\text{suffix})\le2^{\epsilon l}$ costs exponentially little
by a positive moment of $Y$, and the prefix approximation
error is $o(1/H)$. The strict gain $c_1>0$ uses $h<1$.

On (3), $V_{3^{d-s}}(B_2)$ is within $2^{-L}$ of that first
coordinate if $L\ge s$, because the integer translation cancels
between its real and trit parts. Enlarge $C_A$ so that this is
within $1/(10H)$. Under the second marginal the expectation
of this nonnegative polynomial is at most
$$
                     2^{-c_1 l}+O_{A'}(2^{O(l)}d^{-A'})
$$
for arbitrary $A'>0$, by (5) of PACKETS applied to the limiting
transform. The nonzero integer frequencies have log size
$O(l)$, so the shift $d-s$ dominates this size, also after
removing powers of three. Choose $C$ sufficiently large in
terms of $A$ and then $A'$ sufficiently large. This proves
the large shift estimate.

## 3. Decoding all prefixes inside the two budgets

Fix $0<\alpha<1/2$ and set $b=\lceil n^\alpha\rceil$.
Call a word safe if
$$
                         S_n\le M-b,\qquad Q_n\le K-b .           \tag{4}
$$
An absent restriction is automatic when the corresponding
coordinate is given exactly. There is a decoder whose probability
of being wrong **and safe** is $O_A(n^{-A})$ for every $A$,
uniformly in $M,K$. For this assertion no comparison of $h$
with $u,r$ is needed.

Indeed take any coupling with both bit marginals dominated by
the original law, on which the two observations agree and
both prefixes are safe. Write the prefix counts as $q_1,q_2$,
and order the pair so $d=q_2-q_1\ge0$. Expand the prefix maps
of SINGULAR to see that the two **tails** after $n$ letters
satisfy
$$
    |Y_1'-3^d Y_2'-C|\le2^{-b},\qquad
        v_3(Z_1'-3^d Z_2'-C)\ge d+b ,
         \qquad C=(D_2-D_1)/3^{q_1},                             \tag{5}
$$
where $D_i$ are the prefix numerators and primes denote tail
intercepts. The real bound uses the smaller count, the trit
bound the larger. In particular $C$ is integral at three, so
is an ordinary integer. The tail marginals still satisfy the
domination hypothesis, treating the two orders separately.

For $0\le d\le\delta b$ from §2, discard real tail values above
$2^{\epsilon b}$ for arbitrarily small fixed $\epsilon>0$.
This costs $O(e^{-c_\epsilon b})$. Now there are at most
$O(3^{\delta b}2^{\epsilon b})$ possible integers $C$ by the
real inequality. Shrink $\delta$ and $\epsilon$ so the small
shift estimate is summable over these integers and the indicated
$d$. The only surviving case is $d=C=0$, forcing identical
prefixes by equality of the grades and numerators. For
$\delta b<d\le n$ sum the large shift estimate, possible for
every fixed power since $b\gg \log n$. This proves that the
mass of disagreement is $O_A(n^{-A})$ for any such coupling.

To pass to a decoder, given the observation condition the stream
also on being safe, and take a most probable prefix under that
law if the conditioning has positive probability. Two independent
draws of the stream under this conditioning, mixed over observations
with their original safe masses, give a coupling of the above
type. For a probability vector $\pi$ the error $1-\max\pi_i$
is at most $1-\sum_i\pi_i^2$, the chance of disagreement.
This proves the assertion. In particular the lower bound of
(1) follows by the $O(n^{-1/2})$ binomial atom bound, since
the guard of $b$ changes the chance by $o(1)$.

## 4. Limits on what a single coordinate can reveal

Use base-two entropy. For a single coordinate $V=Y$ or $Z$,
let $a_V=H(X_1\mid V)$. We have
$$
                       a_Y\ge h-u,\qquad a_Z\ge h-r .             \tag{6}
$$
For the real case, observe the first
$\lceil (u+\epsilon)n\rceil$ places and integer part, with
entropy at most $(u+\epsilon)n+O_p(1)$ since the integer part
has finite entropy by a positive moment. In the chain rule for
the bits given this observation, at step $i+1$ the first $i$
bits and observation recover the remaining real intercept
up to error $2^{S_i-\lceil(u+\epsilon)n\rceil}$, by undoing
the prefix affine map. Except on an event of probability
tending to zero, these errors are exponentially small for
all $i<n$ by concentration. Thus each bit's conditional
entropy in this chain rule is at most $a_Y+o(1)$ uniformly.
For precision, first approximate $a_Y$ from above by giving
a fixed finite interval partition of $Y$ with null boundaries.
The estimated tail gives this partition except with vanishing
probability, so the resulting bit and partition joint law has
the same limiting entropy as at date zero. Then refine the
fixed partitions. This gives
$nh\le(u+\epsilon)n+O_p(1)+n(a_Y+o(1))$.
For trits use $\lceil(p+\epsilon)n\rceil$ places with entropy
at most $(r+\gamma\epsilon)n+O(1)$ and the same reasoning,
since removing the first $i$ letters costs exactly $Q_i$ trits.
Send $\epsilon$ to zero to obtain (6).

If $a_V>0$, the optimal success probability for guessing the
first $l$ bits from $V$ alone tends to zero as $l\to\infty$.
Indeed the posterior probability of the sampled prefix is a
product of the sampled one-bit posteriors at the successive
shifts of the stream. Given the prefix already read, the full
coordinate is equivalent to the tail coordinate by the affine
formula, and that tail has the original iid law before revealing
the coordinate. Thus by the ergodic theorem the negative log
posterior divided by $l$ tends almost surely to $a_V$.
Any guess succeeds with probability at most
$2^{-la_V/2}$ plus the probability that the sampled posterior
exceeds that threshold.

Now suppose $Q_n>K+b$, with $b$ as in §3. Give the first
$n-l$ bits for free, where $l=\lfloor b/2\rfloor$. The known
prefix already specifies all observed trits on this event.
Even if the **entire real coordinate** is given as well,
one is guessing the first $l$ bits of a fresh tail from
its real intercept. More precisely a decoder for the original
observations can be simulated on the event from this information,
filling in arbitrary guesses when the prefix does not specify
the trits. Thus for $h>u$ the chance of a correct original
guess on this event is $o(1)$.

If $S_n>M+b$, give the first $n-l$ bits and the entire trit
coordinate. Since $S_{n-l}\ge S_n-l>M+b/2$, the original real
observation has at most two possible values given that prefix
when the real tail is at most $2^{b/2}$. The latter restriction
costs $o(1)$ in probability. The two candidate guesses can be
formed from the full trits of a fresh tail plus the prefix,
since the real observation is the cell of the known affine
prefix intercept plus a nonnegative perturbation of at most
one cell length. If $h>r$ the success probability on this
event is thus $o(1)$ too. The binomial atom bound again
absorbs the boundary bands. This proves (1).


## 5. The count given either full coordinate

For the rest of the proof take $V=Y$ with $h>u$, or $V=Z$
with $h>r$. In either case the law of $V$ has a density $D$
in $L^v$ of its reference measure for some $v>1$, the measure
being Lebesgue or probability trit Haar. These are respectively
[REAL_TILT (1)][real] and [TILTED (1)][tilt]. For the latter
choose $v>1$ close enough to one, since the derivative at
one of $(1-p)^v+3^{v-1}p^v$ is negative by $h>r$.

We claim for each $\epsilon>0$ and almost every $w$ for the
law of $V$ that
$$
 d_{\rm TV}(\mathcal L(Q_n\mid V=w),\operatorname{Bin}(n,p))
                               \ll_{w,\epsilon} n^{-1/2+\epsilon}.   \tag{7}
$$
Here is the density input, stated separately since the full
infinite coordinate is observed. Use the iid block clocks of
the relevant paper, which reveal the grade on each block of
some fixed length $L$. For real $V$ they reveal just this
grade, for trit $V$ also the grade in the first two positions.
Give also a bounded number $s<L$ of letters individually at
the very beginning and start the blocks after these letters.
Let $G$ be the density conditional on the complete clock
information, including the $s$ letters. Let $G_j$ be its
conditional expectation given just those letters and the
first $j$ clocks. Then
$$
               \mathbb E\|G-G_j\|_1\ll_A(1+j)^{-A}                \tag{8}
$$
for every $A$, uniformly over the finitely many $s$.

For the trit case this follows by summing the expected
increment estimates of [TILTED §2][tilt]. The conditional
construction with Haar input stabilizes on any fixed finite
trit cylinder once enough ones have occurred, which identifies
the limiting density. A function of the first $j$ clocks
approximating $G$ with this accuracy gives the same estimate
for $G_j$ by conditional expectation, losing at most a factor
two. The extra initial letters act by a fixed affine injection
given those letters and preserve total variation distance.

For the real case, as in [coordinator/FIBRES §2](../coordinator/FIBRES.md)
one can work at the level of individual clock densities in
[REAL_TILT §2][real]. We give the reduction. Start with $s=0$.
The band bound there gives almost surely a conditional density
$G$ and, for a Schwartz kernel $\phi$ with compactly supported
Fourier transform equal to one near zero, gives
$$
       \mathbb E\|G-G*\phi_m\|_v\ll_A(1+m)^{-A},
           \qquad \phi_m(x)=e^m\phi(e^m x).
$$
Indeed that argument bounds the expectation of the $1/q$
power of the squared Fourier norm on each frequency band by
an arbitrary inverse power of the log frequency, for some
$q\ge2$. For the difference of two consecutive smoothings,
interpolate its bounded $L^1$ norm with the $L^2$ norm
controlled by a fixed number of these bands, using
$v=q/(q-1)$ and interpolation weight $2/q$ on $L^2$.
Then sum over $m$ before averaging densities. The same
estimate holds for the expected $L^1$ error, by Hölder on
$[-m^D,m^D]$ and by a positive moment of the unconditional
law and rapid kernel decay outside, taking $D$ sufficiently
large for each desired power.

Condition on all clocks and sample the first $jL$ bits from
their conditional lists. Couple two continuations, one from
the given remaining clocks and the other from fresh iid bits.
This couples $G$ to $G_j$. Their random real values differ by
$3^{Q_{jL}}2^{-jL}$ times a difference of two suffix values.
For small fixed $a\in(0,1)$ the expected $a$-th power of
this difference of **full** values, averaged over all clocks,
is exponentially small in $j$ by independence from the
prefix and $\mathbb E(3^{X_1}/2)^a<1$. Translates of $\phi_m$
separated by $z$ differ in $L^1$ by at most $C(e^m|z|)^a$,
by integrating the derivative and using also the trivial bound.
Choose $m=\lfloor c j\rfloor$ for sufficiently small $c>0$.
This proves (8) after smoothing, and the preceding estimate
and conditional expectation allow both smoothings to be removed.
The bounded initial string is handled by the same affine
injection argument as for trits.

For a given $n$, use $s=n\bmod L$ so $Q_n$ is measurable from
the clocks and those letters. Put $j=\lfloor n^\alpha\rfloor$
for $0<\alpha<1/2$. The joint density row
$\mathbb E[\mathbf1_{Q_n=q}G]$ in the coordinate $w$, after
replacing $G$ by $G_j$, changes by an error whose $L^1$ norms
summed over $q$ are $O_A(n^{-A})$ for every $A$, by (8).
Divide by $D(w)$ to get conditional probabilities. The sum of
the absolute pointwise errors is $O_{w,A}(n^{-A})$ almost
everywhere under $D$, by Markov and Borel–Cantelli.

For the replacement law the conditional count distribution
is a mixture of translates of $\operatorname{Bin}(n-s-jL,p)$,
with translation between zero and $s+jL$. The remaining
clocks are still fresh. By unimodality and the binomial atom
bound every such mixture is within $O_p((s+jL)/\sqrt n)$
in total variation of $\operatorname{Bin}(n,p)$. Indeed a
unit shift costs at most the largest atom, and the original
binomial itself is such a mixture. Taking $\alpha\le\epsilon$
proves (7).

## 6. Passing the decoding bounds to individual coordinates

As in §3 take $b=\lceil n^\alpha\rceil$, with $0<\alpha<1/2$.
The probability of error on the safe event there is summable,
even after multiplying by an arbitrary fixed power of $n$
and summing over $M,K\le2n$ and the choices of infinite
observations. Consequently its conditional probability is
smaller than any fixed inverse power eventually, uniformly
over those choices, given almost every value of either
coordinate. This follows by applying Markov and Borel–Cantelli
to the conditional probabilities. For the lower bound on
optimal conditional success probability use the decoder of
§3 with the given full coordinate and the other cell.

In the two arguments of §4 with extra information given, the
one-coordinate guessing probability itself is exponentially
small in $l$ under the corresponding density input. Indeed for
the realized word $w$ of length $l$ the posterior given $V$ is
$$
             \pi_w J_V\,\frac{D(V^{(l)})}{D(V)},\qquad
  J_Z=3^{Q_l},\qquad J_Y=2^{S_l},                                 \tag{9}
$$
where $\pi_w=p^{Q_l}(1-p)^{l-Q_l}$ and $V^{(l)}$ denotes
the suffix coordinate. This is the change of variables in the
prefix affine map. The negative log of $\pi_w J_V$ is within
$\Delta l/4$ of $\Delta l$ except with exponentially small
probability, by the binomial deviation bound, where $\Delta$
is $h-r$ or $h-u$ respectively. Also
$\Pr(D(V)>2^x)\le 2^{-(v-1)x}\|D\|_v^v$.
For trits $\Pr(D(V)<2^{-x})\le2^{-x}$.
For the real coordinate the latter probability is at most
$2^{-x/2}+\Pr(Y>2^{x/2})$ by cutting the real line, again
exponentially small in $x$. The same estimates hold for
the suffix. Thus the posterior exceeds $2^{-\Delta l/2}$
with exponentially small probability. As in §4 this bounds
the success probability of any guess by an exponential
in $-l$.

Use this with $l=\lfloor b/2\rfloor$ in §4. For $V=Z$ consider
the event $S_n>M+b$ with complete trits given, and for $V=Y$
the event $Q_n>K+b$ with the full real coordinate given.
The probability of a correct guess on the event is smaller
than every power of $1/n$ in each case. The discarded real
tail bound in §4 also has this rate by a positive moment.
Use these bounds for the optimal decoder from the full
coordinate and the cell of the other coordinate. This is also
an optimal decoder conditionally on almost every value of
the full coordinate, simultaneously over all $n$ and finitely
specified numbers of places by countability. Its successes
on the indicated events have conditional probabilities
smaller than any fixed inverse power eventually, uniformly
through $2n$ places as before. Beyond $2n$ places the upper
events are empty and the lower bound follows from monotonicity.

Finally (7) and the binomial atom bound absorb both boundary
bands of width $b$. Taking $\alpha\le\epsilon$ proves the
conditional statements (2). With both density inputs, the
same **unconditional** error estimates and boundary bounds
give an $O_\epsilon(n^{-1/2+\epsilon})$ error in (1).

[check_recovery.py](check_recovery.py) tests finite precision
and prefix formulas.

[real]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/recovered/REAL_TILT.md
[tilt]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/TILTED.md

