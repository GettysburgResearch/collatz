# A sharp exponent for the radical of differences from one integer

**Proposed conditional theorem with an unconditional obstruction.**
This strengthens the difference case of [PAIRS](PAIRS.md) under
a different preprint hypothesis. For the upper bound we assume
the rational-point case of
[OpenAI, effective truncated Vojta inequality, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L223-L282).
We do not use its effectivity or claim verification of its proof.
We use standard characteristic-zero resolution, the Weil height
machine and Riemann–Roch for curves. The lower construction uses
only elementary arithmetic and rational approximation.

Let $2^{a_j}y_{j+1}=3y_j+1$ be any positive odd trajectory.
Set $\gamma=\log_2 3$, $H=\log_2 s$. Write R for the product
of distinct prime divisors of the absolute value, and $R(0)=0$.
Logs are binary. Suppose
$$
                  \|t\gamma\|\gg_\mu t^{1-\mu}\quad(t\ge1)          \tag{1}
$$
as in PAIRS. Some finite $\mu$ is classical.

**Theorem.** For any fixed $\delta>0$ and **any integer z**
with $|z|\le4s$, among $\lfloor H\rfloor$ consecutive dates,
$$
 \boxed{\displaystyle
    \#\{j:s\le y_j<4s,\ R(y_j-z)\le s^{1-\delta}\}
                \ll_{\mu,\delta} H^{1-1/\mu}.}                     \tag{2}
$$
There is no restriction on the other dates or on where z came
from. More generally use $R(b y_j-a)$ with integers $b>0$,
$b\le s^\lambda,\ |a|\le 4bs$ for sufficiently small fixed
$\lambda>0$. In particular (2) gives $O(H^{2-1/\mu})$ across
a square of dates for $R(y_j-x_i)$ with both states in range.

Let $\mu_*$ be the actual irrationality exponent of $\gamma$,
so every $\mu>\mu_*$ is allowed. For $\delta=1/10$ the limsup
logarithmic exponents for the maximum possible row and square
counts are **exactly**
$$
                    1-1/\mu_*,\qquad 2-1/\mu_* ,                 \tag{3}
$$
respectively, under the same Vojta input. Even without that
input there are examples with these lower exponents. They work
with z another state of the very same path and with distinct
indices. They also show that a selected nonzero shift can have
a whole interval of low-radical differences of length comparable
with H. These are ordinary finite examples with changing starts.

## 1. The affine maps on one interval avoid algebraic curves

Starting at a tested state, write the map after j further steps as
$$
    Y\longmapsto l_jY+w_j,\qquad
    l_j=3^j2^{-A_j},\quad w_j=C_j2^{-A_j},
$$
with $A_j=\sum_{i<j}a_i$ and $C_j=\sum_{i<j}3^{j-i-1}2^{A_i}$.
For *any* plane curve of bounded degree D, even with arbitrary
coefficients, we claim
$$
    \#\{j:\text{tested},\ (l_j,w_j)\text{ on the curve}\}
                       \ll_{D,\mu} H^{1-1/\mu}.                    \tag{4}
$$
Here tested means just $s\le y_j<4s$, and the interval has length
at most H. We can change the initial date to the first hit in
a piece, transforming the curve by a nonsingular linear change
of coordinates. Indeed composing on the right by $Y\mapsto lY+w$
acts on map coefficients by
$$
                      (U,V)\longmapsto(l U,V+wU).                  \tag{5}
$$
In particular the recalibration from any tested date to any
other tested date at distance t uses rational coefficients
of log height $O(1+t)$, in either direction. This follows
from the endpoint estimate in [RETURN_HEIGHTS §1](RETURN_HEIGHTS.md).
Moreover $A_j=\gamma j+O(1)$ for tested j, since the additive
term in the state at date j is at most $(3/2)^j-1=o(s)$.

Consider an irreducible component over $\mathbb C$.
Vertical lines have one hit at most by the 3-order of $l_j$.
For any other line with two or more hits, change origin to
the first hit. The line through $(1,0)$ is $V=\theta(1-U)$,
with $\theta$ rational. Thus every later hit is a return of
the rational state $\theta$ under the indicated word. Specifically
$\theta=C_j/(2^{A_j}-3^j)$, a 2-adic unit. Every intermediate
quotient is a 2-adic unit as well, by solving backwards from
$\theta$ with positive exponents. Hence the exponents are
forced by the usual 2-adic valuation rule on this rational state.
All the return dates are multiples of its least positive period q.
If the last hit is at T, its clock is a multiple of $T/q$.
Consequently $\|q\gamma\|\ll q/T$ and $q\gg_\mu T^{1/\mu}$
by (1), giving (4).

For an irreducible component of degree $2\le r\le D$ the bound
is $O_D(\log(2H))$. We give the details since its coefficients
were arbitrary. At each hit i let $L_i$ be the distance to
the $r^2$-th following hit, ignoring the last $r^2$ hits.
In coordinates based at i there is a primitive integral defining
equation $P_i$ of log coefficient size $O_D(1+L_i)$. Indeed
$r^2+1$ distinct rational points of the curve have coordinates
of log height $O(1+L_i)$. By Bézout any equation of degree
at most r through them is proportional to the given one.
A generator of the one-dimensional kernel is obtained by minors.

Consider two such hits $i<j$ with $t=j-i$. By (5),
$$
             P_i(lU,V+wU)=cP_j(U,V)
$$
where $l=3^t2^{-A}$ and w is dyadic. Set $U=0$. Neither
specialization is zero identically since the curves are irreducible
and nonlinear. A coefficient comparison gives
$|v_3(c)|\ll_D L_i+L_j$. Apply $\partial_U-w\partial_V$ to
the polynomial identity. The left side has coefficients divisible
by $3^t$ in the ring of 3-integral rationals. Thus every coefficient
of $\partial_U P_j-w\partial_V P_j$ has 3-order at least
$t-O_D(L_i+L_j)$. These two partial derivatives of $P_j$ are
linearly independent. Otherwise the polynomial would depend
on one linear form, impossible over $\mathbb C$ in this degree.
A nonzero two by two coefficient minor is an integer of log
size $O_D(L_j)$, with 3-order at least $t-O_D(L_i+L_j)$.
Therefore $t\ll_D L_i+L_j$.
The dyadic packing in [RETURN_HEIGHTS §3](RETURN_HEIGHTS.md#3-packing-the-gaps)
now gives the asserted logarithmic count. This proves (4).

## 2. Small parameters and many distinct lines

Suppose the stronger version of (2) fails for every $\lambda>0$.
Take a sequence with $s\to\infty$, $\lambda\to0$ and a ratio of
the count to $H^{1-1/\mu}$ tending to infinity. By partitioning
into a sufficiently slowly growing number of equal pieces we
can retain a subinterval of length $o(H)$ with this ratio still
tending to infinity. Start at its first hit, using $Y=y_0$ and
$X=a/b$. Consider the affine functions
$$
            f_j(X,Y)=l_jY+w_j-X,\qquad b f_j=b y_j-a .
$$
The log heights of $l_j,w_j$ are uniformly $o(H)$, and
$h(X:Y:1)=H+o(H)$ by the size and denominator bounds.
Here h is absolute logarithmic height. The points $(l_j,w_j)$
from hits are too numerous to lie in any curve of fixed degree,
by (4). This remains true with any finite number of additional
algebraic exclusions of bounded degree.

We spell out the use of a field of sequences as in
[PR 235, SLIDING §§2–4](https://github.com/GettysburgResearch/collatz/blob/b346bc7e07607a4c36b3f00a9ea9b76868aa06e6/research/orbit-arithmetic-20261212/marks/SLIDING.md).
Take a nonprincipal ultrafilter on the sequence and let k
be the field of rational sequences with height $o(H)$ in
that limit, modulo equality on a set in the ultrafilter.
The ambient field consists of all rational sequences with
the same equality convention. A rational sequence algebraic
over k has height $o(H)$ by clearing denominators in a fixed
polynomial and the rational root theorem. Thus Y is transcendental
over k. There are two possibilities over k.

* If X and Y are independent, choose m hit lines in general
  position with each other and the line at infinity. Slopes
  are distinct and at each new selection one avoids the
  finitely many pairwise intersections already specified.
* Otherwise take an irreducible relation for X,Y over k.
  Its plane curve is geometrically irreducible. Indeed k is
  relatively algebraically closed in $k(X,Y)$ by the rational
  root argument, and the extension is separable. Let d be the
  degree of the projective curve. Choose m hit lines each cutting
  d distinct smooth affine points, disjoint also across lines.
  At each choice the exclusions lie in a proper algebraic
  subset of the two-dimensional line parameter space. Avoid
  the finite set of singular and infinite points, the tangent
  lines and the previously selected points. For a line as the
  original curve also exclude that line itself.

Here m is a fixed integer with $m\delta>4$. In the second case
the exclusions can be imposed over k by multiplying conjugates
if needed. Equivalently the simple intersections are certified
by a leading coefficient and a nonzero discriminant after
substituting $X=lY+w$, and distinct intersections by pairwise
resultants. Thus all the choices can be made in sequences.
For any fixed nonzero exclusion polynomial with coefficients
in k its specializations are nonzero polynomials of bounded
degree along the ultrafilter, and (4) is uniform even in those
coefficients. In either case the selected $f_j$ are nonzero
as field elements.

## 3. Apply the rational-point inequality on a fixed total space

Take the finitely generated subfield $k_0$ of k over $\mathbb Q$
generated by the chosen line parameters and the coefficients of
the relation if present. Use a smooth projective base for $k_0$
and a smooth projective total model Z for $k_0(X,Y)$ dominating
this base, with a morphism $\pi$ to the plane given generically
by $(X:Y:1)$. Let D be the reduced boundary above the m lines
and infinity, defined over an open set of the base and closed
up on the model. Resolve the boundary to simple normal crossings.
One can take the generic fiber to be the plane in the independent
case, and the smooth projective normalization of the plane curve
in the dependent case. Indeed the assertions on irreducibility
and the selected intersections hold already over $k_0$ after
geometric extension, and the indicated models and maps spread
out over a dense open of the base. The reduced union is already
normal crossings over a possibly smaller open in characteristic
zero. One compactifies and resolves away from this open. Any
extra boundary components over its complement have height
$o(H)$ on our points by domination by a pullback from the base.

We recall why this model permits using an inequality over
**rational points**. Projective coordinates on a common open
are fixed rational expressions in the generators. The sequence
gives rational points there along the ultrafilter, of ample
height $O(H)$ and base height $o(H)$. The equations hold by
the field identities. Each fixed proper closed subset is avoided
along the ultrafilter, since any nonzero function in the field
is nonzero there. In particular this applies for each fixed
tolerance to the exceptional set in Theorem A. After letting
the tolerance tend to zero we obtain
$$
           h_{K_Z+D}\le N^{(1)}(D)+o(H)
                     \le m(1-\delta)H+o(H).                       \tag{6}
$$
For the second inequality work away from fixed model primes,
primes dividing b, and primes where the base point leaves the
chosen good open on reduction. All these exclusions together
cost $o(H)$ by the height of b and the base coordinates.
Indeed take a fixed homogeneous equation on a projective base
embedding vanishing on the bad complement and nonzero generically.
Its value at primitive integral base coordinates is nonzero along
the ultrafilter and has log size $o(H)$. We can shrink the good
open so the line coefficients are regular there.
Outside these primes the plane point is integral and cannot meet infinity.
Contact with the remaining boundary forces some $b y_j-a$
to vanish modulo the prime by the equation of its line.
Use the radical bounds at the chosen hits. This is the same
spreading argument as in SLIDING §2, using the plane map in
place of separate affine charts.

Set $A=\pi^*\mathcal O(1)$. In the independent case the generic
restriction of $K_Z+D$ is $\mathcal O(m-2)$ since the boundary
has $m+1$ lines. In the curve case $\deg A=d$ on the generic
fiber, and the degree of $K_Z+D$ there is at least $md-2$
from the md distinct marks. The canonical bundle restricts
to the canonical bundle of the generic fiber up to a constant
line. In both cases
$$
              K_Z+D-(m-3)A
$$
has a positive multiple with a nonzero section on the generic
fiber, by the plane calculation or by positive degree and
Riemann–Roch. Such a section extends after adding the pullback
of a fixed divisor on the base. Indeed the negative divisorial
part of the corresponding rational section is vertical, so
can be covered with multiplicity by pullbacks of divisors
containing the images of its components. Its added height is
$o(H)$. As the points avoid each fixed proper closed set, the
lower bound for an effective height gives
$$
                h_{K_Z+D}\ge(m-3)H-o(H).
$$
This contradicts (6). The argument proves the existence of a
uniform $\lambda>0$ and implied constant, without specifying
their numerical sizes.

## 4. Why there really is a loss at one target

Take positive q tending to infinity with
$\|q\gamma\|=q^{1-\mu_*+o(1)}$. Write P for the nearest
integer to $q\gamma$. Prescribe
$$
 a_j=\lfloor(j+1)P/q\rfloor-\lfloor jP/q\rfloor,\quad
 k=\left\lfloor\frac1{10\|q\gamma\|}\right\rfloor,\quad
 T=kq,\quad H=4T,\quad s=2^H .
$$
The word consists of k identical copies with positive exponents.
It is realized by a single odd residue class modulo $2^{kP+1}$
by solving the odd equations backwards from an odd final state.
Since $kP<2T$, choose a representative
$1.3s\le y_0\le1.4s$. For every $0\le j\le T$,
$$
  -0.1\le j\gamma-\lfloor jP/q\rfloor<1.1,\qquad
     0\le y_j-l_jy_0\le(3/2)^j-1 .
$$
Thus all these states lie in $[s,4s)$. For $i<j\le T/2$
with $i\equiv j\bmod q$, their future exponent words agree
through $T-j$ more steps. In particular
$2^{\lfloor T/2\rfloor}\mid y_j-y_i$. Therefore
$$
                 R(y_j-y_i)\le 8s\,2^{-\lfloor T/2\rfloor}
                               \le s^{1-1/10}
$$
for large T. There are $\gg T/q$ such pairs with $i=0$ and
$\gg T^2/q$ in total. Since $H=q^{\mu_*+o(1)}$ these are
the required exponents. The same bound works at all pairs
with $j-i=q$ and $j\le T/2$. If desired the states here are
also distinct for large q by (1), since a repeat at positive
gap $r\le T$ would require $\|r\gamma\|\ll T/s$.

This construction makes the exception through **the prime two**
even when all the states are odd. An argument ignoring this
loss could give an incorrect bound for a fixed well-chosen
shift. No assertion in (3) is a construction of an infinite
nonrepeating path.
### Finite examples

Run [check_differences.py](check_differences.py) from this directory
with Python 3.10 or later. All comparisons are integral, including
the approximations defining k. For $q=12,41,53$ it constructs
positive ordinary inputs with $H=240,984,6996$ respectively.
It finds 26, 126 and 6,792 unordered pairs from the displayed
construction. At $q=53$ there are 822 consecutive hits at shift
53. The code certifies the radical upper bound using the common
binary divisor alone. It does not test the limiting exponent.
[Clocks.lean](Clocks.lean) proves that the set of inputs with
a given word of positive exponents and an odd final quotient
is a single residue class modulo two to the power of one plus
the exponent sum. It also proves that any two such inputs have
difference divisible by this modulus. The word entries in Lean
store the exponents minus one. The proofs use integer equations.
Positive starts automatically give positive quotients. They do
not establish the irrationality or radical estimates.

With the [Lean environment](../probe/README.md) of this packet,
run the following from this directory.

~~~sh
lean -DwarningAsError=true Clocks.lean
python -X utf8 -B check_differences.py
~~~

The three displayed theorem dependencies use only propext,
Classical.choice and Quot.sound.
