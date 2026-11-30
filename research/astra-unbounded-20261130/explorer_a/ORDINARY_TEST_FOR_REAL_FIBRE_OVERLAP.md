# A finite ordinary test distinguishes overlap from singularity of fixed-root real fibres

For a nonperiodic positive odd ternary unit \(a\), let \(\nu_a\) be the residual law of \(L_a\) on its natural precursor ray. Write \(\lambda=4/3\). Fix another such target \(b\), and a positive real \(r\). Let \(\mathcal G_b(k,\sigma)\) be the set of real parameters \(c\) for which all the following positive integer tests hold:
\[
 |j-k|,|s-2k|\le\sigma\sqrt k,\quad |z-2^s3^{-j}c|\le e^{\sigma\sqrt k}
          \quad\Longrightarrow\quad T^s z=b,\ J_s(z)=j.                \tag{1}
\]
On any fixed compact subinterval of \((0,\infty)\), all tested integers are positive eventually. The finite test can equivalently impose solely these implications for \(z\ge1\).

For all sufficiently small fixed absolute \(\sigma>0\),
\[
 (r_*\nu_a)\not\perp\nu_b
 \quad\Longleftrightarrow\quad
 \limsup_{k\to\infty}(r_*\nu_a)(\mathcal G_b(k,\sigma))>0
 \quad\Longleftrightarrow\quad
 \liminf_{k\to\infty}(r_*\nu_a)(\mathcal G_b(k,\sigma))>0.             \tag{2}
\]
Here \(r_*\) multiplies the real parameter by \(r\). There is a one-octave ordinary version eliminating integration against an unspecified limiting real measure. Put \(X_k=\lceil e^{3k}\rceil\). For \(X_k<n\le2X_k\) whose first visit to \(a\) occurs after \(t\) ticks and \(q\) odd departures, take
\[
                           c_n=r3^q2^{-t}n.                            \tag{3}
\]
The positive limsup or positive liminf in (2) can equally be asked of the fraction of **all** \(n\) in this octave which visit \(a\) and pass (1) when \(c=c_n\). Thus the original integer which supplies the multiplier in (3), every new tested integer, and both true terminal clocks appear in the same test. The visit to \(a\) is an ordinary hitting condition. One may also require \(t\le Ck\) for a sufficiently large absolute fixed \(C\), using the first-hitting clock concentration below. For rational \(r\), the new centers are rational and the test involves only finite integer orbit data once the real cutoffs are specified.

The already proved unscaled and smooth-power compatibility at fixed roots follows from [the real-boundary decoding theorem](REAL_BOUNDARY_DETERMINES_THE_RAY.md). The equivalence (2) applies even to scalings for which actual overlap or singularity is open. Its two inputs beyond exact calendar recurrence are disjoint last-exit cylinders of prescribed near-equal physical sizes, and the previously established sharp concentration of the ordinary first-hit mark.

## Lower mass from a single arrival rectangle

Restrict \(c\) to any one fixed compact interval \([A,B]\subset(0,\infty)\). Set
\[
      P_k=\lambda^k,\qquad H_k=e^{\sigma\sqrt k},\qquad t_k=2H_k/P_k .
\]
For all sufficiently large \(k\) and **every** such \(c\in\mathcal G_b(k,\sigma)\),
\[
                   \nu_b([c-t_k,c+t_k])\ \ge C_{A,B,b,\sigma}\,
                                t_k\sqrt k,\qquad C_{A,B,b,\sigma}>0. \tag{4}
\]
For \(j=k,\ldots,k+\lfloor\sigma\sqrt k/4\rfloor\), set \(s=2k+\lceil(j-k)\log_2 3\rceil\). These clocks satisfy (1), and \(P=2^s3^{-j}\) lies in \([P_k,2P_k)\). For each such pair keep all odd ternary units \(y\) with \(|y-Pc|\le H_k/4\), of which there are \(\gg H_k\). By (1), each is the unique ordinary source of its own outward odd prefix of depth \(j\) and total \(s\) at \(b\). Since \(b\) is nonperiodic, these visits are first visits. All such \(y\) lie in \([AP_k/2,3BP_k]\) for large \(k\).

Use the uniform bounded-intercept fixed-total floor at all central totals in an inverse word. For every ordinary odd ternary unit \(v\) in this nonperiodic ancestor tree there is an absolute \(F\) with
\[
                 Q_v(\beta_\infty\le F)\gg \frac1{v\,d(v)},            \tag{5}
\]
where \(\beta_\infty=v-L_v\) and \(d\) is the odd-precursor density. Indeed at every sufficiently large depth \(l\) and \(|S-2l|\le\sqrt l\), the floor, with one fixed unit source residue modulo three, gives \(\gg (2^S3^{-l})/\sqrt l\) distinct such words with \(\beta_l\le F\). Their sources \(x\) satisfy \(1/x\ge3^l2^{-S}/v\). Each cylinder has \(Q_v\)-probability \(d(x)/d(v)\gg1/(x d(v))\). Sum over the central totals and use the decrease of the events \(\beta_l\le F\) to obtain (5). These are the fixed-total floor with one prescribed source trit and the ordinary unit density floor used in [PR222 prescribed-clock fibres](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/wild/PRESCRIBED_CLOCK_FIBRES.md) and [Weaver 202, inputs 1 and 2](https://rstation.ai/problems/collatz/papers/202).

At each retained \(y\), take one unit inverse step with exponent \(e\) so its parent \(v=(2^e y-1)/3\) exceeds \(100(1+F)(1+B/A)y\) and is at most a fixed multiple of that threshold. The eligible unit exponents have gaps at most four. Now keep the continuations at \(v\) furnished by (5). At every further outward odd depth \(i\ge1\) in such a continuation, its gain \(A_i=3^i2^{-S_i}\) is at most \(3F\), because its own contribution \(A_i/3\) occurs in \(\beta_i\). The outward ordinary state is \((v-\beta_i)/A_i>3BP_k\) for large \(k\). Thus \(y\) is the **last** outward odd vertex in the entire octave range \([AP_k/2,3BP_k]\). All the chosen ray sets are pairwise disjoint across the different \(j,s,y\), since a path has just one last visit there and that visit fixes its outward prefix.

The conditional natural mass from \(b\) for this construction at \(y\) is at least \(d(v)/d(b)\) times the lower bound in (5), hence \(\gg_{A,B,b}1/P_k\). The inverse correction from \(y\) on that continuation is at most \(2^{-e}(1+3F)\); its resulting \(L_b\) is therefore within \((H_k/4+1+3F)/P\) of \(c\). For all large \(k\) these paths contribute to the left side of (4). The \(\gg_\sigma\sqrt k\,H_k\) disjoint contributions prove it.

## A singular test source misses the rectangle in probability

The [sharp fixed-discard covering theorem](https://github.com/GettysburgResearch/collatz/blob/121054cf6569859585ede5c2d6e024eb2d97bbc5/research/astra-nine-hour-20261128/escape/phase6/CRITICAL_QUANTILE_COVER.md) and its actual first-hit proof give the following for \(\eta=r_*\nu_a\):
\[
 \lim_{M\to\infty}\ \limsup_{t\downarrow0}
      \eta\{c:\eta([c-t,c+t])> M t\sqrt{\log(1/t)}\}=0 .              \tag{6}
\]
For clarity, the first-hit version uses the same counting argument in its section “Counting original integers in selected cells,” omitting the further first-minimum restriction. The first-hit correction \(B_a(n)\) is the log of \(a\) divided by the finite residual \(3^q2^{-t}n\); at a fixed nonperiodic root this coordinate and the positive residual are bi-Lipschitz on the support by the uniform simple-path bound. To see the needed upper tail directly, at mesh \(1/T\) the earlier ordinary sampling estimate uses an octave of size polynomial in \(T\), and all but an arbitrarily small first-hit mass has \(O_M(\sqrt{\log T})\) possible raw/odd clock pairs. In each pair the original reals in any one bin lift to \(O(X/T+1)\) integers. Thus \(o(T/\sqrt{\log T})\) bins carry \(o(1)\) mass at fixed \(a\). Heavy bins number at most \(T/(K\sqrt{\log T})\); sending \(K\) to infinity gives (6), including centered intervals by taking neighboring mesh cells. A fixed positive rescaling preserves this statement.

If \(\eta\perp\nu_b\), differentiation of finite Borel measures on the real line gives \(\nu_b([c-t,c+t])/\eta([c-t,c+t])\to0\) for \(\eta\)-almost every \(c\). The support of the fixed-root residual is a compact subset of \((0,\infty)\) by the simple-path product bound. On \(c\in\mathcal G_b(k,\sigma)\) off the heavy set in (6), the ratio is at least a positive constant divided by \(M\) by (4), since \(\log(1/t_k)\sim k\log(4/3)\). The probability of this event tends to zero for each sufficiently large \(M\); let \(M\) grow. Hence \(\eta(\mathcal G_b(k,\sigma))\to0\).

If there is a common part of positive mass, normalize one such measure. It is absolutely continuous with respect to both measures. The [exact rectangle theorem and its conditional probability proof](CRITICAL_CALENDARS_AT_A_FIXED_REAL_SOURCE.md) give an absolute positive limiting lower success probability under **every** fixed absolutely continuous restriction of the canonical ray law at \(b\), and therefore under any absolutely continuous residual restriction of \(\nu_b\). This uses cylinder approximation and the canonical/natural equivalence at that fixed root. Integration over the common part gives the positive lower limit under \(\eta\). This proves (2).

## Evaluating the criterion from one actual octave

Take \(\sigma>0\) small enough for the preceding assertions also at \(2\sigma\). On the compact parameter range let \(\epsilon_k=e^{-k}\). A displacement of at most \(2\epsilon_k\) changes every center \(2^s3^{-j}c\) in the \(2\sigma\) rectangle by \(o(1)\), since all its scales are \(e^{k\log(4/3)+O(\sqrt k)}\). Thus the \(2\epsilon_k\)-neighborhood of \(\mathcal G_b(k,2\sigma)\) lies inside \(\mathcal G_b(k,\sigma)\), and that of \(\mathcal G_b(k,\sigma)\) lies inside \(\mathcal G_b(k,\sigma/2)\), after intersecting the original sets with a slightly enlarged compact parameter interval. For each inclusion choose a bounded Lipschitz cutoff equal to one on the smaller set, zero outside its \(\epsilon_k\)-neighborhood, and with Lipschitz constant \(e^k\), using distance from the smaller set.

Apply [PR215's actual first-hit mark sampling, equation (4)](https://github.com/GettysburgResearch/collatz/blob/121054cf6569859585ede5c2d6e024eb2d97bbc5/research/astra-nine-hour-20261128/escape/phase6/CRITICAL_QUANTILE_COVER.md) to these two tests composed with \(ra e^{-B_a(n)}\). The Lipschitz budget is \(O_{r,a}(e^k)\), and \(X_k/e^k\to\infty\). The identity \(ra e^{-B_a(n)}=r3^q2^{-t}n\) on a first hit is exact. The limit first-hit law is the mass \(d(a)\) times the fixed natural residual law in this coordinate, by the ordinary first-hit/last-exit cylinder construction. Consequently, writing \(H_k(\sigma)\) for the fraction of ordinary starts specified in (3),
\[
 d(a)\eta(\mathcal G_b(k,2\sigma))-o(1)
   \ \le H_k(\sigma)\le\
 d(a)\eta(\mathcal G_b(k,\sigma/2))+o(1).
\]
The first-hitting clock through \(a\) on a proportional octave, conditional on the visit, is concentrated about \(\log X_k/(\log2-\tfrac12\log3)\) with deviations \(O_{\Pr}(\sqrt{\log X_k})\), by the [clock input and source discussion](STABLE_CLOCK_ON_AN_ORDINARY_INVERSE_RAY.md). Hence imposing, for instance, \(t\le100k\) changes the displayed proportions by \(o_a(1)\). This proves the ordinary version. It asks for exact true terminal states on the printed rows and uses no claim of pair independence or positivity at a nonsmooth \(r\).
