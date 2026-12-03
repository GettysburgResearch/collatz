# Physical cofactor descent in the exact depth-six crossing

Let \(u\) be the least two-and-three-free core of a bad positive integer, where bad means that the ordinary shortcut orbit misses 1. Suppose a singleton launch with cofactor below \(u\) has the surviving exact depth-six crest \(R=64B-5\). Thus \(B\equiv3\pmod4\), \(9\mid R\), the positive integer \(R-1\) is bad and every integral bare level of the smooth cofactor underlying \(R\) is good. The earlier crossing comparison gives \(B\) good and \(4B-1,9B-1,27B-1\) bad. These labels follow also from the six-step table and the lower-neighbor transfer in the sources. [Smooth arms](../escape/SMOOTH_ARMS_AT_THE_CROSSING.md) · [Residual descent](../escape/SHIFTED_CORE_AND_RESIDUAL_DESCENT.md)

At **every** such crest,
\[
                    B\ge u,\qquad R\ge64u-5 .
\]
Indeed \(z=(9B-1)/2\) is odd and bad. Its two possible physical exits join it either to \(9B\) or to \(3(3B-1)/4\). These have cores at most \(B\) and \((3B-1)/4\), respectively. In particular \(B\le4u/3\) forces \(9B\) bad. This improves the bound \(R\ge24u+3\) from the common first residual. The lower alternative gives the sharper \(u\le\operatorname{core}(3B-1)\), retaining the full valuation of the integer \(3B-1\).

If \(B\equiv7\pmod8\), then \(27B\) is bad as well. For every \(B=8t+7\) a direct positive merger is
\[
             T^3(27B)=T^5(4B-1)=81t+71 .
\]
If \(B\equiv-1\pmod{32}\), a second merger gives \(9B\) bad even without the upper size condition. Starting from the signed pilots \(-9\) and \(-5\), their respective first five and seven steps have three and five odd inputs, and both reach \(-7\). For \(B=32t+31\) the actual inputs \(9B\) and \(4B-1\) lift these paths. The displacements at the end agree since \(9\cdot3^3/2^5=4\cdot3^5/2^7\). [Positive replay](check_depth_six_translate.py)

## A smaller base with a bad positive translate

If \(27\mid R\), write
\[
       D=\frac{R/27-1}{32}=\frac{2B-1}{27}.
\]
It is a positive odd integer congruent to seven modulo eight. Its integrality follows from \(R=32(2B-1)+27\), and its residue uses \(B\equiv3\bmod4\). At this particular base,
\[
                  54D+1=4B-1 \text{ is bad},\qquad
                  9D\text{ is good}.
\]
Indeed \(T(9D)=(27D+1)/2=B\). Thus \(\operatorname{core}(D)\) occurs as the core of \(x-1\) for an actual bad \(x\).

For the [selected shifted minimum](../escape/SHIFTED_CORE_AND_RESIDUAL_DESCENT.md), write \(v=\min_{x\ \mathrm{bad}}\operatorname{core}(x+1)<u\), and \(R=3^jv\) at the first bad negative translate. Since \(4B-1\) is bad, also \(v\le B\). At this selection depth six requires \(j\ge4\): for \(j\le3\), \((3^j v+5)/64<v\) already for \(v\ge1\). For **each** \(j=4,5,6\), the displayed \(D=(3^jv-27)/864\) satisfies \(0<D<v<u\). Consequently all the positive integral numbers
\[
              2^a3^b D,\qquad 2^a3^bD-1\quad(a,b\ge0)
\]
are good, yet \(2\cdot3^3D+1\) is bad. This is a strict descent in the base with a specified ordinary bad translate and two full families of known good values. At \(j=4\), the three earlier positive translates \(2D+1,6D+1,18D+1\) are also good. Indeed every odd bad integer \(x\) has \(x+1\ge2v\); for \(D=(3v-1)/32\) all three odd integers are below \(2v-1\). Also \(B=(81v+5)/64<4v/3\) once \(v\ge2\), and \(v=1\) does not give integral \(B\). Thus \(9B\) is bad on this entire first possible exponent. If additionally \(B\equiv7\bmod8\), then \(B,3B\) are good and \(9B,27B\) are bad. The ordinary nonsingleton exit of \(3B\equiv5\bmod8\) joins \((3B-1)/2\), and \(3B-1\) joins \(B-1\) since \(B\equiv3\bmod4\). The even \(B-1\) has core less than \(u\).

## A growing exclusion inside depth six

Set \(e=v_2(D+1)\) and \(C=(D+1)/2^e\). Whenever \(e\ge11\), the actual bad source \(54D+1=2^{e+1}27C-53\) reaches
\[
                       3^{e-4} C-1
\]
after \(e+1\) ordinary steps. The signed pilot follows
\[
  -53,-79,-118,-59,-88,-44,-22,-11,-16,-8,-4,-2,-1
\]
with four odd inputs through its arrival and then stays at \(-1\). The input displacement is divisible by \(2^{e+1}\); the total odd count through that date is \(e-7\). The resulting endpoint gives \(\operatorname{core}(C)\ge v\). Since \(R+837=864(D+1)\), every such selected parameter obeys
\[
                        R+837\ge864\,2^e v .
\]
In particular **no** \(j\in\{4,5,6\}\) can survive the entire class \(D\equiv-1\bmod{2048}\), since there \(C<D<v\). The other dyadic continuations of these exponents remain open. The endpoint and every merger asserted above concern positive ordinary integers. [Exact replay](check_depth_six_translate.py)
