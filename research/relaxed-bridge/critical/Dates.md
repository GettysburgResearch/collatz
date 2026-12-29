# A Maxwell law at every date for a fixed ordinary first visit

**Explore · PROPOSED, source-qualified.** The averaging in [PR 252,
Fibres (1)][fib] can be removed. We use that result, including
its inputs. For fixed-date control we use [PR 251, Flux][rec]
and [Octaves (3)][oct], [PR 248, Phase][phase] with [PR 225,
Local progression laws (1)][prog], and [Ties (1)][ties].
There is no pointwise hypothesis on the length of a first visit.

[fib]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/FIBRES.md
[rec]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/FLUX.md
[oct]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/OCTAVES.md
[phase]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/orbit/PHASE.md
[prog]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
[ties]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/adjacent/TIES.md

## 1. Statement

Use the notation $K_m^b(t),P_g,\nu$ of [Support §1](Support.md).
Thus $b$ is a fixed positive integer, $\tau_b$ the first visit to
$b$ under the shortcut $T$, and $Q_m$ the number of odd departures.
For continuous $g$ on $[0,b]$ and bounded continuous $\psi$ on
$[0,\infty)$,
$$
 \boxed{\displaystyle
 \lim_{m\to\infty}\int_0^b g(t)K_m^b(t)
                 \psi(K_m^b(t)/\sqrt m)\,dt
     =\nu P_g\int_0^\infty\psi(s)\frac{4s^2 e^{-s^2}}{\sqrt\pi}\,ds .
 }                                                                    \tag{1}
$$
The harmonic test $g(t)=1/t$ is allowed for all sufficiently
large $m$ as in Support. The factor $K$ in the measure counts
each successful explanation. The more sensitive distinct-gap
question is treated separately.

The mechanism is continuity on changing the date by a small
**fraction**. Removing a short initial piece of a marked trajectory
barely changes its rank among explanations. The new initial
population can be compared in total variation with the population
for a nearby date at the **same remaining time**. We make both
claims precise.

## 2. Incoming mass at one date

Let $\gamma=\log_2 3,\ \rho=1-\gamma/2$. Put mass $1/x$ on
each positive $x$ with $\tau_b(x)=m$. Denote this measure by
$\mu_m$. Its total mass is bounded uniformly in $m$, and
$$
 \lim_{C\to\infty}\limsup_{m\to\infty}
 \mu_m\{x: |Q_m(x)-m/2|+|\log_2 x-\rho m|>C\sqrt m\}=0 .       \tag{2}
$$

Here and below use the record construction of [Flux §§1–4][rec]
with score $D_j=11j-20Q_j$, and fixed cutoff $L\ge\max(b,2)$
large enough for its condition (4). Each $x>L$ has a last
strict record above $L$, including date zero as a record. Write
$y$ for that integer, $h$ for the date of that record. Each
strict record segment ending at $y>L$ stays above $L$, so on
hits $m=h+l_y$ with $l_y=\tau_b(y)<\infty$. Let $\mathcal Y$
be this set of possible terminal $y$ with a finite hit. The
terminal test only inspects the path from $y$, including the
possibility of no next record. Flux (3) gives
$\sum_{\mathcal Y}1/y<\infty$.

For given $y$ and $h\ge0$, [Octaves (3)][oct] bounds the mass
of all strict records landing at $y$ at that date and grade $j$
by
$$
   \frac{C_A}{y\sqrt{1+h}}
         (1+|j-h/2|/\sqrt{1+h})^{-A}                              \tag{3}
$$
for arbitrary fixed $A$. Their launches satisfy
$\log_2 x=\log_2 y+h-\gamma j+O(1)$ by the suffix bound in Flux.
At any $m$, each $y$ can occur at only one $h$, so the summed
bound $O(1/y)$ allows restriction to finitely many $y$. There
$l_y$ and $Q_{l_y}(y)$ are fixed shifts. This proves (2)
since the finitely many small launches contribute at most once
each over all dates.

One other consequence will be useful. For small enough absolute
$\alpha>0$, fix $B=\lfloor\alpha m\rfloor$. Within any octave
$[2^n,2^{n+1})$ with $|n-\rho m|\le C\sqrt m+1$, the uniform
probability of $\tau_b=m$, conditional on **any** low $B$ bits,
is $O(m^{-1/2})$.

This is [Phase, revealed bits][phase] using [Local progression
laws (1)][prog]. The fixed target is below $2^{n-B}$. Thus for
any event on those bits, its $\mu_m$ mass in this collection
of octaves is at most $O_C(1)$ times its fair-tape probability.
Indeed each octave pays $O(m^{-1/2})$ times that probability
using $1/x\le2^{-n}$. The same bound applies to a different
event in each octave with a common probability bound.

## 3. Changing the initial population

Let $\mathcal T$ push atoms from $x$ to $Tx$, now with **no**
killing, and let $u(x)=1/x$ on all positive integers. These
measures are locally finite with finite inverse rows. For fixed
sufficiently small $\delta>0$, $i=\lfloor\delta m\rfloor$
and $0\le r\le i$, we have, uniformly in $r$,
$$
 \sum_{2^{\rho m/2}\le z\le2^{2m}}
       |(\mathcal T^{i+r}u)(z)-(\mathcal T^i u)(z)|=o(1).         \tag{4}
$$
This is a variant of [Arc (4)](Arc.md). Telescope on
$\mathcal T^j(\mathcal T-I)u$ for $i\le j<i+r$. Only octaves
$[2^k,2^{k+1})$ with $\rho m/4\le k\le3m$ can contribute for
large $m$ since $x/2\le Tx\le2x$. On each such octave the
initial signed difference is
$$
  ((\mathcal T-I)u)(x)=\frac{3{\bf1}_{x\equiv2\ (3)}-1}{2x}
                                  +O(2^{-2k}).
$$

Partition into intervals of length $2^i$, freeze the weight
$1/(2x)$ and apply [Local progression laws (1)][prog] with
modulus three. Since $j\ge\lfloor i/4\rfloor$, pushing this
signed octave costs $O_A(i^{-A}+2^{i-k})$ in total variation.
This uses positivity and the mean-zero numerator on full
periods, with an $O(2^{-i})$ endpoint error absorbed in the
first term. Sum over $k,j$ with $A>3$ to get (4).

On this range of $z$ one can restrict both sides in (4) to
$\tau_b(z)=m-i$. The resulting measures are exactly the
restrictions of $\mathcal T^i\mu_m$ and
$\mathcal T^{i+r}\mu_{m+r}$. Indeed an earlier visit to $b$
followed by another would put $z$ on a fixed cycle through
$b$, excluded at this height. Outside the range, the discarded
mass is $o(1)$ uniformly by (2) and the deterministic one-step
bounds. Thus the two pushed **first-visit** measures differ by
$o(1)$ in total variation.

## 4. Changing the rank

Give $x$ an auxiliary independent uniform $v\in(0,1)$,
and mark its explanation at $t=3^{Q_m(x)}2^{-m}(x-v)$.
Fix $D>0$. Define $R_J(x,v;m)$ to be the number of matches
$$
 y_d=3^d x-\lfloor3^d v\rfloor,\qquad
 \tau_b(y_d)=m,\qquad Q_m(y_d)+d=Q_m(x),\qquad 1\le d\le J
$$
with $J=\lfloor D\sqrt m\rfloor$. This counts lower successful
grades within $J$ of the marked grade, up to null endpoints.

For $s=m$ or $s=m+r$ cut after $u=s-(m-i)$ steps and put
$z=T^u x$. We claim
$$
 \lim_{\delta\downarrow0}\limsup_m\sup_{0\le r\le i}
 \int \frac{|R_J(x,v;s)-R_J(z,0;m-i)|}{\sqrt m}\,
                                     d\mu_s(x)\,dv=0,              \tag{5}
$$
where $v=0$ means the displayed integer formula, hence the
canonical comparison arms $3^d z$.

To see this fix $d\le J$ and $v$ and restrict to the central
octaves in §2 for date $s$. Use a fair tape for the low bits
of $x$. At the cut compare these two arms, giving each the
indicated **adjusted** grade,
$$
 \begin{array}{c|c}
       T^u y_d & d+Q_u(y_d)\\
       3^d z   & d+Q_u(x).
 \end{array}
$$
Both are of the form $3^{\rm grade} U+c$ with the same unread
tape $U$ and integer intercepts of log size $O(1+u+d)$, by
the affine formulas on fixing the low $u$ bits. Consequently
in the notation of [Ties (1)][ties] the logarithm of two plus
the normalized displacement is $O(1+u+d)$. The expected
absolute grade difference on the initial bits is $O(\sqrt u)$
by the two binomial marginals, since $3^d$ is odd. Applying
Ties conditionally at this cut, then averaging, gives
$$
 \Pr(\text{different classes at } B_s)
   \ll \frac{1+\sqrt u+\sqrt{1+u+d}}{\sqrt{B_s-u}},
              \qquad B_s=\lfloor\alpha s\rfloor,
$$
where the second arm starts at the cut. Take $2\delta<\alpha/2$.

Different classes means different grades or states. This
comparison depends only on the first $B_s$ bits because
matching grades give equal coefficients on the unread tape.
At these heights no arm can visit $b$ up to that comparison,
by the halving bound. Thus agreement implies the two match
tests give identical answers, including the first-visit
condition. Transfer the displayed bound by §2, sum over $d$,
divide by $\sqrt m$ and integrate over $v$. The central cost
has upper limit $O_{C,D,\alpha}(\sqrt\delta)$ and the omitted
cost is bounded by $D$ times the tail in (2). Let $\delta$ go
to zero and then $C$ to infinity. This proves (5).

The real weight also survives this operation. For $x$ central,
$z=3^{Q_u(x)}2^{-u}x+O(2^u)$, whereas $z\ge x/2^u$.
Hence $a(x)=a(z)(1+o(1))$ uniformly, taking $\delta$ small.
Here $a(x)=3^{Q_s(x)}2^{-s}x$ and $a(z)$ uses time $m-i$.
Likewise the difference between $t$ and $a(x)$ tends uniformly
to zero. The marked measure $g(t)\,dt$ in these coordinates is
$a(x)g(t)\,d\mu_s(x)\,dv$. We can replace the factor by
$a(z)g(a(z))$ at vanishing cost by continuity and (2).

## 5. Removing the average

Assume first $g\ge0$. For a bounded Lipschitz test $f$ let
$L_m(f)$ denote its integral against the marked measure of §4
for the **full** lower rank divided by $\sqrt m$. Define
$L_m^D$ with the cutoff $\lfloor D\sqrt m\rfloor$. Sections
3–4 give
$$
 \lim_{\delta\downarrow0}\limsup_m
 \sup_{0\le r\le\lfloor\delta m\rfloor}
     |L_m^D(f)-L_{m+r}^D(f)|=0.                                  \tag{6}
$$

Indeed on date $m+r$ using the cutoff and denominator of date
$m$ costs $O_D(\delta+m^{-1/2})$ in the argument of $f$. After
(5) both new tests are identical bounded functions of $z$, so
(4) with the first-visit restriction applies.

One can now remove $D$. The mark conditional on a given $t$
is uniform among the successful grades there. The mass of
marks outside $|q-m/2|\le C\sqrt m$ tends uniformly to zero
as $C$ increases by (2). On marks inside, the integral of the
rank error divided by $\sqrt m$ is bounded by
$(2C+1)$ times the mass of marks outside
$|q-m/2|\le(D-C)\sqrt m$. This counts ordered pairs at each
$t$ by first choosing the distant mark and then any central
one. Take $C$ large, then $D$ large. This proves (6) for $L$.

By [Fibres §§2–3][fib], the Cesàro mean of $L_m(f)$ converges
to $\nu P_g\,\mathbb E f(|N(0,1/2)|)$. The same holds for
averages over $[m,m+\lfloor\delta m\rfloor]$ for every fixed
$\delta>0$ by subtraction. Now (6) gives that limit at every
date, including for $f=1$.

Finally, at each $t$ the rank plus an independent uniform
$(0,1)$ variable is uniform on $(0,K_m^b(t))$. This addition
costs $o(1)$ after scaling. In the nonzero mass case normalize
by the mass and apply the inversion in Fibres §3. In detail
the scaled multiplicities are tight by the uniform product law,
and for any subsequential limit $Z$ the product $UZ$ with an
independent uniform $U$ has the half-normal law just obtained.
Its density $\int_{(s,\infty)}z^{-1}dP_Z(z)$ determines the
law of $Z$ by differentiation, giving (1). Zero limiting mass
is immediate. Subtract positive and negative parts to conclude.
