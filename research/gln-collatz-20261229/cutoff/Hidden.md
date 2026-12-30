# Predicting a growing power with almost the entire prefix

**Explore · PROPOSED · source-qualified.** This combines
[Prefixes](Prefixes.md) and [Vector powers](VectorPowers.md).
It gives a qualitatively different conclusion from the
one at fixed degree. It uses the estimates specified there.

## 1. Result

Let V have n free bits, uniform in $[2^n,2^{n+1})$ with
leading one. Use $X=2^n$, $D=\lfloor n^{.0003}\rfloor$.
Reveal
$$
             R=\lfloor V/2^b\rfloor,\qquad b=\lceil n^{.999}\rceil .
$$
Take any predetermined exponents $I_n\subseteq[2,D]$,
nonempty with $\min I_n\to\infty$. Fix a finite label as
in [Reading](Reading.md), for example eventual arrival at 1,
and let p denote its ordinary law. Then there is a coupling
of the labels of $(V^a)_{a\in I_n}$ with iid labels of law p
**independent of R** with mismatch probability $o(1)$
uniformly per coordinate. In particular, for a single
growing exponent the optimal prediction error given R
for the success label tends to $\min(d_1,1-d_1)$.
Every computation on the revealed string is allowed.
One may use the finite success deadlines
$\lfloor 5a\log_2(4X)\rfloor$ instead.

This means that a single failure would force **positive**
prediction error even after the entire leading fraction
$1-o(1)$ is given in this particular way. In contrast,
for fixed degree the prefix carries positive variance
when the label variance is positive by (P12).
The information and advice conclusions of Reading §4
carry over with this R, by the same coupling argument.
There is no assertion of full label comparison in total
variation with iid for growing lists.

## 2. Retaining the prefix for all the exact futures

Here use all $2\le a\le D$. Change the shifts W of Vector
powers to range $[0,\lfloor X^\epsilon\rfloor)$ in integers
with $\epsilon=n^{-.00125}$. For the real reference Y use
$Y_a=\lfloor U^a(1+J_a)\rfloor$ with independent uniform
jitters of range $[0,1/X]$, and use $R=\lfloor U/2^b\rfloor$.

For the observations of (V7) we have comparison in sum
norm of the original integral powers against Y, including
R on both sides, at cost
$$
                             O(n^{-.000025}).                   \tag{H1}
$$
To see why this suffices, (M6) of Moving powers still
holds uniformly on $I_n$. The log width of the smoothing
requires frequencies only through $X^2$ in that proof,
a log ratio at most $2n/(an-1)=o(1)$ uniformly. The
octave count and density argument still holds including
the deadline modification. Given U the Y labels are
independent, so the coupling preserving R works just as
in Reading.

We prove (H1) using the following estimate, for arbitrary
real frequencies and any function of the prefix with
$|L|\le1$,
$$
      |\mathbb E L(R)e(\beta\cdot W)
           -\mathbb E L(R)e(\beta\cdot Y)|\le 2^{-n^{.9975}}.    \tag{H2}
$$
In the **second** comparison of (V6), with the additional
coarse jitter for Z, only Y has changed. The same proof
continues to work without a prefix weight, as its new
jitter is smaller and even the shortest interval being
rounded still has length at least X, since we dropped
exponent one. The marginal density bound on Y still holds
by differentiating at fixed jitter.

Consequently the estimates on grouped second moments
in Vector powers §3 continue to hold unweighted, using
(H2) with L equal to one where needed. The ordered group
replacements also hold with an arbitrary bounded joint
test of R and the terminal vector, by taking absolute values.
At the final table, for fixed prescribed cut data, expand
over its rectangles in the power coordinates only, leaving
a coefficient $L(R)$ of modulus at most one on each
rectangle. Apply (H2) after Fourier expansion of the
rectangles times the polynomial factors. As in Vector
powers §4 the total log Fourier cost is $O(n^{.9966})$
including the count of rectangles. Thus (H2) suffices
even after summing over prescribed sequences.

Finally removing the shifts on the integer powers keeps
the prefix and costs
$O(1/n+D^2(1+D\log n)/\sqrt n+D^2\sqrt\epsilon)$,
which proves (H1).

## 3. Proof of the weighted estimate

Reduce $|\beta_a|\le1/2$ and put
$$
  P(v)=\sum_{a=2}^D \beta_a v^a,\quad
  T=\max X^a|\beta_a|,\quad B=n^{.99835},\quad H=2^b.
$$
If some $|\beta_a|>2^{-n^{.99875}/2}$, sum its shift
or jitter conditional on the base as in Reading.
If $T<X 2^{-B}$ use $V=\lfloor U\rfloor$.
The phase error from rounding, jitters and change of
base is $O(D^2 2^D T/X)$, and from the integer shifts
it is $O(D T X^{-2+\epsilon})$. These bounds suffice.

In the remaining case ignore the floor on Y at negligible
cost $O(D2^{-n^{.99875}/2})$. Condition on its jitters and
write Q for P with each coefficient multiplied by $1+J_a$.
The polynomial $XQ'(Xw)/T$ has a coefficient of modulus
at least one. The interpolation argument in Moving powers
(M4) bounds the measure in $[1,2]$ where its modulus is
less than $2^{-B/2}$ by $O(D\,2^{-B/(2D)})$. On remaining
pieces the derivative with respect to U has magnitude
at least $2^{-3B/2}$. Split at sublevel boundaries, zeros
of the second derivative and prefix boundaries. Integration
by parts costs $O((D+X/H)2^{3B/2}/X)$ on the normalized
integral in total. Both estimates suffice for (H2).

For the integer side repeat the shift and Cauchy–Schwarz
argument of Prefixes §2 with $J=\lfloor2^{3B}\rfloor$.
The cost before squaring is $O(J/H)$ and pairs of
shifts with $|j-k|\le 2^{2B}$ cost $O(2^{-B})$
after squaring.

For all remaining pairs consider $P(v+j)-P(v+k)$.
Its nonconstant coefficients have magnitude at most
$$
    2D 2^D J^D 2^{-n^{.99875}/2}\le 2^{-B/2}
$$
eventually, since $.99835+.0003<.99875$. Choose a
maximizing index a for T. In the coefficient of degree
$a-1\ge1$ multiplied by $X^{a-1}$ the leading contribution
has magnitude $aT |j-k|/X$. Higher monomials together
cost at most
$$
                   D^2 2^D\frac{T |j-k|}{X}\frac JX
$$
by the mean value theorem on powers of j and k. Hence the
new maximum scaled magnitude is at least $2^B$.

Use [Moments (V3)](Moments.md) at parameter $\epsilon'=B/n$
in place of $\epsilon$, filling unused coefficients with
zero. To check the slight parameter change, the derivative
sublevel loss there is $2^{-cB/D}$, and in the mean value
step the log losses $O((D+1)^9(1+\log n)^2)$ are $o(B)$.
The final saving before Cauchy–Schwarz is
$2^{-c B/(D^2\log n)}$ or better. Here
$.99835-.0006=.99775>.9975$. Thus even after taking
the square root this suffices, proving (H2).

This method needs a genuine nonlinear term after taking a
single difference in the sense that the difference must
still be nonconstant. The argument for the maximizing
coefficient is why exponent one is excluded.
