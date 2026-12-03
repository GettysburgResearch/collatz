# The first negative crest at the least integer of a bad component

Let \(C\) be one nonstandard ordinary Collatz component or any nonempty union of such components. Put
\[
 s=\min C,\qquad U=\min_{x\in C}\operatorname{core}(x),\qquad
 V=\min_{x\in C}\operatorname{core}(x+1).
\]
Then
\[
 s<4U-1\quad\Longrightarrow\quad 128V\le s+1<4U .
\]
Consequently \(V\ge U/32\) forces every integer of \(C\) to be at least \(4U-1\).

If \(3U\in C\), the stronger bound is **\(256V\le s+1\le3U+1\)**. At the separately selected shifted crest \(3^jV-1\), this gives \(j\ge7\), with \(j\ge8\) in exact depth six and \(j\ge10\) in exact depth four. The depth is \(v_2(3^jV+5)\).

## A smaller positive integer in the depth-five alternative

The minimum \(s\) is odd. Its half-neighbor is smaller and outside \(C\), so its ordinary exit is singleton. Write \(s=2^m a-1\) with \(a\) odd. Necessarily \(m\ge2\), since otherwise its next odd entry \((3s+1)/4\) would lie in \(C\) below \(s\). When \(s<4U-1\) this gives \(a<U\). At the actual crest \(Q=3^ma\), \(Q-1\in C\) while every bare smooth power of \(a\) is outside \(C\). All [smooth-arm](../escape/SMOOTH_ARMS_AT_THE_CROSSING.md) and [lower-neighbor](../escape/SHIFTED_CORE_AND_RESIDUAL_DESCENT.md) comparisons apply with this component indicator. In particular \(Q\ge24U+3\) and the exact depth is four, five, or six. Since \(s+1<4U\), the bound forces \(m\ge5\); in particular \(27\mid Q\).

In depth five write \(Q=32B-5\) with \(B\equiv1\bmod4\). The actual integer \(2B-1=(Q-11)/16\) lies in \(C\). Its length-one odd run and following halving give
\[
 Y=(3B-1)/2=(3Q-17)/64\ \in C .
\]
For \(m\le7\),
\[
 Y\le\big(3(3/2)^7(s+1)-17\big)/64<s
\]
for \(s\ge3\). This literal positive descent excludes all those launch lengths. In depth four, \(Q\ge432U+27\) by its bare cofactor, forcing \(m\ge12\) if \(s<4U-1\). In depth six, \(Q\ge64U-5\) by its [physical cofactor descent](DEPTH_SIX_POSITIVE_TRANSLATE.md), hence \(m\ge7\). The small possible \(U\le3\) in these comparisons cannot have \(s<4U-1\), since every positive integer through 11 reaches 1. This proves \(s+1=2^ma\ge128V\).

When \(3U\in C\), \(s\le3U<4U-1\), with the base \(U=1\) ruled out by the trajectory of 3. Depth six now forces \(m\ge8\), and depth four even gives \(m\ge13\). Thus \(s+1\ge256V\). Combining \(256V\le3U+1\) with the previously established separate shifted-crest floors \(3^jV\ge24U+3,64U-5,432U+27\) gives the three exponent cutoffs. The last floor requires \(27\mid3^jV\), which follows already from the first cutoff. [Previous cutoff and its hypotheses](SHIFTED_MINIMUM_AT_THE_FIRST_CROSSING.md)

The launch at \(s\) itself has all earlier negative powers in the complementary component set. To see this write \(a=3^t b\) with \(3\nmid b\), and let \(j_0\le m+t\) be the first exponent with \(3^{j_0}b-1\in C\). Here \(b-1\) is zero or lies below \(U\), so \(j_0\ge1\). The positive source \(2^{j_0}b-1\) reaches that crest in exactly \(j_0\) odd steps. It is at most \(2^m3^t b-1=s\), strictly if \(t>0\) or \(j_0<m+t\). Thus \(t=0\), \(j_0=m\), and every positive \(3^i a-1\) for \(i<m\) is outside \(C\). This is an additional supply of labeled ordinary starts at this same minimum.

At the selected depth-six crest \(R=81v=64B-5\) of the [first-exponent result](SHIFTED_MINIMUM_AT_THE_FIRST_CROSSING.md), apply the dichotomy to the component of \(R-1\). Its shifted floor equals the global \(v\). Its bare floor is at most \(B=(81v+5)/64\), since \(9B\) is in this component, so \(v\ge U/32\). Thus **either that component contains an actual integer of core less than \(B\), or \(4B-1\) is its least positive integer**. Indeed \(4B-1\) belongs to the component and the opposite inequality follows when \(U=B\). The [smaller ninth multiplier](SMALLER_BAD_NINTH_MULTIPLE.md) constructs the first outcome on two physical subfamilies. The other continuations are open. [Integer replay](check_least_negative_crest.py)
