# A smaller ordinary visitor after a growing first-crossing delay

Write \(T(2m)=m\) and \(T(2m+1)=3m+2\). Let \(p_i(z)\) count odd inputs strictly before date \(i\) on the trajectory of a positive integer \(z\). An incoming visitor can use any number of even steps and arrive at a different time and odd count from the original path.

**One more native shortcut can remove an arbitrarily large cost.** Let \(E\ge2\), and choose any integer
\[
 k\equiv323\pmod {512},\qquad k\equiv1\pmod{3^{E-1}},\qquad k\ge48+3E.
\]
Set \(x=2^k-1,\ n=2x+1=3q\). For every \(z<x\) with \(z>0\), reaching **any** site through native date \(k+10\) requires more than \(E\) extra odd departures, even with an unrestricted incoming clock and an unrestricted incoming peak. At the very next native date \(k+11\), the ordinary start \(2^{k-2}-1<q\) reaches the new site with **zero** extra odd departures. Its incoming clock is \(k+9\). The trajectory from \(x\) remains above \(2n\) from the first post-rise entry through this visit. This excludes the indicated candidates from PR205's least-disagreement alternative. It does not require the smaller source to descend during the comparison.

**Growing-delay theorem.** Fix a positive \(u\equiv1\) or \(11\pmod{12}\). Given integers \(H\ge5\) and \(E\ge2\), one can construct a full arithmetic progression of exponents \(k\). For every sufficiently large member put
\[
 x=2^ku-1,\qquad n=2x+1,\qquad q=n/3,\qquad w=(x-1)/2 .
\]
The following hold simultaneously.

1. The positive odd multiple \(n\) shares a future with \(x\), and \(q\equiv1\pmod {12}\). The trajectory from \(x\) has the recentered first crossing of PR205. Its first new odd-run entry \(y=(3^ku-1)/2\) exceeds \(2n\).
2. For **every** \(0<z<x\), every incoming clock \(L\), and every native clock \(0\le i\le k+H\), an equality \(T^Lz=T^ix\) requires \(p_L(z)>p_i(x)+E\).
3. By native date \(k+H+O(H)\), the explicit ordinary start \(w<q\) meets \(x\) with exactly the same total number of odd steps on both arms. Every native state from the first crossing through this meeting exceeds \(2n\). Consequently \(q\) cannot be a least tripling disagreement. This conclusion needs no information about the subsequent orbit from \(w\).

One may take \(E=H\) and choose members with \(H\) of order \(\log k\) as \(H\to\infty\). Both the early excess required from **every** smaller start and the post-crossing delay for the equal-count visitor then grow at least logarithmically in the initial run length. The lower bound permits an arbitrary peak on the incoming path. An earlier visitor could still use more than \(E\) additional odd steps. [PR205 recentered alternative](https://github.com/GettysburgResearch/collatz/blob/32d722c5d5597846da5dad842c8ea15742abc176/research/astra-fixed-target-closure-20261124/ordinary/README.md)

## The two possible crests

Let \(R=3^ku\), suppose \(2^H\mid R+5\), and assume \(k\ge18+3E\). The native path at clock \(k\) is \(R-1\). The next \(H\) parities are those of \(-6,-3,-4,-2,-1,-1,\ldots\), so exactly three departures are even, with \(p=H-3\) odd. Every positive visitor \(z\le x\) reaching the native site at \(k+H\) with at most \(k+p+E\) odds must pass through either \(R-1\) or \(3R-1\) exactly \(H\) incoming clocks before arrival. Its incoming odd budget through the selected crest is \(k+E\) or \(k+1+E\), respectively.

These cut and two-crest statements follow from the physical localization and signed trace of Lean Assurance Lab, §§2,5–6. We give the details for growing \(H\). [Which smaller sources can visit a long Collatz rise?](https://rstation.ai/problems/collatz/papers/230/v1)

In shifted coordinates \(X=x+1\), a word \(V\) of length \(j\) and odd count \(a\) sends \(X\) to \((3^a X+B(V))/2^j\). Appending an odd multiplies \(B\) by three, and appending an even adds \(2^j\). For \(j\ge1\), \(0\le B(V)\le3^{j-1}\) by induction. Put \(P=k+p\), and let \(d,r\) be the visitor's odd and even counts. Each even departure from a positive integer multiplies the shifted value by at most \(2/3\), and each odd multiplies it by \(3/2\). The terminal shifted value is at least \(3^P u/2^H\), while \(z+1\le 2^ku\). Thus
\[
 d-r\ge P-3\lambda,\qquad r\le E+3\lambda,\qquad \lambda=\log_{3/2}2<7/4 .
\]
In particular there are at least \(H\) incoming clocks. Cut the last \(H\) letters \(V\) of the visitor, of odd count \(a\), and write \(W\) for the native suffix. The shifted value at the cut is \(3^{P-a}u+c\), where \(c=(B(W)-B(V))/3^a\) is an integer of absolute value less than \(3^{H-a}\). Reverse the remaining prefix starting instead at \(c\), until reaching \(\min(d,P)\) total inverse odds including the suffix. The difference from the physical value supplies every required factor of three, so all virtual values are integral. A nonzero integer stays nonzero, each even inverse at most triples its magnitude, and each odd inverse multiplies it by \(2/3\). If \(c\ne0\), this gives
\[
 \min(d,P)-a < (1+\lambda)r .
\]
Indeed the bound on \(|c|\) accounts for the \(H-a\) evens already in the cut suffix. If \(d\le P\), add \(P-d\le3\lambda-r\) and use \(r\le3\lambda\). Then \(P-a<3(\lambda+\lambda^2)<15\). If \(d>P\), the right side is at most \((1+\lambda)(E+3\lambda)<3E+15\). Both contradict \(P-a\ge k-3\). Thus \(c=0\), and the visitor passes through \(C_j=3^{k+j}u-1\) with \(j=p-a\).

For \(j=-b<0\) the suffix needs \(b\) more odd steps than the native. Only \(1\le b\le3\) are possible, since the native has just three evens. For the first \(H\) decisions the lower crest has signed representative \(-5/3^b-1\). In the first four clocks the respective odd counts for \(b=1,2,3\) are \(1,2,0\), against one native odd. At clock four each still needs at least one further relative odd departure, and all remaining native steps are odd. For \(j\ge0\), evaluate the two suffix words at \(R=-5\). Their terminal values agree identically because \(B(V)=B(W)\) and \(a+j=p\). The alternative word therefore brings \(-5\cdot3^j-1\) to \(-1\) with \(3+j\) even inputs. On reversing from \(-1\) all magnitudes stay at least one. An even inverse doubles the magnitude, and an odd inverse cannot increase it. Hence \(5\cdot3^j+1\le2^{3+j}\), forcing \(j=0\) or 1. At \(j=1\) the representative is \(-16\) and its first four steps are even. [Signed lower-crest computation](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/MERSENNE_EXPONENT_DESCENT.md)

## Two positive reference sources remove both crests

Suppose \(X_b=2^b u-1>A\ge1\) and \(3^E\mid X_b-A\). If a positive \(z\) reaches \(3^bu-1\) using \(d\le b+E\) odd steps at any clock \(L\), then
\[
                 z\ge 1+\frac{2(X_b-A)}{A+1}.                     \tag{1}
\]
For \(L\le b\) the smallest real inverse at a site \(t\ge1\) is \((2t-1)/3\). The all-odd lower bound through \(L\) steps remains at least \(X_b\).

For \(L>b\), reverse the same word from the virtual target \((3/2)^b(A+1)-1\). Through the first \(b\) inverse steps its values are at least \(A\), by that same all-odd lower bound. After \(b\) steps and at every later prefix, the difference from the physical value is an integer. At length \(\ell\ge b\) with \(d_\ell\) odd inverses the difference equals \(2^{\ell-b}3^{b-d_\ell}(X_b-A)\), proving integrality from the hypotheses. The positive virtual integer at step \(b\) remains positive because an integral inverse of a positive integer is positive. Its final value is at least one. A second virtual source \(-1\) yields the target \(-1\) after the initial \(b\) prescribed odd steps. Every reverse branch from there stays at most \(-1\). The two virtual outputs differ by \(\alpha(A+1)\) with \(\alpha=2^{L-b}3^{b-d}\), so \(\alpha(A+1)\ge2\). The physical output exceeds its positive virtual counterpart by \(\alpha(X_b-A)\), proving (1).

Impose \(3^E\mid x-1\). At the first crest take \(b=k,A=1\), giving \(z\ge x\). At the larger crest take \(b=k+1,A=3\), since \(2x+1-3=2(x-1)\). Formula (1) again gives \(z\ge x\). Appending the native suffix preserves the difference in odd counts, so the result holds at every earlier native clock. The positive reference \(1\) on a single Mersenne rise appears in [the counted-sibling manuscript](../sibling/COUNTED_MERSENNE_POWER_LIFTS.md). Both positive references enter the estimate at this growing post-crossing deadline. Paper 230 supplies arbitrary-clock localization, its two signed shifts, and an obstruction when the initial source itself is highly divisible by three. Here high ternary divisibility is imposed on \(x-1\).

## The first zero-surplus visitor at the exact eleventh site

The preceding localization applies to *any* post-crest suffix \(W\) of length \(J\), with \(p\) odd and \(r_0=J-p\) even departures when \(k\ge 6r_0+3E\) and \(r_0>0\). Replace the three native even steps in the cut proof above by \(r_0\). A nonzero cut intercept gives \(P-a<(\lambda+\lambda^2)r_0<5r_0\) if \(d\le P\), or \(P-a<(1+\lambda)(E+\lambda r_0)<3E+5r_0\) otherwise, contrary to \(P-a\ge k-r_0\).

Among words \(V\) with \(B(V)=B(W)\), take the possible shifts \(j=p-a\), where \(a\) is the odd count of \(V\). There are two outcomes at a source with \(3^E\mid x-1\).

* Any \(j<0\) gives a strictly smaller actual visitor \(2^{k+j}u-1\) at zero surplus: it rises to \(3^{k+j}u-1\) and follows \(V\). Here \(k+j\ge k-r_0>0\). The word is physical because \(2^J\mid 3^a(3^{k+j}u)+B(V)\) fixes its initial shifted input modulo \(2^J\). To verify that criterion, reduce modulo two to get the required first parity, apply the indicated shortcut, and repeat.
* If all shifts are nonnegative, no \(z<x\) can visit within surplus \(E\). At **every** allowed crest take \(b=k+j,\ A=2^{j+1}-1\) in (1). The difference \(X_b-A=2^j(x-1)\) is divisible by \(3^E\). The conclusion of (1) is exactly \(z\ge x\), independently of the shift size.

For \(u=1,\ k\equiv323\pmod{512}\), the first eleven decisions from \(3^k-1\) are the same on the entire class, by the order of three modulo \(2^{11}\). At the tenth and eleventh sites the complete offset check gives

| Post-crest date | Native odd count | Native shifted offset | All possible shifts \(p-a\) |
|---|---:|---:|---|
| 10 | 2 | 1037 | \(0,1\) |
| 11 | 3 | 3111 | \(-2,-1,0,1\) |

The offsets of all \(2^{11}\) words are obtained by appending the two letters as above. At date 10 only nonnegative shifts occur, so that site and all earlier native sites have the stated cost. At date 11 take the shift \(-2\). Since \(2^{k-1}\equiv1\pmod{3^E}\) when \(k\equiv1\pmod{2\cdot3^{E-1}}\), the positive reference condition holds. The two congruences in the statement imply this parity condition and are compatible for every \(E\). Also \(q\equiv1\pmod{12}\). For \(k\ge48\), \(3^k-1>2^{11}(2n)\), so the incoming visitor meets while the post-crossing native arm stays above the ceiling.

Earlier fixed-word examples on full progressions already have a bounded-surplus exclusion up to the preceding clock and small visitors at the next clock. The present source family has one fixed odd cofactor while its entire initial rise grows without bound. [Paper 229, §4](https://rstation.ai/problems/collatz/papers/229/v1)

The same sharp change occurs at a later finite site on every growing-delay progression above. Take the first \(J\le H+L\) where the compiler's native offset admits a negative shift. The equality with the adjacent crest supplied at \(H+L\) ensures such a \(J\) exists, and the signed trace excludes one through \(H\). Choose the exponent sufficiently large for \(k\ge6(H+L)+3E\). The cut argument at \(J-1\) then excludes every smaller visitor at surplus \(E\), and the negative shift at \(J\) supplies one at zero surplus. The word and the first such \(J\) depend only on the selected binary prefix. Paper 230, §7, previously used first negative shifts to date a zero-surplus visitor on a particular progression and bounded the surplus allowed at an earlier exit. The two positive references above extend the exclusion to the site immediately before the visit for every \(E\) on the same refinements.

## The other possible cofactor classes

The remaining eligible fixed cofactors are \(u\equiv13,23\pmod{24}\). Choose the center \(R=-1\) in place of \(-5\), imposing \(R+1=2^H B\) with \(B\) odd. Now the native crest has representative \(-2,-1,-1,\ldots\), so it uses only one even tick. A lower crest would have to gain exactly one odd tick, necessarily at the first step, where its representative \(-4/3\) is also even. Every allowed shift is therefore nonnegative. The cut and the positive reference for every such shift exclude every smaller visitor through date \(k+H\) within surplus \(E\).

At the common crest date of \(x\) and \(x-1=2w\), the two actual values are \(R-1\) and \(R/3-1\). The second signed representative follows \(-4/3,-2/3,-1/3,0\), with one odd step in three clocks. Completing all \(H\) clocks gives actual states \(3^{H-1}B-1\) and \(B\), with effective odd-count difference \(H-1\). The same mixed-step compiler used for the first center supplies an odd class \(B_0\bmod2^L\), \(L=O(H)\), that makes these two states and their total odd counts equal. Choose the exponent by
\[
       3^ku\equiv 2^H B_0-1\pmod{2^{H+L}} .
\]
The right-hand side divided by \(u\) lies in the subgroup \(1,3\pmod8\) generated by three. The resulting exponent is odd for \(u\equiv13\pmod{24}\) and even for \(u\equiv23\pmod{24}\).

These two centers cover exactly the eligible cofactor classes. Indeed \(3\mid x-1\) forces \(k\) odd when \(u\equiv1\pmod3\) and even when \(u\equiv2\pmod3\). The singleton requirement \(3^ku\equiv3\pmod4\) then forces \(u\equiv1,11\pmod{12}\).

## Actual recovery on the same exponents

For \(u\equiv1,11\pmod{24}\), the [forced recovery after an exact delay](../sibling/FORCING_AFTER_DELAY.md) gives one constructive class \(k\bmod 2^B\), \(B=O(H)\), on which \(v_2(3^ku+5)=H\). At native date \(k+H+L\), \(L=O(H)\), \(x\) and \(x-1=2w\) meet at equal odd counts. Thus \(w\) also visits with that count and one fewer clock. Independently \(3^E\mid x-1\) requires \(2^{k-1}u\equiv1\pmod{3^E}\). The powers of two generate all units here, with period \(2\cdot3^{E-1}\). For either center the two conditions require odd \(k\) for \(u\equiv1\pmod{12}\) and even \(k\) for \(u\equiv11\pmod{12}\). The Chinese remainder theorem supplies the claimed exponent progression, of period \(2^B3^{E-1}\).

For \(k\ge3\), \(x\equiv3\pmod4\), while \(x\equiv1\pmod9\). Thus \(q\equiv1\pmod{12}\). The original \(n=2^{k+1}u-1\) has nonsingleton exit since \(3R\equiv1\pmod4\). The source \(x\) has singleton exit since \(R\equiv3\pmod4\), and these two ordinary paths merge. Taking \(k\) sufficiently large ensures \(2^{-(H+L)}(3^ku-1)>2n\). Since every positive shortcut is at least a halving, every state from the crest through the merger stays above \(2n\). The source \(w=(x-1)/2<q\) contradicts least disagreement on these actual starts. For \(E=H\), choose \(k\) between one and two full periods. Then \(\log k\) is bounded above and below by absolute positive multiples of \(H\), and the height inequality eventually holds.

The result excludes the indicated parameter classes by actual smaller visitors. The remaining exponents can still support the unresolved least-disagreement alternative. [Exact integer checks](check_delayed_crossing_visitor.py)
