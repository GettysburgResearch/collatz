# Mean square of a fourth difference on every binary row

Let \(K(T)=(T-1)(T^2-1)(T^3-1)(T^5-1)\). There is an explicit probability law on positive multiples \(a\) of six with
\[
 a<2^{28800},\qquad \mathbb E\log_2a<14400,\qquad
 \sup_\theta \mathbb E\,|K(e^{ia\theta})|^2<8.033 .
\]
Consequently, given a string of binary tags on the \(N+11a_{\max}\) consecutive positions needed to evaluate \(K(E^a)\) on \(N\) consecutive offsets, the mean conditional variance over those offsets satisfies
\[
 \mathbb E_a\operatorname{Var}_r[K(E^a)c_r]
      <(1+11a_{\max}/N)\,8.033/4.
\]
The probability law is the same for all rows, including rows of correlated or deterministic tags. In particular if \(11a_{\max}/N<1/8192\) its bound is less than 2.009. [Integer verifier](check_dilated_fourth.py) · [Entropy of an integer row](../edits/INTEGER_ROW_ENTROPY.md)

Write \(a=6m\prod_{p=2,3,5,7,11}p^{e_p}\), with independent \(e_p\) uniform from zero through \(L_p-1\), where \(L=(8192,4096,2048,2048,1024)\). Independently choose \(1\le m<8192=B\) with probability \(2(1-m/B)/(B-1)\). The nonnegative Fejér square \(B^{-1}|\sum_{j=0}^{B-1} e^{ijx}|^2\) gives \(\mathbb E_m\cos(mx)\ge-1/(B-1)\) uniformly in the real number \(x\). Thus \(\mathbb E_a\cos(a\theta)\ge-1/(B-1)\).

Expand \(|K(e^{ix})|^2=8+\sum_{j=1}^{11}c_j\cos(jx)\). In increasing order its coefficients are \(0,-8,-2,4,-4,-4,6,4,-2,-4,2\). They sum to \(-8\). For every \(j\le11\) a translation of the exponent box by its prime valuations changes the expectation of a cosine by at most \(2\sum_{p}v_p(j)/L_p\). Indeed the two uniform boxes coincide on at least the fraction \(1-\sum_p v_p(j)/L_p\), where the matching terms are identical. The fixed multiplier \(6m\) does not affect the estimate. The sums \(\sum_j|c_j|v_p(j)\) for the five primes are \(36,10,8,6,2\), respectively. It follows that
\[
 \mathbb E|K(e^{ia\theta})|^2
 \le 8+\frac{8}{8191}
       +2\left(\frac{36}{8192}+\frac{10}{4096}
                 +\frac{8+6}{2048}+\frac{2}{1024}\right)
 <8.033 .
\]
For the finite-row conclusion, center every tag by subtracting the midpoint of its two possible adjacent integer values. Extend this string by zero off the specified interval. The coefficients of \(K\) sum to zero, so the values on all retained rows are unchanged. Parseval's identity on the circle applied to the whole finite string bounds the sum over the \(N\) tested offsets by \(8.033\) times the squared norm of the centered input, after averaging over the stride. That norm is at most \((N+11a_{\max})/4\). Conditional variance is bounded by the conditional second moment. The support and mean-log bounds follow from the elementary integer powers in the verifier.
