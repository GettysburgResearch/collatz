# The exact closed ray of real limits of sharp signed products at one binary source

Fix an odd positive terminal \(n\), and use the signed last-date offset \(m=M(n)\) when \(n>1\), or \(m=-1\) at \(n=1\), as in the [bounded-real theorem](REAL_COST_OF_SHARP_SIGNED_LANDINGS.md). At a binary source \(x\in\mathbb Z_2\) consider limits in the **ordinary real line** along a single sequence of positive rationals \(v_i\) with the following simultaneous properties. The binary prefixes of \(v_i\) agree with \(x\) through \(t_i\to\infty\); the signed source \(w_i=-3v_i\) reaches zero; and \(v_i\) first visits an odd ordinary integer at \(n\) at \(s_i>t_i\), with last signed odd date exactly \(s_i+m\).

If either binary arm \(x,-3x\) has only finitely many odd departures or an infinite inverse-correction sum, there are no finite real limits. Otherwise write
\[
                 A=C_v(\infty),\qquad D=C_w(\infty)/3 .
\]
Then the set of all attainable real limits is exactly
\[
               \boxed{\ \left[\frac{2^m A+nD}{n-2^m},\ \infty\right)\ }. \tag{1}
\]
The finite left endpoint is attained as a real limit along actual lifts. Every point farther right can be attained while retaining the very same prescribed binary source. The argument uses the independently replayable finite [two-sided sum steering](TWO_SIDED_ORDINARY_SUM_STEERING.md).

## Necessity, including the signed prefix before the last odd

On a single lift with \(K\) signed odd departures the last signed summand, at \(s+m\ge t\), is disjoint from the first \(t\) signed decisions. Since \(v=-w/3\), and \(C\) is unscaled on each arm,
\[
       v\ge C_w(t)/3+2^m\alpha_f,\qquad
       n\alpha_f=v+C_v(s)\ge v+C_v(t),\qquad \alpha_f=2^s/3^{K+1}.
\]
Thus \((n-2^m)v\ge 2^m C_v(t)+n C_w(t)/3\). The earlier two-sided finite-cost theorem excludes the nonadmissible cases in the statement, including eventually all-even words. Monotonicity proves the lower bound in (1).

## Terminal rational pairs of any limiting ratio above the threshold

At a balanced frontier \(V+W=B\), a template is a positive rational \(V\) and negative zero-reaching rational \(W\) of **integer sum** \(B>0\), whose first odd ordinary positive state is the fixed \(n\), and whose two terminal dates have the prescribed difference \(m\) (last signed odd date minus positive first odd date). We use only templates with \(V,W\) nonintegral initially and power-of-three denominators. Their ratios \(V/B\) have as limit points **every** \(\rho\ge\rho_0=n/(n-2^m)\).

To reach \(\rho_0\), take arbitrarily large \(e\) and
\[
 V_e=(2^e n-1)/3,\quad W_e=-2^{e+m}/3,\quad
 B_e=(2^e(n-2^m)-1)/3 .
\]
For \(n>1\), the integer \(n-2^m\) is prime to three, so choose the parity of \(e\) giving an integral \(B_e\). For \(n=1\) take odd \(e\ge3\). In both cases the numerator of \(V_e\) is prime to three since the sum is integral while \(W_e\) has reduced denominator three. The first positive step lands at \(2^{e-1}n\), followed by halvings to \(n\); the sole signed odd date is \(e+m\). Hence \(B_e\to\infty\) and \(V_e/B_e\to\rho_0\) from above.

For a prescribed \(\rho>\rho_0\), start with one of these pairs at a large base \(B_0=B_e\), taking \(V_e/B_e<\rho\). Prepend reverse blocks from the two-sided sum theorem. When the current sum \(B\ge B_0\), choose a high reverse block. When \(B<B_0\), choose a low one. In each case choose word intercepts \(b_v,b_w\) with the certified ternary residue, ensuring that
\[
 B^-=(B-b_v-b_w)/\lambda_j
\]
is again an ordinary integer, where the forward multiplier is \(\lambda_j=3^{14}/2^{22}\) or \(729/2048\). The inverse individual coordinates are \((V-b_v)/\lambda_j,(W-b_w)/\lambda_j\). For large \(B_0\), all backward sums remain in \([B_0/2,4B_0]\) by the two multipliers and \(0<b_v+b_w<24\). The negative coordinate remains negative and the positive one exceeds the sum. Each proper original positive denominator stays nontrivial throughout every prepended word; the even inverse preserves its three-adic exponent and the odd inverse increases it. Thus no earlier odd ordinary positive state appears. Both terminal dates increase by the same prepended duration.

Writing \(r=V/B\), the exact ratio update is
\[
              r^- -r=\frac{(r-1)b_v+r b_w}{B-b_v-b_w}>0 .
\]
Both block types have positive grades, so the individual intercepts are bounded above and bounded away from zero over their finite word sets. Until the first crossing of a fixed \(\rho\), this increment lies between \(c/B_0\) and \(C_\rho/B_0\). A crossing occurs after finitely many blocks, with overshoot at most \(C_\rho/B_0\). Sending \(B_0\) to infinity proves the claimed approximation for each \(\rho\). This proof needs reverse **integer-sum** coverage; unrestricted real steering would not preserve the integral sum.

## Attaching each template to the specified binary source

For each increasing prefix of an admissible \(x\), use the capped [bounded-real balancer](ONE_SHARP_LIFT_OPTIMIZES_REAL_SIZE_AND_TIME.md). At its tie the two inverse scales equal \(\sigma\to0\). Its extra total inverse correction is \(O(h_t)=o(1)\), where \(h_t=\max(2^t3^{-g},2^t3^{-k-1})\). If the frontier sum is \(M\), then \(\sigma M\to A+D>0\). The individual accumulated corrections still tend to \(A,D\), respectively. Both initial words have infinitely many odds, so the limiting sum is strictly positive.

Choose a template \(V_B,W_B\) with ratio tending to a specified finite \(\rho\ge\rho_0\), allowing its integer sum \(B\) to vary with the prefix. From \(M\), use high blocks to reach exactly \(2^d B\), then \(d\) common even steps to reach exactly \(B\). The high blocks add only \(O(\sigma)=o(1)\) to the individual global inverse corrections, uniformly in the lengths, \(d\), and \(B\); common evens add zero. If \(\sigma_B\) is the common inverse scale at the final frontier, then
\[
             \sigma_B B\to A+D,\qquad C_{v,\mathrm{frontier}}\to A .
\]
Choose the actual terminal split \(V_B,W_B\) there, and invert all the chosen words. They agree with the specified original prefix and give genuine positive and signed rationals. Backwards from the template, every earlier positive state still has denominator divisible by three and the signed path remains strictly negative until it reaches zero. The initial real positive value is exactly
\[
           v=\sigma_B V_B-C_{v,\mathrm{frontier}}
                       \longrightarrow \rho(A+D)-A.
\]
The positive source and the negative source obey \(w=-3v\) because they lie on the original affine relation; the chosen split can be pulled back through every intervening binary cylinder. Take one sufficiently long chain for each prefix to have \(s>t\). Choosing \(\rho=\rho_0\) gives the endpoint itself, and varying \(\rho\) gives the whole ray (1).

## Which positive ordinary numbers lie on their own real diagonal?

At a positive ordinary integer \(x\), put
\[
 H_+(x)=x+C_v(\infty),\qquad H_-(3x)=3x-C_w(\infty).
\]
Here \(H_+\) may be infinite. Also \(H_-\ge0\) by strict negativity of the signed integer path. Then sharp signed products converge to the actual \(x\) **in both the real and binary metrics on one sequence** exactly when
\[
   H_+(x)<\infty,\qquad \frac{H_-(3x)}{3H_+(x)}\ge\frac{2^m}{n}.       \tag{2}
\]
Indeed (1) with real limit \(x\) rearranges to this inequality. At an ordinary integer both sign words have infinitely many odd departures. Positive finiteness is exactly positive escape by the [simple-path inverse correction](REAL_COST_OF_SHARP_SIGNED_LANDINGS.md). The negative height is positive precisely on a signed escape. On a bounded negative cycle its forward multiplier exceeds one by the positive affine intercept and the negative periodic value; hence its inverse scale times the bounded magnitude tends to zero. On a simple signed escape, the true negative product is \(3x\prod(1-1/(3|u|))\), over negative odd departures. Its sum of reciprocal magnitudes is finite: the [elementary positive packing proof](https://github.com/GettysburgResearch/collatz/blob/aa6868996f6f30b12d91c367f7c6edcfd93784b2/research/astra-unconventional-20261126/boundary/TILTED_TRACE.md) applies to the negative interval \([-X,-1]\) with the same one-residue-per-word bound; the absolute terminal for the low-grade words is at most \(3^{3t/5}2^{-t}X\), as the signed affine intercept reduces the magnitude. Images along the simple orbit are still distinct. The same elementary dyadic summation gives the asserted convergence and a nonzero negative product.

The height ratio in (2) is always strictly below one. Therefore all sufficiently high targets \(n=2^h+1\) exclude this real diagonal at every fixed positive ordinary source, whether the source escapes or repeats. Some odd target admits the real diagonal if and only if \(H_+<\infty\) and the height ratio is **strictly greater than \(1/4\)**. All the sharp thresholds exceed \(1/4\), including \(1/2\) at \(n=1\); for \(n=2^{h+1}-1\) with even \(h\to\infty\) one has \(m=h-1\) and the thresholds decrease to \(1/4\).

This completes the two-metric selection at every source, including equality in (2). It does not give a positive ordinary source with the required pair of escapes. Agreement through \(t\) bits permits nonzero real differences as small as \(2^t/3^{K+1}\), with \(K\) the actual total signed grade. The construction controls the real limit while its late steering can increase that denominator without bound; the ordinary fate of the target cannot be transferred to the positive integer from this two-metric convergence. Indeed equality of a finite lift with the positive integer is impossible, since the opposite negative integer would then reach zero.
