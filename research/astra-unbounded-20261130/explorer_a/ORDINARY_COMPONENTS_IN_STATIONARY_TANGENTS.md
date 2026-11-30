# Recovering ordinary component membership from stationary tangent measures

Let \(C\) be a positive ordinary escaping component, \(a\) a fixed odd seed, and \(H(x)\) the positive corrected height, satisfying \(H(Tx)=3^{x\bmod2}H(x)/2\). Write \(\ell_x=H(x)/H(a)=2^{b_x}3^{j_x}\), with integer exponents uniquely determined by eventual physical merger. The odd sources of grade \(j_x=j\) form a row \(A_j\). A raw odd departure increases the grade by one. In particular \(a\in A_0\). Write \(U\) for the map between consecutive odd states.

Let \(Y=(R,Z)\) have the joint stationary real/ternary law \(\nu\) of the independent geometric inverse-gap series. The same law is obtained from iid fair raw outer bits via \(f_\beta(t)=(3^\beta t+\beta)/2\). On \(G=\mathbb R\times\mathbb Q_3\) put
\[
             \phi_x(t)=\frac{t-x}{\ell_x},\qquad
             m^a_j=\sum_{x\in A_j}\ell_x^{-1}(\phi_x)_*\nu,
             \qquad M_a=\frac{m^a_0}{\|m^a_0\|}.                       \tag{1}
\]
Here rational scalars act diagonally on both coordinates. Each row has positive finite total mass. **The probability \(M_a\) is an actual moving ternary-cylinder tangent of \(\nu\)**: at \(y_k=U^k a\), condition on \(Z\equiv y_k\bmod3^k\), center the pair by the actual integer \(y_k\), and divide by \(\ell_{y_k}\). That probability converges in total variation to \(M_a\). This mixture, physical interpretation, and total-variation limit are already [PR222, moving stationary fibre, df768cc7](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MOVING_STATIONARY_FIBRE.md). The row bounds, height transport, and grade minima and limits used below are [PR222, grade entrance profile](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/GRADE_ENTRANCE_PROFILE.md). Earlier work also constructs the ternary marginal mixtures at tilted parameters. [Earlier tilted scenery](https://github.com/GettysburgResearch/collatz/blob/98d56bd87db75bf98c8f59abf3973101dd056d27/research/astra-diagonal-20261127/global/MOVING_TERNARY_SCENERY.md).

**Written theorem.** A single sample of (1) at a known row, under its normalized law, determines its exact hidden positive integer \(x\), its stationary pair, and its whole iid suffix. For odd seeds \(a,b\) in any supplied positive escaping components and each nonzero rational \(r\), the following are equivalent:

1. \((r\,\cdot)_*M_a\) and \(M_b\) have nonzero common mass.
2. The ordinary trajectories of \(a,b\) eventually meet, and \(r=H(b)/H(a)\).

In particular each \(M_a\) is singular to every nonidentity rational dilation of itself. Without rescaling, \(M_a,M_b\) either coincide or are mutually singular, and they coincide precisely when the two seeds physically meet at equal raw dates with equal odd counts. Under the matching scaling, one of the two measures is a constant-density restriction of the other to the explicitly legal incoming prefix cells. With a single reference normalization, all rows glue to a locally finite measure whose samples determine the ordinary orbit through every larger row.

## The binary-integral test for a shared prefix cell

By the [rational-affine stationary comparison](RATIONAL_MULTIPLIER_RIGIDITY.md), \(g_*\nu\) and \(\nu\) have common mass exactly when \(g f_w=f_v\) for a pair of finite raw outer words. Whenever this happens, the slope is \(2^{|w|-|v|}3^{k(v)-k(w)}\), where \(k\) counts ones. Conversely a literal prefix replacement shares the entire corresponding normalized cell law.

Suppose additionally that \(g(x)=y\) for **specified binary-integral odd points** \(x,y\). The common seed \(z=f_w^{-1}(x)=f_v^{-1}(y)\) is binary integral. Indeed inverting any branch at a binary-integral endpoint gives a binary-integral input of exactly that branch parity. Both words, read in chronological order from \(z\), are thus legal in the *same deterministic binary orbit*. They coincide through the shorter length. If \(|v|>|w|\), the excess is a positive raw orbit from \(x\) to \(y\), with precisely \(k(v)-k(w)\) odd departures. This number is positive, since \(x\) is odd. In the other strict orientation the reversed statement holds. If the odd counts agree, both lengths agree, \(x=y\), and \(g\) is the identity. When \(x,y\) are positive integers their intervening trajectory is the usual positive integer computation, even when the common earlier seed \(z\) is a nonintegral rational.

Apply this test in a fixed row to the comparison \(g=\phi_y^{-1}\phi_x\). It maps \(x\) to \(y\) with slope \(\ell_y/\ell_x\), a pure dyadic power. The count difference in a match is therefore zero, and the test forces \(x=y\). Consequently all summands indexed by different \(x\) in the given row are mutually singular. The countable family admits disjoint full-measure Borel carriers. After determining \(x\), invert \(\phi_x\) and use [stationary endpoint decoding](STATIONARY_SOLENOID_DECODER.md) for the full word. This decoding statement applies to the joint pair before projecting it to the solenoid.

## Comparing two supplied ordinary seeds

Use superscripts on the two relative heights \(\ell^a_x,\ell^b_y\). Nonzero overlap of the countable probability mixtures forces overlap for one component pair \(x\in A^a_0,y\in A^b_0\). On pulling back, the stationary affine map is
\[
          g(t)=y+r\frac{\ell^b_y}{\ell^a_x}(t-x).
\]
Its slope differs from \(r\) by a pure dyadic power, and has a literal prefix representation. The preceding test forces \(x,y\) onto a common true forward trajectory, in one direction or the other. Their ordinary components, hence those of \(a,b\), coincide. In either orientation the slope must equal \(H(y)/H(x)\): the extra legal raw segment transports the corrected height by precisely its slope. Thus \(r=H(b)/H(a)\). This excludes every other rational dilation.

Conversely, suppose the components coincide and \(r=H(b)/H(a)\). The two roots now belong to one system of absolute grades. Orient so that \(b\) is \(v\ge0\) odd grades later than \(a\); if necessary interchange the two seeds and replace \(r\) by its inverse. For each \(x\in A^a_0\) put \(y=U^v x\in A^b_0\) (identity for \(v=0\)). The true intervening path has \(v\) odd departures in a finite time \(s(x)\), hence slope \(3^v2^{-s(x)}=H(y)/H(x)\). Its affine map \(f_{w(x)}\), with the chronological path reversed to outer order, sends \(x\) to \(y\). The affine comparison above is therefore exactly \(f_{w(x)}\). This matches the whole \(x\)-component to a positive portion of the \(y\)-component and proves the claimed nonzero overlap.

There is an exact mass statement. Under the \(y\)-component choose the iid outer suffix, partitioning it at its \(v\)-th one (the empty word for \(v=0\)). Each prefix consists of the reversed raw path for some gap word and has mass \(2^{-s}\). Retain it precisely if applying its inverse to the specified integer \(y\) yields an ordinary positive odd \(x\). This is equivalent to ternary legality of all its reverse divisions; at a positive odd endpoint the integral inverse formulas enforce positivity and the exact valuations. Denote the retained set in the whole mixture by \(B\), which is Borel by row decoding. If \(P^a=\sum_{x\in A^a_0}H(x)^{-1}\) and similarly for \(P^b\), then
\[
              (r\,\cdot)_*M_a=3^v(P^b/P^a)\,M_b|_B.                  \tag{2}
\]
Indeed the left component has weight \(1/(P^aH(x))\), and the right retained prefix has weight \(2^{-s(x)}/(P^bH(y))\). Their ratio is the displayed constant. At equal absolute grades the unscaled row measures share all their cells after the indicated scale change. For \(r=1\), meeting trajectories with equal corrected height necessarily have zero relative odd grade and zero relative raw time, by unique factorization and homogeneous transport to a common point. Conversely such a counted meeting gives equal height and the same row, proving equality of the unscaled tangent laws.

## Exact gluing of all grades

In the normalization based at \(a\), put \(B_j=\mathbb R\times 3^{-j}\mathbb Z_3\). By (1), \(m^a_j\) is supported there. For every \(g\ge0\),
\[
                  3^{j+g}m^a_{j+g}|_{B_j}=3^j m^a_j.                 \tag{3}
\]
Indeed choose a source \(y\in A_{j+g}\) in the larger row. Its stationary input \((R,Z)\) lands in \(B_j\) exactly when \(Z\equiv y\pmod{3^g}\). The first \(g\) outer geometric gaps determine this congruence and it holds precisely for the actual integral reverse paths from \(y\). For each such path of total \(s\) with ancestor \(x\in A_j\), its iid probability is \(2^{-s}\), the remaining suffix has fresh law \(\nu\), and
\[
                   \phi_y f_{w(x)}=\phi_x,\qquad
              (\ell_y)^{-1}2^{-s}=3^{-g}(\ell_x)^{-1}.
\]
Summing proves (3). The restrictions define a unique Radon measure on all of \(G\), since the balls exhaust the ternary line and each has finite mass. Its mass at ternary coordinate zero is zero, since the row masses are uniformly bounded while \(3^j\to0\) as \(j\to-\infty\). A sample restricted to \(B_j\) determines its ordinary \(x\in A_j\); in every larger ball \(B_{j+g}\) the decoded state is exactly \(U^g x\), by (3), the positive legal prefix, and row uniqueness.

For \(j\to+\infty\), the real coordinate under \(m^a_j/\|m^a_j\|\) converges in probability to \(-H(a)\). In fact \(H(x)\to\infty\) and \(x/H(x)\to1\) uniformly in positive odd members of \(A_j\), by the earlier grade-minimum and reciprocal-tail theorem. For a nonunit \(x\), either use its unit sibling \(4x+1\) to bound its height below, or its first odd image and the vanishing single reciprocal correction. Thus
\[
                (R-x)/\ell_x=H(a)(R/H(x)-x/H(x))
\]
has the asserted limit, uniformly over the hidden row label because \(R\) has one fixed tight distribution. The glued measure has infinite mass: its \(B_j\) mass is at least \(3^j/\ell_{U^j a}=2^{s_j}\) where \(s_j\ge j\) is the true cumulative raw clock. This concentration at the unbounded ternary end coexists with a positive finite mass in each fixed ball. These conditional conclusions give a discriminator among *supplied* positive escaping components. Producing overlapping tangents of two arithmetic origins without first knowing a component relation, or excluding a single such measure on the positive integers, is still open.
