# A prescribed short binary prefix and an arbitrary earlier-threshold event

**PROPOSED, conditional.** We use (J) in [Source](../bridge/SOURCE.md)
and one extra-precision input. The latter is the **one-block**
comparison (1) of [lean_assurance_lab 355, C1355](https://rstation.ai/problems/collatz/papers/355),
including its assumption C1332. This note takes those results as
hypotheses, without independent verification. The purpose is to
handle a growing union of earlier events in [Gauge](GAUGE.md).
The comparison here uses an input stronger than the special case
(J) alone.

Let $0\le f\le1$ on positive integers and $f(Tx)=f(x)$ for
$x>H$, with $H\le e^{10^{-6}N}$. Let $p_f$ denote its natural mean.
Use $W$ uniform on the odd integers of $[e^N,2e^N)$. For every event
$F$ determined by the first $l\le0.009N$ parity bits of $W$, we have
$$
          \boxed{\qquad \mathbb E[{\bf1}_F f(W)]
                 \ge\tfrac12\Pr(F)p_f-O(N^{-1/2}).\qquad}         \tag{1}
$$
The constant is independent of the threshold and mark. We can
assume $l\ge1$, adjoining a bit if necessary.

## 1. An octave sufficiently far above the threshold

We need the logarithmic rather than the ordinary octave estimate.
For $V\ge e^{0.98N}$,
$$
      \frac1{\log2}\sum_{V\le y<2V} \frac{f(y)}y
                                =p_f+O(N^{-1/2}).                 \tag{2}
$$
Here are details for extending [Harmonic](../dual/HARMONIC.md)
to a moving threshold. Write $F_0(s)=f(\lfloor 2^s\rfloor)$,
$\gamma=\log_2 3$, $\beta=\gamma-1$, and
$P G(s)=(G(s-1)+G(s+\beta))/2$. For $s\ge20\log_2(H+2)$ and
$0\le h\le1$, the unnormalized estimate there gives
$$
        \int_s^{s+h}(F_0-PF_0)(v)\,dv\ll_A s^{-A}.               \tag{3}
$$
To check the threshold, use the trit estimate on ordinary intervals
at height comparable to $2^s$ and length $J\le 4\cdot2^s$.
In splitting initial powers of two, terms with exponent exceeding
$(\log_2 J)/2$ cost $O(\sqrt J+1)$ by counting multiples. For
each remaining exponent $r$, remove it and use
$\lfloor(\log_2(J/2^r))/8\rfloor$ odd steps on that odd interval,
discarding clocks longer than four times this number as in Source.
All intermediate values on the retained part are at least a constant
times $2^{s-r}(J/2^r)^{-1/2}\gg2^{s/4}$. Thus the mark is unchanged
on the entire early part and the source-trit argument applies.
For (3) it suffices to use $J\ge2^{s/3}$, at smaller lengths using
the trivial count in partial summation. The even and odd splitting
of Harmonic §1 now gives (3).

For completeness telescope the integrated relation (3) for
$\lfloor s/3\rfloor$ steps starting at $s\ge40\log_2(H+2)$.
The resulting binomial average changes by $O(s^{-1/2})$ when its
argument shifts by $\gamma$, by unimodality. Equation (3) gives
the same bound for a shift by one. These statements concern the
integrals of any length $h\le1$. Consequently the integral of
length one changes by $O(s^{-1/2})$ under any shift in $[0,1]$,
by subtracting the two end pieces. The flux
$$
   \tfrac12\int_{s-1}^s F_0
             -\tfrac12\int_s^{s+\beta}F_0
$$
has a limit with error $O_A(s^{-A})$ by summing (3) towards
infinity. Averaging the flux over a unit interval now yields the
unit integral up to $O(s^{-1/2})$ after dividing by $(1-\beta)/2$.
Its limit is $p_f$, by ordinary partial summation if existence of
the natural mean is assumed. Existence itself follows for each
fixed threshold from the rational grid argument of Harmonic §3,
since the lower restrictions on $s$ are then immaterial in the limit.
Replacing the unit integral by the logarithmic sum proves (2).

## 2. Forgetting the progression

We specify exactly what is used from C1355. For $t$ shortcut steps,
take an ordinary interval of length $J$ and sample uniformly on
its integers in any one residue modulo $3^b$, $b\le t/100$.
The one-block comparison first chooses a fair word with odd count
$p$ and affine numerator $C$ (the intercept is $C/2^t$).
The output interval is the input interval scaled by $3^p/2^t$.
One may take a uniform output there on the single residue
$2^{-t}(C+3^p r)$ modulo $3^j$, where $r$ is the entering residue and
$1\le j\le t/4$. The total variation error on the count and output
is
$$
              O_A(t^2j^{-A}+e^{-ct}+2^t3^b/J).
$$
This is the extra-precision assertion of the cited comparison. The
contribution of $p<t/3$ can be discarded within the exponential
error, so that for $j\le t/4$ the comparison law is independent
of $r$. In particular it also compares to a uniform sample on
**all** integers of the interval by taking a mixture over residues.

Condition on any allowed binary word of length $l$ at $W$, with
odd count $q$. Its endpoint $y=T^lW$ is uniform in one class
modulo $3^q$ on the interval
$$
      [V+C_l,2V+C_l),\qquad V=e^N3^q2^{-l}\ge e^{0.99N},
                   \qquad 0\le C_l\le (3/2)^l .
$$
All intermediate states are above $H$, so $f(W)=f(y)$.
Consider a subinterval of $[V,2V)$ of length $J\ge e^{0.9N}$.
Use the preceding comparison with $b=q$, $t=\lfloor N\rfloor$,
$j=\lfloor N^{1/3}\rfloor$. Each ordinary trajectory through $t$
steps remains above $H$ by the lower bound $2^{-t}V$. Thus the
average of $f$ in the specified progression differs from its ordinary
average over the subinterval by $O_A(N^{-A})$ for every $A>0$.
For shorter subintervals a trivial bound on their relative size
suffices in partial summation.

Weighting by $1/y$ therefore preserves (2) for the normalized mean
on this progression. Shifting the interval endpoints by $C_l$
costs exponentially little by counting progression points.
Replacing $1/y$ by $1/(y-C_l)$ also has exponentially small relative
cost. This proves that, on each binary prefix, the conditional mean
of $f(W)$ weighted by $1/W$ is $p_f+O(N^{-1/2})$.
On the given octave the maximum weight is at most twice the minimum.
Positivity gives (1) by summing over the required prefixes.
