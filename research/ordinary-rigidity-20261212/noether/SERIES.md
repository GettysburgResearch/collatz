# A positive binary series for the stopping-time moment threshold

**Proposed written theorem.** Choose one row in
[EXPONENTS](../pressure/EXPONENTS.md). Use its shortcut T, population
P, scalar comparison L, reciprocal mass \(c_j\) at 4 and exponent
\[
    \alpha=\sup\{a>0:(L-c_j)_+\ll_a j^{-a}\}.
\]
Select the corresponding positive sum below. Use \(q_n\) for the
number of odd departures, \(n=112m^2\), \(k=63m^2\).

| Population | L | \(R_m\) |
| --- | --- | --- |
| All positive starts | \(\nu=\tfrac12\log(4/3)\) | \(\displaystyle\sum_{1\le x\le2^n:\ q_n(x)=k} 1/x\) |
| Starts eventually reaching 1 | \(\lim_j c_j\) | \(\displaystyle\sum_{1\le x\le2^n:\ q_n(x)=k,\ T^n x\le2} 1/x\) |

Both choices involve just a **finite** test on each word. In the
second row one does not need a membership oracle for the basin.
Then, using the convention of zero for an empty supremum,
\[
         \boxed{\displaystyle
          \alpha=\sup\left\{a>0:
                   \sum_{m\ge1} m^{2a-1} R_m<\infty\right\}.}       \tag{1}
\]
In particular this is the same threshold as the positive moment
orders in [CLOCK_MOMENTS](../pressure/CLOCK_MOMENTS.md). The
implications of EXPONENTS about the worst stopping-time exponents
therefore apply. When the supremum is positive, convergence at that endpoint
remains open. Section 4 proves convergence at order zero in the
second row. We do not establish any positive order of convergence.

The parameters \(112,63\) can equally be replaced by
\(n=A m^2\), \(k=\beta n+O(1)\), with integer \(A\ge1\), writing \(n_m=n\), \(k_m=k\), and
\(1/2<\beta<\rho=\log2/\log(10/3)\), as in [SPIKES](SPIKES.md).
Write \(v=\beta-1/2\), \(w=\rho-1/2\) and \(t(x)\) for the first
visit to 1. Let \(Q_t(J)\) be the delayed octave maximum in
[LATE](../pressure/LATE.md) on the selected population, using
\(T^t x>2\) as the delay test.

## 1. What a tail of the positive series must contain

Assume the series in (1) is finite for some \(a>0\). In the first
row this already implies universal convergence, since a single
avoiding start would give \(\liminf R_m>0\) by RAY. Thus all t(x)
on P are finite in either case. Fix \(0<\theta<1\). We claim
\[
      Q_N(\lfloor N^\theta\rfloor)
            \ll \sum_{m\ge c\sqrt N} R_m/m                         \tag{2}
\]
for a fixed positive c and all sufficiently large N.

As in [DELAY §2](DELAY.md), take a maximizing octave, select a
single binary valuation and remove those powers of two. For odd
multiples of three z use \(4z+1\) instead, retaining either the
units or the transformed multiples, whichever original part had
greater mass. This supplies one octave of odd units y, all in P,
with total reciprocal mass \(\gg Q_N\), \(\log y=O(N^\theta)\),
and finite \(t(y)\ge N/2\) for large N. All implied constants are
independent of the selected octave.

For each y use the construction of [SPIKES §1](SPIKES.md) directly
at y. Explicitly, take the smallest m with
\(v A m^2\ge q_{t(y)}(y)-t(y)/2\). This assigns
\(m\asymp\sqrt{t(y)}\). For this m the first-arrival lists
there give mass \(\gg m/y\) in \(R_m\), **already with the endpoint
in the pair** because the continuation from y is longer than
\(t(y)\). At a common m all lists across y are disjoint by the
small real cap, as in [RAY §4](RAY.md). This proves (2).

The right side is \(O(N^{-a})\) by the assumed convergence.
[LATE (1)–(2)](../pressure/LATE.md) now gives \(\alpha\ge a\).
In detail, for each arbitrarily small fixed \(\theta>0\), the
weighted deficit at N is \(O(N^{-a})\) from above, by (2).
The tail variation after \(2N\) is then
\(O_\theta(N^{-a+\theta})\). Since \(\lim c_j=L\) in both
cases under the series hypothesis, let \(\theta\downarrow0\).

## 2. The reciprocal renewal with a pair restriction

Use [RENEWAL (4)–(5)](RENEWAL.md) in the first row. In the second
row put
\[
 U_n(z)=\sum_{T^n x\le2,\ x\ge1} z^{q_n(x)}/x,\qquad
 S_j^*(z)=\sum_{T^j x\le2,\ x\ge1} b_x z^{q_j(x)}
\]
with \(b_x=3\mathbf1_{x\equiv2\ (3)}/(2x-1)-1/(2x)\).
These are finite because \(x\le2^{n+1}\) for the first condition
and similarly for the second. If \(q_n(x)\ge1\), the sharper
\(x\le2^{n+1}3^{-q_n(x)}\) puts x within the cutoff of the table.
Writing \(p=(1+z)/2\), splitting by the first bit gives exactly
\[
 U_{j+1}=pU_j+z S_j^*,\qquad U_0=3/2.
\]
Thus the only differences from the first row are a different
exponentially small elementary term at the selected grades and
the pair restriction on each source at date j. The uniform
arbitrary inverse-log signed tail still applies. Indeed the second
array in [RAY §5](RAY.md) determines this restriction and the
grade, allowing also \(t(x)=j+1\) for a first visit to 2 at j.
For that last case \(q_j=q_{j+1}\), since the step from 2 is even.

## 3. A whole block of squares

For either row and every fixed \(0<\theta<1\) and D, for some
fixed \(\delta>0\) we have
\[
  \sum_{M\le m\le2M}\frac{R_m}{m}
       \ll M^\theta Q_{\lfloor\delta M^2\rfloor}
                         (\lfloor M^\theta\rfloor)
                       +O_{D,\theta}(M^{-D}).                       \tag{3}
\]
To see this truncate the signed sources at
\(X=2^{\lfloor M^\theta\rfloor}\), using the uniform tail bound.
Summing the binomial point maxima costs \(O(M)\) per sample before
normalization, so the truncation is negligible at any power.
The remaining sources lie in P in the second row. Use
\(|b_x|\ll1/x\).

For each such x consider the whole positive kernel
\[
  \sum_{M\le m\le2M}\frac1m
    \sum_{0\le j<n_m}\pi_{n_m-1-j}(k_m-1-q_j(x)),
\]
where \(\pi_l\) denotes the fair binomial law. This is \(O(1)\)
uniformly, by the estimates of [RAY §5](RAY.md). To recall the
details, the part after a finite first hit is at most a constant
times the sum of a Gaussian in m of fixed width and arbitrary
center. Before a hit at \(j\ge\sigma n_m\), \(v/w<\sigma<1\),
the grade excess is at least \(wj-O(\log X)\), giving exponential
suppression. For earlier j the bound (7) there is
\(O((1+j)^{-1/2})\) before the factor \(1/m\) at each j.
Summing through \(4 A M^2\) and dividing by M gives the asserted
uniform bound.

If \(T^{\lfloor\delta M^2\rfloor}x\le2\) for small enough \(\delta\),
the kernel is exponentially small. Indeed every excess
\(q_j(x)-j/2\) is at most \(\delta M^2/2+1\), a fixed distance
of order \(M^2\) below \(v n_m\). Thus only the delayed sources
through X need be charged, giving (3) by summing their octaves.

Finally let \(0<a<a'<\alpha\). In the first row positivity of
\(\alpha\) implies universal convergence by [FOUR](../pressure/FOUR.md).
By LATE (1), with its date parameter a sufficiently small fixed
multiple of \(M^2\) and its exponent chosen strictly between
\(\theta/2\) and 1, the Q in (3) is \(O(M^{-2a'})\).
Indeed take \(N=\lfloor\delta M^2/3\rfloor\), so \(2N\le\lfloor\delta M^2\rfloor\) and
the delay maximum at date \(2N\) with the larger octave cutoff dominates
that in (3). The positive part of the deficit is \(O(N^{-a'})\)
throughout the averaging interval of LATE.
Take \(\theta<2(a'-a)\). Multiplying (3) by \(O(M^{2a})\) and
summing over dyadic M proves convergence at a. This proves (1).

## 4. A basin endpoint that always converges

For the second row, even if no positive power is admissible, we
have the unconditional bound
\[
                 \sum_{m\ge1} R_m/m<\infty .                         \tag{4}
\]
More generally put
\[
    B_{t,g}=\sum_{x:\ t(x)=t,\ q_t(x)=g} b_x \qquad (t<\infty).
\]
The second-row exponent also equals
\[
       \sup\left\{a>0:\ \sum_{t,g}(1+t)^a |B_{t,g}|<\infty\right\}.
                                                                         \tag{5}
\]
Thus one may retain the grade inside the absolute variation.

Indeed the signed array is absolutely summable by [RAY §5](RAY.md).
In the restricted renewal of §2 a fixed label contributes only at
\(j\ge t-1\), and then \(q_j-j/2=g-t/2+O(1)\).
Writing \(d=g-t/2\), its kernel after weighting by \(1/m\) and
summing all m is bounded uniformly by
\[
      C\sum_{m\ge1}\exp(-c(vA m^2-d)^2/m^2)\ll1
\]
by the Gaussian argument of RAY §5. This proves (4) by absolute
summation of the grouped coefficients. The elementary term at
these grades is summable separately.

Finally, by [FOUR (2)](../pressure/FOUR.md),
\(c_n=\sum_{t\le n+1,g}B_{t,g}\), since the pair at date n
is equivalent to a first visit to 1 by date \(n+1\). Thus any
positive power admissible in (5) gives the same decay order for
\(|L-c_n|\). Conversely take \(0<a<a'<\alpha\). Truncate the
signed array at \(x\le 2^{\lfloor N^\theta\rfloor}\), with
\(0<\theta<\min(1,a'-a)\). The part removed costs less than
every inverse power of N in sum norm by RAY §5. Among the retained
sources, \(t(x)>N\) implies delay at date \(N-1\) in the second
population. Consequently
\[
   \sum_{t>N,g}|B_{t,g}|
   \ll N^\theta Q_{N-1}(\lfloor N^\theta\rfloor)+O_D(N^{-D})
   \ll N^{\theta-a'}
\]
for large D. The last step uses LATE (1) with date parameter
\(\lfloor N/3\rfloor\) and its octave exponent strictly between
\(\theta\) and 1. Dyadic summation gives (5).
