# Permanent failures on shifted smooth ladders and their true centered thermal mass

Use the positive shortcut \(T\) and counted fusion \(\simeq\) as in the [dyadic-prefix theorem](DYADIC_PREFIX_FUSION_RAYS.md). Set
\[
       b(N)=1_{\{2N-2\not\simeq2N-1\}},\qquad N\ge2 .
\]
The labels are actual eventual decisions, allowing any finite witness clock.

**Unconditional written theorem.** For every positive cofactor \(u\), the value \(b(2^s3^t u)\) depends only on \(s+t\) for \(s,t\ge0\) with admissible arguments. The exponent sequence has infinitely many ones, yet in every interval of \(H\) exponents their proportion is \(O(1/\sqrt{\log(2+H)})\), uniformly in the cofactor and starting exponent. In particular permanent failed edges can persist across arbitrarily long genuine positive mostly rising orbit segments. The set of failed parents, in the shifted variable \(N\), is not automatic in any integer base \(2^a3^c\ge2\).

**Physical consumer conditional on a thermal hypothesis.** Suppose C's full-component raw critical law on an ordinary escape charges the signed point \(-1\), and take the genuine centered laws described in the [centered critical packet](../explorer_c/CENTERED_CRITICAL_ORDINARY_FAMILIES.md). At least \(1-2^{-p}\) of their limiting source mass consists of odd \(n\) which are right children of permanently failed edges. For each fixed \(L\) the upper probability of \(L\) successive successful upward shifts from dyadic ancestors is at most \(2^{-pL}\). The failed-source population retains the concentration \(H(n)-n\to1,\ v_2(n+1)\to\infty\). If the centered exponent drops, there are arbitrarily high such actual starts for which **a positive fraction of their first \(\log n\) shortcut steps are a consecutive all-odd segment**, every state in that segment is the right child of a permanent failure, and its defect tends uniformly to one. All these states are in the specified component. The hypothesis that a raw critical law actually charges \(-1\) remains open.

## Exact invariance and sparse exponent sets

For the pair \((4d-2,4d-1)\), two raw steps yield \((3d-1,9d-1)\) with counts \((1,2)\). For the pair \((6d-2,6d-1)\), one step yields those same states with counts \((0,1)\). Every earlier common witness extends to those dates, so \(b(2d)=b(3d)\). This proves the ladder invariance. At any admissible height \(k\) with \(b(2^{k-1}u)=1\), the states
\[
           n_j=2^{k-j}3^j u-1,\qquad 0\le j<k ,
\]
are successive genuine odd states, and \(b((n_j+1)/2)=1\) throughout.

If eventually \(b(2^k u)=0\), fix a sufficiently large \(m=2^K u-1\). Then successive good edges and doubling imply \(x_i=2^i(m+1)-1\simeq2^i m\) for every \(i\). Their scaled heights approach \(m+1\), strictly below the extended corrected height of \(m\) even on escape. The [finite-target lemma](EXTREMAL_DYADIC_FUSION_CONE.md) gives a fixed finite target set and a bounded odd count before a visit. Yet \(x_i\) starts with at least \(i\) odd departures along strictly increasing states, all tending to infinity with \(i\). This rules out eventual success at every fixed cofactor.

For the upper bound it suffices to use odd \(u\), absorbing its initial power of two into the grade otherwise. Replace \(2^k u\) by \(3^k u\). The event that the pair fails to fuse within \(l\) steps depends only on \(N\bmod 2^l\); its fraction of all such classes is \(O(l^{-1/2})\) by the finite adjacent-pair survivor estimate, applied to the even start \(2N-2\). This finite test contains every permanent failure. For \(l\ge3\), powers of three traverse a coset of size \(2^{l-2}\) modulo \(2^l\), so restriction to that coset costs at most a factor four. Full periods and one remainder give the upper bound \(O(l^{-1/2}+2^l/H)\). Take \(l=\lfloor(\log_2H)/2\rfloor\) for large \(H\). The finite survivor input is recorded in [Weaver 124/v1, §2](https://rstation.ai/problems/collatz/papers/124/v1). Related fixed-cofactor Mersenne reductions already exploit rotation through binary cylinders. Here the positive lower assertion concerns *infinitely many permanent failures*.

If \(b\) were automatic in base \(B=2^a3^c\), reading the digit string for \(uB^k\) would produce an ultimately periodic sequence, since only zero digits are appended. Applying this also to the finitely many \(3^j u\) for \(0\le j<a+c\) shows that each progression of total grade modulo \(a+c\) is ultimately periodic. Its ones must eventually stop by the zero upper density already proved, contradicting infinite support. This argument does not assume that every ordinary orbit reaches the standard cycle.

## The centered weight sees the failed child itself

Write \(D(n)=H(n)-(n+1)>0\), \(\widetilde L(n)=\log(H(n)/(n+1))\) on the fixed escaping component. For **any** nonnegative function \(G\), give each such source weight
\[
                        W(n)=(n+1)^{-p}G(\widetilde L(n)).
\]
This includes each centered Gibbs or Patterson law under consideration. Whenever \(n=2m+1\simeq2m\), the parent \(m\) is in the same component, \(H(n)=2H(m)\), and \(n+1=2(m+1)\). Hence \(W(n)=2^{-p}W(m)\). Removing the last appended bit is injective, so the total normalized weight on good odd children is at most \(2^{-p}\). Repeating the injection gives \(2^{-pL}\) for \(L\) consecutive good suffix edges. The centered theorem gives odd probability tending to one, proving the claimed lower bound on the mass of actual failed children. Intersecting with the concentrating events preserves that lower bound.

In the exponent-drop case fix \(0<\rho<\gamma\). Take failed children of unbounded size with \(D(n)\le n^{-\rho}\), possible by the same concentration. Write \(n+1=2^k u\) with \(u\) odd. The centered defect recurrence gives \(k\ge\rho\log n/\log(3/2)\). For the \(n_j\) above,
\[
         D(n_j)=(3/2)^jD(n),\qquad
         0\le j\le \left\lfloor\frac{\rho\log n}{2\log(3/2)}\right\rfloor .
\]
Every displayed defect is at most \(n^{-\rho/2}\), and every parent edge fails by the exact ladder invariance. When \(\gamma=0\) one still obtains arbitrarily long such segments with uniformly vanishing \(D\), by keeping the shorter of half the binary rise length and half the logarithmic defect depth.

The exponent-density bound is compatible with the thermal conclusion: a centered weight can concentrate on a thin set of grade levels. A failed counted edge can also have endpoints in the same ordinary component. Neither phenomenon supplies a contradiction.

[Lean kernel](MersenneBreaks.lean) checks the two exact traces and the unrestricted equivalence, extending early witnesses before cancelling the shared odd count. It imports the previously checked [raw trace](DyadicPrefixRays.lean). Four named arithmetic roots compile and import locally with Lean 4.36.0 and Std. The exponent-density and thermal conclusions remain written proofs. [Local receipt](../../../reports/astra-open-horizon-20261129/explorer_a/mersenne-breaks-lean.txt)
