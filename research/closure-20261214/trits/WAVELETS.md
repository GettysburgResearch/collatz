# Local recovery of ordinary labels from the one-trit profile

**PROPOSED written theorem, source-qualified.** The profile in
[PR 239, NOMINAL][N] was already known to determine invariant marks
up to constants by [RIGID][R] and [INVERT][I]. Those arguments
use the harmonics of the entire profile. Here the values on **any
open arc** suffice. We give a local recovery formula for the
centered marks of typical individual odd integers in a moving
octave.

The mechanism is a one-sided discontinuity of the real stationary
density. All its relevant dyadic copies can be read as ordinary
landings of a prescribed rational input. A difference at scale
three lets us discard a potentially long sum over large translates
uniformly. The remaining translates involve grades that separate
when we change the observation radius.

## 1. Statement

Take $|F|\le1$ on the positive integers with $F(Tx)=F(x)$ for
the shortcut map $T(x)=(3^e x+e)/2$, $e=x\bmod 2$. Let p and V
be the ordinary mean and variance, $P=P_F$ its continuous
one-periodic nominal trit profile of [HARMONICS][H] and [NOMINAL][N],
and $\gamma=\log_2 3$. This is the profile for the invariant
test after the displayed number of odd steps. Use natural logs
in $\ln$ and binary logs in $\log_2$.

For a fixed real smooth $\psi$ compactly supported in $(-1,-1/2)$
with integral zero, set
$$
 W_M(a)=-\int (2^M a+t)\psi'(t)
                P\left(\log_2(3(a+2^{-M}t))\right)\,dt .
$$
Let a be uniform on the **odd** integers of $[A2^n,B2^n)$ for
any fixed $1\le A<B\le2$. Put $M_j=\lfloor8^j\sqrt n\rfloor$.
There is a real constant $c_\psi$, given in (4) below and
nonzero for some such test, with
$$
 \boxed{\displaystyle
 \lim_{J\to\infty}\ \limsup_{n\to\infty}\,
    \mathbb E_a\left|
     \frac1J\sum_{j=1}^J W_{M_j}(a)-c_\psi(F(a)-p)
             \right|^2=0 .}                                      \tag{1}
$$
The test and constant are independent of the mark. Each
observation uses a one-sided window within $O(2^{-n-M_j})$
of $\log_2(3a)$ modulo one. In particular a fixed compact
subinterval of any open arc can be used by choosing A and B
in advance and taking n large.

One sufficient condition for constancy is therefore the following
on **one** nonempty open arc U:
$$
 \boxed{\displaystyle
 \lim_{\rho\downarrow0}
 \sup_{\substack{0<h\le\rho\\[u-h,u+h]\subset U}}
      \frac{|P(u+h)-2P(u)+P(u-h)|}{h}=0 .}                        \tag{2}
$$
This is the local version of the little Zygmund condition.
Even $C^1$ on any open arc suffices, by choosing a smaller arc.
For the ordinary success mark, (2) on some U is equivalent to
universal convergence. We do not prove this regularity.

Besides the references above the inputs are
[DENSITY §1 and (4)][D], the translated trit estimate
[SLIDING (2)][S] and the pair law [AFFINE (1)][A], with their
dependencies. We include the moving dyadic regularity argument,
as taking a continuity assertion at a fixed point would be
insufficient.

## 2. The sampled distribution and the constant

Let f be the bounded, left continuous stationary density in
[DENSITY][D], extended by zero on $(-\infty,0]$. It is positive
on the positive axis, $f(x)\ll(1+x)^{-2}$ there and
$$
                    f(x)=f(2x)+\tfrac13 f((2x-1)/3).
$$
Write $f_0(x)=\lim_{m\to\infty}f(2^{-m}x)$, for integral m.
The values stabilize once the arguments are in $(0,1)$, by
the equation. Thus $f_0$ is multiplicatively two-periodic.
Take $H(s)=2\sum_{y>0\ {\rm odd}} F(y)f(y-s)$, $b=H(0)$.

In the sense of pullbacks of distributions, with
$s=a+2^{-M}t$, we have
$$
 W_M(a)=\tfrac12\sum_{l\in\mathbb Z}
       \int\psi(t)\left[H(2^l s)-H(3\cdot 2^l s)\right]dt.       \tag{3}
$$
To see this, with positive Fourier sign put
$A_0(u)=H(2^u)-b\mathbf1_{u<0}-p\mathbf1_{u\ge0}$ as in
[PACKETS][K]. Periodize $A_0$ and add $(b-p)\{u\}$ to get C.
The sum defining the periodization converges against smooth
compact tests. At negative infinity use [ASYMMETRY (2)][Y].
At positive infinity use [PACKETS §§1–2][K] or equivalently the
smooth octave estimate of [HARMONICS §1][H] after replacing
the kernel f by its integral. For the latter replacement,
against a fixed smooth weight on the octave of size X, the
inverse-square bound costs $O((\ln X)/X)$ by integrating the
first moment to X and using the tail for the rest.
For Fourier coefficients of the periodization use a smooth
compact partition summing to one on unit translates, or the
sharp cut argument in [RIGID §1][R].

By [RIGID (3)][R], at each nonzero integer n with
$z=2\pi i n/\ln2$,
$$
          \widehat C(n)=\widehat A_0(n)+\frac{b-p}{z\ln2}
               =\frac{2(1-z)}{3^z-1}\widehat P(n).
$$
Hence $P+P'/\ln2$ differs by a constant from
$\frac12(C(u-\gamma)-C(u))$. In a local real coordinate u
we may use C in the form
$$
     \sum_l[H(2^{l+u})-b\mathbf1_{l<0}-p\mathbf1_{l\ge0}]
                 +(b-p)u ,
$$
as follows by shifting the cutoff. Substitute
$u=\log_2(3s)$ and integrate against $\psi(t)$. Constants
disappear and integration by parts on the left yields (3).

The constant in (1) is
$$
 \boxed{\displaystyle
 c_\psi=\int\psi(t)
       \left(\frac23\sum_{q\ge0}3^{-q}f_0(-t/3^q)
                                      - f_0(-3t)\right)dt .}      \tag{4}
$$
It is nonzero for some test. Indeed $f_0$ is nonconstant even
almost everywhere. Otherwise left continuity gives a common
positive value on $(0,1]$. The density equation just above
$1/2$ contradicts this by continuity at 1 and constancy on
$(0,1)$. The expression in parentheses is also nonconstant
almost everywhere, using the variable $\log_2(-t)$ on one
period. On the character $e^{2\pi i n\log_2(-t)}$ with
$w=e^{2\pi i n\gamma}$ its multiplier is
$$
          \frac{2/3}{1-w^{-1}/3}-w=\frac{1-w}{1-w^{-1}/3},
$$
which vanishes only at $n=0$. Smooth tests of mean zero on
the open interval thus give the assertion.

## 3. Reading all the small dilations

Extend F to positive rationals of denominator a power of
three by applying T until the denominator clears. Use M
between $\sqrt n$ and $C\sqrt n$ with any fixed C and take
$c=1,3$. We claim, uniformly for our a and the support of
$\psi$, that
$$
 \begin{split}
 \tfrac12\sum_{i\ge0}\big[H(2^{-i}cs)-H(2^{-i}ca)\big]
    =\sum_{q\ge0}3^{-q} F(ca/3^q)f_0(-ct/3^q)+o(1).
 \end{split}                                                       \tag{5}
$$

Here is the required estimate for the individual summands.
Write $a'=ca$ (odd), $Q=\lfloor M^{1/8}\rfloor$ and
$h=-ct2^{-M}>0$. For $x=y-2^{-i}a'$ compare $f(x+2^{-i}h)$
with $f(x)$. In i iterations of the density equation a
word with q odd bits gives the term
$$
          3^{-q} f\big((2^i x-B_w)/3^q\big),\qquad
          B_w=\sum_{r=1}^q2^{a_r}3^{q-r},
         \quad 0\le a_1<\cdots<a_q<i .                            \tag{6}
$$

**Large q.** The change of the entire sub-sum for $q>Q$
is $O_D(M^{-D})$ uniformly in x and i for every D. To verify
this, regard the sub-sum as the density of the part of the
stationary law with those outer i maps. Its mass in the window
$(x-2^{-l},x]$, multiplied by $2^l$, changes by
$O(2^{l-i}h)$ on shifting x, since this part is dominated
by the bounded full density. Use $l=i+\lfloor M/2\rfloor$.
The difference between this average and the sub-density is
$O_D(M^{-D})$ at either point. Indeed telescope the successive
halvings of the window as in [DENSITY (2)–(3)][D]. Retain only
the words with those outer i maps. Every word retained has
total grade greater than Q, and the cited absolute bound
summed at each grade is smaller than any inverse power of
the grade uniformly in the argument. The limiting value is
the specified one by left continuity of the finite sub-sum.

**Small q.** For $q\le Q$ let $p'=2^iy-a'-B_w$. Unless
$p'=0$ the two arguments $p'/3^q$ and $(p'+h)/3^q$ give f
values differing by $O_D(M^{-D})$, uniformly. Negative
$p'$ is immediate. For positive $p'$ use the same
telescoping estimate, now starting with window length
$2^{-\lfloor M/2\rfloor}$, and discard the changes at
grades above Q. At every depth $l\ge\lfloor M/2\rfloor$ and
grade at most Q, the offsets B in that estimate satisfy
$$
            |2^l p'/3^q-B|\gg 2^{l-M/8}3^{-q}.
$$
Indeed choose an integer j between $l-M/8$ and l with no
exponent of B in $[j-5Q-5,j)$. The excluded length is
$O(Q^2)=o(M)$. The part of B above the gap is a multiple of
$2^j$ and cannot equal $2^l p'/3^q$, since if nonempty
its binary valuation is less than l. The gap in value is
at least $2^j/3^q$. The part below the gap is smaller than
half this bound by (6). This is the gap argument of
[RESIDUAL §1][L]. The lower bound still holds after adding h
to $p'$. Thus the half-cells at each fixed depth and grade
in [DENSITY (2)][D] are empty on the positive support or lie
exponentially far in the tail, and they are disjoint there.
Their total is exponentially small in l by the density tail,
even after the dilation by $3^Q$. The initial window changes
by $O(2^{M/2}h)$. This proves the estimate.

For each q the integers $p'$ in this calculation are distinct
across all pairs $(y,w)$. Indeed for fixed q the $B_w$ are
distinct modulo $2^i$, since the residue $-B_w/3^q$ modulo
$2^i$ determines the parity word. In summing absolute errors
with weight $3^{-q}$ we may first take $|p'|\le3^q M^E$,
then bound the rest by the quadratic tail. Taking E and D
sufficiently large gives any inverse power of M after
summing over $q\le Q$. For the large-q bound, first restrict
$|x|\le M^E$ and use the full density tail on the remainder.
All estimates are uniform in i.

**The exact zero.** A term with $p'=0$ contributes
$3^{-q}F(y) f_0(-ct/3^q)$ after including the mark.
Over all $i\ge0$ and odd positive y there is exactly one such
term per q. In fact $2^iy=a'+B_w$ means the rational input
$a'/3^q$ gave precisely this word and now equals y. To
check the word condition, evaluating at the parity residue
modulo $2^i$ in (6) gives exactly the required input residue.
The time i is the first odd state after q odd departures,
including the initial odd state when $q=0$. This gives both
existence and uniqueness, and $F(y)=F(a'/3^q)$.

For $q\le Q$ this date is at most $n+O(1+Q^2)$. Halvings
from states at least two cost at most $\log_2 a'+q$, since
each odd step raises the positive part of the logarithm by
at most one. There are at most $q+1$ runs and within each,
halvings below two cost at most $2+\gamma q$ by the denominator
bound. Thus summing the preceding estimates through $i=2n$
finds every required term. For $i>2n$ use the summable
uniform modulus at positive integers of [ASYMMETRY (2)][Y]
on both H arguments. The missing q tail is $O(3^{-Q})$,
proving (5).

## 4. A uniform cutoff at large dilations

It remains to analyze (3) for $l>0$. Put $r=2^M a$ and
choose a large fixed integer K. The indices
$1\le l\le M-K-1$ together cost $O_D(K^{-D})$ for any D,
since $2^l ca$ is even, the zero shift gives a constant,
and the sum modulus at positive integers of
[ASYMMETRY (2)][Y] applies with displacement $O(2^{l-M})$.
Negative integers stay on the zero part of f.

For the other end take $l=M+k$ with $k\ge K$. Introduce
two smooth averages, for real v and $X=2^v$,
$$
 \begin{aligned}
 U(v)&=X^{-1}\sum_{y\ge1}F(y)\psi(y/X-r),\\
 B_*(v)&=2X^{-1}\sum_{y>0\ {\rm odd}}F(y)\psi(y/X-r)
                     =2U(v)-U(v-1).
 \end{aligned}
$$
The last identity uses invariance under doubling.
Integration against f and its quadratic tail give
$$
      \int\psi(t) H(2^v(r+t))\,dt
                         =B_*(v)+O((1+v)2^{-v})\qquad(v\ge1).
$$
Indeed after substituting the argument z of f the shift in the
test is $z/X$. The normalized sum of absolute changes of the
test on the odd grid is $O(\min(1,z/X))$, uniformly in r.
Integrate this against f.

For $v\ge K$ the translated trit estimate implies
$$
       2U(v+1)=U(v)+U(v+\gamma)+O_D(v^{-D})                       \tag{7}
$$
uniformly in r here. Split the sum into evens and odds.
For the odd sites y the new index $m=(3y+1)/2$ ranges
over $2\bmod3$, and the test becomes
$\psi((m-1/2)/(3X)-r)$. Dropping the $1/2$ costs
$O(X^{-1})$. Replacing that class by a third of the full
sum gives (7) by [SLIDING (2)][S] at modulus three with
the invariant label as terminal test. For the smooth weight,
use partial summation, taking the estimate on subintervals of
length at least $\sqrt X$ and a trivial bound below that.

In particular
$$
 \begin{split}
 U(v)-U(v+\gamma)&=2(U(v)-U(v+1))+O_D(v^{-D}),\\
 \sum_{k\ge K}\big[B_*(k)-B_*(k+\gamma)\big]
                            &=2 B_*(K)+O_D(K^{-D}).
 \end{split}                                                       \tag{8}
$$
The second line follows by telescoping at k and $k-1$,
increasing D in (7). For this step $U(v)\to0$ at each fixed r
by the ordinary mean and $\int\psi=0$. No uniform rate of
that limit is required. This proves that in (3) all the terms
with $l\ge M+K$ together equal $B_*(K)+O_D(K^{-D})$.
The endpoint $B_*(K)$ is important.

## 5. The remaining finite probes

From now on center the mark by replacing F by $F-p$. The
profile is unchanged by linearity since a constant mark has
zero profile by [NOMINAL][N] (its trit sum is bounded before
normalization). Write G for the centered mark.

For each fixed q and $c=1,3$,
$$
                 G(ca/3^q)-G(a)\to0\quad\text{in }L^2(a).
$$
For example condition on the residue of a through d binary
places. At fixed q the probability that the rational arm has
had fewer than q odd steps by d can be made arbitrarily small
by taking d large, by the parity bijection with first bit one.
On any remaining residue write $a=2^d v+b'$. After d steps
both arms are integral and have the form $3^g v+c'$ with
fixed $g\ge0,c'\in\mathbb Z$. Apply [PACKETS (4)][K] to
each with the common v, using boundedness to discard the
exceptional residues. Thus (5), the geometric tail and (4)
give a contribution from $l\le0$ of
$$
                           c_\psi G(a)+o_{L^2(a)}(1).
$$
Here $\sum_{q\ge0}3^{-q}f_0(-3t/3^q)$ consists of the term
$f_0(-3t)$ and one third of the first series in (5) at $c=1$.

For $M-K\le l<M+K$, each term of (3) uses marks only at
$$
                       c\,2^{M+k}a+v,\qquad
      c\in\{1,3\},\quad |k|\le K,\quad v\text{ odd}.
$$
Truncate to $|v|\le L_K$ with $L_K$ sufficiently large
depending on K, at total cost at most $1/K$ by the quadratic
tail of f. The endpoint in (8) has the same form without a
tail. Consequently
$$
 W_M(a)=c_\psi G(a)+\sum_{\sigma\in\Sigma_K}
            d_\sigma\,G(c_\sigma 2^{M+k_\sigma}a+v_\sigma)
                +O(1/K)+o_{L^2(a)}(1),                            \tag{9}
$$
with finite indices, bounded coefficients depending only
on K and the test, and **all $v_\sigma\ne0$**. The little-oh
is for $n\to\infty$ at fixed K and fixed $M/\sqrt n$ range.

Take $l=M+k_\sigma$. The shortcut after l steps from such
an arm has the form
$$
             3^d a+e',\quad
     d=Q_l(v_\sigma)+\log_3 c_\sigma,\quad e'=T^l v_\sigma
$$
using the signed map on v. This follows from the parity
identity at modulus $2^l$. A nonzero signed integer stays
nonzero. An odd departure increases absolute value by a
factor at most two, and an even departure halves it, hence
$$
       \tfrac12 M-O_K(1)\le d\le M+O_K(1),
                \qquad |e'|\ll_K 3^d .                            \tag{10}
$$
The last inequality follows by the affine expansion or by
bounding each odd step by a factor of two. In particular
there is no assumption on the orbit of any signed correction.

For two probes, one at $M_i$ and the other at $M_j$ with
$1\le i<j\le J$, (10) separates their exponents by at least
$8^j\sqrt n/4$ for all large n. The absolute expectation
of the product of the first centered mark and the conjugate
of the second is
$$
                         \ll e^{-c_0\,8^{2j}}+o(1).              \tag{11}
$$
Here $c_0>0$ is absolute, and the limit in the error first
keeps $i,j,K$ fixed. To apply [AFFINE (1)][A], write
$a=2w+1$ and take one further step on both arms. This gives
slopes $3^{d+\epsilon}$ in w for $\epsilon\in\{0,1\}$
and intercepts $O_K(3^{d+\epsilon})$. Shift w by a bounded
integer to normalize the lower intercept. Relative to that
arm the second has an integer offset at most its relative
power of three times $2^{o(n)}$. The lower spacing has
logarithm $O_{i,K}(\sqrt n)$, so the logarithm in the
denominator of AFFINE is $n+o(n)$. For an arbitrary fixed
interval of w as here, decompose the two summatory means
up to its ends into octaves. At any fixed finite number
of these octaves the erfc terms agree up to $o(1)$ since
their logarithms differ by bounded amounts. The discarded
initial segments can then be made arbitrarily small.
This gives (11) by the Gaussian tail. Bounded endpoint
adjustments in normalizing the intercept have no effect.

In (9) average over $1\le j\le J$. For each fixed K the
diagonal terms of the mean square of the probe average are
$O_K(1/J)$ by boundedness. The other terms are
$O_K(J^{-2})+o_{J,K}(1)$ by (11) since
$\sum_j j e^{-c_0 8^{2j}}<\infty$. First take n to infinity,
then J to infinity and finally K to infinity. This proves (1).

## 6. Local consequence

On a closed subinterval in U, (2) implies that on each
sufficiently short interval of length h the difference of P
from the linear interpolant at its endpoints is $o(h)$
uniformly. Subdivide repeatedly into halves and bound the
successive midpoint errors by the same small constant times
the current length. Summing the geometric series and using
continuity proves the assertion.

For each wavelet on such a subinterval take $h\asymp1/(2^M a)$
to enclose its window. The remainder contributes $o(1)$
to $W_M$. For the interpolant the derivative term in
$P+P'/\ln2$ integrates to zero, and its values differ from a
constant by $o(1)$ by continuity of P. Thus the wavelets tend
to zero uniformly there. In (1) choose a test with $c_\psi\ne0$
and A and B with phases strictly inside U. The mean square of
$F(a)-p$ tends to V by the ordinary means and doubling
invariance, so $V=0$. As in [RIGID][R], even one differently
marked integer would give positive variance by the density
of a suitable preimage set. This proves constancy.

This criterion uses variation within arbitrarily short
windows. In particular it does not follow from continuity,
and the observation scales at a given octave need not cover
a positive fraction of the phase circle.

[N]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/NOMINAL.md
[H]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/HARMONICS.md
[R]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/RIGID.md
[I]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/INVERT.md
[K]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/PACKETS.md
[Y]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/ASYMMETRY.md
[L]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/RESIDUAL.md
[D]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[S]: https://github.com/GettysburgResearch/collatz/blob/4aa2f2c275852dd43417bb4ea2a76965d7a806ca/research/coordinates-20261212/backward/SLIDING.md
[A]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/AFFINE.md
