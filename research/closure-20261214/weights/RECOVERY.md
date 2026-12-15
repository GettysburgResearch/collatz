# Recovering a whole biased word from its intercept

**PROPOSED written theorem.** Observe the integer part and $M$
binary places of the real intercept, and $K$ low trits of the
ternary intercept of the same iid word. We give the optimal
success probability for recovering the **entire initial word**
of prescribed length, with a uniform error tending to zero.
In particular at $p=1/3$ the leading answer is the probability
of fitting between two binomial cutoffs. We also give the full
transition on almost every individual trit fibre.

Use [SINGULAR](SINGULAR.md) and [PACKETS](PACKETS.md) including
the Subspace Theorem input of the latter. The statement on
individual trit fibres additionally uses [PR 237, BRIDGE][bridge]
and [TILTED][tilt] with their analytical inputs. Neither statement
assumes termination or a pointwise bound at ordinary trit targets.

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

**Almost every trit fibre.** Suppose $h>r$. Let $P_{n,z}(M)$
denote the optimal chance under the conditional law given $Z=z$,
with real observation $\lfloor2^M Y\rfloor$. For almost every
$z$ for the law of $Z$,
$$
                 \boxed{\displaystyle
      \sup_M |P_{n,z}(M)-\Pr(S_n\le M)|\ \longrightarrow\ 0 .}     \tag{2}
$$
The probability on the right in (2) uses an ordinary binomial
count of bias $p$, independently of $z$. This gives the Gaussian
limit $\Phi(x/(\gamma\sqrt{p(1-p)}))$ at
$M=un+x\sqrt n+o(\sqrt n)$. No prescribed exceptional address
is included by this conclusion.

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

## 5. The count given the full trit address

For the rest of the proof assume $h>r$. Write $m_3$ for trit
Haar probability and $D_p$ for the density of $Z$, given by
[TILTED][tilt] for this parameter range. The input we need
from [BRIDGE §§1–3][bridge] is its expansion (1), including
the rapidly summable clock increments in §3 and the strong
derivatives of $D_p$ in some $L^v(m_3)$ with $v>1$. Such a
$v$ exists on a neighborhood of $p$ since the derivative
at $v=1$ of $(1-p)^v+3^{v-1}p^v$ is negative by $h>r$.

We claim
$$
     d_{\rm TV}(\mathcal L(Q_n\mid Z=z),\operatorname{Bin}(n,p))
                            \longrightarrow0                     \tag{7}
$$
for almost every $z$ for the law of $Z$. Let $D_{n,q}$ denote
the density of $Z$ conditional on $Q_n=q$, retaining the true
infinite tail. Let $R_{n,q}$ denote the finite row from BRIDGE
where Haar is used in place of the tail. Then
$$
             \sum_q P_{n,q}\|D_{n,q}-R_{n,q}\|_v
                                     \ll_A n^{-A},                \tag{8}
$$
where $P_{n,q}=\Pr(Q_n=q)$. Indeed choose the $n\bmod L$ initial
bits and block length $L$ of BRIDGE §3 so the count through $n$
is measurable from the given clocks. On an infinite iid string
the conditional density increments after the last such block
have total expected norm $O_A(n^{-A})$. Their sum accounts
exactly for the difference in (8), by conditioning on the count
and taking the triangle inequality. For the identification with
the infinite trit law, test on any fixed finite trit cylinder.
The density construction stabilizes there once enough ones
have occurred.

Restrict first to $|q-np|\le n^{3/5}$. On this range the
first-order BRIDGE expansion gives
$$
 R_{n,q}=D_{q/n}
   -\frac{(q/n)(1-q/n)}{2(n-1)}D''_{q/n}+O_{L^v}(n^{-2}).
$$
Taylor expand $D_{q/n}$ at $p$ through order two and replace
$D''_{q/n}$ by $D''_p$ in the second term. The total error in
$L^v$ is $O(n^{-6/5})$. Hence the sum over $q$ of the absolute
pointwise differences from $D_p$, weighted by $P_{n,q}$, tends
to zero almost everywhere. Indeed the displayed polynomial terms
after subtracting $D_p$ go uniformly to zero at every point
where the fixed derivatives are finite, and the weighted errors
are summable in $L^1$. The omitted counts have exponentially
small total weight in $n^{1/5}$, and each row is a probability
density, so their contributions are summable as well. By (8)
we may use $D_{n,q}$ in this argument. Divide by $D_p(z)$,
which is finite and positive for almost every $z$ under its own
law, and use Bayes' formula. This proves (7).

## 6. Passing the decoding bounds to individual trits

Use $K=\infty$ and still take $b=\lceil n^\alpha\rceil$.
The lower-bound errors on the safe event in §3 are summable
over all $n$ and $M\le2n$, so their conditional probabilities
given $Z=z$ tend to zero uniformly over these $M$ for almost
every $z$. Larger $M$ require only the decoder at $2n$.

For the upper bound when $S_n>M+b$, the errors in the second
argument with extra information in §4 can also be made summable. In fact the
sampled posterior of a prefix $w$ of length $l$ given $Z$ is
$$
               \pi_w 3^{Q_l}\frac{D_p(Z^{(l)})}{D_p(Z)},           \tag{9}
$$
where $\pi_w$ is its Bernoulli probability and $Z^{(l)}$ is
the trit intercept of the suffix. This follows by changing
variables in the trit prefix map. The negative log of the first
two factors is $(h-r)l$ up to errors less than $(h-r)l/4$
except with probability exponentially small in $l$, by the
binomial concentration bound. Also
$\Pr(D_p(Z)<2^{-x})\le2^{-x}$ and
$\Pr(D_p(Z)>2^x)\le 2^{-(v-1)x}\|D_p\|_v^v$,
and likewise for the suffix. Thus the posterior in (9) exceeds
$2^{-(h-r)l/2}$ with exponentially small probability. So
the unconditional chance of a successful guess from the full
trits alone is exponentially small in $l$, as is the failure
probability of the real tail bound used in §4.

Apply the resulting unconditional estimates to the original
Bayes decoder defined from both the real cell and the exact
trits. Given $Z=z$, that decoder is optimal for almost every
$z$, simultaneously for all the finitely observed real cells
and all $n,M$ by countability. Its total success probability
is at least the conditional safe mass minus the conditional
errors of the §3 decoder on that mass. Its successes
on the event $S_n>M+b$ have summable unconditional probabilities
over $n,M\le2n$, hence vanish uniformly given almost every $z$.
Here $M>2n$ cannot satisfy the latter event. Finally (7) and
the binomial atom bound remove the two boundary bands. This
proves (2).

[check_recovery.py](check_recovery.py) tests the finite precision
and prefix formulas.

[bridge]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/BRIDGE.md
[tilt]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/TILTED.md

