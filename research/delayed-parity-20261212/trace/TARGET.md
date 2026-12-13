# Which residues of the first visit to one become uniform?

**PROPOSED written theorem.** Fix **any** positive integer a
prime to three, in particular $a=1$. Draw x uniformly from
1 through X and condition on its trajectory hitting a.
Use the first hitting time t under the shortcut map T and
the odd count q through the step arriving at a. Put
$L=\log_2 X,\ \gamma=\log_2 3,\ \mu=1-\gamma/2$.

Let $\Lambda$ be any finite-index sublattice of $\mathbb Z^2$
which may change with X. Then
$$
 \boxed{\begin{gathered}
  (t,q)\bmod\Lambda\ \text{is asymptotically uniform
  in sum norm}\\
  \Updownarrow\\
     \min_{0\ne(r,s)\in\Lambda^*}
                \sqrt{L(r+s/\gamma)^2+s^2/\gamma^2}
                                     \longrightarrow\infty .
 \end{gathered}}                                                   \tag{1}
$$
Here $\Lambda^*$ is the dual lattice in the ordinary dot
product. In the sufficient direction one can retain an arbitrary
polynomial phase of the input as in [QUOTIENT (2)](QUOTIENT.md),
with the comparison measure **uniform on the quotient times
the unconditional input phase average**. Thus QUOTIENT §1
applies with $B=L$, including its obstruction to uniformity
of t alone at fourth-root scale. This extends the sufficient
direction of QUOTIENT §5 to an equivalence at a fixed target.
It does not assume all inputs hit a, even for $a=1$.

**Dependencies and method.** We use [TAO](../harmonic/TAO.md),
including Tao's Proposition 7.3, the simple-path product
bound of [ONE_GRADE §1](../renewal/ONE_GRADE.md) and
the offset-one case of
[PR 231, RANGE (4)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/RANGE.md).
The extra polynomial conclusion uses WEYL and QUOTIENT.
The key idea for necessity is singularity of the terminal
correction. This comes from
[Lyapunov Weaver, Paper 175, §§2,7–8](https://rstation.ai/problems/collatz/papers/175),
which proves much finer results on minimum cells with its
stated inputs. We adapt the interval inclusion of §2 to
all shortcut dates. A quantitative comparison of slowly
varying marks then lets us use only the first half of
the available binary digits, without a limiting construction
of infinite rays. The singularity step works for the whole
first-visit set of a, including orbits that go below a first.

## 1. Natural distribution of the correction at growing precision

On the hitting set $H_a$ put
$$
           V(x)=\frac{x3^q}{a2^t}
                 =\prod_{0\le i<t:\ T^i x\ {\rm odd}}
                              \frac{3T^i x}{3T^i x+1}.
$$
The states through the first visit are distinct, so
$c_*\le V\le1$ for an absolute $c_*>0$ by the simple-path
bound. Define $f(x)=\mathbf1_{H_a}(x)b(V(x))$ for
$|b|\le1$, using zero outside the hitting set. At $x\ne a$
one step preserves membership and
$|V(x)-V(Tx)|\le1/(3x)$ on the hitting set.

There is a finite positive measure $\omega_a$ on $[c_*,1]$
such that for each fixed $0<\epsilon<1$,
$$
    \sup_{\substack{|b|\le1\\ \operatorname{Lip}(b)\le X^{1-\epsilon}}}
       \left|\frac1X\sum_{x\le X} f(x)-\int b\,d\omega_a\right|
                  =o_{a,\epsilon}(1).                            \tag{2}
$$
To check this use [WEYL §§1–2](WEYL.md), just its
unweighted proof of (6). Here are the changes to the
one-step transfer. For a given Lipschitz bound
$K\ge1$ take a fixed artificial cutoff
$Y_0=(a+2)K^{1+\epsilon/2}$. At width $W\ge 2Y_0$
set $s=\log_2(W/Y_0)$. On replacing f directly by
$f\circ T$ discard the special point a and sum
$K/(3x)$, costing $O((1+K\log(2W))/W)$.
In the extra-trit comparison use pieces of length
$\lfloor2^{s/4}\rfloor$ and depth $m=\lfloor s/8\rfloor$.
Outside the first $2^m(a+1)$ points each of the m steps
has input at least $2^{-m}x$ and avoids the exceptional
point a. Thus the total error per unit width replacing
f by $f\circ T^m$ is
$$
                O\left(2^m\frac{a+1+mK\log(2W)}{W}\right).
$$
This and the direct replacement cost are $O_{a,\epsilon,D}(s^{-D})$
for every D, uniformly in K, since $K\log Y_0/Y_0$ is
bounded. The remaining TAO (1) and incomplete-piece
estimates are unchanged. Consequently the scalar
one-step comparison used for the unweighted proof of
WEYL (3) holds at every width with this error.

The nearby-date estimate, rotation matching and stopping
argument of WEYL (5)–(6) now apply with
$B=\log_2(X/Y_0)$. In particular for fixed b the means
converge, and the convergence is uniform for $K\le
X^{1-\epsilon}$ since then $B\gg_\epsilon L$ for large X.
Compactness and uniform approximation of continuous
functions by Lipschitz functions give a single limit
measure. Its mass $d_a$ is positive by TAO (2) at any
target $a\ge3$ prime to three, and by using the target 5 for
$a=1,2$. Indeed 5 passes through both.

## 2. A null carrier by covering finite prefixes

Use integer $L\to\infty$ and $X=2^L$. Set $M=L^{1/4}$,
$Z=X^{0.98}$. For a source $z\le Z$ and **each** visit
$T^t z=a$ of grade q put $A=3^q/(a2^t)$ and use the
interval
$$
                           [Az-MA,Az].
$$
Let $E_q$ be the union at grade q. The source-capped
estimate of Paper 175 §2 takes here the form
$$
                       \sum_q |E_q|\ll_a M\sqrt L .              \tag{3}
$$
For clarity, take at any covered point a representation
at that q with least t. An even z at positive t can be
replaced by $z/2$ at $t-1$ with the same center and
twice the length, so cannot be minimal. For an odd z,
suppose $z,z+1$ fuse in state and count by any deadline
$m\le t$. Then $z+1$ also reaches a at date t with grade q.
Write $2^v\Vert z+1$. Since z starts odd, the second
path also had an odd departure by the fusion date, so
$v<t$. Use $z'=(z+1)/2^v\le z$ at date $t-v$ and grade q.
Its interval has center $A(z+1)$ as right endpoint and
length $2^v MA$. It contains the original interval since
$(2^v-1)M\ge1$. This contradicts minimality.

For $2^i\le z<2^{i+1}$ and i large depending only on a
we have $t\ge i-\log_2 a$ since no step more than halves
the input. We can use deadline $\lfloor i/2\rfloor$.
The failing fusions occupy $O(1/\sqrt i)$ of this octave
by RANGE (4) and the binary period of the test. For each
z the sum of A over all visits is $O_a(1/z)$, since
the first term is at most $1/z$ and returns to a multiply
the slope by a fixed factor strictly below one. Summing
the lengths over the eligible sources proves (3), absorbing
the bounded initial octaves, including a possible date zero.

Put $\eta=X^{-0.99}$. In each $E_q$ retain only intervals
of length at least $\eta$, obtaining $E'_q$. Enlarging this
union by $\eta$ at both ends of each component costs a
factor at most three in length. Let
$$
       D_X=\{v:\ \#\{q:v\in E'_q\}\ge L/20\}.
$$
Its $\eta$-neighborhood has length $O_a(M/\sqrt L)$
by (3), counting the enlarged sets with multiplicity.
All sets use only finitely many intervals after the
length restriction, by the geometric bound on returns.

For uniform $x\le X$ outside probability $o(1)$ the following
hold. First $x>X^{3/4}$, so no visit to a is possible
through $\lfloor L/2\rfloor$. For
$\lceil L/4\rceil\le i\le\lfloor L/2\rfloor$ the grade
$Q_i(x)$ takes at least $L/12$ distinct values across
these dates, and
$$
                 x3^{Q_i}2^{-i}\le X^{0.97}
$$
simultaneously. Indeed the departure parities are iid
fair through L, and these facts follow by binomial
concentration, since $\mu/4>0.03$. Write
$T^i x=x3^{Q_i}2^{-i}+R_i$. We have $R_i\le M$ except
on $o(L)$ of these dates with probability tending to
one. In fact the square-root moments are uniformly
bounded by the affine recursion since
$(1+\sqrt3)/(2\sqrt2)<1$. Apply Markov twice, first
for each date and then to the fraction of bad dates.

If such an x hits a, at each retained date set $z=T^i x$.
Then $z\le Z$ and the **remaining first visit** has
slope A with $Az=V(z)\ge c_*$. Hence $MA\ge\eta$ for
large L. Moreover
$$
                 V(x)=A(z-R_i)\in[Az-MA,Az].
$$
The remaining grades are distinct whenever the prefix
grades are distinct. Therefore $V(x)\in D_X$ for all but
$o(X)$ hitting inputs. Apply (2) with the function one
on $D_X$, falling linearly to zero at distance $\eta$.
It follows that the $\eta$-neighborhood carries mass
$d_a-o(1)$ of $\omega_a$, while its length tends to zero.
Pass to a subsequence with summable lengths and summable
missed masses. The limsup is a Lebesgue-null carrier.
This proves singularity.

## 3. A normal variable independent of the correction

Conditionally on hitting a we have
$$
  \left(\frac{t-L/\mu}{\sqrt L},\ V(x),\ x/X\right)
                \ \Longrightarrow\
          \mathcal N(0,\sigma^2)\otimes
                      (\omega_a/d_a)\otimes\operatorname{Unif}(0,1),
                    \qquad \sigma=\frac{\gamma}{2\mu^{3/2}}.     \tag{4}
$$
We include the independence argument. Test the first
coordinate by a bounded Lipschitz function h and the
second by a fixed bounded Lipschitz b. Use zero on
nonarrival. Apply the transfer of §1, adding the number
i of synthetic steps already taken to t in the argument
of h. The proof of the one-step estimate is unchanged.
Off a the updated time is exact, and after m steps it
is readable using the state with the addition $i+m$
whenever all inputs through the preceding step exceed a.
This condition holds off the same small initial segment
as in §1. The Lipschitz cost for b is as before.

Stop the synthetic walk of widths $X2^{-S_i}$ as soon as
it falls to at most $2^R$, for fixed large R. All widths
used before stopping exceed $2^R$. The summed error is
$O_{a,b,h,D}(R^{-D})$ for every D, uniformly in $L>R$,
by the visit argument of WEYL §1. Write J for the stopping
date. It is the first passage of the fair positive-drift
walk $S_i$ at $L-R$. Thus
$$
                (J-L/\mu)/\sqrt L
                     \Longrightarrow\mathcal N(0,\sigma^2).
$$
Indeed $\max_{j\le n}S_j-S_n$ has uniformly exponential
tails by reversing the increments and summing exponential
bounds for a walk of negative drift. Apply the ordinary
central limit theorem at
$n=\lfloor L/\mu+v\sqrt L\rfloor$ for each fixed v.

At stopping, actual remaining starts are at most $2^R$.
Among those that hit a the remaining times are bounded
in terms of a and R, even without any uniform estimate
for growing R. For fixed R they cost $o(1)$ on the
normalized scale, leaving h of the normalized J.
The mean of the hit mark b at the remaining width is
$\int b\,d\omega_a+o_{R\to\infty}(1)$ by (2), uniformly
on $[2^{R-1},2^R]$. First let L grow, then R. This
proves the product limit for the first two coordinates
after dividing by $d_a$. Replacing X by $cX$ for fixed
$0<c<1$ shifts the centering by $O_c(1)$ and changes
the normalization by a factor tending to one. This
gives the independent last coordinate.

## 4. Surviving characters

Sufficiency in (1) follows by stopping first at the
moving floor $\lfloor\sqrt X\rfloor$. For large X it
is at least a. Discard floor arrivals that never hit a,
and add the remaining clocks from the arrival state,
as in QUOTIENT §5. Divide by the hitting probability,
which tends to $d_a>0$. The same proof gives the stated
polynomial extension.

For necessity suppose the minimum in (1) stays bounded
on a subsequence. As in QUOTIENT §2 choose dual vectors
with
$$
              (u_L,v_L)=(\sqrt L(r+s/\gamma),-s/\gamma)
                                 \longrightarrow(u,v).
$$
Not only the chosen character but each fixed nonzero
integer multiple is eventually nontrivial on the quotient.
Otherwise infinitely often both multiplied coordinates
r,s are integers, bounded and with the multiplied
$r+s/\gamma$ tending to zero. This is impossible by
irrationality and the nonzero choice of vector.

On hits the second coordinate of the scaled clock plane
after centering is exactly
$$
        t-\gamma q-L=\log_2(x/X)-\log_2(aV(x)).
$$
By (4) the limiting modulus of the expectation of the
m-th multiple, for any fixed positive m, is
$$
  \exp(-2\pi^2\sigma^2 m^2u^2)
       \left|\frac{\log 2}{\log 2+2\pi i m v}\right|
       \left|\frac1{d_a}\int e(-m v\log_2 z)\,d\omega_a(z)\right|.
$$
The logarithm at zero causes no problem since the last
coordinate in (4) has no mass there. The first two factors
are positive. If $v=0$ the third factor is one. Otherwise
the pushforward of $\omega_a/d_a$ by $-v\log_2 z$ modulo
one is singular, by §2 and Lipschitz continuity on
$[c_*,1]$. It cannot have every positive Fourier coefficient
zero, by uniqueness of Fourier coefficients for probability
measures on the circle. Some fixed m thus gives a nonzero
limit in modulus. This contradicts sum-norm uniformity,
proving (1).

The need to pass to a multiple is specific to this proof
at a fixed target. We have not proved that the transform
of each fixed-target correction law has no real zero.

## 5. Individual clocks and finite target sets

For first arrival at one, let m vary with X. Each of the
following individual clocks modulo m is asymptotically
uniform on arrivals precisely under
$$
     m=o(\sqrt L),\qquad
        \frac{\sqrt L}m\|km\beta\|\longrightarrow\infty
                        \quad\text{for every fixed }k\ge1,        \tag{5}
$$
where the norm is distance to an integer.

| Reading | $\beta$ |
|---|---:|
| Shortcut date t | $1/\gamma$ |
| Number of odd departures q | $\gamma$ |
| Ordinary total steps $t+q$ | $\gamma/(\gamma+1)$ |

For t use QUOTIENT (4). For q the dual in (1) consists
of $(k,j/m)$ with integers k,j. If its scaled length is
bounded then k is bounded, and for any such k choose j
nearest to $-km\gamma$ to minimize the first term. This
gives (5), using $j\ne0$ when k is zero. For $t+q$ the
dual consists of $(k+j/m,j/m)$, so choose j nearest to
$-km\gamma/(\gamma+1)$ instead. The ordinary count identity
here uses the target one, which cannot be the intermediate
value $3x+1$ removed at an odd shortcut step.

In each row let m run through growing convergent denominators
of the indicated irrational number and put $X=2^{m^4}$.
Then (5) fails already at $k=1$. The discrepancy from uniform
stays bounded away from zero along this sequence. Indeed
a subsequence tending to uniform would still fail the necessary
criterion. For every fixed m all three readings are uniform
in the limit.

The joint criterion also works for first entry to any
**fixed finite nonempty set** of positive integers containing
an integer prime to three, using the shortcut clocks. The
label is the first target reached. In §1 test each such
label separately, with finitely many exceptional inputs
in the one-step comparison. The sum of the hit densities
is positive by containing the event of ever hitting the
given target. Each positive-mass label inherits singularity
by domination from the corresponding single-target law.
For a multiple of three the hitting density is zero since
only dyadic multiples can reach it. The proof of (4)
works separately for the remaining labels. In §4 we now
push forward the finite mixture on pairs $(a,z)$ by
$-v\log_2(az)$ modulo one. This is still singular for
$v\ne0$, even without observing the label. Sufficiency
allows retaining the label as in QUOTIENT §5.

[Exact checks](check_target.py) test 34,401 interval
inclusions, including the odd-source replacement after
counted fusion, and 112,774 affine splits at first visits.
They check the finite identities used in the covering
argument, without testing the limiting distribution.

## 6. First square and other sparse targets

The finite-set conclusion extends to a fixed set A containing
an integer prime to three and satisfying
$$
                 \#(A\cap[1,W])\ll W^\theta
                                \quad\text{for some }\theta<1 .
$$
For example one can take the first **perfect square** on
the shortcut trajectory. Here are details of the necessary
uniformity in the truncation.

First the ordinary distributions of first-entry labels
converge in sum norm, including a separate label for a
missing hit. Test them by any function bounded by one.
The resulting mark is invariant off A. In the scalar
one-step comparison of §1 use $m=\lfloor\sqrt{\log_2 W}\rfloor$
and pieces of length $2^m$ for TAO (1). At input sizes
up to $2W$, the fraction at which a visit to A in the
first m steps may affect the test is
$$
       O\left((m+1)2^m\,\#(A\cap[1,2^{m+1} W])/W\right).
$$
Indeed each step at most doubles a positive integer and
has at most two predecessors per target. This error and
the incomplete piece are smaller than any inverse power
of $\log W$, and so is the TAO comparison. This includes
the error from the initial single step. The nearby-date
and stopping proof of WEYL (5)–(6) therefore gives the
Cauchy property uniformly over all the tests. Completeness
of $\ell^1$ gives the claimed convergence and tightness.
Total hit mass has a positive limit as before.

Restrict now to $A\cap[1,M]$. For any x at which the
first A label lies in this truncation or no hit occurs,
the truncated test gives exactly the same reading. Thus
the upper limiting probability of disagreement tends to
zero as M grows. This proves sufficiency from the finite
case, including the polynomial assertion and the full
label. For necessity use first the unconditioned finite
measures on hits recording $(a,\log_2(aV))$ with the
label a. Their weak limits for the truncations are
Cauchy in total variation by the same disagreement
bound applied to bounded continuous tests. Their limit
is supported on a countable union of the null carriers
in the second coordinate, as each truncation has that
property. The joint weak limit including the independent
Gaussian and uniform coordinates follows by the same
approximation from (4). Normalize by the limiting hit
mass. The argument with a fixed multiple in §4 therefore
still applies.

The same proof even allows
$\#(A\cap[1,W])\ll W\exp(-(\log W)^\alpha)$ with any fixed
$0<\alpha<1$. Take $m=\lfloor(\log W)^{\alpha/2}\rfloor$
in the label comparison. Its error still beats every
inverse power of $\log W$.

## 7. Ordinary steps at other targets

If using the ordinary map with $3x+1$ as a separate step,
first look for the shortcut entry to
$$
              A'=A\cup\{u\ge1:u\text{ odd},\ 3u+1\in A\}.
$$
This preserves each sparsity condition above. If the entry
label belongs to A, stop immediately. Otherwise add one
ordinary step and one odd departure. This is exact because
the only deleted intermediate values are $3u+1$ for odd u.
The resulting pair of ordinary time and odd departures
is $(t+q,q)$ with either $(0,0)$ or $(1,1)$ added.

Whenever $A'$ contains an integer prime to three and meets
the stated size conditions, use (1) with the lattice pulled
back by $(t,q)\mapsto(t+q,q)$. Sufficiency follows since
the possible translations depend only on the entry label.
For necessity return to the shortcut coordinates. The
added shifts are $(0,0)$ and $(0,1)$. On the normalized
first coordinate these have no effect, and on
$t-\gamma q-L$ the second choice adds $-\gamma$.
Thus in the argument of §4 one translates each label's
singular log correction by a constant. Their countable
mixture remains singular. In particular (5) for ordinary
total steps applies also to the first ordinary perfect
square, using its own hitting event.
