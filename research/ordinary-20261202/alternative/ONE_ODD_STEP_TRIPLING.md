# Tripling the first odd predecessor layer of 1

**PROPOSED written theorem.** For the positive shortcut map \(T(2a)=a\), \(T(2a+1)=3a+2\), tripling every odd integer whose first visit to 1 uses exactly one odd departure is equivalent to convergence of all Mersenne numbers. This is a subproblem of forward tripling of the entire basin. On an explicit infinite subfamily, the known convergent source reaches 1 before its triple finishes rising. Throughout this entire interval even an arbitrary smaller integer requires an unbounded *surplus of odd departures* to reach any site on the triple's path. There is no bound on the smaller integer's even departures.

## The first layer

The odd inputs in the first layer are exactly \(n_e=(2^e-1)/3\) for even \(e\ge4\). Indeed \(3n+1\) must be a power of two, and reducing modulo three makes its exponent even. The exceptional \(e=2\) gives 1, whose first arrival is time zero. The complete first-hit path from \(n_e\) takes \(e\) shortcut clocks. Its first step reaches \(2^{e-1}\); all remaining steps halve. Its triple is \(Y_e=2^e-1\), whose first \(e\) inputs are odd and which reaches \(3^e-1\) at clock \(e\).

For odd \(r\), \(3^r-1=2b\) with \(b\) odd. Two shortcuts from \(3^r-1\) reach \((3^{r+1}-1)/4\), as do two halvings from \(3^{r+1}-1\). Hence \(Y_r\) and \(Y_{r+1}\) share an ordinary future. Proving convergence of all the even-exponent triples gives convergence of all Mersenne numbers, with \(Y_1=1,Y_2=3\) direct. The reverse implication follows from the displayed triples. The even-exponent merger and this example of a converging cofactor were previously recorded in the [sibling theorem](../sibling/MERSENNE_SIBLINGS.md) and [paired-descent obstruction](../escape/PAIRED_DESCENT_OBSTRUCTION.md). The [earlier three-step reduction](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/RANK_THREE_MERSENNE.md) concerns the more restrictive comparison of \(x\equiv1\bmod16\) with \(2x-1\), which is different from unrestricted tripling.

## All smaller competitors during the complete successful itinerary

More generally fix a positive odd multiple of three \(Y\), put \(h=v_3(Y)\), and take \(0\le i\le v_2(Y+1)\). If an ordinary positive \(m<Y\) reaches \(T^i(Y)\) after \(j\) steps using \(b\) odd departures, then
\[
                         b>i+h.
\]

Use reverse letters \(E(x)=2x\) and \(O(x)=(2x-1)/3\), the latter when integral and odd. For \(j<i\), the smaller of the two real inverse maps on positive integers is \(O\). Monotonicity gives \(m\ge T^{i-j}(Y)>Y\). Consider \(j\ge i\). Follow the first \(i\) reverse letters from the target, also starting at \(-1\). The two starting values differ by \(3^i(Y+1)/2^i\), an integer multiple of \(3^i\). Each odd inverse can consume one factor of three. Consequently the signed track is integral through these \(i\) steps. If they use \(a\) doublings, the signed endpoint is \(-d\) with \(1\le d\le2^a\): each doubling doubles its magnitude and an odd inverse on negative integers never increases the magnitude. The physical endpoint is
\[
                         3^a(Y+1)-d.
\]
The virtual endpoint obtained by replacing \(Y\) by zero here is \(V=3^a-d\ge0\). Its difference from the physical endpoint is \(3^aY\). If \(b\le i+h\), the remaining word has at most \(b-(i-a)\le h+a\) odd inverses. Therefore every remaining inverse is legal also from \(V\). Nonnegative integers stay nonnegative under a legal reverse letter, including at zero, which admits doubling alone.

Let \(F(x)\) be the real affine function using the same forward ascent and entire reverse word from \(x\). We have just shown \(F(0)\ge0\). Moreover \(F(-1)\le-1\), as every initial odd forward step fixes \(-1\) and each real inverse preserves \(({-}\infty,-1]\). Thus its slope \(F(0)-F(-1)\) is at least one. The proposed source satisfies \(m=F(Y)\ge Y\), as required. This proof changes the positive comparison center of the [all-ascent ternary-ring argument](../sibling/OPTIMAL_ANCESTORS_THROUGH_THE_FULL_ASCENT.md) from 1 to 0. The [ninth-multiple neighborhood](../cycles/NINTH_MULTIPLE_LOCAL_BARRIER.md) separately protects smooth cores at fixed valuation two with both raw clocks bounded. No claim about arbitrary smooth cores is made here.

For \(Y_e=3n_e\), \(v_3(Y_e)=1+v_3(e)\). This follows from \(2^e-1=4^{e/2}-1\) and lifting the exponent at three. Choosing \(e=2\cdot3^r\), \(r\ge1\), makes the required surplus exceed \(r+1\) throughout the whole \(e\)-step successful proof for \(n_e\). In particular it applies to a competitor below \(n_e\) and to a smaller multiple of three below \(3n_e\), the two source orders used at a least tripling disagreement.

The odd budget matters. At \(e=20\) the ordinary source 459759 is below \(Y_{20}=1048575\) and reaches \(T(Y_{20})=1572863\) in 15 odd departures and 22 total clocks. Thus unrestricted protection even up to the first step is false in this family. After the initial ascent the smaller Mersenne sibling always exists at even exponents. Neither fact decides the convergence of the triple for every \(e\).
