# Physical first-upward rows and their spatial mark law

A true physical first upcross of a fixed \(H>1\) is the earliest raw
date \(t\ge1\) with \(T^t(v)\ge Hv\), using the integer iterates of
the positive source \(v\). Denote its common-\((t,q)\) row at \(y\)
by \(M_H^{\rm ph}(y;t,q)\), and its maximum over dates and grades
by \(M_H^{\rm ph}(y)\). Unlike a homogeneous multiplier barrier,
the gate past a common merger selects an exact interval of source
integers. It therefore resolves a feature of the physical record jumps.

In an escaping component \(C\), order the strict *physical-height*
records \(y_i\) on the raw future of one fixed positive seed. Put
\(X=y_i/H\), \(p=P(y_i)2^t3^{-q}\), \(P=\xi\), \(F(v)=v/P(v)\).
Let \(\mu_C\) be the unnormalized ordinary all-integer natural law of
\(F\) on \(C\), \(b_C=\int f\,d\mu_C(f)\), and use the probability
\[
                         d\nu_C(f)=f\,d\mu_C(f)/b_C.
\]
Uniformly over admissible clocks as \(i\to\infty\), the true count is
\[
 M_H^{\rm ph}(y_i;t,q)=
     (1-p_H)\mathcal N_C(p)\,
       \nu_C\big((y_{i-1}/(Hp),\,y_i/(Hp)]\big)
           +o_{C,H}(X/\sqrt{\log X}).                                \tag{1}
\]
Here \(p_H\) is the fair ever-crossing probability, and
\(\mathcal N_C(p)\) is the actual full corrected-height class,
including even inputs. The estimate is for \(p\asymp X\) with
absolute constants supplied by simple-orbit packing. Every nonempty
row satisfies this comparability: its source has
\((2y_i-1)/(3H)<v\le X\), since the last raw step must have
been odd, and \(c_*\le F(v)\le1\). Use a wider fixed comparability
interval if necessary.

For each fixed \(C\), the normalized maximum
\(M_H^{\rm ph}(y_i)\sqrt{\log X}/X\) tends to zero on every
subsequence with \(y_i/y_{i-1}\to1\). It has strictly positive
liminf on each subsequence with \(\log(y_i/y_{i-1})\ge\delta>0\).
Over *all* ordinary targets the global physical peak has positive
limsup precisely when some escaping positive orbit has infinitely
many relative physical record jumps bounded away from one.
This can distinguish escape with shrinking successive record jumps
from the universal positive homogeneous peak on every escape end.
In particular a global vanishing physical peak would force every
escaping positive orbit to have exact limiting raw odd frequency
\(\log_3 2\). No proof of that vanishing is known here.

## A marked common cell after exact clock selection

At a fixed nonperiodic positive odd unit \(r\) in \(C\), inside an
odd central clock row the mark \(F(u)\) converges in law to
\(F(r)W_r\), with \(W_r=\prod c(z)\) under the canonical ordinary
inverse ray law. This follows by fixed inverse-prefix convergence
and uniform approximation of the residual on the fixed-root
simple tree, proved in [the fixed-tree note](FIXED_TREE_ALL_CLOCK_UPPER.md).
In the same row this mark is asymptotically independent of every
fixed recent *forward* odd gap word, whose limit is iid geometric.

For this independence first retain a fixed finite inverse prefix
from \(r\) to \(z\). Its central row probability tends to
\(A h(z)/h(r)\). A terminal nonunit contributes zero in the limit.
In the remaining exact high central row at the fixed unit \(z\),
test a fixed recent forward word \(w\) of length \(j\) and total \(e\).
On removing \(w\), its one true future source residue modulo \(3^j\)
has asymptotic fraction \(3^{-j}\) by the physical root trit transfer
[(5) in the clock-row proof](EXACT_FIRST_UP_RECORD_ROWS.md) with
empty remote tag and fixed ternary precision. Equivalently, one can
project its larger trit precision to these \(j\) digits. The future
row has shifted central kernel \(g_{n-j}(s-e)/g_n(s)\to1\).
The initial gain factor \(3^j2^{-e}\) therefore gives the probability
\(2^{-e}\). These limiting word probabilities sum to one, so
finite truncations suffice for general fixed finite-gap tests or
finite raw parity tests. Approximate the real mark by finite inverse
prefixes as above. This proves the independence at the specified
ordinary root, even though the entire exact clock is retained.

For the whole large central class \(p=P_0 3^{-d}2^l\),
\(|l-2d|\le K\sqrt d\), exhaust by sources visiting a late fixed
\(r\) as in [finite-ray localization](CRITICAL_ROWS_ON_FINITE_RECORD_RAYS.md).
The residual law at \(r\), times its charge \(h(r)/P(r)\), is precisely
\(D/2\) times the unnormalized natural precursor law weighted by
\(F(u)\), where \(D=\log(4/3)\): on the natural inverse law,
\(dP_{h,r}/dQ_r=(d_r/\beta_r) W_r\) and
\(h(r)=(D/2)r\beta_r\) by
[Weaver 12, (23)–(29) and §10.1](https://rstation.ai/problems/collatz/papers/12).
Physical precursor mark convergence to \(F(r)W_r\) under the natural
law also follows by the finite-prefix approximation on the fixed tree.
As \(r\) advances its omitted precursor natural mass tends to zero,
and \(h(r)/P(r)\to (D/2)b_C\). This identifies the whole-cell limiting
mark law as \(\nu_C\), independent of the finite source parity test.
Initial powers \(2^b\) have normalized weights \(2^{-b-1}\);
\(F(2^bu)=F(u)\), and the first \(b\) raw even bits followed by an
odd recover the ordinary fair coding when summed. The limit is uniform
on each fixed central window in the sequential sense. It is nonatomic,
by the fixed-root canonical real laws and the exhaustion just used.

The same proof marks the *homogeneous* common-row formula
[(1) of the fixed-barrier note](EXACT_FIRST_UP_RECORD_ROWS.md):
restricting it to \(F(v)\in J\) multiplies its leading term by
\(\nu_C(J)\), uniformly on moving real intervals \(J\).
Indeed its remote-event and exhaustion errors are unsigned,
and its finite initial raw test is independent of the mark.
Weak convergence to a nonatomic law makes the interval estimates
uniform, by finite partitions of small boundary mass. The bridge
tail beyond the fixed initial test has arbitrarily small mass in
the whole central cell and can be discarded for every restricted
interval at once.

## Passing to the true physical height

For fixed initial raw date \(J\), the finite threshold test at large
physical \(v\) agrees with the homogeneous one. A strictly smaller
multiplier at any of these finitely many words stays below \(H\)
after adding its bounded affine intercept divided by \(v\). For
equality the nonnegative intercept preserves the weak crossing.
Over the next tested \((B+1)k\) odd gaps in the clock-row proof,
discard the event that their total exceeds \(4(B+1)k\), at \(o(1)\)
conditional mass by the bounded bridge-to-iid comparison.
Choose the initially small clock fraction still smaller so that
\((3/2)^{4(B+1)k}=o(X)\). Then any true physical crossing there
requires \(A_t\ge H-o(1)>1\). The probability of such a date
later than \(J\) tends uniformly to zero as \(J\to\infty\).
For the remote portion before the fixed \(r\), use the same tagged
cut with threshold \((2/3)c_*p\) in its inverse event, since any
physical crossing from \(v\ge c_*p\) forces an earlier odd corrected
height at least \((2/3)c_*p\). The fixed-root inverse law still pays
\(o(1)\) after conditioning on the full central total. Thus the
pre-\(r\) survival factor remains \(1-p_H\), independent of the mark.

Beyond \(r\), exactly the physical sources with
\(y_{i-1}<Hv\le y_i\) first cross at \(y_i\), once earlier
pre-\(r\) crossings have been removed. This is the interval in
(1) because \(v=pF(v)\). It applies at all sufficiently late records
for each fixed \(r\). The negligible sources missing \(r\),
the dyadic tails and the off-central upper are those of the exact
homogeneous row proof, which use the true height class before imposing
any barrier. This yields (1).

When \(y_i/y_{i-1}\to1\), all its displayed mark intervals have
width \(o(1)\) uniformly on \(p\asymp X\), giving \(o(1)\)
probability by nonatomicity. Conversely choose any positive support
point \(f_*\) of \(\nu_C\), and let \(h_*=e^{\delta/2}f_*\).
Along record gaps at least \(\delta\), choose an asymptotically
peak central cell \(p\sim X/h_*\), \(|l-2d|=o(\sqrt d)\), by
the irrational phase selection in the fixed-barrier proof.
Its interval contains a fixed neighborhood of \(f_*\) for large \(i\).
This cell has members through \(r\), so its multiplier to \(y_i\)
has an actual date and grade. Its full population is of order
\(X/\sqrt{\log X}\). Formula (1) gives the claimed lower bound.

The global finite-ray proof applies with physical records throughout.
Indeed a physical first-up segment is simple, its source is
\(\asymp X\), and simple-path packing makes each raw split's nominal
height comparable with \(2^{-b}X\). These are the inputs used for the
uniform first-hit bounds in every periodic basin. In the fixed-tree
argument, avoidance of a fixed low set gives a shrinking source
interval at a common multiplier by the same simple-segment product.
On the finitely many remaining escaping components, almost every
critical row member visits the fixed \(r\) by the local-limit
subtraction. An arrival beyond \(r\) must be a strict physical record
on its forward tail. Therefore any fixed-size critical peaks eventually
occur on finitely many of these physical record rays. This gives the
stated global criterion. Finally if all relative record jumps shrink,
the logarithm of the running maximum through \(t\) is \(o(t)\):
sum their vanishing logarithmic increments and use at most \(t\)
records. On escape \(1\le T^t(v)\le\exp(o(t))\), and uniform
simple-orbit packing compares \(T^t(v)\) within a constant factor to
\(3^{q_t}2^{-t}v\). Thus \(q_t/t\to\log_3 2\), as claimed.
