# A dimension barrier for finite balanced exclusions

On the 2-adic integers use the shortcut Collatz map and its ordinary parity convention. Let \(\mathcal S\) consist of the \(a\in\mathbb Z_2\) such that no positive **ordinary integer** \(d\) makes \(a\) and \(a+d\) meet at the same time with equal odd counts. The word test for a finite balanced meeting with this fixed displacement is constant on a binary cylinder. Thus \(\mathcal S\) is closed and contains every ordinary balanced-class maximum. Write \(N_t(\mathcal S)\) for its number of occupied residues modulo \(2^t\). Put \(\alpha=\log_3 2\), \(\ell=\log_2 3\), and let \(H_2\) be binary entropy.

The finite label sieve and its infinite survivors obey
\[
 H_2(\alpha)\le\dim_H\mathcal S
 \le\limsup_{t\to\infty}{\log_2 N_t(\mathcal S)\over t}
 \le\max_{0\le p\le1}\min\{H_2(p),\ell p\}.
\]
The endpoints are approximately \(0.949956\) and \(0.965384\). The lower bound is on the full closed set left by all finite positive-integer displacement tests. It makes no existence claim about positive integer maxima.

## The finite-level upper bound

Partition the residue representatives \(r=0,\ldots,2^t-1\) by \((q_t(r),T^t r)\). Each cell has at most one representative for an element of \(\mathcal S\), its largest representative. Indeed, a larger representative in the same cell would supply an ordinary positive displacement. Translating both representatives by the same 2-adic multiple of \(2^t\) preserves the parity words and translates both endpoints equally. For every word, \(\lfloor r/2^t\rfloor=\lfloor T^t r/3^{q_t(r)}\rfloor\). One may see this by writing the source as \(2^t b+r\) and iterating the two branches, or by iterating the exact one-step matching of binary and ternary quotients. Hence the number of cells of grade \(q\) is at most \(\min\{\binom tq,3^q\}\). Summing gives the upper bound by the binomial entropy inequality. The same quotient identity is used in [Paper 217, equation (2)](https://rstation.ai/problems/collatz/papers/217).

## Why finite tests leave a large fractal

For an infinite parity word with infinitely many ones at zero-based positions \(s_0<s_1<\cdots\), let
\[
      K=\sum_{i\ge0}2^{s_i}3^{-(i+1)}
\]
in the ordinary real numbers. Always \(K\ge1\), since \(s_i\ge i\). If \(K<2\), its 2-adic source lies in \(\mathcal S\). To see this, a supposed balanced merger to a larger translate \(a+d\) gives, at the merger time, native partial corrections differing by \(d\). This follows from the two affine formulas with the same final label; the difference of the partial rational corrections is the ordinary integer \(d\), so the equality holds over the reals too. All later correction terms have identical tails after multiplication by the same positive factor. Thus the total correction of \(a+d\) is \(K-d<1\). Its word has infinitely many ones because it shares the tail, a contradiction.

Give the parity digits Bernoulli parameter \(p>\alpha\). Almost surely the word has one density \(p\), so \(s_i/i\to1/p<\ell\) and \(K<\infty\). For clarity, the 2-adic metric on the source equals the binary prefix metric on the word. Equality of the first \(t\) symbols is equivalent to equality of the source residue modulo \(2^t\), by the parity bijection. The Bernoulli word measure has dimension \(H_2(p)\) since a typical depth-\(t\) cylinder has mass \(2^{-tH_2(p)+o(t)}\). A positive-measure subset on which \(K\le B_p\) therefore has Hausdorff dimension at least \(H_2(p)\), for some finite \(B_p\). Prepending a fixed run of \(n\) ones maps its corrections to
\[
                    1+(2/3)^n(K-1).
\]
Taking \(n\) large enough puts all of them below 2. A fixed prefix is a similarity for the word metric, proving \(\dim_H\mathcal S\ge H_2(p)\). Let \(p\downarrow\alpha\).

In fact the 2-adic set of words with infinitely many ones and finite real correction has dimension exactly \(H_2(\alpha)\), as does its subset \(1\le K<2\). Finiteness implies \(s_i-\ell i\to-\infty\), hence \(\liminf_t q_t/t\ge\alpha\). For each small \(\epsilon>0\), a depth-\(t\) binomial count at frequency at least \(\alpha-\epsilon\) bounds the dimension of words satisfying that constraint for all sufficiently large \(t\) by \(H_2(\alpha-\epsilon)\). Let \(\epsilon\downarrow0\). This proof uses real evaluation of the nonnegative word series and the elementary 2-adic parity bijection; it never identifies its real and 2-adic sums. For the word series and its two completions, see [Paper 168, §2–3](https://rstation.ai/problems/collatz/papers/168/v1).

## Effect on an extremal covering argument

At a bounded-correction native height \(A_g\), the [uniform extremal estimate](UNIFORM_BOUNDED_CORRECTION_EXTREMA.md) places \(A_g\bmod1\) within \(C2^{-(1-\delta)t}\) of \(r/2^t\) for some residue \(r\) of an ordinary maximum. One can enlarge the allowed residues to \(\mathcal S\) uniformly in the physical size of that maximum. A bound on the total lengths of these intervals obtained just by multiplying their number by their width would require a residue-count exponent below \(1-\delta\). Using the complete finite-exclusion language, even the theoretical count exponent is at least \(0.949955\ldots\). The current tame bound gives \(1-\delta\) about \(0.652\). An improved count restricted by ordinary membership or a comparison that uses the overlap geometry would be additional input.
