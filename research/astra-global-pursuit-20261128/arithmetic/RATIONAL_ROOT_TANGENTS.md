# Ordinary root values and the signed offsets around their dyadic dilations

Use the positive shortcut map \(T\) and a binary invariant coloring \(f\). For a fixed positive integer \(n\), put \(s_n(k)=f(3^k n)\). The following observations involve the literal positive inputs, with no assumption that any given positive orbit reaches one.

**Integer offsets.** Let a fixed nonzero signed integer \(b\) be eventually periodic under the signed shortcut map, with mean odd fraction \(\alpha>0\). In every interval of \(K\ge2\) sufficiently large nonnegative exponents, outside \(O_{b,n}(K/\sqrt{\log(2+K)})\) exceptions,
\[
                  f(2^m n+b)=s_n(\lfloor\alpha m\rfloor).             \tag{1}
\]
The assertion remains valid on each fixed arithmetic progression, counting \(K\) consecutive terms *of that progression*. Any fixed integer change to the exponent on the right leaves (1) valid away from the same order of exceptions. In contrast the value at the zero offset is exactly \(f(n)\) at every exponent.

Indeed the first \(m\) true shortcut decisions agree with the signed anchor and give
\[
              T^m(2^m n+b)=3^{Q_m(b)}n+T^m b.
\]
After splitting the progression further by the signed period, \(T^m b\) and \(Q_m(b)-\lfloor\alpha m\rfloor\) are fixed, and the lesser exponent increases by a fixed positive integer \(P\) per progression term. Thus the two states being compared form a fixed affine pair \(z,3^a z+c\), with fixed adjusted initial odd grades. Modulo \(2^t\), the sequence of reference states is an affine image of \((3^P)^l\). Its support has density bounded below by a positive constant depending only on the fixed data, by \(v_2(3^{2h}-1)=3+v_2(h)\). Allowing the fixed factor \(2^{v_2(n)}\) only changes this constant. For \(t=\lfloor\log_2 K\rfloor\) the period is at most \(K\), so a residue exceptional set of Haar mass \(O_{a,c}(t^{-1/2})\) costs at most the claimed number of progression terms. Apply the scalar counted-fusion theorem to this affine pair, and use invariance after the genuine meeting. The same proof with zero intercept proves \(s_n(k)=s_n(k+h)\) off \(O_{h,n}(K/\sqrt{\log(2+K)})\) indices on any fixed progression, for each fixed \(h\) when the indices are nonnegative. The earlier [exponent-sampled tripling theorem](EXPONENT_SAMPLED_TRIPLING.md) already uses this sampler on a pair of offsets sharing one cycle speed. [Scalar coupling, Weaver 124/v1](https://rstation.ai/problems/collatz/papers/124/v1).

**Ternary rational offsets.** Fix \(j\ge1\) and \(p\in\mathbb Z\) with \(3\nmid pn\). There is a unique class of \(m\) modulo \(2\cdot3^{j-1}\) with \(2^m n+p\equiv0\pmod{3^j}\), since two generates the ternary unit group. Start the signed rational shortcut map at \(r=p/3^j\), deciding parity by the numerator of the reduced odd-denominator rational. Stop at the first raw date \(t\) after its \(j\)-th odd departure, and denote its integer endpoint by \(b\). This stop is finite: a nonzero rational reaches an odd numerator after finitely many halvings, and every odd departure removes exactly one factor of three from the reduced denominator while any remain. A zero can first appear precisely on the final departure. For every sufficiently large \(m\) in the indicated class,
\[
              T^t\!\left((2^m n+p)/3^j\right)=2^{m-t}n+b.             \tag{2}
\]
Consequently the physical color on the left is **exactly** \(f(n)\) whenever \(b=0\). Whenever \(b\ne0\) is signed eventually periodic with odd fraction \(\alpha\), it is \(s_n(\lfloor\alpha m\rfloor)\) with the progression-wise error of (1). The change by \(t\) in the exponent parameter only changes the sampled power by one of finitely many fixed integers. Equation (2) retains the genuine ordinary root and the original ternary unit condition. In particular simply supplying \(3n\) in the same primitive coset violates its integrality condition.

There are exactly **two** reduced signed offsets in \((-1,0)\) of denominator \(3^j\) that return to zero,
\[
                 -1+2^j/3^j,\qquad -1+2^{j-1}/3^j.                   \tag{3}
\]
To see this, a word ending at zero after \(j\) odd departures starts at \(-K\), where \(K=\sum_{i=0}^{j-1}2^{t_i}/3^{i+1}\) and \(0\le t_0<\cdots<t_{j-1}\) are the dates of the odd departures. Conversely every such word has this signed rational starting value and the prescribed integral parities in \(\mathbb Z_2\), by reversing from zero. If \(t_i\ge i+1\) then
\[
                   K\ge1+(2/3)^i-2(2/3)^j.
\]
For \(K<1\) this forces \(i=j-1\). At that last index one must have \(t_{j-1}\le j\), as a delay of at least two already gives \(K\ge1\). The two possibilities give exactly (3). All earlier departures are consecutive. This classifies the direct ordinary-root channel in this particular signed interval, even if the eventual signed orbit of some other integer \(b\) is unknown.

**A root discrepancy seen at two actual towers.** Suppose \(f(n)\ne f(3n)\). Let \(R\) be any fixed finite set of positive offsets known to reach the standard cycle. Then, outside \(O_{R,n}(K/\sqrt{\log(2+K)})\) exponents in each interval of length \(K\), all sites
\[
                     2^m n+r,\quad 3\,2^m n+r\qquad (r\in R)
\]
have one shared color. Apply (1) with \(\alpha=1/2\) and use \(s_{3n}(k)=s_n(k+1)\) together with the bounded shift assertion. The two central sites retain their opposite colors. Thus, when \(R=\{1,\ldots,H\}\) is verified up to any chosen finite \(H\), precisely one of these central sites has an entire right-hand interval of \(H\) unlike colors at a typical exponent. No assumption on all positive offsets is made. The selected central site can depend on \(m\).

For a limit statement avoiding any choice of invariant mean, put \(L_n(X)=(\log X)^{-1}\sum_{1\le k\le X}s_n(k)/k\). For every fixed eventually periodic nonzero integer channel in (1), including a rational channel via (2), the normalized logarithmic mean through \(X\) on its specified progression is \(L_n(X)+o(1)\). Indeed a rational positive slope on a progression visits or skips only boundedly many indices per fixed common period block. Replace all values in each such block by its first sampled value. Bounded shifts fail on density zero, hence on logarithmic density zero by partial summation; the two weighted sums then agree up to \(o(1)\) after normalization. Changing the terminal cutoff by a fixed multiplicative factor costs \(O(1/\log X)\). In particular \(L_{3n}(X)-L_n(X)\to0\), while the zero channel retains the constant \(f(n)\).

The extracted fixed-root value and common comparison do not identify those two values. In the two-tower result, the unlike center is itself highly divisible by two, so the [congruence localization for a two-sided interface](ISOLATED_BOUNDARY_CONGRUENCES.md) gives no immediate contradiction. The observable of visiting 5 also satisfies these high-scale comparisons, including exact doubling. In (1) the large positive sampled states exceed 5 all the way to the scalar deadline after dropping at most \(O(\log K)\) early exponents. In (2) the finite initial segment stays above 5 for all large \(m\). An argument equating the ordinary root colors across a true low odd edge still needs that exact invariance at the original roots.
