# Exact samples of the parity path on any translated interval

**PROPOSED. Written theorem using an outside analytic input.** Use the shortcut map
\(T(2n)=n,\ T(2n+1)=3n+2\), let \(b_i(x)\) be the parity of \(T^i x\), and write \(Q_j=\sum_{0\le i<j} b_i\).
The initial set can be an arbitrarily far translate of \(U\) consecutive integers. The conclusion compares a growing list of **actual parity bits**, exact integer grades at many times and a subsequent genuine endpoint, all in one total variation estimate. In particular a positive fraction of the precritical raw clock can be read. The remaining gaps carry the dependence required by the finite entropy of the input.

The main input is [PR225, local progression law (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md), including its Weaver–Wren and PR215 dependencies. The prior [PR215 stopped fair size walk](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase2/NATIVE_BINOMIAL_TRANSFER.md) compares the **single** joint final grade and endpoint. Its [phase 6](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase6/LOCAL_TRIT_AND_RAJCHMAN.md) also records translated signed estimates. [Weaver 191/v2](https://rstation.ai/problems/collatz/papers/191/v2) treats simultaneous passage clocks on translated intervals. The new step here is to keep the observations while removing one ternary source restriction. Near an observation we condition **through** it and erase the resulting larger odd modulus in the next empty gap. The TV error does not pay for the number of bit patterns.

## Joint law

Let \(I=[a,a+U)\) with \(a>0\) and \(U\ge1\) real, \(L=\log U\), \(\nu=\log2-\tfrac12\log3\). Fix \(0<\alpha<1/2\), \(A>0\), and take \(d=\lceil L^\alpha\rceil\). There is an integer \(C=C(A,\alpha)\ge2\). Set \(R=Cd\) and let
\[
  0\le s\le (L-L^{1/2+\alpha})/\nu,\qquad j\ge s+R
\]
be integers. Select intervals \([u,v)\subset[0,s)\) of integer dates, each of length at most \(d\), separated by gaps of at least \(R\) dates and ending at least \(R\) dates before \(s\). Denote the selected set by \(D\). We record
\[
 \left(\big(Q_i(x),b_i(x)\big)_{i\in D},\ Q_s(x),\ Q_j(x),\ T^j x\right).             \tag{1}
\]
Either take \(x\) uniformly on \(I\), or uniformly in any one class modulo an odd integer \(q\le e^d\) within \(I\).

The following experiment gives (1) up to TV error \(O_{A,\alpha}(L^{-A})\), uniformly in all those choices.

* Take \(s\) independent fair bits \(\xi_i\), with prefix counts \(B_i\). Output their selected pairs \((B_i,\xi_i)\) and \(B_s\).
* Draw a fresh uniform **positive integer** \(y\) from \(3^{B_s}2^{-s}I\), conditional only on \(B_s\). If the interval has no positive integer, use \(y=1\). Output \((B_s+Q_{j-s}(y),T^{j-s}y)\).

In particular (1) includes the whole future after \(j\) by determinism. Conditional on \(B_s\), the sampled history in this experiment is a fair bridge independent of that future. This does not assert independence of the future and \(B_s\). If only the precritical observations are needed, take \(j=s+R\) and discard its output.

### Erasing a class with observations still ahead

For any \(B>0\), choose integers \(K,C\), in that order, large enough for these two consequences of PR225. On an interval of length at least \(\exp(L^{1/2+\alpha}/3)\) in \((0,\infty)\), restriction to one class of an odd modulus changes the joint law of the grade and endpoint by \(O_B(d^{-B})\) in both regimes
\[
 \begin{array}{c|c}
 \text{duration} & \text{allowed odd modulus}\\ \hline
 h=Kd & m\le e^d\\
 R=Cd & m\le e^d 3^{(K+1)d}.
 \end{array}                                                           \tag{2}
\]
Indeed for duration \(r\), partition the consecutive positive integers into blocks of \(H=2^{2r}\) integers and a remainder. PR225 applies on each block once \(m\le H^{c_B}\), and its date \(\lfloor(\log_2 H)/4\rfloor\) is at most \(r\). The probabilities of the blocks differ in total by \(O(m/H+H\exp(-L^{1/2+\alpha}/3))\), including the remainder, by one-class integer counts. Choose \(K\), then \(C>K+1\), so that both modulus conditions hold and \(m/H\) is exponentially small in \(d\).

At any current date \(i\le s\), take a fresh unrestricted interval of length \(W\ge\exp(L^{1/2+\alpha}/2)/3\) in \((0,\infty)\) and compare with any prescribed odd class modulo \(m\le e^d\). Keep all remaining selected pairs, the grade at \(s\), and the final grade and endpoint at \(j\). Accumulated counts before \(i\) are fixed.

If none of the next \(h\) departure dates is selected and \(s-i\ge h\), all these data are functions of the grade and endpoint at \(i+h\). Apply the shorter-gap comparison. Otherwise read the next \(p\) bits through the end of the first remaining selected interval whose next selected date lies less than \(h\) ticks ahead (including an interval already in progress). If there is no such interval, read through \(s\). We have \(0\le p\le(K+1)d\). After that prefix there are \(R\) dates free of selected bits. The grade at \(s\) is either already known or occurs at least \(R\) ticks after the prefix, by the last-gap condition.

Each given prefix is one class \(x=r_0+2^p z\) and on it
\[
        T^p x=T^p r_0+3^g z, \qquad g=Q_p(r_0).                           \tag{3}
\]
This is the standard parity bijection, obtained one bit at a time since the new binary digit changes the current state by an odd coefficient. Use \(T(0)=0\) if necessary. The prefix laws with or without the original restriction are within \(O(m2^p/W)\) of uniform in TV because \(m\) is odd. On a fixed prefix the endpoint is sampled in the **same** real interval of length \(3^g W/2^p\), in one prescribed class modulo \(3^g\) or modulo \(m3^g\) respectively. To see this, first write the full interval condition on \(z\), then apply the affine map in (3). Its image lies in \((0,\infty)\) because the slope is positive and its intercept relative to \(x\) is nonnegative. The second line of (2) compares both laws to the unrestricted one after the gap. The previously read prefix and the subsequent grade and endpoint determine every required observation. Averaging the conditional TV bounds proves a total cost \(O_B(d^{-B})\) at date \(i\), including the prefix error.

### Iteration

Remove the initial class at that cost. At each step \(i<s\) split the current unrestricted population by its genuine first parity, recording any selected bit and grade. The two branch weights are \(1/2+O(1/W)\). On the even side the next interval is divided by two. On the odd side the true image lies in class \(2\bmod 3\) on the interval \((3I_i+1)/2\), with \(I_i\) the current interval. Apply the preceding comparison at \(i+1\), then drop the translation by \(1/2\) at TV cost \(O(1/W)\). This leaves the two nominal interval choices \(I_i/2,3I_i/2\), and a fair bit. At a grade observation the new accumulated grade is the old grade plus the chosen bit.

Iterate until \(s\), stopping early for a width below \(\exp(L^{1/2+\alpha}/2)\). Before any early stop the child widths meet the comparison thresholds. Along a fair path the width logarithm is
\[
         L-\nu i+(B_i-i/2)\log3.
\]
Thus the probability of early stop is \(O(L\exp(-cL^{2\alpha}))\) by Hoeffding and a union bound. Successive replacement gives total TV cost \(O_B((s+1)d^{-B})\) plus that probability. Take \(\alpha B>A+2\). No bit of the independent walk is identified with the corresponding bit of an unconditioned individual trajectory. The agreement concerns the selected observations and the continuation via the common grade.

## Two consequences

1. Select a regular pattern of \(d\) consecutive bits then \(R\) unobserved dates, discarding a last incomplete period. For \(s\sim L/\nu\) this reads \((1/(C+1)+o(1))s\) actual parity bits. Couple the complete result to the experiment with failure probability \(O_{A,\alpha}(L^{-A})\) by maximal coupling and filling in both histories from their conditional laws. The two grades coincide at every selected date, at zero and at \(s\). Between these dates their deterministic maximum discrepancy is at most \(2(R+d)\). Therefore the full true grade path is uniformly within \(O_{A,\alpha}(L^\alpha)\) of this fair walk through \(s\), with that same failure probability. This works on any translated interval and any allowed odd class.
2. Even an initial parity word of **linear** length can be fixed at the price of a delay before the first observation. There are constants \(c>0\) and \(D_0>0\) depending on \(A,\alpha\). Prescribe any one parity word of length \(p\le cL\), of grade \(g\), optionally also one class modulo any odd \(m\le e^p\). From time \(p\) use the theorem with interval \(I'=3^g2^{-p}I\), logarithmic width \(L'=L+g\log3-p\log2\) and dates measured from \(p\), requiring \(s\) and every selected date to be at least \(D_0(p+\lceil L^\alpha\rceil)\). Output the original counts by adding \(g\). This comparison is uniform for each individual prefix, even those with tiny probability.

   Indeed on that prefix (3) produces a class modulo \(m3^g\) on a translate of \(I'\) by an offset in \([0,(3/2)^p]\), by the affine recurrence. Apply the same block proof as (2) with duration \(\lfloor D_0(p+\lceil L^\alpha\rceil)\rfloor\) and \(B\) as in the iteration. First take \(D_0\) large to admit the modulus and then \(c\) small so that \(2^{2D_0(p+\lceil L^\alpha\rceil)}\le e^{L'/2}\). Dropping the offset on the unrestricted population costs \(O((1+(3/2)^p)e^{-L'})\), exponentially small after decreasing \(c\). Since the grade and endpoint at the delay determine the later observations, apply (1) to the unrestricted population on \(I'\). In particular two actual words of equal length and grade have asymptotically identical laws for all those future observations.

## Limit of the argument

The guarantee ends while the nominal interval still has many inputs. An exceptional orbit can share an arbitrarily long prefix with an ordinary starting point. The argument gives no distributional claim at the isolated completion of that prefix, or beyond passage to a bounded scale. Thus the theorem by itself excludes neither escape nor a nonstandard positive cycle.

## Machine-checked part

[Window.lean](Window.lean) proves the prefix formula and its converse congruence, injectivity on a prefix, and the exact image equivalence for the class-restricted interval with integer endpoints. It also proves `test_factors`, showing that every event of the remaining record on a prescribed prefix factors through the grade and endpoint of the unobserved gap under the indicated date conditions. Lean 4.36.0 with Mathlib, warnings treated as errors, reports only `propext`, `Classical.choice` and `Quot.sound`. The analytic progression theorem, probability estimates and iteration remain written arguments.
