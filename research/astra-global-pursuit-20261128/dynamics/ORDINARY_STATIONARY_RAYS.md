# Stationary joint statistics on the incoming ray of each ordinary unit

Use the fixed-root inverse laws, paths \(X_j\), exponent totals \(S_j\),
and real intercept \(R_\infty\) of
[the real fibre theorem](ORDINARY_REAL_FIBRE_DIMENSION.md). Set
\[
 B=a-R_\infty,\qquad
 R^{(j)}=\sum_{k\ge1}3^{k-1}2^{-(S_{j+k}-S_j)}.
\]
For every positive odd ternary unit \(a\), almost surely along its
canonical incoming path, and also under the natural inverse law \(Q_a\)
when \(a\) is nonperiodic,
\[
 \begin{split}
 X_j&=B\,2^{S_j}/3^j+R^{(j)},\qquad 0<R^{(j)}=O_\omega((j+2)^C),\\
 \frac1n\sum_{j<n}\delta_{(R^{(j)},X_j)}&\ \Longrightarrow\ \nu
                \quad\text{on }\mathbb R\times\mathbb Z_3.             \tag{1}
 \end{split}
\]
Here \(\nu\) is the joint stationary real and ternary geometric Syracuse
law for independent gaps of probabilities \(2^{-e}\). Thus both coordinates
of its full law, including their dependence, occur along actual positive
integer predecessors of every specified unit. This is an empirical
statement along an inverse ray. The escape status of its root is arbitrary.

The identity follows by expanding the affine series, including its remainder
after \(j\) symbols. The ternary interpretation of the suffix is exactly
\(X_j\): all its finite outer congruences hold by legal inverse divisions.
The real series converges under the pathwise gap law proved below.
[Weaver 19/v2, §9](https://rstation.ai/problems/collatz/papers/19).

## A block estimate that controls future real tails

Fix \(\log_2 3<b<2\). In a shell of the
[ordinary inverse-ray theorem](ORDINARY_INVERSE_SHELLS.md), let
\(L=\log H\); use its moderate-source comparison and its \(O(L)\) iid
gap coupling. A consecutive segment of length \(d\) in the iid array
has sum below \(bd\) with probability \(O(e^{-c d})\), by the negative
exponential moment. A union bound shows that, except with
\(O_A(L^{-A})\) probability, every consecutive segment of length at
least \(K_A\log L\) has sum at least \(bd\). This is unchanged on
reversing a segment. Transport the whole bad-shell test by the same
first-passage telescope, bounding the conditioned exception by
\(O_{a,A}(L^{-A})\). In the shells \(L_i=1.001^i\) these probabilities
are summable. Every complete sufficiently late shell contains \(\gg L_i\)
gaps by the shell theorem. Concatenating complete shells, at most the two
short ends fail to qualify. The clock and the logarithmic physical height
are comparable along the path by its positive-speed law. Consequently,
for every sufficiently late \(j\) and every \(k\ge1\),
\[
                        S_{j+k}-S_j\ge bk-C\log(j+k+2).             \tag{2}
\]
The constant can be taken absolute for a fixed choice of \(b\); the onset
may depend on the ray. The sum of the bounds
\((j+k+2)^{C\log 2}(3\,2^{-b})^k\) gives the polynomial bound in (1).

For the distributional claim we also need the frequency of starts admitting
bad segments beyond a *fixed* length \(m\). In one moderate iid array of
length \(O(L)\), first look at all segments with lengths between \(m\) and
\(k_0=\lceil K_A\log L\rceil\), in the inverse orientation. The count of
starting positions from which at least one such deficient segment begins
has mean at most \(CLe^{-cm}\). It is a sum of bounded indicators, and
changing a single independent letter alters this count by at most
\(k_0+1\). By bounded differences it exceeds its mean by
\(Le^{-cm}\) with probability at most
\(2\exp(-c_m L/(1+\log L)^2)\) for each fixed \(m\). Longer deficient
segments are excluded at cost \(O_A(L^{-A})\). The same upper bound
for the bad-position count holds in the selected crossing block, since
it is a subblock of that iid array. The comparison with the ordinary
last-exit shell and Borel–Cantelli now apply at every sufficiently late
shell for this \(m\), and then simultaneously for all integer \(m\).

For any \(b'\) strictly between \(\log_2 3\) and \(b\), the upper
asymptotic fraction of all \(j\) admitting *some* \(k\ge m\) with
\(S_{j+k}-S_j<b'k\) is \(O(e^{-cm})\), after changing absolute
constants. Here are the boundary details. By (2), every such \(k\)
from late \(j\) is \(O(\log(j+2))\): otherwise
\((b-b')k>C\log(j+k+2)\). The \(O(\log L_i)\) positions within
that distance of a shell end have total density zero. Every other
such segment lies in one shell and is among the counted bad positions.
The shell starts have index comparable to \(L_i\); geometric summation
bounds every initial-segment density, including when it ends partway
through a shell.

## Passing from finite words to both completed coordinates

Outside the preceding bad positions, the real tail of the series after
its first \(m\) terms is at most \(C(3\,2^{-b'})^m\). For the iid law
the same tail bound holds except with \(O(e^{-cm})\) probability by
the negative-deviation union bound over all lengths. The ternary error
is always at most \(3^{-m}\). For each fixed \(m\), the frequencies of
all length-\(m\) gap cylinders converge to their exact iid probabilities
by the inverse shell theorem. Because the limit has total mass one,
these empirical finite-word laws converge in total variation on the
countable word space. Apply a bounded Lipschitz test first to the two
coordinates truncated at \(m\), and then use the exceptional fractions
and tail bounds. Let \(m\to\infty\) to prove (1). A countable
determining family gives a common path event for weak convergence.
Equivalence transfers from \(Q_a\) to \(P_{h,a}\); at a periodic root
the finite initial cycle residence does not change the limits or the
polynomial bound.

In particular \(X_j=\lceil B2^{S_j}/3^j\rceil\) for asymptotic
frequency \(\Pr(0<R<1)>0\), where \(R\) has the stationary real
marginal. The stationary real marginal gives no mass to either endpoint
and has positive mass in this interval. The first fact also follows
from the interval upper bound in Weaver 19, and full support gives the
second. For the ceiling equality the only extra boundary case is
\(R^{(j)}=0\), which cannot occur. A change between strict and weak
endpoints has zero limiting frequency.
[Weaver 19/v2, full support and ball bound](https://rstation.ai/problems/collatz/papers/19).

## An independent deduction of fixed-root singularity

The null carrier at every fixed root already follows, in a stronger
logarithmic Hausdorff gauge, from Weaver 175/v1, Theorem 3 and the
single-gap law. The following shorter deduction from joint genericity
uses instead singularity of the *unrestricted joint stationary law*.
[Weaver 175/v1, Theorem 3](https://rstation.ai/problems/collatz/papers/175) ·
[Weaver 19/v2, (3)](https://rstation.ai/problems/collatz/papers/19).

Write \(\nu_Z\) for the ternary marginal. Tao's density theorem gives
\(\nu_Z\ll m_3\), with \(m_3\) ternary Haar probability. Thus the joint
law is singular with respect to \(dr\,d\nu_Z\). For each \(\varepsilon>0\)
choose a bounded finite union \(E\) of real-interval times ternary-cylinder
rectangles with
\[
                   \nu(E)>1/2,\qquad \int |E_z|\,d\nu_Z(z)<\varepsilon.
\]
Indeed take a compact piece of a full singular carrier of mass larger than
one half, an open neighborhood of sufficiently small product measure, and
a finite rectangle cover inside it. Real-interval endpoints can be chosen
to have zero real marginal mass. All sections can be written on a common
finite ternary quotient. For a depth \(j\) word \(w\) ending in a unit
\(x_w\) in the inverse tree of \(a\), define
\[
                  V_j=\bigcup_w(R_j(w)+A_w E_{x_w}).
\]
Since its canonical probability is \(A_w h(x_w)/h(a)\), the uniform
positive-unit floor \(h\ge\alpha>0\) gives
\[
             |V_j|\le \frac{h(a)}\alpha
                        \mathbb E_{P_{h,a}}|E_{X_j}| .
\]
The mean over \(j<n\) of the right side tends to at most
\(h(a)\varepsilon/\alpha\), by the finite ternary marginals of (1) and
bounded convergence. Along a typical ray \(R_\infty\in V_j\) whenever
\((R^{(j)},X_j)\in E\), an event of limiting frequency \(\nu(E)>1/2\).
Therefore the Borel set of real points that lie in the \(V_j\) with
lower frequency at least one half has full canonical fibre measure.
Its Lebesgue measure is at most \(2h(a)\varepsilon/\alpha\), by Fatou's
lemma applied to their mean indicators. Intersect these full-measure
sets along \(\varepsilon\downarrow0\). This proves pure singularity
at the specified root. Combined with the complementary gauge in
[the fibre theorem](ORDINARY_REAL_FIBRE_DIMENSION.md), the law is
singular continuous of exact dimension one.

## Solid integer intervals on the one homogeneous real ray

Fix \(0<\beta<1/2\). Under either applicable inverse law, at every
sufficiently large shell \(H_i=\exp(1.001^i)\) there is an entire positive
integer interval of radius \(\lfloor\exp((\log H_i)^\beta)/3\rfloor\)
centered at
\[
             \left\lfloor B2^{S_t}/3^t\right\rfloor,
                       \qquad t=t(H_i),
\]
all of whose members reach \(a\). In an escaping component all have the
*same* corrected height \(\xi(a)2^{S_t}/3^t\) and the same odd grade
relative to the root. Both integer indices come from this ray's actual
last exit.

For the proof first take \(a\) nonperiodic and put
\(D_H=\lceil\exp((\log H)^\beta)\rceil\),
\(h=\lfloor (\log_2 H)/5\rfloor\). The last exit \(Y=X_{t(H)}\) is the
physical first landing at or below \(H\) from a distant source. We bound
the chance of failing simultaneous counted fusion by time \(h\) for the
block \([Y-D_H,Y+D_H]\). Under uniform odd anchor modulo \(2^h\) this
probability is at most twice the unrestricted Haar estimate
\(O((1+\log D_H)/\sqrt{1+h})\) from
[the sharp family theorem](GROWING_BLOCKS.md). The relevant bad classes
are periodic even if the same test is applied to signed inputs.

At a moderate smooth odd source \(v\) of scale \(H^{1.01}\), use the
good first-passage words of total \(s\le3J\),
\(J=\lfloor(\log H)/10\rfloor\), from the fibre theorem. The possible
sources of such a first-passage word lie in one real interval: intersect
the source support bounds with the linear inequalities keeping all
predepartures above \(H\) and the endpoint at most \(H\). Its native
progression has modulus \(2^{s+1}\). Consecutive progression entries
have landing values spaced by \(2\cdot3^j\), so these landings cycle
through all odd classes modulo \(2^h\). If \(p\) is their Haar bad
fraction, the smooth source mass of bad entries in this word interval
is at most \(p\) times its actual mass plus \(O(2^h/H^{1.01})\):
partial-sum discrepancy for a periodic indicator is at most its period,
and the fixed smooth weights have total variation \(O(H^{-1.01})\).
Summing over at most \(2^{3J}\) good words costs \(O(H^{-c})\) and
their actual masses sum to at most one. The comparison telescope adds
\(O_A((\log H)^{-A})\); conditioning on the hit to \(a\) costs its fixed
positive density. These errors and the Haar bound are summable over
\(H=H_i\). Thus almost surely the whole block fuses for all sufficiently
large \(i\). Also \(Y\ge H/(\log H)^5\) eventually by the fibre theorem.
Every member, including \(Y\), stays above \(a\) through this short
fusion date because one shortcut step can reduce an input by at most
half. The common future therefore still visits \(a\). Equal physical
clocks and odd counts give identical corrected heights on escape.
Finally \(|Y-B2^{S_t}/3^t|=O_\omega((\log H)^C)\) by (1); the asserted
centered interval lies inside the fused block. For a periodic root one
conditions on the finite initial exit to a specified nonperiodic parent
and applies the same assertion there, with the affine change of \(B\)
and additive shifts of the clock and exponent total.
