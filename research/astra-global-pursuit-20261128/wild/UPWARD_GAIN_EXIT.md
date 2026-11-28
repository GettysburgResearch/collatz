# First upward gain exits in positive source and target samples

For the shortcut map let the homogeneous gain after raw time $t$ be
$A_t=3^{q_t}/2^t$, where $q_t$ counts odd departures. Fix a real $H>1$.
Put $\tau=\inf\{t:A_t\ge H\}$ with no lower barrier. At an upper exit
$H\le A_\tau<3H/2$. Let $p_H$ be the probability of ever exiting
under independent fair raw bits. For a positive integer $m$ count all
positive sources $v$ whose first exit lands at $m$, at any time. Call
this number $N_H(m)$ and the sum of their exit gains $G_H(m)$. Each
count is finite since $m\ge H v$ and each source has just one first
exit. Use $d$ for the natural density of escaping positive starts and
$b$ for the all-starts logarithmic mean of their survival weights
$g(v)=v/\xi(v)$, extended by zero on eventual cycles. Here
$\xi(v)=v\prod_{j:\,T^jv\ {\rm odd}}(1+1/(3T^jv))$ on escape.

The following statements use actual positive sources and all incoming
clocks. The probability $p_H$ satisfies $2/(3H)\le p_H\le 1/H$.

1. The natural density of sources that ever attain $A_t\ge H$ is
   $p_H+(1-p_H)d$.
2. The complete target law $(N_H,G_H)$ on positive integers, against
   every bounded test, is the ternary Haar law of the same collection
   of affine word cylinders. Its Haar mean count is between
   $4/(9H^2)$ and $1/H^2$, and its Haar mean gain sum is $p_H$.
3. The unbounded positive-integer harmonic mean is exactly
   $$
      \lim_{Y\to\infty}\frac1{\log Y}
           \sum_{m\le Y}\frac{G_H(m)}m
         =p_H+(1-p_H)b.                                             \tag{1}
   $$
   Thus the entire excess occurs in target fibres of unbounded
   multiplicity. At any fixed $H>1$, logarithmic uniform integrability
   of $G_H$ is equivalent to $b=0$. This permits other positive cycles.
   No proof of this uniform integrability is supplied here.

[Weaver 176, §§1–2,5](https://rstation.ai/problems/collatz/papers/176/v1)
already gives fixed-odd-depth harmonic and squared-gain traces with
the same weighted escape mass. [Weaver 177, §7](https://rstation.ai/problems/collatz/papers/177/v1)
uses a squared-gain tilt for first crossings in reverse-word order.
Here the stopping rule is the **first upward crossing in forward
order**. Reversing this restriction would count a different population.

## Source limits

Write $p_{H,J}$ for the fair probability of crossing by $J$.
For fixed $J$ this is exactly the native limiting density, by the
binary word bijection. We show that the density contribution from
periodic starts crossing after $J$ has upper limit tending to zero
as $J\to\infty$, and that outside a set with this same vanishing
upper density, every late escape crossing occurs after the global
minimum.

In the octave $X\le v<2X$ take $j=\lfloor(\log_2 X)/10\rfloor$.
Up to $j$ the binary word law differs from fair by $O(2^j/X)$ in
total variation. In particular the fraction first crossing between
$J$ and $j$ is at most $p_H-p_{H,J}+o(1)$. With probability tending
to one, $q_j\le .55 j$, whence $A_j\le X^{-c}$ for an absolute
$c>0$. The intercept of the affine prefix is at most $(3/2)^j-1$ by
the all-odd bound. Hence $T^jv\le X^{1-c'}$ with probability tending
to one. Every state through $j$ exceeds $X/2^j$. By the tight global
minimum law, its first attainment occurs after $j$ with probability
tending to one.

Leen's pre-minimum height theorem, in the precise drawup form of
[Weaver 18, equation (C.2)](https://rstation.ai/problems/collatz/papers/18),
bounds the maximum logarithmic increase between any ordered pair of
times before the first global minimum by $O_P(\sqrt{\log X})$.
Thus with probability tending to one no later pre-minimum state can
reach $H v$. This covers all starts: in transferring from odd
octaves split off finitely many initial powers of two and discard the
geometrically small tail. Fix $R$ so that the global minimum exceeds
$R$ on at most a chosen small fraction. Every bounded trajectory from
one of the finitely many minima at most $R$ has bounded height, and
so cannot produce an upper crossing after the minimum when $v\to\infty$.
Let $R\to\infty$. These arguments apply in every large octave and
therefore to natural densities and to logarithmic means.

Every escaping start eventually crosses. Indeed on a simple positive
trajectory $v+K_t=T^tv/A_t$ increases to $\xi(v)\le C_*v$, by
the ordinary orbit-packing input of Weaver 176 cited above, while
$T^tv\to\infty$. The escaping indicator and $g$ are decorrelated
from every fixed binary cylinder in their respective natural and
logarithmic means. To see this, adjacent starts achieve counted
fusion at a finite raw time on a set of density one, by Leen's
pair absorption estimate and the binary word bijection. Their
escape marks then agree. On escape, counted fusion also makes
$\xi(v)=\xi(v+1)$, so the difference of their $g$ marks is at most
$1/v$. Translating finite residues one step consequently equates
their weighted means, and summing all residues identifies the value.
For logarithmic means the shifted reciprocal weights have bounded
total discrepancy. The existence and normalization of $d,b$ are the
minimum and weighted component inputs stated in Weaver 176, §1.
The finite-date crossing share on escape is thus $d p_{H,J}$.
Adding the early exits and taking $J\to\infty$ proves statement 1.

## Ternary targets and the missing multiplicity

Every forward word at $t,q$ yields one ternary residue of genuine
integer endpoints modulo $3^q$, of Haar mass $3^{-q}$. Indeed
$(2^t m-C_w)/3^q$ is an integer in exactly this class and has the
word's parity at every step by reverse recursion. At positive
endpoints its intermediate reverse steps stay positive. Also
$3^{-q}A_t^2=3^q4^{-t}$ is the probability of that forward word
under independent Bernoulli$(3/4)$ odds. Under this tilted law the log
gain has positive drift, so the upper exit is almost surely finite.
The upper-word family is prefix-free in its forward order. Summation
gives
$$
  \mathbb E_3 N_H=\mathbb E_{3/4} A_\tau^{-2},\qquad
  \mathbb E_3 G_H=\mathbb E_{3/4} A_\tau^{-1}=p_H.                 \tag{2}
$$
The bounds follow from the overshoot interval.

On the integer targets the clock-$J$ truncation is exactly periodic
modulo $3^J$. For $m\le Y$, an incoming exit later than $J$ originates
at $v\le Y/H$. The all-late target union bound in
[the arithmetic team's derivation](../arithmetic/ALL_CLOCK_ADJACENT_TARGETS.md)
bounds the upper fraction of such $m$ by $O(J2^{-J/40})$ as
$Y\to\infty$. It uses Weaver 177's image compression and orbit-union
bounds and makes no assumption on intermediate heights. On ternary
Haar targets the probability of any late arrival is at most the
corresponding count mean from (2), tending to zero. These estimates
prove equality of the complete bounded-test laws. They do not bound
their uncapped integer moments.

In fact the bounded-test transfer has a power rate uniform in
$1<H\le Y^{1/100}$. Take $J=\lfloor(\log_2 Y)/4\rfloor$.
The cited image and orbit-union estimates give the finite exceptional
target fraction $O((1+J)(2^{-J/40}+2^J/Y))$. Sampling the truncated
ternary period costs at most $3^J/Y$ in total variation. On the tilted
side $\tau>J$ implies $q_J\log3-J\log2<\log H$. Under the stated
range the corresponding odd fraction stays a fixed distance below
$3/4$ for all large $Y$. A binomial Chernoff bound makes the remaining
Haar exceptional probability exponentially small in $J$, by (2).
Consequently the total variation error is $O(Y^{-c_0})$ for some
absolute $c_0>0$, independently of $H$ in this range. In particular
one may clip $G_H$ at $Y^{c_0/2}$, losing only $O(Y^{-c_0/2})$ in
comparison with the *equally clipped* Haar mean. A possible positive
ordinary excess in (1) must survive even deletion of all such
polynomially bounded multiplicities at each scale (with $H$ fixed).

For each finite word the limiting harmonic target mean of its
contribution is $A_t3^{-q}=2^{-t}$. Thus the contribution through
date $J$ to (1) tends to $p_{H,J}$. For the later events, summation
over true sources gives exactly the weight $A_\tau/m=1/(v+K_\tau)$.
Late periodic crossings and late crossings before the minimum carry
upper logarithmic source mass tending to zero as $J\to\infty$ by
the first section. For the remaining escapes fix the minimum $r\le R$.
Their crossing endpoint is at least $H v$ on the fixed escaping tail
from $r$. Uniformly for $v\to\infty$ on these finitely many tails,
the remaining correction product tends to one by convergence of the
simple-orbit correction. Hence
$$
                 \frac{1}{v+K_\tau}=\frac{g(v)}v(1+o_R(1)).
$$
The restriction $m\le Y$ can now be replaced by $v\le Y$ with
bounded error for fixed $H$: on escape $Hv\le m\le(3H/2)C_*v$.
The omitted minima above $R$ have arbitrarily small upper logarithmic
mass. The late escape contribution is therefore $(1-p_H)b$ after
letting $R,J\to\infty$, using the finite-residue independence of $g$.
This proves (1). Comparing it to the bounded-test law with $G_H$
clipped at an increasing fixed cap gives the asserted integrability
conclusion. The harmonic excess remains a currently unevaluated
ordinary contribution, even though (2) evaluates the full Haar mean.

[Exact finite control](check_upward_gain.py) checks the forward prefix flag, both finite tilted identities, and native multiplicity and gain at 2,000 positive target instances for four barriers.
