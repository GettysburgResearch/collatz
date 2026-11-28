# The local first-upward flux on every escaping record interval

Use the actual raw first crossing \(\tau_H(v)\) of homogeneous gain
\(H>1\), its multiplicity \(N_H(y)\), gain sum \(G_H(y)\), and fair
ever-crossing probability \(p_H\) from
[the first-upward law](UPWARD_GAIN_EXIT.md). Let \(C\) be any escaping
positive component and \(P(v)=\xi(v)\), \(F(v)=v/P(v)\) on \(C\).
Use unnormalized natural sampling among *all* positive inputs for
the law \(\mu_C\) of \(F\) on \(C\). Put
\(b_C=\int f\,d\mu_C(f)>0\).
Order the successive strict homogeneous-gain records \(y_i\) on
the forward raw path of a fixed positive \(r\in C\). Write
\(P_i=P(y_i)\). These records tend to infinity,
\(P_i/y_i\to1\) and \(0<\log(P_i/P_{i-1})\le\log(3/2)\).

Fix \(H>1\) and \(D<\infty\). Uniformly over integer index pairs
\(k<l\) with \(k\to\infty\) and \(\log(P_l/P_k)\le D\),
\[
 \begin{aligned}
 \frac1{P_l}\sum_{i=k+1}^l N_H(y_i)
   &=\frac{(1-p_H)b_C}{H}\left(1-\frac{P_k}{P_l}\right)+o(1),\\
 \sum_{i=k+1}^l\frac{G_H(y_i)}{y_i}
   &=(1-p_H)b_C\log(P_l/P_k)+o(1).
 \end{aligned}                                                     \tag{1}
\]
The count sum in (1) has one common denominator \(P_l\). Each gain sum is weighted by its own physical endpoint \(y_i\). The number of records in the interval can diverge. In particular at
*each* high record with gap \(\Delta_i=\log(P_i/P_{i-1})\),
\[
 \frac{N_H(y_i)}{y_i}=
 \frac{(1-p_H)b_C}{H}(1-e^{-\Delta_i})+o(1),\qquad
 \frac{G_H(y_i)}{y_i}=(1-p_H)b_C\Delta_i+o(1).                     \tag{2}
\]
The errors in (1) and (2) are additive. A shrinking gap can resolve
individual clock atoms finer than the accuracy of these asymptotics.

## Reduction to a single source interval

Write \(P=P_l\). Any source counted on the left of (1) is in \(C\).
Its gain is in \([H,3H/2)\) and equals \(P_i/P(v)\). Uniform packing
gives \(c_*\le F(v)\le1\) on escaping components. Hence all the
counted sources lie in a single fixed-ratio interval
\(aP\le v\le bP\) for constants \(a,b>0\) depending only on \(D,H\)
and the packing bound. We enlarge this interval to include all
\(v\in C\) with \(P_k< HP(v)\le P_l\).

Fix a large cutoff \(R\). Except for a source fraction with upper
limit tending to zero as \(R\to\infty\), the first global odd
minimum of \(v\) is at most \(R\). This uses the natural minimum
tail on a fixed number of ordinary octaves. The finitely many
such minima in \(C\) each join the forward orbit of \(r\) at a
fixed site. The corresponding merger paths and their heights are
fixed before \(k\to\infty\). At large \(k\) every one of these
mergers precedes \(y_k\). All fixed states between the minimum,
the merger and the first following record have gain at most their
physical height divided by \(v\), hence below \(H\) for large \(P\).

Let \(E_J(v)\) mean that the first \(J\) raw steps avoid the upper
barrier. At physical scale \(v\asymp P\), a minimum below \(R\)
cannot be reached within \(J\) for fixed \(R,J\) and large \(P\).
The pre-minimum drawup theorem in [the source limits](UPWARD_GAIN_EXIT.md)
shows that the fraction first crossing after \(J\) but before the
first global minimum has upper limit tending to zero with \(J\).
A bounded fixed-ratio window costs only a fixed scale factor in
this estimate. Crossing by \(J\) cannot land at these moving records
for any selected source with minimum at most \(R\), since the
forward tails after \(y_k\) already stay above \(R\).

After the finite merger, a source which has avoided an earlier
crossing first reaches the threshold at the first strict record
with \(P_i\ge H P(v)\), once this required level exceeds the
fixed initial part of the spine. Thus, up to \(o(P)\) sources
after the indicated truncations, the count in (1) is
\[
          \#\{v\in C:E_J(v),\quad P_k<HP(v)\le P_l\}.                \tag{3}
\]
For the weighted sum each such source contributes
\[
        \frac{P_i}{y_i P(v)}=(1+o(1))\frac{F(v)}v
\]
uniformly over all indices considered. Every discarded source
costs \(O(1/P)\) in this sum. The two truncation errors bound the
whole interval (3) directly, independent of the number of records.

## The fixed-word and physical mark law

The component's unnormalized natural law \(\mu_C\) follows from
[the physical survival law](../dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md).
It is independent of each fixed binary residue: for bounded continuous
\(\phi\), adjacent starts have the same component and, on \(C\), the
same \(P\) on a set of natural density one by counted fusion. Their
\(F\)'s then differ by at most \(1/v\). Translating the residue
classes and using uniform continuity shows that each contributes the
same average of \(\mathbf1_C\phi(F)\). Summing the classes identifies
it with the natural average divided by the modulus. This argument
also works with the spatial coordinate \(s=v/P\) on a fixed compact
subinterval of \((0,\infty)\), by first partitioning the \(s\)
interval and applying the natural limits on the corresponding
physical windows. Consequently the unnormalized weak limit of
\(P^{-1}\sum_{v\in C:E_J(v)}\delta_{(v/P,F(v))}\) there is
\[
                   (1-p_{H,J})\,ds\,d\mu_C(f).
\]
Put \(\lambda=P_k/P_l\in[e^{-D},1]\).
The moving cut in (3) is \(\lambda f/H<s\le f/H\).
Along every subsequence on which \(\lambda\) converges, the limiting
boundary has zero product measure, even for an atomic \(\mu_C\),
because \(ds\) is ordinary Lebesgue measure. This proves uniformity
over these values of \(\lambda\) by compactness. Integrating \(1\)
over the cut gives \((1-\lambda)b_C/H\); integrating \(f/s\)
gives \(b_C\log(1/\lambda)\). Let \(R,J\) tend to infinity in the
source exclusions and \(p_{H,J}\uparrow p_H\). This proves (1).

The formula evaluates the integer-target first moment on a moving,
component-selected interval. Its nonzero coefficient still presumes
that the physical escaping component exists. Bounded-test sampling
of unselected ternary targets does not give an upper bound for the
left side on this selected sequence.

## Uniform moving barriers up to almost the entire target scale

The normalized record mass also has a two-scale limit. Allow arbitrary
\(H=H_{k,l}>1\). Keep \(D\) fixed and require
\(X=P_l/H\to\infty\) as \(k\to\infty\). Then uniformly,
\[
 \begin{aligned}
 \frac1X\sum_{i=k+1}^l N_H(y_i)
   &=(1-p_H)b_C(1-P_k/P_l)+o(1),\\
 \sum_{i=k+1}^l G_H(y_i)/y_i
   &=(1-p_H)b_C\log(P_l/P_k)+o(1).
 \end{aligned}                                                       \tag{4}
\]
In particular \(H\) may tend to infinity like \(P_l^{1-o(1)}\)
while \(P_l/H\) grows arbitrarily slowly. In that case \(p_H\le1/H\)
vanishes. A moving bounded barrier may pass through atoms of the fair
maximum; the formula retains its actual \(p_H\).

All counted or window-selected sources now satisfy
\(c_*e^{-D}X/(3/2)\le v\le X\), independently of \(H\).
In fact \(P_i/(3H/2)<P(v)\le P_i/H\) at a first crossing.
Use these fixed relative source windows for the minimum estimate.
The pre-minimum error can be made uniform over *all* \(H>1\).
Except for a source fraction with upper limit tending to zero with
\(J\), there is no pre-minimum \(A_t\ge1\) at *any* \(t>J\):
through the native date \(j=\lfloor(\log_2 X)/10\rfloor\) compare
full binary periods and use
\(\Pr_{\rm fair}(\exists t>J:A_t\ge1)\le C e^{-cJ}\)
by the binomial Chernoff bound and geometric summation. After \(j\)
the pre-minimum drawup bound and \(T^jv\ll X^{1-c'}\) from the
first-upward theorem put all later pre-minimum physical heights
strictly below \(v\), with probability tending to one.
The finitely many paths from low minima to the common spine have
bounded height, whereas \(v\asymp X\to\infty\). Thus the same
source reduction holds uniformly at error \(o_J(X)\) in the
successive-limit sense. For given \(J\), the event \(E_J(H)\)
takes only finitely many different values as a union of binary
cylinders, so their natural-mark estimates are uniform over \(H\).
Also \(\sup_{H>1}|p_H-p_{H,J}|\le C e^{-cJ}\).
With \(s=v/X\), the cut is simply \((P_k/P_l)f<s\le f\).
Its moving boundaries have zero mass at every subsequential limit
as before. The count and harmonic integrals now give (4).

At the finite-source endpoint the formula becomes atomic. Fix \(X>0\)
and set \(H=P_l/X\) along sufficiently high records. Uniformly for the
same index pairs and for large \(k\),
\[
      \sum_{i=k+1}^l N_H(y_i)=
        \#\{v\in C:(P_k/P_l)X<P(v)\le X\}.                           \tag{5}
\]
All possible sources are in the fixed finite set \(v\le X\).
Those in \(C\) each have a fixed merger with the spine and finite
maximum gain before it. For large \(k\) all those mergers precede
\(y_k\) and the moving \(H\) exceeds every such maximum. Sources
outside \(C\) cannot enter a target in \(C\). This proves the exact
count with the strict lower and weak upper cutoff shown. For the
harmonic sum in (5) each included term is
\((P_i/y_i)/P(v)\) at its own chosen record, hence equals
\(1/P(v)+o(1)\) uniformly over the finite source set.
