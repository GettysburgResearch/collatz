# A terminal binary selection retains the multiplicative frequency estimate

Let \(f:\mathbb N\to[0,1]\) be a fixed mark invariant under positive shortcut edges above one fixed height. Write \(d_f\) for its natural mean, and suppose the centered ordinary mark has the moving-band Mellin estimate
\[
 \sup_{\xi\in\mathbb R}\left|\int_{\mathbb R}
     \chi(e^s)\big(f(\lfloor Xe^s\rfloor)-d_f\big)e^{-i\xi s}\,ds\right|
                 \longrightarrow0                                    \tag{1}
\]
for every smooth compactly supported \(\chi\) on \((0,\infty)\). This holds for fixed component indicators and first-hit cones at specified targets, using their finite defective edges and the cited native Fourier input. [PR224, continuous all-frequency bound and source pins](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/MULTIPLICATIVE_UNIFORMITY.md) · [PR224, precise balanced-factor interface, (1)](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/BALANCED_FACTOR_SYMMETRY.md).

Fix \(0<\eta<1/4,\ 0<\rho<1-\eta\), put \(b=\lfloor\eta\log_2Y\rfloor,\ M=2^b\), and let \(S_Y\) be **any nonempty selection** of residues modulo \(M\). Set \(p_Y=|S_Y|/M\). In log coordinates write \(v=\lfloor Ye^s\rfloor\). Uniformly in that selection,
\[
 \sup_{|\xi|\le Y^\rho}\left|
 p_Y^{-1}\int\chi(e^s)\,1_{v\bmod M\in S_Y}\, f(v)\,e^{-i\xi s}\,ds
       -d_f\int\chi(e^s)e^{-i\xi s}\,ds\right|
          \le C_\chi\sqrt\eta+o_{f,\chi,\eta,\rho}(1).                \tag{2}
\]
The loss is relative even if a single binary cylinder was selected. PR225 proved the unmodulated lower bound on each terminal cylinder; (2) retains the oscillatory test uniformly over the stated frequency band. [PR225, terminal reading after a common counted merger](https://github.com/GettysburgResearch/collatz/blob/effd0e1a71c3d34f39ef8698316e0d3778ad483b/research/astra-open-range-20261130/explorer_a/ALL_ARM_POSITIVE_COMPONENT_SUPPLY.md).

Indeed write \(W=Y/M\). Fix one \(r\in[0,M)\), and \(u=T^b(Mw+r)=D w+c\), with \(D=3^{J_b(r)}\), \(c=T^b(r)\), \(0\le c/D<2\) by the prefix formula (at \(r=0\) set \(T(0)=0\)). Before date \(b\) every actual \(v\) on the support is at least a positive multiple of \(W\), so replacing \(f(v)\) by \(f(u)\) is exact. On this cylinder the integrated cell weight for \(v\) differs from the value of the integrand at its lower edge times its cell length by relative-to-total additive error \(O_\chi((1+|\xi|)/Y)\). Replacing \(v/Y\) by \(w/W\) in the smooth weight and its Mellin phase costs \(O_\chi((1+|\xi|)/W)\). Each of these bounds is for the normalized cylinder contribution, whose total measure on a fixed compact range is \(O(1)\).

For every \(0\le j<D\) compare \(u\) with \(u+j\) by the actual same-count absorption estimate through \(h=\lfloor\frac12\log_2 W\rfloor\). The odd \(D\) permutes the \(2^h\) residue classes of \(w\), and counting an incomplete period costs \(O_\chi(2^h/W)\). All values through this deadline exceed any fixed defective height. Thus the normalized mismatching fraction is
\[
       O_\chi\!\left(\sqrt{\frac{\log(2D)}{1+\log W}}+W^{-1/2}\right)
                      \le C_\chi\sqrt\eta+o(1).
\]
One may use the support's entire enclosing interval before attaching complex weights of bounded magnitude. [PR146, translation absorption bound (1)](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md).

Average this comparison over \(j\). The points \(Dw+c+j\) now enumerate consecutive integers. Their ratio to \(D W\) differs from \(w/W\) by at most \(3/W\), since \(c<2D\). Interpolating the smooth test across this new full grid adds \(O_\chi((1+|\xi|)/W)\). Consequently the normalized integral on our cylinder differs by at most \(C_\chi\sqrt\eta+o(1)\) from the unselected integral in (1) with scale \(D W\), before centering. All changes of cutoff can equally be made with the log-density factor \(1/x\) included in the smooth test. Since \(DW\ge W\to\infty\), (1) applies uniformly to these scales; \(Y^\rho/W\to0\). Averaging equally over \(r\in S_Y\) proves (2).

A consequence is useful for two independent prime parameters. Suppose measurable \(0\le A(x),B(y)\le1\) are constant on integer cells of fixed meshes \(1/U\) in \(x,y\in[1,2]\), with arbitrary bounded support cutoffs on these macroscopic intervals. For the Fourier estimate below use either the whole interval or a fixed number of subintervals as cutoffs. Suppose \(U\to\infty\) and \(U^4\le Y^\rho\). Choose a fixed smooth \(\chi\) equal to one on \([1,4]\), and set \(H(z)=1_{\lfloor Yz\rfloor\bmod M\in S_Y}f(\lfloor Yz\rfloor)\). Plancherel on the real log line gives
\[
 \left|\iint_{[1,2]^2}\!\!
       A(x)B(y)\big(H(xy)-p_Yd_f\big)\frac{dx\,dy}{xy}\right|
 \le p_Y(C\sqrt\eta+o(1)) + O(U^{-2}).                               \tag{3}
\]
Indeed the low-frequency bound in (2) is multiplied by the \(L^1\) norm of the product of the transforms of the factor functions in log coordinates, bounded absolutely by their \(L^2\) norms. Beyond \(U^4\) the two individual transforms are \(O(U/(1+|\xi|))\), by their total variations \(O(U)\), and the compactly supported product test has bounded \(L^1\) norm. This gives the last error. Under the all-arm selection used below, \(p_Y\) has a positive lower limit at fixed parameters, however small. Thus \(O(U^{-2})=o(p_Y)\) there.

Equation (3) is a real parameter integral. [The paired prime construction](THREE_PRESCRIBED_TARGETS_ON_BALANCED_PRIMES.md) supplies the additional arithmetic passage to actual integer trajectories.
