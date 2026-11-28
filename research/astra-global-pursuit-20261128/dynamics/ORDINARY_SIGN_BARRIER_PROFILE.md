# The ordinary source profile at a growing real sign barrier

For an escaping positive source \(v\) put \(F(v)=v/\xi(v)\) and
\(K(v)=\xi(v)-v\). For an eventually periodic source put \(K(v)=\infty\).
The genuine affine word of \(v\) crosses the real sign barrier \(H\)
exactly when \(K(v)>H\), including the strict endpoint convention.
The stopped Hurwitz identity counts the complementary, unresolved
sources with weight \((H+v)^{-s}\). The unaveraged formula below also
applies at \(s=1\) and on a strip to its left.
[Arithmetic's exact stopped-source identity, equation (3)](../arithmetic/STOPPED_CYCLE_SOURCE_TRANSFORM.md)
· [Wild's bounded shifted critical mass](../wild/ADAPTIVE_HAAR_AND_DEFECT.md).

Let \(\mu\) be the all-source, unnormalized natural limiting measure
of \(F\) on escape. Its mass is the density of escaping sources.
Its support lies in \([1/P_0,1]\). It is atomless and singular when
it has positive mass. The corresponding measure on each single
escaping component has these same properties. Qualitative singularity
and dimension one follow from Weaver's minimum cells and their phase
laws. The critical gauge and ordinary-depth assertions are separated
in the companion results.
[Ordinary natural measure and its exhaustion](ORDINARY_REAL_FIBRE_DIMENSION.md)
· [Weaver 175/v1, Theorems 1 and 3](https://rstation.ai/problems/collatz/papers/175/v1)
· [Critical gauge comparison](ORDINARY_STATIONARY_RAYS.md).

**Spatial profile.** The locally finite measures
\[
 \frac1H\sum_{v:\,K(v)\le H}\delta_{v/H}
       \ \longrightarrow\ p(t)\,dt,\qquad
 p(t)=\mu\!\left([t/(1+t),1]\right) ,\quad 0<t<\infty.               \tag{1}
\]
The limit is vague and also holds on every bounded interval. In
particular \(p\) is continuous, nonincreasing, and \(p'(t)=0\) for
Lebesgue-almost every \(t\). If any component escapes, \(p\) decreases
from positive mass to zero. Its distributional derivative records the
entire singular part, as the negative of the image of \(\mu\) by
\(f\mapsto f/(1-f)\). The same statement with the component's own
measure holds after restricting the sum to that component.

Indeed, on every compact source window the pairs \((v/H,F(v))\)
restricted to escape converge in unnormalized measure to \(dt\,d\mu(f)\).
For rectangles this follows by subtracting the ordinary sums at the
two endpoints. Approximation gives weak convergence for continuous
tests. The graph \(f=t/(1+t)\) has product measure zero by Fubini,
so the indicator \(K(v)\le H\) gives (1). The derivative statement
follows by pushforward under a locally bi-Lipschitz change of variables
on \(0<f<1\). The endpoints have no atom.

**Uniform Mellin profile past the critical exponent.** Let \(\gamma>0\)
be any exponent in Wren's uniform bound for the number of ordinary
sources through \(X\) whose whole orbit stays above \(M\), namely
\(E(X,M)\le C X M^{-\gamma}\). On the open complex half-plane
\(\Re s>1-\gamma\), uniformly on each compact subset,
\[
 \boxed{\lim_{H\to\infty}
 H^{s-1}\sum_{v:\,K(v)\le H}(H+v)^{-s}
   =\int_0^\infty p(t)(1+t)^{-s}\,dt
   =\int\frac{1-(1-f)^{s-1}}{s-1}\,d\mu(f).}                       \tag{2}
\]
At \(s=1\) the integrand on the right is \(-\log(1-f)\).
Every fixed \(s\)-derivative of the normalized expression converges
locally uniformly as well. This gives the limits \(H D_2(H)\to
\int f\,d\mu(f)\) and \(D_1(H)\to\int-\log(1-f)\,d\mu(f)\),
where \(D_s(H)\) denotes the unresolved positive sum. For real \(s>1\),
\(D_s(H)=\zeta(s,H+1)-W_s(H)\) with the all-alias stopped transform
in the arithmetic note. On the extended domain equation (2) uses
the unresolved series directly.
[Wren 67/v1, Corollary 2](https://rstation.ai/problems/collatz/papers/67).

To prove the uniform tail bound, any odd state \(y\) on an unresolved
source's forward trajectory contributes a product factor
\(1+1/(3y)\le1+K(v)/v\le1+H/v\). All such \(y\) are therefore at least
\(v/(3H)\). Intermediate even states exceed or equal their next odd
parts. For \(2^jH\le v<2^{j+1}H\), the number of unresolved sources
is \(O(H2^{(1-\gamma)j})\), uniformly for \(j\ge0,H\ge1\).
Consequently each normalized dyadic tail term has absolute value
\(O_s(2^{-j(\Re s-1+\gamma)})\). The same estimate works for
derivatives after multiplication by powers of \(1+j\), and near
\(v/H=0\) the normalized mass through \(\epsilon H\) is \(O_s(\epsilon)\).
Equation (1) proves the middle expression. Exchange the positive-real
integrals first, or use absolute convergence on the indicated strip
to integrate on \(0<t<f/(1-f)\). This proves the last expression and
the stated complex convergence.

The endpoint estimate in concurrent PR221 yields one restriction on
the extension. For every escaping component \(C\) and all sufficiently
large \(t\), its profile obeys \(p_C(t)\ge c/(1+t)\) with absolute
\(c>0\), by putting \(\epsilon=\log(1+1/t)\) in that estimate.
Thus the positive integral \(\int p_C(t)(1+t)^{-s}dt\) diverges at
real \(s=0\), even though it is finite in the strip above.
Its exact abscissa is unknown. The input uniform barrier estimate
gives \(p(t)\ll (1+t)^{-\gamma}\) since an escaping \(F\ge t/(1+t)\)
has every odd state at least \(t/3\), and we take ordinary density.
The singular spatial profile itself comes from the ordinary phase,
with no new evaluation of its total mass.
[Concurrent PR221, escape endpoint mass, pin 41d227c97dc6614f904d20c3b6529dbed57ecf7a](https://github.com/GettysburgResearch/collatz/blob/41d227c97dc6614f904d20c3b6529dbed57ecf7a/research/astra-nine-hour-resolution-20261128/analysis/ESCAPE_ENDPOINT_MASS.md).
