# Uniform approximation by balanced maxima along a bounded-correction spine

Let an escaping positive odd orbit have states \(y_g=U^g(x)\), corrected heights \(A_g=\xi(y_g)\), and absolute corrections \(K_g=A_g-y_g\). Write \(E_{g,d}\) for the sum of its next \(d\) odd-step exponents. Use the component-specific maximum \(M(A)\) and loss \(D(A)=A-M(A)\) from [the extremal gap theorem](BALANCED_EXTREMAL_GAPS.md). In particular \(D(A)\le A-m\) for *any* ordinary member \(m\) of the balanced class at \(A\). Put \(\ell=\log_2 3\).

**Theorem.** Suppose \(K_g\le B<\infty\) for all \(g\), and \(E_{g,d}\le c d+C\) uniformly with \(c<\ell\). For every \(L>\max(\ell,1/\Theta_\infty)\),
\[
       D(2^j A_g)\ \le\ C_{B,c,C,L}\,2^{\delta j},
       \qquad \delta={L-\ell\over L-c}<1,\qquad g,j\ge0.             \tag{1}
\]
Here \(\Theta_\infty\) is the worst-root limiting optimal inverse odd frequency in the result cited below. The constant is independent of the starting value and of the physical height of the native root. The theorem also holds, by the elementary part of the proof alone, for every \(L>4\).

A uniform bound on the corrections already supplies \(c=\log_2(3-1/B)<\ell\) and \(C=\log_2 B\). Indeed \(K_g>1\), the positive odd tail has infinitely many gaps greater than one, and
\[
 {2^{E_{g,d}}\over 3^d}
 = {K_g\over K_{g+d}}\prod_{i=0}^{d-1}\left(1-{1\over3K_{g+i}}\right)
 \le B\left(1-{1\over3B}\right)^d .
\]
The product follows directly from \(2^{e_g}K_{g+1}=3K_g-1\). If every \(K_g<2\), Paper 168 proves that every gap is 1 or 2 and each 2 is followed by at least three 1s. Hence \(E_{g,d}\le5d/4+1\). With \(L=441/250\), the exponent in (1) is less than \(0.349\). [Paper 168, Theorem 2](https://rstation.ai/problems/collatz/papers/168/v1) · [Paper 229, §2](https://rstation.ai/problems/collatz/papers/229)

## Unit inverse words with a prescribed linear clock

An inverse gap sends an odd positive unit \(z\) to \(I_e(z)=(2^ez-1)/3\), when integral. For an outward word of \(d\) such gaps let \(S_i\) denote its partial clock and put
\[
 \beta=\sum_{i=1}^d3^{i-1}2^{-S_i},
 \qquad I_w(z)=2^{S_d}3^{-d}(z-\beta).
\]
Paper 229 proves \(\max_z C_b(z)/b\to1/\Theta_\infty\), where \(C_b(z)\) minimizes the total cost of \(b\) inverse gaps over paths having only ternary units, including their final state. The maximum ranges over all ternary units. The reported bound is \(\Theta_\infty\ge0.567427\). Finite paths from an odd positive ordinary root are genuine positive odd inverse paths. We use the published theorem and its stated numerical input. No outside formal certificates have been rebuilt here. For \(L>4\), one can instead use \(C_b(z)\le4b\) by choosing a unit child of exponent at most 4 at each step. [Paper 229, worst-root cost theorem](https://rstation.ai/problems/collatz/papers/229)

Choose \(b\) with \(C_b(z)\le Lb-6\) for every unit \(z\). From every odd positive unit and at every depth \(d=nb\), there is an outward unit word with
\[
       \lfloor Lib\rfloor\le S_{ib}\le\lfloor Lib\rfloor+3
       \quad(1\le i\le n),\qquad 0\le\beta\le F_{b,L}.             \tag{2}
\]
Build this word in blocks. Suppose the preceding total lies in its displayed interval, with initial total zero. Use a cost-minimizing legal block of length \(b\). Its total plus the preceding cost is at most \(\lfloor Lib\rfloor\), by the six-unit margin. Increase the *last outward* exponent by an even nonnegative amount. Of the integers in \([\lfloor Lib\rfloor,\lfloor Lib\rfloor+3]\), two have the required parity. Their difference is 2. Both give an integral child and at most one makes that child a multiple of three, because multiplication by \(2^2\) moves a unit from 1 modulo 9 to 4 modulo 9. Thus at least one is legal with a unit final state. All earlier states of the block stay fixed.

For \(i=hb+r\), \(1\le r\le b\), the total \(S_i\ge Lhb-1+r\). The corresponding contributions to \(\beta\) in the block sum to at most a constant depending on \(b\) times \((3^b2^{-Lb})^h\). This geometric series converges since \(L>\ell\). This proves (2).

## Matching the native time and odd count

For fixed \(g,j\) let \(J_n=\lfloor Lbn\rfloor+3-E_{g,bn}\). The hypotheses give \(J_n\to\infty\), uniformly in \(g\). For \(j\) large enough choose the greatest \(n\) with \(J_n\le j\) and put \(d=bn\). Then
\[
   \lfloor Ld\rfloor+3\le j+E_{g,d}\le Ld+O_{b,L}(1),
   \qquad d\le {j+O_C(1)\over L-c}.                              \tag{3}
\]
The first upper bound uses \(J_{n+1}>j\) and the nondecreasing native clock. The second follows from \(J_n\le j\) and the native upper bound. We may take \(n\ge1\) once \(j\ge Lb+3\), so the endpoint \(z=y_{g+d}\) is an odd unit even if the original source was divisible by three.

Apply (2) at \(z\), and put \(r=j+E_{g,d}-S_d\ge0\). The positive ordinary source \(m=2^r I_w(z)\) meets \(2^jy_g\) at \(z\) with equal total clock \(j+E_{g,d}\) and equal odd count \(d\). Therefore its loss is an upper bound for that of the maximum, and it is exactly
\[
  2^jA_g-m
   = 2^{j+E_{g,d}}3^{-d}\left(K_{g+d}+\beta\right)
   \le C_{B,b,L}\,2^{(L-\ell)d}.
\]
Using (3) proves (1). For the bounded remaining \(j\), the native member \(2^jy_g\) gives loss \(2^jK_g\le2^j B\).

The prior balanced-class construction uses central fixed-total words and gives relative convergence for each fixed escaping source. Here bounded inverse real shift at the padded subcentral clock gives a uniform *absolute* rate across all native forward grades satisfying the hypotheses. The [simultaneous lower gaps](BALANCED_EXTREMAL_GAPS.md) grow without a proved rate and are compatible with (1). This does not exclude even a tame positive escape. [PR 221, balanced-class extrema, pin a89babbf](https://github.com/GettysburgResearch/collatz/blob/a89babbfec0e219d8b97880371f3d641108ef6c1/research/astra-nine-hour-resolution-20261128/wild/BALANCED_CLASS_EXTREMA.md)

[Finite replay](check_bounded_extrema.py) checks 192 actual balanced comparisons from three native pattern spacings, with three finite terminal corrections for each comparison. The replay uses the elementary unit-child bound at cost slope 5. It checks the integer clock matching and the real-affine identity. It does not instantiate the outside asymptotic inverse-frequency theorem or exhibit an escaping source.
