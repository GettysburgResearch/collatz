# Positive entropy for the circle process driven by a parity tape

**PROPOSED written theorem.** Let $\mathbb T=\mathbb R/\mathbb Z$.
Consider a two-sided process
$$
             (e_i,z_i)_{i\in\mathbb Z},\qquad
 e_i\in\{0,1\},\quad z_i\in\mathbb T,\quad 2z_{i+1}=3^{e_i}z_i.       \tag{1}
$$
Assume its law is invariant and jointly ergodic under the left
shift S and the map F which fixes the whole tape e and multiplies
every $z_i$ by the same integer $b\ge2$.

**Theorem.** If $\Pr(e_0=1)>0$ and the $z_0$ law has positive
entropy for multiplication by b, then $z_0$ is Haar and independent
of the entire tape e. In fact, conditionally on e, every finite
interval of circle coordinates has Haar law on the group given
by (1) on that interval.

In particular there is no coprimality requirement on b. The tape can
have long gaps and may depend on the process. The theorem is about
an invariant probability, with no physical Collatz realization
assumed. We apply it to [growing bands of digits](BANDS.md), where
one shift comes from time and the other from digit position.

For comparison, in base two, averaging on odd dates already gives
an invariant measure for both doubling and tripling. See
[PR 234, ABSOLUTE §1](https://github.com/GettysburgResearch/collatz/blob/3e549c6d5afff1f9a1e862e364be08f701cc3497/research/integer-fibres-20261212/bands/ABSOLUTE.md)
and [Rudolph's theorem](https://doi.org/10.1017/S0143385700005629).
For other bases the shift in (1) involves a varying product of
two multipliers. The proof below uses finite group Fourier analysis,
elementary separation of powers, and standard facts of probability
including disintegration, the ergodic theorem and martingale
convergence. All log and entropy units below are natural.

## 1. Separating the frequencies

Let p be prime and u,v be positive integers prime to p,
multiplicatively independent. There are arbitrarily large integers n
such that
$$
  u^a v^d\not\equiv 1\bmod p^n
   \quad\text{if}\quad 0<\max(|a|,|d|)\le p^{n/4}.                \tag{2}
$$
Negative powers are interpreted in the units. Indeed the order of
u modulo $p^n$ is $\gg_u p^n$. To see this, raise u to a fixed
power giving $1+p^k w$ with $p\nmid w$, $k\ge1$ and $k\ge2$ at
two. Each further p-th powering increases k by exactly one and
a power prime to p preserves k, by binomial expansion. Now if
(2) failed for every large n, take a violating vector for each.
The determinant of consecutive vectors would be a multiple of
the order of u modulo $p^n$, by eliminating v. Its size is
$O(p^{n/2})$, so all these vectors would be proportional from
some point on. On this fixed rational line a primitive generator
gives a positive rational different from one. Its order also
grows as $\gg p^n$ by the same proof, contradicting the size of
the multiples. For a single fixed base $u>1$, the order argument
alone suffices.

We will use (2) on a subsequence to separate integer frequencies
$h s_t$ modulo $p^n$ for $0\le t<T_n=\lfloor p^{n/8}\rfloor$
and any fixed nonzero h. In the two-base case, if the exponent
pairs are distinct and $O_x(1+T_n)$, apply (2) at
$n-v_p(h)$ and relabel the subsequence. The same conclusion
holds in the one-base case with distinct exponents of this
size. The subsequence is independent of x. Distinctness is
needed only for the terms actually retained.

## 2. Concentration of information on inverse fibers

We give a lemma for a probability-preserving map R on a standard
Borel probability space $(X,\mu)$ with a circle coordinate $z(x)$.
All the maps in the applications are deterministic on this space.
Let $\nu_{n,x}$ be the conditional probability given $R^n x$,
regarded as a measure on X. Suppose that the fibers are finite
almost surely, and within each fiber z is injective and its
differences are in $\mathbb T[m^n]$, the subgroup killed by
$m^n$, with $m>1$ fixed. Let
$$
  G_n(x)=\langle z(x')-z(x''):\ x',x''\in
                    \operatorname{supp}\nu_{n,x}\rangle .
$$
Use the positive mass points for support. For now assume the
following properties.

* For every $p\mid m$, $v_p(|G_n(x)|)$ increases weakly to
  infinity almost surely.
* Within each fiber of $R^n$, the effect of $R^i$, $0\le i\le n$,
  on differences of z is multiplication by $m^i$ times a unit
  modulo $m^n$, the same unit throughout the fiber. Thus on
  $\mathbb T[m^n]$ the kernel is $\mathbb T[m^i]$.

Let $\xi_{n,x}$ be the z projection of $\nu_{n,x}$. The following
is a concentration estimate for its k-fold convolution, taken
in a translate of $\mathbb T[m^n]$. For each $\epsilon>0$ and
each $\delta>0$, there are an R-invariant set D with
$\mu(D)>1-\delta$ and a **fixed** positive integer k such that
$$
 \int_D \sum_{w:\ \xi_{n,x}^{*k}(w)>e^{\epsilon n}/m^n}
             \xi_{n,x}^{*k}(w)\,d\mu(x)\longrightarrow0.           \tag{3}
$$
Here $\xi(w)$ denotes mass at w. We need convergence to zero at
fixed k on D before taking a k-th root.

### A block of fixed length

Take $\epsilon<\log m$. Fix small $\theta>0$ so
$(1-4\theta)(\log m-\theta)>\log m-\epsilon/2$.
For all large fixed integers r the probability that $G_r$ contains
$\mathbb T[m]$ is as close to one as desired. For such r and
on this event, every character of $\mathbb T[m^r]$ nontrivial
on $\mathbb T[m]$ has Fourier coefficient of modulus strictly
below one on the translated $\xi_{r,x}$. Otherwise that character
would be constant on the support. Since the character list is
finite, we can choose r and $\lambda<1$ so that the set B where
any such modulus exceeds $\lambda$ has measure less than
$\theta\delta/2$. This set is measurable given $R^r x$.

Convolve k such measures, with arbitrary translates, of which
at least $k/2$ are from outside B. This convolution is within
$O_{m,r}(\lambda^{k/2})$ in total variation of its convolution
with uniform measure on $\mathbb T[m]$, by Fourier inversion.
Therefore for all sufficiently large k, the conditional entropy
of its output given its coset modulo $\mathbb T[m]$ is at least
$\log m-\theta$. Indeed after translation we are on a fixed finite
group and both entropies in the difference are continuous.
Fix one such k.

### The joint experiment and the information increments

Draw x with law $\mu$, and then $x_1,\ldots,x_k$ independently
from $\nu_{n,x}$. Each has marginal $\mu$. Put
$Z=\sum_i z(x_i)$ and use the increasing filtration
$$
          \mathcal A_j=\sigma(R^{n-j}x_i:1\le i\le k),
                       \qquad 0\le j\le n .
$$
At $j=0$ all the recorded points equal $R^n x$.
Let $C_j$ be the coset of Z modulo $\mathbb T[m^{n-j}]$.
It is readable from $\mathcal A_j$ by the second assumption.
Each transition to the next coset has at most m choices. The
conditional information
$$
             I_j=-\log \Pr(C_j\mid C_{j-1},\mathcal A_0),
                   \qquad 1\le j\le n,
$$
is evaluated at the observed coset. The sum of the $I_j$ is
$-\log \xi_{n,x}^{*k}(Z)$ by the chain rule. The conditional
probabilities here are finite since $C_0$ is already known.
Also $\mathbb E I_j^2=O_m(1)$ since $s(\log s)^2$ is bounded
on $[0,1]$.

For $j\ge r$ condition on $\mathcal A_{j-r}$. The k points
$R^{n-j}x_i$ are now conditionally independent with the r-step
inverse laws at their recorded ancestors. This follows by
disintegration, since $\mathcal A_0$ is already determined by
the ancestors and R preserves $\mu$. In terms of their circle
coordinates, $C_j$ is their sum up to an injective change of
coordinates on the coset of possibilities. Indeed multiplication
by $m^{n-j}$ times the common unit sends the differences at the
leaves to the differences at depth j. The preceding observation
$C_{j-1}$ records this same sum modulo $\mathbb T[m]$.

Consequently if at most $k/2$ of these points belong to B,
a condition readable from $\mathcal A_{j-r}$, the block estimate
gives
$$
                \mathbb E[I_j\mid\mathcal A_{j-r}]
                                       \ge\log m-\theta .          \tag{4}
$$
Here the expected code length using $\Pr(C_j\mid C_{j-1},
\mathcal A_0)$ is at least the entropy with the finer conditioning
on $C_{j-1},\mathcal A_{j-r}$. This is nonnegativity of relative
entropy applied inside each ancestor fiber.

### Typical histories

By the ergodic theorem, on an R-invariant set D of measure
greater than $1-\delta$ the limiting fraction of visits to B is
at most $\theta$. This follows by Markov's inequality on that
limit. The event D is determined modulo null sets by $R^n x$
for every n. Thus when $x\in D$ all k draws belong to D almost
surely. For fixed k, except with probability tending to zero
on D, each of the k paths has at most $2\theta n$ visits to B
through n steps. This uses just their marginals and the union
bound. Hence at most $4\theta n$ indices j can fail the condition
in (4).

The variables $I_j-\mathbb E[I_j\mid\mathcal A_{j-r}]$ for
$j\ge r$ have bounded second moments and are orthogonal along
each residue class modulo r, since $I_j$ is $\mathcal A_j$
measurable. Their sum has second moment $O_m(rn)$.
Combining (4) with Chebyshev's inequality proves (3).
No ergodicity of R was needed.

## 3. The Fourier conclusion

Suppose also that U preserves $\mu$ and, on each $R^n$ fiber,
$$
       z(U^t x')-z(U^t x'')=s_t\big(z(x')-z(x'')\big),             \tag{5}
$$
with $s_t$ a multiplier modulo $m^n$ determined by $R^n x$.
Allow a weight $|w|\le1$ with $w(U^t x)$ determined by $R^n x$
as well. Suppose for one prime $p\mid m$ and any fixed integer
$h\ne0$ the multipliers $h s_t$ are distinct modulo $p^{n v_p(m)}$
for $0\le t<T_n=\lfloor p^{n/8}\rfloor$ with nonzero weights,
on a common subsequence of n eventually for almost every x. Then
$$
                          \int w(x)e^{2\pi i h z(x)}\,d\mu(x)=0.   \tag{6}
$$

Indeed average the integral over $U^t$ and condition on $R^n x$.
The absolute values at each x are bounded by the respective
$|\widehat\xi_{n,x}(h s_t)|$ on the retained terms, using (5).
Take $\epsilon<(\log p)/8$ in (3). On D first average the k-th
powers. These are the Fourier moduli for $\xi_{n,x}^{*k}$.
The heavy part costs $o(1)$ after integration by (3). For the
rest Parseval gives a sum of squared Fourier moduli at most
$m^n e^{\epsilon n}/m^n=e^{\epsilon n}$ on a full list of
characters. Distinctness and Cauchy–Schwarz give average over
the retained terms, normalized by $T_n$, at most
$(e^{\epsilon n}/T_n)^{1/2}$. The exceptional x where
separation has yet to hold have vanishing mass. Taking the
k-th root on D and adding the cost $\delta$ outside D proves
(6) by decreasing $\delta$.

## 4. Finding active fibers

Return to (1). Write $b=2^a3^c g$ with $(g,6)=1$. Joint
ergodicity implies that the shift law of e is ergodic, since F
fixes e. Thus there are infinitely many ones in both directions
almost surely. Call their dates odd dates. Given $e_0=1$,
also use the process viewed on successive odd dates, with
origin still at zero. Denote its shift by J, its gaps by
$l_i\ge1$ and its coordinates by $y_i$. Then
$$
                    2^{l_i}y_{i+1}=3y_i .                         \tag{7}
$$
The induced probability is invariant and jointly ergodic for
J,F, where F still multiplies all coordinates by b and fixes
the gaps. Indeed the shift tower over the odd dates covers
the full process up to null sets. Filling that tower from any
jointly invariant set gives a jointly invariant set upstairs.
The return time has finite mean $1/\Pr(e_0=1)$ by the same
tower count. The gaps determine e in this representation.

Three finite inverse laws will be used.

* **Interior.** Use $R=F$ on the full space, $z=z_0$ and
  $U=S$. A difference in a fiber of $F^n$ is killed by $b^n$,
  and its 2-primary part vanishes by propagating from the
  remote future in (1). Its 3-primary part vanishes by
  propagating from the remote past across sufficiently many
  ones. Thus only $g^n$ torsion remains, and the difference
  at the origin determines every other difference by units.
  If $g=1$ there is no ambiguity. Otherwise the primes in g
  are the candidate primes for §2. The multiplier in (5) is
  $3^{q_t}2^{-t}$, with $q_t=\sum_{0\le i<t} e_i$.
* **Right end.** Keep e and just $z_i$ for $i\le0$, and use
  $R=S^{-1}$, which drops the last value, and $z=z_0$.
  Take $U=S^a F$, well defined on these data by
  $b z_{i+a}=(b/2^a)3^{\sum_{j=i}^{i+a-1}e_j}z_i$.
  In a fiber of $R^n$ the $z_0$ difference is killed by $2^n$
  and determines every difference. Under $R^i$ the multiplier
  on differences is $2^i$ times the inverse of a power of
  three determined by e. The candidate prime is two. The
  multiplier in (5) is $(b/2^a)^t 3^{q_{at}}$.
* **Left end.** On the induced probability keep the full gaps
  and just $y_i$ for $i\ge0$, and use $R=J$, $z=y_0$.
  Take $U=J^{-c} F$, well defined by (7) in the reverse
  direction. In a fiber of $R^n$ the $y_0$ difference is
  killed by $3^n$ and determines every difference.
  Under $R^i$ the multiplier on differences is $3^i$ times
  the inverse of a power of two determined by the gaps. The
  candidate prime is three. The multiplier in (5) is
  $(b/3^c)^t2^{l_{-ct}+\cdots+l_{-1}}$, with the empty
  exponent sum zero.

R and U commute and preserve the specified probability in each
case. We justify the growth assumption of §2 whenever the
one-step inverse law has positive conditional entropy. Use the
candidate modulus $m_0=g,2,3$ respectively. For each candidate
prime the order exponent $d_n(x)=v_p(|G_n(x)|)$ is nondecreasing
almost surely. Indeed the support of the n-step conditional
measure containing x lies in the support at the next step, by
the tower property for finite fibers. Applying R sends the
support at step $n+1$ onto the support at step n for $Rx$,
by preservation of the law. On differences R multiplies by
$m_0$ times a unit. Thus
$$
 d_n(Rx)=\max(0,d_{n+1}(x)-v_p(m_0)).
$$
Stationarity implies that the limit of $d_n$ is almost surely
zero or infinity. Furthermore $d_n(Ux)\ge d_n(x)$ almost
surely. Indeed U takes the conditional support into the
corresponding support at $Ux$ and is a unit on differences.
For the support inclusion, the sample $Ux$ belongs to its
conditional support almost surely. Disintegrate given $R^n x$
and use $R^n U=U R^n$ to get inclusion for every positive
mass point in the finite fiber. Since U preserves probability,
there is equality of the exponents almost surely.

The event of an infinite limit is jointly invariant under R,U.
For the right and left ends lift the event to the full process
or full induced process respectively. It is then invariant
under both the corresponding shift and F by the displayed
choices of R and U. Thus for each candidate prime the event
has probability zero or one. Keep the primes with infinite
limit and let m be the product of their full powers from $m_0$.
Discarding inactive primes loses no support differences, even
at finite n. In particular if the one-step inverse entropy is
positive then $m>1$. The proof of §2 uses only conditional
supports and holds with the resulting m. Multiplication by
$m_0$ equals multiplication by m times a unit on those
supports.

## 5. At least one inverse entropy is positive

Write $h$ for the entropy of the circle law of $z_0$ under
multiplication by b. For a b-invariant circle law this is the
entropy rate of the digits in base b, using half-open intervals.
It equals the entropy of the first digit given all subsequent
digits, by stationarity and the chain rule. Equivalently it
equals the conditional entropy of the point given its b-fold
multiple, a finite fiber entropy. These facts also apply
conditionally on e, since F fixes e.

Here are details connecting h to a finite interval. For fixed e
and integers $u\le0\le v$, (1) on $[u,v]$ is parametrized
bijectively by $\theta\in\mathbb T$ via
$$
 z_i= 2^{v-i}3^{\sum_{j=u}^{i-1}e_j}\theta,\qquad u\le i\le v .
$$
The two endpoint coefficients are coprime. Every first coordinate
has exactly $2^{v-u}$ possible continuations and the same number
of lifts to $\theta$, proving the assertion. F acts by b on this
parameter. Multiplying by a fixed nonzero integer preserves
the base-b entropy rate. Indeed each n-digit cell has image
meeting boundedly many n-digit cells and its inverse image is
covered by boundedly many n-digit cells, independently of n.
So the entropy rate given a fixed e is the same for $\theta$
and every coordinate, and is constant almost surely by ergodicity
of the tape. It equals h. To see the last point, condition first
on any finite piece of e. The average entropy rate remains h
since the conditioning costs boundedly many bits for blocks of
arbitrary length. Take increasing pieces and use martingale
convergence of the first-digit probabilities given all subsequent
digits and the piece of e.

For any finite interval containing zero with endpoints chosen
from e, the conditional entropy of its coordinates given e and
their b-fold multiples is therefore h, also under the odd-date
conditioning. Suppose all three one-step inverse entropies of
§4 are zero. On the odd-date probability choose the interval
from the n-th preceding odd date through shortcut time n.
Take $n>\max(a,c)$. The conditional entropy of $z_0$ given e
and all b-fold multiples on this interval tends to zero by the
interior assumption and martingale convergence. Given $z_0$
as well, all coordinates except the following two ends are
already determined.

* On the right only the final a values may be ambiguous.
  Indeed rightward differences from agreement at zero are
  2-primary and killed by $2^a$ after using the b-fold data.
  They vanish a steps before the last date by (1).
* On the left only the first c odd values and the intermediate
  shortcut values before the next known odd value may be
  ambiguous. Leftward differences from zero are 3-primary and
  killed by $3^c$. They vanish after c odd departures from
  the left end. The c odd values in question determine the
  intervening even values together with the next known odd
  value, by backward doubling on even steps.

On the right, by the chain rule and dropping conditioning, the
remaining cost is bounded by the sum for $n-a<j\le n$ of the
entropies of $z_j$ given e and $z_0,\ldots,z_{j-1}$. On the
original law each tends to zero by stationarity, martingale
convergence and the right-end assumption. On the odd-date
law each is at most $1/\Pr(e_0=1)$ times that bound since e
is included in the conditioning. On the left use the sum of
conditional entropies of $y_j$ given the gaps and
$y_{j+1},\ldots,y_0$ for $-n\le j<-n+c$. These tend to zero
by stationarity of the induced law and the left-end assumption.
The finite choices in the two chains can be encoded by the
branch index among two or three possibilities respectively,
so all these martingale passages use finite alphabets.
This proves $h=0$, a contradiction.

## 6. Completing the rigidity argument

Use any positive inverse entropy supplied by §5.

For the interior law apply (2) to 2 and 3 at any active prime.
The exponent pairs $(-t,q_t)$ are distinct, giving the
separation required in §3. In the right-end case the two
odd bases $b/2^a$ and 3 are either independent or the former
is a power of three. For a positive power the resulting
exponents increase strictly with t. If $b/2^a=1$, then $a>0$.
Keep just the terms with $e_{at}=1$ by putting the factor
$\mathbf1_{\{e_0=1\}}$ in w. Their $q_{at}$ are distinct.
In the left-end case the bases are $b/3^c$ and two. The same
argument works at three, now with strictly increasing total
exponents in the dependent case since every gap is positive
when $c>0$. If $c=0$ the base b alone suffices. The gap sum
is $O_x(1+T_n)$ for $t<T_n$ almost surely by the ergodic
theorem and finite mean.

In all cases (6) holds with the odd-date indicator times
**any** bounded function of e of modulus at most one. On
the induced space the indicator is automatic. Thus on odd
dates conditionally on e the circle law is Haar, by Fourier
uniqueness. By stationarity this holds at all odd indices
simultaneously for almost every e. The same conclusion
holds at neighboring indices by (1). Indeed if an integer
multiple of a b-invariant circle law is Haar then the law
has full entropy by the finite-to-one comparison in §5,
so it is Haar by the digit entropy bound and its equality
case. Finally apply the argument to the interval parameter
$\theta$ of §5. This proves the theorem.
