# Three primes with prescribed histories of one fifth of the binary length

**PROPOSED written theorem.** We extend
[PRIME_SUMS (1)](../slopes/PRIME_SUMS.md) using
[DYADIC_PRIMES](DYADIC_PRIMES.md) and its inputs.
Additional external inputs here are the character sum
estimate and zero exclusion lemma in §2, an elementary
higher derivative estimate and the restriction theorem
in PRIME_SUMS §2.

Take any large odd n, $1\le h\le(\log_2 n)/5$, $q=2^h$.
For the positive shortcut map prescribe three initial
parity words of length h, each starting with an odd
departure. Write $r_i$ for their odd representatives
in $[1,q)$ and assume $\sum r_i\equiv n\bmod q$.
Prescribe any three fixed components of ordinary
densities $d_i$. The number of ordered representations
of n by three primes with those histories and those
components is
$$
 \boxed{\displaystyle
      (d_1d_2d_3+o(1))\frac{4n^2}{q^2\log^3 n}
         \prod_{\ell>2,\ \ell\ \mathrm{prime}}
                  \left(1-\frac{c_\ell(n)}{(\ell-1)^3}\right),}
                                                                    \tag{1}
$$
where $c_\ell(n)=\ell-1$ for $\ell\mid n$ and $-1$
otherwise. The error is uniform over the compatible
words and lengths. The joint component law on the
representations with those words thus tends in total
variation to independent samples from the ordinary law.

For example at $n=2^k-3$ one can take
$h=\lfloor(\log_2 n)/5\rfloor$ and all three words
entirely odd. This forces $p_i=2^h u_i-1$ and
$T^h p_i=3^h u_i-1$ with $u_1+u_2+u_3=2^{k-h}$.
If any integer failed to reach 1, all three primes
could lie in its particular component for every
sufficiently large k. This does not exclude those
representations or imply binary Goldbach.

## 1. The two estimates required

Use the notation of DYADIC_PRIMES with $N=n$,
$X=N/q$, $L=\log X$, $p=qv+r$ and
$w(v)=(\phi(q)/q)\log N\,\mathbf1_{p\ {\rm prime}}$.
For a component indicator f of ordinary mean d, we need
$$
   \sup_\theta
     \left|\sum_{v\in XI}w(v)e(\theta v)
                  \big(f(qv+r)-d\big)\right|=o(X)                 \tag{2}
$$
on every fixed compact proportional interval in the
positive half-line. We also need the major- and
minor-arc estimates for the unmarked transform stated
in PRIME_SUMS (4)–(5).

The restriction argument of PRIME_SUMS §2 works with
$q\le N^{1/5}$ since $q\le X^{1/4}$,
$\log N\asymp\log X$, both coefficients of the
progression are at most the length up to harmless
rounding, and the singular series remains 2.
This uses exactly the Green–Tao restriction inputs
there. In particular all marked transforms have the
stated $L^u$ bound for every fixed $u>2$ and the
same Hölder estimate gives the $o(X^2)$ integrated
error in replacing the three transforms by unmarked
ones times their densities. Omitting and restoring
a small initial interval uses Brun–Titchmarsh.
For the unmarked transforms the proof in that note
after its major- and minor-arc claims uses only the
restriction bound, the fixed-arc limits, the fixed
binary congruence and $\lfloor X\rfloor=X+O(1)$.
It gives exactly (1). Thus it suffices to prove the
two estimates just stated.

## 2. A fixed odd factor in the progression modulus

We can use DYADIC_PRIMES (4) also for $Q\le N^{.401}$
whose odd part divides a fixed integer b. The zero
density, explicit formula and trivial count proof
works with $.401$ throughout, since $.406\cdot2.401<1$.
We prove the needed zero-free width
$(1-\Re\rho)\log N\to\infty$ uniformly through height
$N^{1/2}$ for these moduli. An imprimitive character
has the zeros of its inducing primitive character in
the open strip, so pass to its conductor $Q_0$.
Bounded conductors use the fixed-character region
already cited. Suppose $Q_0\to\infty$ and pass to a
subsequence where $\log Q_0/\log N$ has a limit.

For each small fixed $\delta>0$ there is $c_\delta>0$
such that, uniformly on dyadic intervals of length
at most M within $[M,2M]$, $N^\delta\le M\le N^3$,
$|t|\le3N^{1/2}$ and all primitive $\chi\bmod Q_0$,
$$
                \sum_m\chi(m)m^{-it}\ll M N^{-c_\delta}.           \tag{3}
$$
Constants and exponents may depend on the fixed b
and the subsequence limit. To see this consider
two cases.

* If $Q_0=N^{o(1)}$, for $|t|<N^{\delta/2}$
  use the trivial complete-period cancellation and
  partial summation. Otherwise split into classes
  modulo $Q_0$. In each class the phase as a function
  of the progression index has kth derivative of
  magnitude comparable to $|t|(M/Q_0)^{-k}$ and
  fixed sign, for any fixed k. Choose $k>2/\delta+2$.
  The classical van der Corput kth derivative estimate
  saves a power. Here is a direct qualitative
  iteration. On a polynomial-size interval of length
  U where the kth derivative has magnitude comparable
  with $\lambda$ and constant sign,
  with $\lambda\le N^{-\alpha}$ and
  $U^k\lambda\ge N^\alpha$ choose the difference
  length at most $U/2$ and at most
  $N^{-\alpha/4}/\lambda$, taking the smaller.
  For all but a power-small proportion of the
  positive differences h up to this length,
  $h\lambda$ is power-small and
  $U^{k-1}h\lambda$ is power-large. Indeed in
  the first case use $U^k\lambda$, and in the
  second $U^{k-1}N^{-\alpha/4}$, reducing
  $\alpha$ first to be below the length exponent.
  Apply induction to those differences, starting
  with the ordinary second derivative bound.
  Short partial intervals can be counted trivially
  if their length is below $(M/Q_0)N^{-\delta/(8k)}$.
  On longer intervals both derivative margins persist.
* Otherwise write $Q_0=Q_2 b_0$ with $Q_2$ a power
  of two at least a fixed positive power of N and
  $b_0\mid b$ odd. Expand the character modulo $b_0$
  in its boundedly many additive frequencies. Subdivide
  into intervals of length comparable with
  $\min(M N^{-\delta/4},Q_2/2)$, the short final
  part costing $O(M N^{-\delta/4})$ if discarded.
  Approximate $-t\log m/(2\pi)$ on each by Taylor
  polynomials of fixed degree greater than $10/\delta$,
  with uniform error $O(N^{-1})$ by the relative
  length bound. The additive frequency adds only
  a linear term. Use [Banks and Shparlinski,
  Theorem 2.1](https://arxiv.org/pdf/1605.07553)
  directly on the primitive character modulo $Q_2$
  with this real polynomial phase. The subinterval
  length is between a fixed positive power of $Q_2$
  and $Q_2$, so the ratio of the log modulus to the
  log length stays bounded and is at least one.
  Its allowed degree constant can therefore be fixed
  in terms of $\delta$. This gives a uniform power
  saving and proves (3).

Choose fixed $0<\eta<\min(1/10,c_\delta/10)$.
For $\sigma=\Re s\ge 1-\eta$, $|\Im s|\le3N^{1/2}$,
the resulting L-function satisfies
$$
                          |L(s,\chi)|\le K=N^{2\delta\eta}
$$
for large N. Indeed sum trivially to $N^\delta$,
then use (3) and partial summation through $N^3$,
then the elementary $O(Q_0)$ character discrepancy
for the tail. For $\sigma\ge2$ the absolute sum
suffices. Apply [Banks and Shparlinski, Lemma 7.1](https://arxiv.org/pdf/1801.10276v1)
with modulus $Q_0$, height $N^{1/2}$ and this K.
Its numerical condition holds since after multiplication
by $\eta$ the leading terms as $\log K\to\infty$
are $24\log K$ on the left and $(400/15)\log K$
on the right, with remaining terms $O_\eta(\log\log N)$.
The possible exceptional primitive real character
does not occur, since such a character has binary
conductor at most eight and odd conductor bounded
by b. Thus the zero-free width is at least
$\eta/(400\log K)=1/(800\delta\log N)$.
As $\delta$ is arbitrarily small this proves the claim,
by the subsequence criterion. The character sum input
was used on a pure power of two, so it requires no
extension of a primitive-character theorem to imprimitive
characters.

## 3. Averaging a nearly rational phase

Take $\kappa>0$ sufficiently small as in DYADIC_PRIMES.
Write $H=X^{1-\kappa+o(1)}$ or use a fixed proportional
length instead. Suppose
$$
          q\alpha=z/l+\Delta,\qquad
          (z,l)=1,\quad 1\le l\le X^\epsilon,\qquad
          |\Delta|\le qX^{-1+4\kappa},                             \tag{4}
$$
where $\epsilon<.001$. On an interval J of length H
test $w(v)e(\alpha v)$ also against a bounded function
$\Psi(v)$ with variation $o(1)$ between any two points
at distance at most $2X^{1-5\kappa}$ in the same class
modulo q. We mean pointwise difference here, uniformly.

If the odd part $l_o$ of l diverges, the sum divided by
H tends to zero. Indeed use (16) and the twisted average
(13) in [DYADIC_PRIMES](DYADIC_PRIMES.md), shifting by
$q t$ for $0\le t<\lfloor X^{1-5\kappa}/q\rfloor$.
That twisted bound is
$O(\sqrt{l_o}/\phi(l_o))+o(1)$ by its proof, which
tends to zero for **any** diverging $l_o$.
The error from the phase $\Delta$ is $O(X^{-\kappa})$.

If $l_o=b$ is fixed, in this same normalized sum
we can replace $w(v)$ up to $o(1)$ by
$$
              W_b(v)=\frac b{\phi(b)}
                             \mathbf1_{(qv+r,b)=1}.                \tag{5}
$$
Partition J into intervals of length comparable to
$X^{1-5\kappa}$ and at most twice that length.
On each split into classes modulo $q l$. Within a
class the test including the phase varies by $o(1)$,
since the rational part is constant there. For the
prime count use §2 on modulus $q^2 l\le N^{.401}$
and intervals of length comparable to $NX^{-5\kappa}$.
The relative error tends to zero uniformly on all
allowed classes, and forbidden classes have no primes
for large X. The weights predicted by the main term
per class are exactly (5) on average by the totient
ratio. The rounding cost per interval is $O_b(q l)$,
negligible by $q\le X^{1/4}$. Summing the errors
against the bounded tests proves the replacement.

This also proves the required unmarked transform claims.
On bounded major arcs of PRIME_SUMS (4) use §2 directly
with the additional bounded denominator and compute
the same Ramanujan sum. If the minor-arc claim fails,
some sequence of transforms has absolute value
$\gg X$ outside growing major arcs. Discard a small
initial interval by Brun–Titchmarsh. Apply
DYADIC_PRIMES §3 at proportional length (the same
argument works with its $\kappa=0$) to deduce (4)
for any fixed small $\kappa,\epsilon$.
The diverging odd part case is impossible by the
first bound in this section. On a fixed odd part
subsequence the transform can be replaced by (5)
with $\Psi=1$. This is a finite combination of
geometric sums at rational shifts with denominator
b. A large value requires distance $O(1/X)$ from
one such rational, contrary to the choice outside
growing arcs. This proves PRIME_SUMS (4)–(5).

## 4. A single additional date for an arbitrary twist

It remains to prove (2). After the h initial steps
the input is $3^g v+T^h r$, $g=Q_h(r)$.
Use just this one arm in DYADIC_PRIMES. Pass to a
subsequence with the indicated scaled exponent
and length limits there. Fix sufficiently small
$\kappa$ and a sequence of twists $\theta$.
Write $T_\kappa=(1+\lim(g/L)\log3-\kappa)/\nu$.

We claim that after extraction there is at most one
additional date to avoid in the conditional grid argument.
On any compact set of dates inside $(0,T_\kappa)$
away from that date, there exist $c,\lambda>0$
such that the following holds. Use a fixed finite
list of strictly separated rational-endpoint intervals
in the set of total duration at most $\lambda$, with
the notation of DYADIC_PRIMES (7), now in one group.
For every fixed rational a and every nonzero test
tuple on this list,
$$
                   \|\theta+\beta+a\|\ge X^{-1+\kappa+c}          \tag{6}
$$
eventually, taking the frequency enlargement $\xi$
there sufficiently small for the list. The same
holds for $-\theta$ by negating the tuple.
Only rational test dates are needed since the
limiting maps use a countable dense set and extend
by inward cuts and tightness.

Here is the extraction proof. Use a diagonal subsequence
on the countably many choices of lists, rational c,
rational a, rational $\xi$ and integer upper bounds
on the $O(\sqrt L)$ errors in the prospective grades.
The truth of the existence of any violation of (6)
for each such choice is eventually constant.
If every compact already has the property, there
is nothing to do. Otherwise some fixed compact
$K_0\subset(0,T_\kappa)$ admits violating lists of
arbitrarily small total duration with arbitrarily
small positive c. We can require the sum of all
enlargement exponents to tend to zero and each
enlargement smaller than half every positive gap
in the binary valuation scale. Indeed failure for
a list with no sufficiently small enlargement giving
the bound gives failures with arbitrarily small
positive enlargements. Remove inactive intervals
if necessary. Formally for each fixed list one can
also diagonalize on its finitely many active supports,
retaining a nonempty support with eventual violations.
From each violating list select one active interval,
and pass along these lists to a limit point $t_0$
of the selected starts in $K_0$.

If a compact K avoiding $t_0$ failed the assertion too,
we could choose a violating reference list in $K_0$
and another in K with the selected reference interval
at positive distance from **all** intervals of the
other list. The distance can be kept at least a fixed
fraction of the separation from $t_0$. The two total
durations, total enlargements and c exponents can
be arbitrarily small in terms of this distance and
the fixed compact margins to the two endpoints.
Subtract the two near-relations, removing $\theta$.
The difference is within $O(X^{-1+\kappa+c'})$
of a rational with bounded denominator, where $c'$
is the larger of the two c exponents.

For clarity we detail the Subspace Theorem argument
even when other intervals of the two lists overlap.
Clear the fixed denominators and multiply by $2^J$
for J the greatest end date in integer steps.
The coordinates for the active pieces have the form
$$
                  Y_i=d_i b_i 3^{g+k_i}2^{J-n_{t_i}},
$$
where $d_i$ are fixed nonzero integers, and one
includes a comparator $Y_0=2^J z$ when the rational
integer numerator z is nonzero. Pass to a minimal
rational linear space containing the coordinate
vectors on an infinite subsequence, as in CURVES §1.
The comparator, when present, and the selected reference
coordinate are free of every fixed relation there:

* If a relation involves the comparator, its 2-adic
  valuation is separated by a fixed positive multiple
  of L from the others, just as in DYADIC_PRIMES §4.
* Without the comparator no relation within the reference
  list is possible by separated binary valuations.
  A relation involving the selected coordinate and
  an interval of the second list has two valuations
  at 2 separated by a fixed multiple of L, by the
  isolation of the selected interval.

In either gap case take a relation of minimal support
containing the specified coordinate. No proper subset
of this support can have a relation, since one could
eliminate a coordinate and retain the specified one.
Omit the higher-valuation term (always the comparator
when present) and substitute its fixed linear expression
at the lower coordinate at 2, keeping the other
coordinate forms at 2,3 and infinity. The product
saves a power by the gap since
$\prod |b_i|$ costs an arbitrarily small power of X.
As in DYADIC_PRIMES §4 this gives a shorter relation
on a subsequence, or an impossible fixed ratio in
dimension one. This proves the freedom assertion.

Take independent coordinate entries on the minimal
space, including those free coordinates. At infinity
replace the comparator, or in its absence the selected
entry, by the cleared difference form. It has nonzero
coefficient there because that entry is free of the
relations. With coordinate forms at 2 and 3 the
product is at most
$$
                 O(X^{-1+\kappa+c'})\prod |d_i b_i|
$$
in the comparator case, and in the other case the
same bound divided by the magnitude of the selected
frequency term before multiplication by $2^J$.
That term is at least $X^{-1+\kappa+\rho_0}$
for some $\rho_0>0$ fixed by the reference compact
if the interval is short enough. Extra multipliers
in the displayed product for dependent entries can
only enlarge the upper bound. Thus with our sufficiently
small choices the product saves a power. The Subspace
Theorem contradicts minimality, and dimension one is
immediate directly. This rules out failure on K
and proves (6).

## 5. The twisted grid and conclusion

We claim that on each complete H-cell the mean with
weight $w(v)e(\theta v)$ of any product of record tests
in DYADIC_PRIMES §5 equals the mean of that weight
times the product of the uniform record means, plus
$o(1)$. Use the same time exclusions as there and §4.
It suffices to treat tests bounded by one. Their Fejér
approximations from that note cost $o(1)$ also in the
twisted mean by absolute domination. Subtract the
product constant coefficient, so that only **nonzero
full tuples** are relevant.

Use the middle-tuple test (15) there replacing
$\beta_M$ by $\theta+\beta_M$, and now **including
the zero middle tuple** among the candidates.
Nonresonant tuples again have power saving by (5)
of that note, without dependence on the number of
pieces. Two resonant middle tuples cannot differ
only on one coordinate, by the identical subtraction
in which $\theta$ cancels. The bounded squared norm
(12) still holds for the array of weighted Fourier
sums shifted by $\theta$, since multiplying a test
by a character does not change its absolute value.
Thus exactly the same small-coefficient removal as
in §5.3 reduces to boundedly many choices of resonant
middle tuples. If there are no middle coordinates
there is just the empty tuple.

For each remaining middle tuple use §3 here with
$\alpha=\theta+\beta_M$ and $\Psi$ the product of
all inactive test polynomials, subtracting its constant
term if the middle tuple is zero. Its required slow
variation within each class modulo q follows as
in DYADIC_PRIMES (16) from the late frequency bound,
since all early modes are exactly periodic there.
The diverging odd denominator case vanishes. In the
remaining case use the replacement (5) here, and
expand it into its fixed finite list of additive
characters. Every surviving term now has frequency
$\theta+\beta+a$ for a fixed rational a and a
nonzero full tuple. By (6) the uniform normalized
geometric sum is $O(X^{-c+o(1)})$. Choose the total
duration and then the enlargements so that the
whole Fourier box fits this saving as well as all
earlier ones. This proves the claim, by subsequences
for the boundedly many middle tuples and then letting
the small-coefficient threshold go to zero.

Finally sample from the two positive weights
$w(v)(2+\psi(\theta v))$ with
$\psi(t)=\cos(2\pi t),\sin(2\pi t)$. They have H-cell
masses comparable to H and all the unconditional
comparisons of DYADIC_PRIMES §6 by domination.
The twisted grid claim together with the ordinary
one gives precisely the conditional product tests
needed for that same section, with one additional
deleted date. Shrink the deleted intervals by
unconditional tightness at fixed $\kappa$ as there.
The resulting conditional grade law and landing
argument yield the ordinary mean under either
positive weight in the iterated limit
$X\to\infty,\ \kappa\downarrow0$. For each $\kappa$
one can use the further extraction in §4, since
the final spectral bound depends only on the
width, fixed arm data and cell domination. Equivalently
diagonalize on any fixed sequence of $\kappa$ tending
to zero. Subtract twice the ordinary marked mean
estimate under w to obtain (2) along every sequence
of twists. This proves (1).
