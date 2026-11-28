# Exact dimension one of the real fibre at each ordinary positive root

Let \(U(x)=(3x+1)/2^{v_2(3x+1)}\) on positive odd integers. Fix a positive
odd ternary unit \(a\). Its canonical inverse law \(P_{h,a}\) and conditional
natural predecessor law \(Q_a\) at nonperiodic roots are as in
[the inverse shell theorem](ORDINARY_INVERSE_SHELLS.md). For a path
\(a=X_0,X_1,\ldots\) let \(S_k\) be its total exponent,
\(A_k=3^k2^{-S_k}\), and \(R_k=a-A_kX_k\). The real intercepts
increase to \(R_\infty\). Weaver 19 identifies its law under \(P_{h,a}\)
as the canonical Cesàro real fibre of the stationary joint geometric
Syracuse pair at the *specified* ternary integer \(a\).
[Weaver 19/v2, §9.2](https://rstation.ai/problems/collatz/papers/19).

**Theorem.** At every such \(a\) the canonical real fibre is exact
dimensional of dimension one. Its measure of every Borel set of Hausdorff
dimension strictly less than one is zero. The assertion also holds under
\(Q_a\) at every nonperiodic unit. The normalized finite stationary real
laws conditional on \(Z=a\bmod3^m\) converge weakly at ordinary depth
\(m\to\infty\) to this canonical law.

**Prior scope and the logarithmic exponent.** Weaver 175/v1, Theorem 1,
already proves singular continuous exact dimension one for each
positive-density global-minimum cell's terminal correction. Its Theorem 3
already gives a common null carrier for *all* legal rays from each fixed
odd root with the geometric single-gap frequencies and mean two, for every
gauge \(r(\log(1/r))^s\), \(s<1/2\). The qualitative positive survival-mark
conclusion below also follows by mixing those cell laws, since the
correction after hitting the first minimum is fixed on its cell. Our
complementary comparison below is absolute continuity with respect to
\(r\sqrt{\log(1/r)}(\log\log(1/r))^3\), and hence to every
\(r(\log(1/r))^s\) with \(s>1/2\). Together these bounds locate the
critical logarithmic exponent for the specified canonical fibres at
\(1/2\); they leave the gauge at the exact endpoint undecided. The
ordinary-depth stationary conditioning and the last-exit proof are
spelled out independently here.
[Weaver 175/v1, Theorems 1 and 3](https://rstation.ai/problems/collatz/papers/175).

## Concentration bound for sets of first landings

Suppose \(a\) is nonperiodic, fix a large \(H\), and put
\(t=t(H)=\max\{k:X_k\le H\}\) under \(Q_a\). For a union \(E\) of
\(N\ge1\) intervals in the positive half-line, each of relative length
at most \(\eta\le1\) (length divided by its left endpoint), one has
\[
 Q_a(X_t\in E)\ll_{a,B}
       N\eta\log H+NH^{-1/2}+(\log H)^{-B}                           \tag{1}
\]
for every fixed \(B>0\). The set and all its endpoints can depend on
\(H\). Only landings at most \(H\) are counted.

To see this, use the first-passage telescope of the inverse shell theorem
to compare the unconditional natural-source first landing in \(E\) at or
below \(H\) with the corresponding landing from one smooth odd source at
\(Y=H^{1.01}\). The error is \(O_B((\log H)^{-B})\) for the whole set.
Conditioning on eventually hitting \(a\) costs at most the reciprocal
of its positive odd-relative predecessor density. At a fixed nonperiodic
root there are only finitely many depths of ancestors through \(H\),
which justifies using the exact finite-cylinder law at the last exit.
[Wren 7/v3, Proposition 6](https://rstation.ai/problems/collatz/papers/7).

Write \(J=\lfloor (\log H)/10\rfloor\). Except with probability
\(O(H^{-c})\) for some absolute \(c>0\), the moderate source makes the
landing by \(J\) odd steps with total exponent at most \(3J\): the
Terras cylinder coupling and the fixed-small-linear-deviation crossing
estimate in the shell theorem apply with the single threshold \(H\).
Its smooth source weights are at most \(C/Y\), supported on
\([c_1Y,c_2Y]\). For a fixed possible landing word of length \(j\le J\),
total exponent \(s\le3J\), write the output as \(A v+b\) with
\(A=3^j2^{-s}>0\). On the part that first lands below \(H\), each
predeparture state exceeds \(H\). Thus
\[
             \frac{Av}{Av+b}=\prod_{i<j}\frac{3U^iv}{3U^iv+1}
                         \ge 1-O(J/H).
\]
If one endpoint interval \([z,(1+\eta)z]\) is attainable on that word,
then \(z/A\le C Y\). Its inverse real interval consequently has length
at most \(CY\eta\). The exact source progression for the word has
modulus \(2^{s+1}\), so this interval contributes at most
\(C(\eta2^{-s}+Y^{-1})\) to the smooth probability. At each \(j\),
the sum of \(2^{-s}\) over all words is one. Across all \(j\), the
number of positive compositions with \(s\le3J\) is at most \(2^{3J}\).
Since \(2^{3J}/Y\le H^{-1/2}\), summation over the \(N\) intervals
proves (1). The error \(O(H^{-c})\) is absorbed by its final term.

## From a small real cover to a small set of physical landings

The uniform distinct-orbit interval sparsity gives constants \(C\)
and \(\sigma>0\) such that on every simple positive orbit segment,
\(\sum_{x>H}x^{-1}\le C H^{-\sigma}\). Indeed an octave contains
\(O(H^{1-\sigma})\) possible states of that one orbit, uniformly in
its origin and length, and one sums the geometric octave tail. The
same bound holds on any inverse ray of a nonperiodic root by applying
it to finite segments. Along the ray,
\[
 a-R_k = a\prod_{i=1}^k\frac{3X_i}{3X_i+1} \ge a/P_0>0.
\]
All states after \(t(H)\) exceed \(H\). Therefore
\[
      0\le R_\infty-R_{t(H)}\le C a H^{-\sigma}.                    \tag{2}
\]
[Weaver 28/v3, interval compression and distinct-orbit sparsity](https://rstation.ai/problems/collatz/papers/28) ·
[Weaver 19/v2, §9, real gap](https://rstation.ai/problems/collatz/papers/19).

Fix \(0<\delta<\min(\sigma,1/4)\). At dyadic real accuracy
\(\epsilon_i=2^{-i}\) take \(H_i=2^{i/\delta}\).
The [inverse shell theorem](ORDINARY_INVERSE_SHELLS.md) gives, almost
surely for all sufficiently large \(i\),
\[
          t(H_i)\le C_0\log H_i,\qquad S_{t(H_i)}\le C_0\log H_i   \tag{3}
\]
with one fixed numerical \(C_0\). This also follows directly from its
positive-speed law \(\log X_k/k\to\log(4/3)\) and \(S_k/k\to2\).
Let \(G_l\) be the event that (3) holds for every \(i\ge l\), so
\(Q_a(G_l)\to1\). No uniform tail rate for the initial delay is needed.

Suppose \(R_\infty\) lies in one interval of length at most
\(\epsilon_i\). By (2), \(a-R_{t(H_i)}\) lies in an enlarged reflected
interval of length \(O_a(\epsilon_i)\). Intersect it with
\([a/P_0,a]\). It has relative length \(O_a(\epsilon_i)\), and this
relative length persists under multiplication by \(2^s3^{-k}\).
Since the last-exit state is exactly \((a-R_t)2^{S_t}3^{-t}\), on
\(G_l\) the required landing belongs to a union of \(O_a(i^2)\)
such relative intervals when \(i\ge l\). This accounts for both the
unknown clock and exponent total without assuming their independence.

Let a Borel set \(F\) have Hausdorff dimension below \(s<1\). For
each \(l\) cover it by intervals of lengths at most \(2^{-l}\) with
total \(s\)-power cost at most one. The \(i\)-th group, of lengths in
\((2^{-i-1},2^{-i}]\), has at most \(2^{s(i+1)}\) members. Apply (1)
once per group, with \(N\ll_a i^2 2^{si}\) and \(\eta\ll_a 2^{-i}\).
It follows that
\[
 Q_a(R_\infty\in F)\le Q_a(G_l^c)+C_{a,s,B}
   \sum_{i\ge l}\left[i^3 2^{-(1-s)i}
                    +i^2 2^{-(1/(2\delta)-s)i}+i^{-B}\right].
\]
Taking \(B>2\) and then \(l\to\infty\) proves the claimed zero mass.
For a finite measure on the line this says that its lower local
dimension is at least one almost everywhere. Its upper local dimension
is at most the ambient dimension almost everywhere, giving exact
dimension one. Equivalence of \(Q_a\) and \(P_{h,a}\) transfers the
zero-set result. At a periodic unit, \(P_{h,a}\) leaves the cyclic
parents in finite time almost surely, since the probability of each
complete additional lap is its gain, strictly below one. Its real
fibre is a countable mixture of affine images with positive slopes of
nonperiodic real fibres. It has the same dimension conclusion.

## A logarithmic Hausdorff gauge

In fact the preceding fibre measure is absolutely continuous with respect
to Hausdorff measure for the gauge
\[
 g(r)=r\sqrt{\log(1/r)}\,[\log\log(1/r)]^3
\]
for small positive \(r\). This comparison still permits singularity
with respect to length. We give both refinements of the covering cost.

First, at the thresholds \(H_i\), almost surely eventually
\(H_i/(\log H_i)^5\le X_{t(H_i)}\le H_i\). An overshoot of this size
requires the last odd gap to exceed \(5\log_2\log H_i\): the preceding
state was above \(H_i\). At the moderate source its chance, together
with all the exceptions in the good word comparison, is
\(O((\log H_i)^{-4}+H_i^{-c})\) by the union bound on \(J\) independent
geometric gaps. The unconditioned landing telescope adds
\(O_a((\log H_i)^{-B})\). The resulting errors are summable in \(i\).
By the inverse shell theorem's pathwise upper iterated-logarithm order,
\(\log X_t=Dt+O_\omega(\sqrt{t\log\log t})\), with \(D=\log(4/3)\).
Together these give almost surely eventually
\[
             |t(H_i)-(\log H_i)/D|\le \sqrt i\log i .
\]
The factor \(\log i\) absorbs the path-dependent constant. For each such
clock \(k\) there are only \(O_a(\log i)\) possible \(s\), since
\((a-R_t)2^s3^{-k}\) must lie between \(H_i/(\log H_i)^5\) and \(H_i\)
while \(a/P_0\le a-R_t\le a\). Thus each interval of width \(2^{-i}\)
costs only \(O_a(\sqrt i(\log i)^2)\) possible landing intervals.

Second, in (1), restrict the counted landings to
\([H/(\log H)^5,H]\). The factor \(\log H\) on its first term then
improves to \(O(1+\log\log H)\). For every retained word the source
lies in \([c_1Y,c_2Y]\), and \(Av\) is within \(1+O(J/H)\) of
its endpoint in relative terms. Hence the walk value
\(-\log A=s\log2-j\log3\) is in a band of length
\(O(1+\log\log H)\) about \(\log(Y/H)\). The sum of word probabilities
\(2^{-s}\) over all \(j\) in this band is bounded by its expected
occupation by the iid walk with increments \(e\log2-\log3\). This
walk has uniformly bounded expected occupation of any interval of
length one. Indeed from any visit, one fixed sufficiently large next
gap moves above the interval by a constant \(b\); the probability ever
to move back down by \(b\) is at most \(e^{-c b}\) by the exponential
supermartingale, since the walk has strictly positive mean. The
strong Markov property therefore gives a geometric tail for the number
of visits, uniformly in the interval. Covering the band by unit
intervals proves the improved bound.

For a Borel set of zero \(g\)-Hausdorff measure take covers of
arbitrarily small total \(g\)-cost and mesh at most \(2^{-l}\). Write
\(n_i\) for its number of intervals in group \(i\). On the event that
the refined clock and overshoot bounds hold at every \(i\ge l\), the
sum of the first terms in (1), with both refinements, is at most a
constant times \(\sum_{i\ge l}n_i2^{-i}\sqrt i(\log i)^3\), hence at
most a constant times the cover cost. For covers of cost at most one
we have \(n_i\ll 2^i\); the rounding errors in (1) still sum to \(o(1)\)
since \(\delta<1/4\). The comparison costs are \(O(\sum_{i\ge l}i^{-B})\),
and the discarded path event tends to zero in probability. The
nonperiodic \(Q_a\) claim follows, then the claim for equivalent laws
and for countable affine mixtures. A fixed nonzero affine scaling
changes this gauge by at most a constant near zero.

## Ordinary-depth conditional convergence

Let \((R,Z)\) have the stationary joint real/ternary geometric law. For
any fixed legal outer word \(w\) of length \(j\), ending in the inverse
state \(x\) from \(a\), conditioning on \(Z=a\bmod3^m\) gives it
probability \(A_w W_{m-j}(x)/W_m(a)\) for \(m>j\). The pointwise scalar
convergence of Weaver 176 gives the limit \(A_w h(x)/h(a)\). These
limits sum to one over the countable words, by the harmonicity of
\(h\), so the fixed-length prefix laws converge in total variation.
[Weaver 176/v1, Theorem 2](https://rstation.ai/problems/collatz/papers/176/v1) ·
[Weaver 19/v2, (F1)–(F4)](https://rstation.ai/problems/collatz/papers/19).

For a nonperiodic \(a\), every positive ancestor through \(M\) can
occur only at its unique depth from \(a\). Beyond their finite maximal
depth, every legal inverse state exceeds \(M\). The same reciprocal
tail used in (2) gives \(\sup_{m\ge j,\,w}|R_m-R_j|\to0\) as
\(j\to\infty\), with the supremum over the actual legal words. Also
\(\sup_w A_m\to0\), since \(A_m\le a/X_m\). On a legal complete
prefix the real coordinate is \(R_m+A_mR'\), with an independent
stationary real \(R'\): the congruence has used only these first
\(m\) exponents. Thus \(A_mR'\to0\) in probability even under the
conditioning. Fixed-prefix convergence and then \(j\to\infty\) give
weak convergence to the law of \(R_\infty\).

At a periodic unit, choose \(j\) so large that the canonical path has
left the cycle by step \(j\) with probability at least \(1-\varepsilon\).
Retain finitely many nonperiodic endpoint prefixes at that depth of
canonical mass at least \(1-2\varepsilon\). Their finite conditional
masses converge, and after each such fixed prefix the remaining real
conditional law is its affine image of the corresponding law at the
nonperiodic endpoint. Apply the result just proved there and bound the
discarded mass by \(2\varepsilon+o(1)\). This proves the ordinary-depth
claim at every positive odd unit.

## The physical survival weight on an escaping component

Let \(f_\infty(v)=\prod_{i\ge0}3U^iv/(3U^iv+1)\) for odd \(v\), extended
to even sources by their odd parts. It vanishes on all eventually periodic
sources. On escape it equals \(v/\xi(v)\in[1/P_0,1)\).
For a fixed escaping odd unit \(a\), sample odd positive integers through
\(X\) conditional on visiting \(a\). Then the empirical distribution
of \(f_\infty(v)\) converges to the law under \(Q_a\) of
\[
                     f_\infty(a)(a-R_\infty)/a.                     \tag{4}
\]
Indeed if \(v\) lies at inverse depth \(k\), its weight is exactly
\(f_\infty(a)(a-R_k)/a\). For any fixed \(j\), the proportion at
fewer than \(j\) steps vanishes, as there are only
\(O_{j,a}((1+\log X)^j)\) such sources. At depth at least \(j\),
the fixed inverse prefix law converges to \(Q_a\) by natural
predecessor densities, and the uniform bound on \(R_k-R_j\) from the
preceding section lets \(j\to\infty\). Equation (4) is a nonsingular
affine change of the real fibre under \(Q_a\). Thus every positive-mass
Borel subset of its distribution has Hausdorff dimension one.

The same dimension conclusion applies on every entire escaping component,
with natural odd-relative sampling, and on their union when nonempty.
To check the component limit, choose a forward ray \(a_k\) in it. The
precursor sets along the ray increase. For fixed \(M\), every source
in this component whose future comes through \([1,M]\) visits \(a_k\)
for all sufficiently large \(k\), uniformly over the finitely many
possible low meeting states. The upper natural density of the missing
sources therefore tends to zero by the minimum law. The unnormalized
limiting distributions of the survival weight on the precursor sets
increase as measures, since the exact mark at each source is independent
of the chosen target. They converge in total variation to the full
component's unnormalized natural limit. This limit also gives zero
mass to each Borel set of dimension below one. The same exhaustion by
finitely many components meeting \([1,M]\) suffices on the union.
All-integer sampling has the same limiting distribution as odd-relative
sampling: decompose an integer by its initial power of two and truncate
the geometric tail. Consequently the full natural limiting law of
\(f_\infty\) consists of the atom at zero of mass equal to the density
of eventually periodic sources and, if escape exists, an exact-dimensional
positive part of dimension one on \([1/P_0,1]\). This classification
does not determine the mass of that positive part.
[Wren 7/v3, uniform minimum law](https://rstation.ai/problems/collatz/papers/7) ·
[Weaver 176/v1, (1)–(4) and component weights](https://rstation.ai/problems/collatz/papers/176/v1).
