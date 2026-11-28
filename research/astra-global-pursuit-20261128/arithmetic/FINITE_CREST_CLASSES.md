# Finite counted classes along a ray of ordinary crests

Fix an odd positive integer \(b\). The integer \(A_k=3^k b-1\) is the last state of the \(k\)-step rise from \(2^k b-1\). We use \(k\ge1\), so all the \(A_k\) are positive and even. Write \(Q_t(x)\) for the odd departures among the first \(t\) shortcut steps from \(x\). Give \(A_k\) initial odd count \(k\). Say \(k\sim j\) if for some \(t\ge0\)
\[
          T^t A_k=T^t A_j,\qquad k+Q_t(A_k)=j+Q_t(A_j).
\]
Persistence after a meeting makes this an equivalence relation.

**Theorem.** Every class is finite. This holds for every fixed \(b\) without a convergence assumption. Nevertheless for \(K\ge2\) and \(D\ge1\), all but \(O(DK/\sqrt{\log(2+K)})\) starting indices in any interval of \(K\) consecutive exponents have the entire block \(k,\ldots,k+D-1\) in one class. In those successful blocks the physical crest trajectories all meet by the same common clock \(\lceil\log_2 K\rceil+2\). The error is uniform in \(b\) and in the interval location.

In particular the class sizes are unbounded, the number of distinct classes among the first \(K\) exponents tends to infinity, and it is \(O(K/\sqrt{\log(2+K)})\). Class changes between consecutive exponents have upper Banach density zero, but there are infinitely many. A counted class change by itself gives no information on whether both positive inputs reach 1.

## Two corrections on a simple trajectory

For a simple positive path of any length the reciprocal sum at sites above \(Y\) is \(O(Y^{-\epsilon})\) with some absolute \(\epsilon>0\). Indeed the image of \([1,X]\) under \(T^{\lceil\log_2 X\rceil}\) has \(O(X^\eta)\) possible points for some absolute \(\eta<1\). A word with at most \(3t/5\) odd bits sends that interval below \(2\cdot3^{3t/5}+(3/2)^t\), while the remaining words have \(O(2^{H_2(3/5)t})\) input representatives. Integer itineraries on one simple infinite path have distinct \(t\)-step images. The same estimate applies before first arrival at a fixed cycle vertex by allowing the last \(t\) sites as exceptions. Summing over the dyadic intervals above \(Y\) gives the bound. This is the elementary compression argument already used in PR218. [PR218, repeat-stopped boundary, pin 960b4252](https://github.com/GettysburgResearch/collatz/blob/960b4252f9a787ab8d25e9e5894cb007d1b08977/research/astra-full-proof-20261128/mass/REPEAT_STOPPED_NATIVE_BOUNDARY.md).

On a component which escapes, define the corrected height
\[
  \xi(x)=\lim_{t\to\infty}\frac{2^t T^t x}{3^{Q_t(x)}}
        =x\prod_{i\ge0,\ T^ix\ {\rm odd}}
              \left(1+\frac1{3T^ix}\right).
\]
The product is finite by reciprocal packing, and \(\xi(T^t x)=3^{Q_t(x)}2^{-t}\xi(x)\). In particular \(\xi(x)/x\to1\) uniformly over all escaping paths whose minimum tends to infinity. The same construction and its ordinary inverse-gain extremum occur in the dynamics lane. [Escape gain spectrum, pin bd75438d](https://github.com/GettysburgResearch/collatz/blob/bd75438d/research/astra-global-pursuit-20261128/dynamics/ESCAPE_GAIN_SPECTRUM.md).

For an escaping \(x\), let \(t_0<t_1<\cdots\) be its odd departure times, of which there must be infinitely many. The additive expansion gives
\[
         \xi(x)-x=\sum_{i\ge0}\frac{2^{t_i}}{3^{i+1}}.
\]
Thus this correction is at least one. If \(x\) is even then \(t_i\ge i+1\) and the correction is at least two. In particular every escaping crest obeys \(\xi(A_k)/3^k>b\).

## Finiteness in both ordinary cases

Fix a class on an escaping component. A counted merger and the covariance of \(\xi\) give a common value \(I=\xi(A_k)/3^k\) throughout the class. Since \(I>b\), the ratios \(\xi(A_k)/A_k\) are all greater than \(I/b>1\). Uniform tail packing implies that each of those paths visits some integer \(z\le Z(I,b)\). Take the first clock \(t\) of a visit to any such \(z\) and write \(q=Q_t(A_k)\). Then
\[
                      \frac{2^t}{3^{q+k}}=\frac I{\xi(z)}.
\]
For a fixed \(z\), unique factorization fixes both \(t\) and \(q+k\), hence bounds \(k\). There are only finitely many such \(z\).

For a class on a cycle component, choose a fixed cycle vertex \(z\). Let \(\ell\) be the cycle length and \(p\) its odd count, and use each crest's first hitting time \(t\) of \(z\) and corresponding count \(q\). Every \(\ell\) steps subsequently add \(p\) odd departures. Thus the integer \(\ell(k+q)-pt\) is constant in a counted class, by continuing a common meeting to a simultaneous visit to \(z\). The ordinary product up to first hit gives
\[
     t=q\log_2 3+\log_2 A_k-\log_2 z+\log_2 P,\qquad
        P=\prod_{i<t,\ T^iA_k\ {\rm odd}}
                    (1+1/(3T^i A_k)).
\]
The path has no repeated site before first hit, so \(P\) is uniformly bounded. The cycle affine offset is strictly positive, giving \(2^\ell>3^p\). Consequently
\[
       \ell(k+q)-pt\ \ge\
       (\ell-p\log_2 3)(k+q)-O_{b,z,\ell}(1)\ \longrightarrow\infty
\]
as \(k\to\infty\), proving finiteness.

## Typical long blocks

For each consecutive pair \(A_i, A_{i+1}=3A_i+2\) the higher initial grade is exactly one greater. The power period modulo \(2^t\) and the native scalar fusion bound from the [exponent theorem](EXPONENT_SAMPLED_TRIPLING.md) show that all but \(O(K/\sqrt{\log(2+K)})\) values of \(i\) in any \(K\)-interval give a counted merger by \(t=\lceil\log_2 K\rceil+2\). Apply this to the \(D-1\) translated intervals and use persistence at the common deadline. In particular every fixed \(D\) occurs inside a class, and the total count of classes by \(K\) is at most one plus the number of adjacent class changes. Finiteness forces unboundedly many changes. This combination gives large genuine groups at wholly prescribed exponential spacings, while every individual counted group eventually ends. The open global comparison would have to identify ordinary fates across such ends, where the two formal grades can remain different on the very same periodic orbit.
