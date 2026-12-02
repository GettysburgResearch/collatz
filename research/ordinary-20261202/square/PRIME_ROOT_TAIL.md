# A quantitative upper bound on actual prime minima and the observed prime-square failures

**Priority correction after the first checkpoint.** The elementary short-shift argument below remains valid. PR225 had already given the stronger linear upper limiting comparison \(O(d)\) for the prime coordinate, and its arbitrary logarithmic errors imply uniform prime moments for every \(s<c\) when combined with Nashida. The published \(s<c/3\) proof is retained as an alternative elementary derivation. See [the stronger proof and source comparison](SHARPENED_MINIMUM_TRANSFER.md).

**PROPOSED, SOURCE-QUALIFIED.** Use the shortcut map and write \(m(x)=\min T^j(x)\). Let \(p\) be uniform among the primes of \((P,2P]\). Suppose that for all \(X,M\ge1\) the ordinary count of \(n\le X\) with \(m(n)>M\) is at most \(KXM^{-c}\), as in the [pinned Nashida input](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/coordinator/EXTERNAL_MINIMUM_VALUE_MOMENT.md). Then:

1. For every \(s<c/3\), \(\sup_{P\ge 2}\mathbb E\,m(p)^s<\infty\). This is a uniform moment of the actual prime samples.
2. Every subsequential limiting law of \(m(p)\) has moments of every order \(s<c\), uniformly across these laws.
3. Put \(i_p=\min_{0\le j\le5b(p)}T^j(p)\), \(j_p=\min_{0\le j\le10b(p)}T^j(p^2)\), where \(b(p)\) is binary length. For every fixed \(B\) and every fixed integer \(k\ge2\),
\[
 \limsup_{P\to\infty}\Pr(1<i_p,\ j_p\le i_p,\ i_p>B)
     \ \ll_k (K B^{-c})^{1-1/k}.
\]
If all positive integers through \(B\) are known to reach 1, then this also bounds the *entire* asymptotic failure fraction. It gives no effective numerical bound below one without useful constants and a suitable verified \(B\).

These results use only the prime coordinate for the upper bound. Square-square or root-square independence is unnecessary. The [known prime minimum clock](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-closure-20261130/explorer_b/DETERMINISTIC_PRIME_SQUARE_TEST.md) is only needed for conclusion 3.

## Local prime moments

Write \(L=\log P,\ H=\lceil L^2\rceil\), and \(w(a)=L H^{-1}\#\{p:p\in(a-H,a],\ P<p\le2P\}\). For any fixed integer \(k\ge2\),
\[
                    P^{-1}\sum_{P<a\le2P+H}w(a)^k\ll_k 1.              \tag{1}
\]
Here and below bounded initial scales can be absorbed in the constants. For distinct offsets \(h_1,\ldots,h_r\in[0,H)\) use the classical upper-bound combinatorial sieve for prime tuples. With \(\Delta=\prod_{i<j}|h_i-h_j|\) it gives
\[
 \#\{a:P<a\le 2P+H,\ a-h_i\text{ all prime in }(P,2P]\}
 \ll_r P L^{-r}\prod_{\ell\mid\Delta,\ \ell\ {\rm prime}}(1+C_r/\ell).
\]
For clarity, on squarefree \(d\) the excluded residue count is multiplicative with \(\nu(\ell)=\#\{h_i\bmod\ell\}\le r\). The congruence counting remainder has absolute value at most \(\nu(d)\); the sieve dimension is at most \(r\) with uniform constants. One may apply the upper-bound fundamental lemma with level \(P^{1/3}\) and small fixed sieve exponent depending only on \(r\). Its summed remainder is \(O_r(P^{1/3+o(1)})\) by divisor bounds. The sieve product is bounded by the displayed expression by Mertens' theorem, since \(\nu(\ell)=r\) away from \(\Delta\). Inadmissible tuples give no primes here for large \(P\).

The mean of this singular factor over distinct tuples is bounded in terms of \(r\). Indeed put \(g(m)=\prod_{\ell\mid m}(1+C_r/\ell)\) over primes for \(m>0\) and assign \(g(0)=0\) when averaging pairs. Bound by the product of \(g\) over all pairs, then use Hölder on those \(u=\binom r2\) pair factors. The mean of each \(g(|h_i-h_j|)^u\) is at most \(2 H^{-1}\sum_{m\le H} g(m)^u\), which is bounded by \(2\prod_\ell(1+O_r(1/\ell^2))\) by nonnegative squarefree divisor expansion. The case \(r=1\) just uses the prime count. Group terms in the \(k\)-th power according to their \(r\) distinct offsets. After normalization their contribution is \(O_k((L/H)^{k-r})\), proving (1).

## Coupling to a translated ordinary integer

Choose independent uniform \(h\in\{0,\ldots,H-1\}\). Except for a probability \(O(\sqrt{\log(2H)/L})\), the actual starts \(p\) and \(p+h\) counted-fuse by date \(t=\lfloor\tfrac14\log_2 P\rfloor\). This is the [small-shift physical fusion bound](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md): for fixed \(h\) the bad prefixes occupy \(O(\sqrt{\log(2H)/t})\) of residues modulo \(2^t\). The Brun–Titchmarsh bound for each odd residue, divided by the octave prime count, costs an absolute constant. For \(M<P^{3/4}\) both arms stay above \(M\) until fusion by repeated halving. Therefore \(\{m(p)>M\}\) and \(\{m(p+h)>M\}\) agree there. The prime count normalization, (1), and Hölder give
\[
 \Pr(m(p)>M)\ll_k (K M^{-c})^{1-1/k}+
                  \sqrt{\log(2L)/L}.                                   \tag{2}
\]
The same argument transfers any fixed binary invariant-above-barrier mark of ordinary upper octave density \(d\) to prime upper density \(O_k(d^{1-1/k})\). The short boundary interval of length \(H\) costs \(o(1)\) for bounded marks here.

For large \(M\), simply count the numerator by all ordinary integers through \(2P\) and divide by the prime count. This gives \(\Pr(m(p)>M)\ll K L M^{-c}\), uniformly. Use that bound when \(M\ge L^{3/(2c)}\), obtaining \(O_K(M^{-c/3})\). Below that switch point apply (2); here \(M<P^{3/4}\) eventually. For every \(t<c/3\), the second term of (2) is \(O_t(M^{-t})\) since \(3t/(2c)<1/2\). Its first term is at most \(O_{k,K}(M^{-t})\) already for \(k=2\). Thus the prime tail is \(O_{K,c,t}(M^{-t})\) uniformly in the full range. Given \(s<c/3\) choose \(s<t<c/3\) and sum over dyadic heights to prove 1.

For each *fixed* \(M\), passage to the large-\(P\) limit in (2) removes its additive error. Choosing \(k\) sufficiently large before summing this limiting tail proves 2. For 3, the cited prime timing theorem says \(\Pr(i_p\ne m(p))=o(1)\), since \(5/\log 2>(\log2-\tfrac12\log3)^{-1}\). On the complementary event a failure with \(i_p>B\) requires \(m(p)>B\). If every integer through \(B\) converges, the only possible global minimum at most \(B\) is 1. This proves 3.

The preceding bounds localize both coordinates of the fixed-clock problem when combined with the [physical square tail](QUANTITATIVE_SQUARE_MINIMA.md) and the [square minimum timing theorem](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/ACTUAL_MINIMUM_CLOCKS_ON_SQUARES.md). They leave open a positive failure mass from any fixed pair of nonstandard minima or a fixed nonstandard root minimum paired with 1.

### Quantifier and normalization checks

For each \(h<H\) the growing-gap proof controls absorption of the affine pair's \((S,D)\) state at \((0,0)\). This is determined by the first \(t\) low digits; the conclusion applies to every positive lift. Hence the union of *failing absorption residues* can be sifted. Merely knowing an unweighted count of failures on one interval would not suffice here. For \(q=2^t\le P^{1/4}\), Brun–Titchmarsh gives \(\ll P/(\varphi(q)\log(P/q))\) for each odd residue. The factor \(q/\varphi(q)=2\) and \(L/\log(P/q)\le4/3\) are absolute. For the finitely many small octaves one can bound \(m(p)\le p\le2P\).

For the switch \(M_0=L^{3/(2c)}\), the inequality \(M_0<P^{3/4}\) holds beyond a threshold depending on \(c\), independent of \(M\). For the finite range \(M\le M_0\), if \(t<c/3\) then \(M^t\sqrt{\log(2L)/L}\le L^{3t/(2c)-1/2}\sqrt{\log(2L)}=O_{c,t}(1)\). For \(M\ge M_0\), \(L\le M^{2c/3}\) gives the required elementary bound directly. No uniform finite-horizon rate for the first global minimum is used for the uniform moment statement. The replacement of the observed minimum by the true one only enters the fixed-\(B\) limiting claim.
