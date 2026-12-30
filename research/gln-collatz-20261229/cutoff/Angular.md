# Quantitative bounds for slowly varying characters on ternary grids

**Explore · PROPOSED · source-qualified.** Use [Band](Band.md)
and [PR 237, Clock (1)][clock], including their inputs.
[PR 239, Flow (2)][flow] already gives the qualitative joint law
of a fixed number of landings separated on the square-root scale.
Here we target rates for **all** slowly varying characters at once.
Our main construction transports the observed functions between
grids by the exact negative-binomial kernel, without estimating
a separate arithmetic weight on each top digit.

## 1. The estimate

Use the notation of [Band §1](Band.md), in particular $F_n(z)$
is the mark b of the final odd integer after n odd departures
from $[z]_n/3^n$. The least representative may be even. The
base group is $U_n=(\mathbb Z/3^n)^\times$ with probability
measure, and b may vary with n. For a character $\chi$ let
$c(\chi)$ be the least number of trits it requires, and write
$\chi(2)=\exp(2\pi i\theta_\chi)$ with centered angle in turns.
For $2\le M\le n$ and $H\ge\sqrt n$ we get
$$
 \boxed{\quad
 \sum_{\substack{c(\chi)\ge M\\|\theta_\chi|\le1/H}}
    |\widehat F_n(\chi)|^2
       \ll \sqrt n/H+M^{-1/50} .\quad}                           \tag{A1}
$$
Thus above any fixed power of n in conductor **depth** the
remainder is a power saving. Since two generates every unit
group, nontrivial characters with $|\theta_\chi|\le1/H$ require
at least $\log_3 H$ trits. Consequently
$$
 \boxed{\quad
 \left\|\frac1H\sum_{s=0}^{H-1}R^s F_n-\mathbb E F_n
        \right\|_2^2
    \ll \sqrt n/H+(1+\log n)^{-1/50},\qquad H\in\mathbb N .\quad} \tag{A2}
$$
Use the trivial bound for $H<\sqrt n$. For larger H apply (A1)
on the band through $1/H$ and dyadic multiples of that width,
paying the squared averaging multiplier
$O(\min(1,(H|\theta|)^{-2}))$ on each. Once the width exceeds
$1/\sqrt n$ use Parseval for the rest.

In particular for marks indicating failure the bounds control
fluctuations around the mean on the finite grid. They give no
vanishing estimate on that mean. An arbitrary bounded function of
the final odd integer is allowed, including one supported at 1.

## 2. Transport with a short additional depth

Let $B_j$ average R raised to the sum of j independent positive
geometric gaps, with probability $2^{-a}$ at a. Take $B_0=I$.
For $m\ge2$, $k\ge r\ge1$, every fixed P, and the **same mark**
in both functions we have
$$
     \|E_m F_{m+k} - B_{k-r} E_m F_{m+r}\|_2\ll_P r^{-P}.
                                                                    \tag{A3}
$$
Indeed choose p uniform in $[1,3^{m+k}]$ and write $D=3^m$.
After k odd departures, including all initial and final halvings,
write v for the final odd numerator with denominator D and t
for the time. Then
$$
                 p\equiv2^t v\bmod D,\qquad
                 A_{m+k}(p)=A_m(v).
$$
Restricting to the units just restricts v to units and multiplies
the probabilities by $3/2$. Test the joint distribution with
$b(A_m(v))g(2^t v)$, $|g|\le1$. This recovers the projection by
duality, with no assumptions on the mark after the denominator
is cleared.

Before the unit restriction the expansion of [Clock (1)][clock]
uses for any fixed J
$$
       D^{-1}\sum_{i=0}^J c_i(v/D)\nabla^i\pi_t(k),\qquad
       \pi_t(a)=2^{-t}\binom ta,\quad
       \nabla u(a)=u(a-1)-u(a),
$$
with sum-norm error $O_J(k^{-(J+1)/2})$. The coefficients do
not depend on k. Convolution in t by the clock law for $k-r$
positive gaps carries **each** $\nabla^i\pi_t(r)$ to
$\nabla^i\pi_t(k)$ when $r\ge J$. This follows by expanding
the differences and using
$$
            \sum_{t\ge0}\pi_t(a)z^t
               =\frac{2}{2-z}\left(\frac z{2-z}\right)^a .
$$
Convolve the shorter joint distribution and subtract. The
sum-norm comparison times $3/2$ bounds the $L^1$ error of the
projected functions. Their suprema are bounded by one, so
increasing J gives (A3), treating bounded r trivially.
Projection to a single level commutes with R, hence the same
estimate holds with $\Delta_m$.

## 3. Local covariance comparison

Use a dyadic block $L\le m<2L$ with large L. Take
$r=\lceil m^\delta\rceil$, $V_m=\Delta_m F_{m+r}$ as in Band.
For an integer $J$ with $\sqrt L/20\le J\le L^{3/4}$ put
$D_J=J^{-1}\sum_{a<J,\ a\ge0} R^a$. We claim
$$
             \sum_{L\le m<2L}\|D_J V_m\|_2^2
                        \ll\sqrt L/J+L^{-1/50}.                  \tag{A4}
$$
The proof uses the comparison of two kernels from
[PR 248, Angular §4][ang], here on a finite unit group.

Take $q=4L-m-r\asymp L$. The two squared norms
$\|D_J V_m\|_2^2$ and $\|B_q V_m\|_2^2$ sum the covariances
$c_s$ of Band against the probabilities
$\alpha_s=J^{-1}(1-|s|/J)_+$ and $\beta_s$ respectively,
where $\beta$ is the law of the difference of two independent
q-gap clocks. We use
$$
 \beta_0\asymp L^{-1/2},\quad
 |\beta_s-\beta_0|\ll |s|/L,\quad
 \beta_s\ll L^{-1/2}\exp(-c s^2/L)\quad (|s|\le L^{3/4}).
$$
The first two bounds follow by Fourier inversion of
$(5-4\cos t)^{-q}$ on $[-\pi,\pi]$, which lies between
$\exp(-Cqt^2)$ and $\exp(-cqt^2)$. For the third, split the
difference into two independent sums of comparable length.
Each has supremum probability $O(L^{-1/2})$ by the same
inversion. One must reach magnitude at least $|s|/2$, so use
the centered exponential moment bound for that half. The total
tail beyond $L^{3/4}$ is exponentially small in $\sqrt L$.

Compare $\alpha_s$ with $\alpha_0\beta_s/\beta_0$.
Up to $M_0=\lceil L^{1/8}\rceil$ the difference is $O(|s|/L)$,
costing $O(M_0^2 L^{-3/2+2\delta})$ after multiplication by
$|c_s|$ and summation. On dyadic blocks of length comparable
to K from $M_0$ through $\sqrt L$, the coefficient supremum
is $O(L^{-1/2})$. By (B1) the cost per block is
$O(L^{-1-\eta})$. Above $\sqrt L$ the mean of $|c_s|$ per
block through $L^{3/4}$ is $O(L^{-1-\eta})$. The maxima of
the coefficients times the block lengths sum to $O(1)$
there. Negative s give conjugates. We use $\eta=.024$
in these estimates, allowed by the last inequality of Band.
Thus
$$
 \|D_J V_m\|_2^2
       =\frac{\|B_q V_m\|_2^2}{J\beta_0}+O(L^{-1-1/50}).
$$
By (A3) with P arbitrarily large, the numerator can be replaced
by $\|\Delta_m F_{4L}\|_2^2$ with negligible error. The sum
of these numerators over m is at most one by orthogonality,
proving (A4).

## 4. Sum the levels

In (A1) take dyadic blocks starting at M. In a block
$L\le m<2L$ with $m+r\le n$ we may use
$\Delta_m F_n=B_{n-m-r}V_m+O_{L^2}(m^{-10})$ by (A3).
These probability convolutions are contractions on each
frequency. For
$$
       J=\left\lfloor\min(H/4,L^{3/4})\right\rfloor
$$
the multiplier of $D_J$ has absolute value bounded below by
an absolute positive constant at $|\theta|\le1/H$.
Use (A4), with bounded L handled trivially, to pay
$O(\sqrt L/H+L^{-1/50})$ per block. These estimates sum to
the stated bound by the geometric series. For the remaining
$O(n^\delta)$ levels with $0\le n-m<r$ repeat the single-list
estimate of Band §3 with $n-m$ additional trits and the same
h of order $m^\delta$. This costs $O(n^{-1/2+3\delta})$ in
total squared norm and proves (A1).

## 5. What the bound says about a landing

Sample a unit uniformly, hold it fixed, and choose a random
one of the first H doublings before running the rational path.
For each fixed output integer the conditional probability of
that output differs from its unconditional frequency by
$O((\sqrt n/H+(1+\log n)^{-1/50})^{1/2})$ in root mean square
over units. This is (A2) with a singleton mark and the direction
of rotation reversed, which preserves the norm. Choosing b to
indicate membership in any invariant family makes the same
conclusion apply to its actual basin label. One cannot insert
a particular unit into a mean-square estimate.

The hypotheses are used at two places. The rapid **joint**
clock expansion matters in §2, because the rotation depends
on the actual elapsed time. A scalar limit theorem for elapsed
time would not suffice. Band uses short-prefix agreement of
pairs with two different starting clocks. It does not assume
independence of the two families of terminal values.

[clock]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/kernel/CLOCK.md
[flow]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/FLOW.md
[ang]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/ANGULAR.md
