# Two leading binary digits and a singular measure

**PROPOSED written criterion.** For each positive integer m
perform this finite experiment.

1. Choose x uniformly from 1 through $3^m$.
2. Generate $8m$ parities by $T(2v)=v$, $T(2v+1)=3v+2$.
   Start at score zero, add 11 on even and subtract 9 on odd.
3. Let K be the number of odd steps through the **first**
   maximum of the score, including the initial score in the
   comparison. Form $3^K$.
4. Let $P_m$ be the probability its binary expansion starts
   with **11**. Count the integer 1 as a miss.

Then
$$
 \boxed{\quad\text{All positive starts reach one}
           \quad\Longleftrightarrow\quad
                     P_m\text{ has a limit}.\quad}                 \tag{1}
$$
There is no cutoff on the date of the maximum, no designated
grade, no target and no weighting. The Cesàro mean is always
$\log_2(4/3)$. Under failure the cluster set is a nondegenerate
interval, with increases and decreases of fixed positive size
at bounded gaps. The proof also works for every fixed string
of two or more leading digits starting with 1 (see §4).
**Convergence in (1) is open.**

The alternative observation
$$
                    \{\log_2(x3^K)\}                              \tag{2}
$$
always converges in law. Its limiting singular part has
mass **exactly the density of failures**. Thus absolute
continuity of that limit, even without a formula, suffices.

## 1. Measures and two types of peak

We use [GRADE](GRADE.md) and all its inputs, in particular
the singularity argument from [TARGET](../trace/TARGET.md).
We also use the Gelfond–Schneider theorem and the fair walk
stopping calculation of [ODD](../fields/ODD.md). Keep
$\gamma=\log_2 3,\ \kappa=2-\gamma,\ \nu=\frac12\kappa\log 2$.
Write
$$
   v=\{\gamma K\},\quad
   \sigma=\sum_{y\in\mathcal R}\frac1y
            (\{\log_2(yV)\})_*\mathcal B_y,\qquad
              f(a)=\int 2^{\{b-a\}}\,d\sigma(b)
$$
as in GRADE §3. The measure is singular and atomless
of mass $\nu d_E$, with $d_E$ the density of failure.
See also [CENTERED §1](../fields/CENTERED.md) for ordinary
density. Write $da$ for uniform probability on the unit circle.

More generally consider the interval $[X,2X)$,
$L=\log_2 X$, and **any** horizon $n\ge5L$. Let t be
the first maximum date and $y=T^t x$, so $K=q_t$.
We will show in weak tests as $X\to\infty$
$$
 \begin{split}
  \mathcal L(v)&=(1-d_E)\,da+\frac2\kappa f(L+a)\,da+o(1),\\
  \mathcal L(\{\log_2 x+v\})&=(1-d_E)\,da+\frac1\nu\sigma+o(1).
 \end{split}                                                       \tag{3}
$$
Both formulas hold unchanged for $1\le x\le X$, by
splitting into $[2^{-i}X,2^{1-i}X)$, $i\ge1$,
summing any fixed number of pieces and then bounding
the remaining tail. Integer shifts in L have no effect.

First the probability of $y\ge3$ with $t\ge4.9L$ is
$o(1)$. For these strict paths $x\ge c_*y\,2^t3^{-K}$
and $x\ge y e^{ct}$ by [SHARP §1](SHARP.md). Thus
$t\ll L$, $y\le2X$ and
$$
        K\ge(t-L-O(1))/\gamma\ge(1/2+c_1)t
$$
for some absolute $c_1>0$ since $4.9>2/\kappa$.
The total strict weight in these grades for each t and y
is $O_A(t^{-A})$ for every A, by [VARIATION (5)](../harmonic/VARIATION.md).
Indeed in the binomial convolution all errors after
$c_1t$ have such small total mass and all earlier shifts
leave a fixed linear deviation. The harmonic weights $y/x$
are comparable to these weights. Summing over $O(L)$ dates
and over y with factor $O(1/y)$ proves the assertion.

For each y the probability of all contributing dates
is $O(1/y)$ when $y\ge3$. To see this the pairs $t,K$
must have $t-\gamma K$ within a bounded distance of
$L-\log_2 y$. The expected number of visits of the fair
walk $t-\gamma Q_t$ to any interval of this fixed length
is uniformly bounded by [ODD §2](../fields/ODD.md).
The same holds for the sum of strict weights there, by
the summable errors in the same binomial convolution,
applied to each translated interval. Now use comparability
again. For $t<4.9L$ we also have $y\in\mathcal R_{\lfloor L/10\rfloor}$,
so [RADIAL (3)](RADIAL.md) bounds the contribution of all
$y\ge 2^J$ in this range by
$$
           O(2^{-0.007 J})+O((1+L)2^{-0.0007L}).
$$
For each fixed $y\ge3$ the remaining root test stabilizes.
Consequently up to an arbitrarily small tail the peaks
with $y\ge3$ come from fixed permanent roots, which are
all failures. No failure can have $y=1,2$.

## 2. The two distributions on failures

Fix one such root y and $|k-L/\kappa|\le C\sqrt L$.
Let $H(a,b)$ be continuous on the product of two circles,
and use it to test $(v,\{\log_2 x+v\})$. The part of
its expectation from $K=k$ at this y, by the same
calculation as [GRADE (4)–(5)](GRADE.md), is
$$
 \frac{2}{y\sqrt{T_*}}
   \phi\left(\frac{\kappa k-L}{\sqrt{T_*}}\right)
   \int H(\gamma k,b)2^{\{b-L-\gamma k\}}\,d\mathcal B_y(V)
                                  +o_{y,C}(L^{-1/2}),              \tag{4}
$$
where $T_*=2L/\kappa$, $b=\{\log_2(yV)\}$ and $\phi$
is the standard normal density. Indeed $x3^k=2^t yV$
exactly. The added continuous tests cause no change to
the moving-boundary argument by compactness. The
exceptional last two dates cannot contribute here.

Grade tails can be discarded as $C\to\infty$ for each
fixed y. In the strip $t-\gamma k=L+O_y(1)$, the
total weight outside the stated k window tends uniformly
to zero in that order of limits. Truncate the convolution
in §1 to finitely many shifts using the uniform visit
bound. For each shift, the dates in the strip satisfy
$t\asymp L$ since $k<11t/20$ on strict paths.
The binomial bound $O(t^{-1/2}\exp(-c(2k-t)^2/t))$
with adjusted constants gives the claim by summation,
with a bounded number of dates per k.

In (4) the integral as a function of $\gamma k$ modulo
one is continuous uniformly in the phase L by atomlessness.
The irrational rotation by $\gamma$ therefore averages it
over a full circle, with the Gaussian weight treated by
Riemann sums on the scaled k window. Restore the grade
tails and the y tails. The result for the failure part is
$$
          \frac2\kappa\iint H(a,b)2^{\{b-L-a\}}\,da\,d\sigma(b)
                   +o(1).                                         \tag{5}
$$
The marginals are exactly the second terms of (3),
using $\int_0^1 2^a\,da=1/\log 2$.

## 3. Uniformity from the standard cycle

On starts reaching one write u for the first arrival
and q for the odd count there. Up to probability $o(1)$,
$u\le4.9L$ by [TARGET (4)](../trace/TARGET.md) on each
of the two initial intervals whose difference gives our
sample. By §1 the maximum for these starts has $y=1,2$
apart from another $o(1)$. The score at visits to one
increases by two each lap. A visit to two before the
first one is followed by a gain of 11, and a visit to
two after it follows a loss of nine. Thus
$$
                    K=q+\lfloor(n-u)/2\rfloor .
$$
For any nonzero integer h, expand $e(h\gamma K)$,
$e(z)=\exp(2\pi i z)$, according to the parity of $n-u$.
It is a linear combination with bounded coefficients of
$e(ru+sq)$ for
$$
                   r=-h\gamma/2+j/2,\qquad s=h\gamma,
                               \qquad j=0,1 .
$$
In particular $r\gamma+s\notin\mathbb Z+\gamma\mathbb Z$,
since $\gamma$ is transcendental by Gelfond–Schneider
and the prime factorizations of 2 and 3.

For clarity, this nonresonance makes the average of
$\mathbf1_{\{u<\infty\}}e(ru+sq)$ over $1\le x\le X$
tend to zero. Apply [ODD §2](../fields/ODD.md) with
only its width stop at score $L-F$, for large fixed F.
At an active width W split one step with multipliers
$e(r)$ and $e(r+s)$ for the two branches. The first
arrival mark is readable from the state and grade at
$d=\lfloor(\log_2 W)/2\rfloor$ except for $x\le2^d$,
since earlier arrival requires such a start. On the
others the d-step multiplier is $e(rd+sQ_d)$.
Thus the extra-trit comparison on full periods is
identical with the exceptional inputs charged directly.
The cumulative error is $O_A(F^{-A})$ as in ODD.

At the stop take grade l and date $i=\lceil L-F+\gamma l\rceil$,
and write $z=i-(L-F+\gamma l)$. By ODD (6)–(8) the average
up to this error is a Gaussian weighted sum over l with
factor
$$
             e(r(L-F))e((r\gamma+s)l)e(rz)g(z)D(2^{F-z}),
$$
where D is the terminal average of the same arrival
mark, normalized by its width. Here the local estimate
is used on the entire central window as in CENTERED §1.
For fixed F the last three factors are Riemann integrable
as a function of z. The pair $((r\gamma+s)l,-\gamma l)$
is uniformly distributed on the two-torus since
$1,\gamma,r\gamma+s$ are rationally independent.
This gives zero in the limit, uniformly in the starting
phase, by finite Fourier approximation and upper bounds
on small intervals for the jumps. Restore Gaussian tails,
then send F to infinity. This proves cancellation.
It persists upon multiplying by $e(h\log_2 x)$ on our
octave by partial summation. Weyl's criterion now gives
the first terms in (3).

## 4. Binary digits

For $X=3^m$, $n=8m\ge5L$. The event in (1) corresponds
to $v\in I=[\gamma-1,1)$ up to the convention at one.
Its probability is
$$
       (1-d_E)|I|+\frac2\kappa\int_I f(m\gamma+a)\,da+o(1).
$$
The approximation in (3) applies to intervals by
uniform boundedness of the model densities. For any
leading binary string of length $l\ge2$ representing
the integer b, use the corresponding logarithmic
mantissa interval of length $\log_2((b+1)/b)$.
The finitely many powers too short to supply l digits
have total probability $o(1)$ by the same atomless
comparison on v. The length is irrational, since a
rational power of two which is rational must have
integer exponent. Thus integration on this interval
has nonzero Fourier multiplier at every frequency.

By GRADE §3, f is nonconstant if there is even one
failure. The displayed formula is then a nonconstant
continuous function on a dense rotation plus $o(1)$.
Its mean is $|I|$ by the mass formula for $\sigma$.
The cluster interval and bounded gaps follow by
compactness and minimality of the irrational rotation,
applied also to the positive and negative open sets
of the first difference. If all starts reach one,
(3) gives the uniform probability directly. This
proves (1) and the asserted law for (2).

## 5. Swapping two and three

For the very same K the leading ternary digit of $2^K$
equals 2 with probability
$$
                         \log_3(3/2)+o(1)
$$
**regardless of failure**. More precisely $\{K/\gamma\}$
is asymptotically uniform independently of the observations
$v,\{\log_2 x+v\}$ in the following sense. In every
continuous test of all three variables one may replace
$\{K/\gamma\}$ by an independent uniform variable at
cost $o(1)$ in the expectation.

On failures simply add the phase $k/\gamma$ in (4).
The pair $(\gamma k,k/\gamma)$ equidistributes on the
two-torus by transcendence, so (5) acquires an independent
uniform variable. On the standard branch one must test
frequencies $w=h\gamma+l/\gamma$ on K with $l\ne0$.
In §3 take $r=-w/2+j/2,\ s=w$. Now
$$
                 r\gamma+s=(1-\gamma/2)(h\gamma+l/\gamma)
                                             +j\gamma/2 .
$$
Together with 1 and $\gamma$ this is rationally independent
by transcendence, since the coefficient of $1/\gamma$
is nonzero. The same cancellation follows, including any
fixed power of $e(\log_2 x)$. Fourier approximation and
the interval argument finish the proof.

[check_digits.py](check_digits.py) recomputes the
maximum by a reversed scan, checks the formula at visits
to one and counts both digit events through $m=9$.
At $m=9$ there are 8,125 binary hits and 6,721 ternary
hits out of 19,683. These are checks of the finite
definitions. They cannot establish either limiting law.
