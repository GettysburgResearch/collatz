# The first positive translate and its entire long minus-five branch

Write \(T(2n)=n\) and \(T(2n+1)=3n+2\). A good integer reaches 1. Let \(c(n)\) remove all factors of two and three from a positive integer. Suppose a bad positive integer exists, and put
\[
 u=\min_{z\ {\rm bad}}c(z),\quad v=\min_{z\ {\rm bad}}c(z+1),\quad
 w=\min_{z\ {\rm bad}}c(z-1).
\]
Only bad \(z>1\) occur. Consider the case \(w<\min(u,v)\). The three minima may be attained at different ordinary integers.

**Pointwise conclusion.** There is a first bad member of \(K_j=2\cdot3^j w+1\). Its exponent is positive. If that exponent is one, then necessarily
\[
 w\equiv-1\pmod {32},\qquad u\le (3w+1)/2,\qquad v\le (3w+1)/2 .
\]
In this remaining case \(w\) and \(3(3w+1)/2\) are good while \(27(3w+1)/2\) is bad. If \(w\equiv-1\bmod256\), then \(9(3w+1)/2\) is bad as well. Whenever \(2^{14}\mid w+1\), the same branch must also have \(w\equiv14\) or \(23\pmod {27}\). On that longer cylinder both minima in fact satisfy \(u,v\le (4w+1)/3\). Consequently the entire first-exponent-one case is excluded whenever \(2u>3w+1\), independently of every binary or ternary continuation. The condition on \(v\) already follows from \(K_1+1\). The condition on the original unshifted minimum \(u\) uses a different ordinary orbit.

A bad \(z\) attaining \(w\) has \(z=2^a3^b w+1\). At \(a=2l\), its first \(2l\) shortcut steps reach \(3^{b+l}w+1\), by lifting the alternating pilot \(1,2\). When \(b+l>0\), this is twice the immediate odd-step image of the good bare \(3^{b+l-1}w\). When \(b+l=0\), the odd part of \(w+1\) is at most \((w+1)/2<u\). At \(a=2l+1\), the same \(2l\) steps reach \(K_{b+l}\). Finally \(K_0+1=2(w+1)\) has core at most \((w+1)/2<v\), so \(K_0\) is good.

## The finite part uses the three actual minima

Assume \(K=6w+1\) is bad. If \(w\equiv1\bmod4\), then \(c(K+1)\le(3w+1)/4<w\) for \(w>1\). If \(w\equiv7\bmod16\), then \(T(K)=9w+2\) and \(c(T(K)-1)\le(9w+1)/16<w\). The case \(w=1\) gives \(K=7\), which reaches 1. The following table treats the remaining residues apart from \(-1\bmod32\). Every listed \(y\) shares the ordinary future of \(K\). The fourth column is an integer upper bound for \(c(y+e)\), and is strictly less than \(w\) in its row.

| \(w\bmod32\) | Site \(y\) | \(e\) | Bound |
|---:|---|---:|---|
| 3 | \(T^4K=(27w+7)/8\) | +1 | \((9w+5)/32\) |
| 11 | \(y=(9w+1)/4,\ T(y)=T^4K\) | −1 | \((3w-1)/32\) |
| 19 | \(T^4K=(27w+7)/8\) | −1 | \((27w-1)/32\) |
| 27 | \(T^2K=(27w+7)/2\) | 0 | \((27w+7)/32\) |
| 15 | \(T^3K=(27w+7)/4\) | +1 | \((27w+11)/32\) |

The smooth divisors used in row order are \(12,24,4,16,8\). Every positive \(y\) with such a bound is good by the appropriate actual minimum. This proves the residue exclusion with no census over ternary classes.

## One incoming edge after two signed laps

For \(W=w+1\) divisible by 32, the first six native binary decisions from \(K=6W-5\) follow two laps of the signed shortcut cycle \(-5,-7,-10\). Hence
\[
 T^6K=243W/32-5.
\]
Set \(D=3W/2-1=(3w+1)/2\). The odd input \(27D\) reaches this exact positive site in four shortcuts since \(3(27D)+1=16(243W/32-5)\). The proposed bad \(K\) therefore forces \(27D\) bad, proving \(u\le c(D)\le D\). In this residue \(D\) itself is odd and prime to three. Also \(v\le c(K+1)=D\).

Write \(W=2^h A\) with \(A\) odd and \(h\ge5\). Its base \(A<w\) makes every positive \(2^i3^k A-1\) good by \(v>w\). The input \(3D=9W/2-3\) follows the three-step pilot \(-3,-4,-2,-1\), reaching \(27W/16-1\), a good shifted state. The input \(D=T(w)\) is also good. If \(h\ge8\), then \(D\equiv-1\bmod128\). On this cylinder \(9D\) and \(27D\) meet after seven shortcuts. The signed pilots \(-9,-13,-19,-28,-14,-7,-10,-5\) and \(-27,-40,-20,-10,-5,-7,-10,-5\) end at the same point. Including the initial slopes nine and twenty-seven, both lifted slopes are \(3^6/2^7\). This forbids the intermediate \(9D\) from being good.

## Ternary restrictions during longer signed excursions

Suppose \(h\ge14\). Then the marked integer \(81(2w+1)\) is bad. Indeed write \(2w+1=2W-1\). The signed pilot \(-81\) reaches \(-5\) in 15 shortcut steps with seven odd departures, while the pilot \(-5\) completes five laps in 15 steps with ten odd departures. The initial displacements are \(162W\) and \(6W\), respectively. After 15 steps they are equal since \(162\,3^7=6\,3^{10}\). If \(w\equiv1\pmod3\), the resulting bad integer has core at most \((2w+1)/3<w\), a contradiction. Therefore \(3\mid W\).

There is now an actual positive bad odd integer
\[
 Y=(16w+1)/3=16W/3-5.
\]
It reaches \(6w+1\) in three shortcuts along one signed lap. If \(w\equiv2\bmod9\), then \(c(Y+1)\le(4w+1)/9<w\). If \(w\equiv8\bmod9\), then \(c(Y-1)\le(8w-1)/9<w\). Finally \(w\equiv5\bmod27\) gives \(c(Y)\le(16w+1)/27<w\). This leaves precisely \(14,23\bmod27\) among the unit residues passing these tests. These implications with the ordinary three minima were found by the independent native-trajectory investigation.

A second actual bare tower gives a tighter joint bound throughout this deeper branch. Set
\[
 D'=4W/3-1=(4w+1)/3 .
\]
Retaining \(3\mid W\) and \(2^{14}\mid W\), the exact ordinary paths satisfy
\[
 T^3 K=T^4(27D')=27W/4-5,\qquad T^7(9D')=T^7(27D').
\]
The four steps on the right follow the signed pilot \(-27,-40,-20,-10,-5\). At \(D'\equiv-1\bmod128\) the seven-step identity was proved above. Thus both \(9D'\) and \(27D'\) are bad. The inputs \(D'\) and \(3D'\) are good since \(D'+1=4W/3\) has the smaller core \(c(W)\) and the three-step \(-3\) pilot ends at a positive integer one less than a smooth multiple of \(c(W)\). Finally \(Y+1=4D'\), so the same two different bad orbits force \(u,v\le c(D')\le(4w+1)/3\). Both new towers \(D,D'\) have the form \(2^i3^k c(W)-1\) at the strictly smaller cofactor \(c(W)\le W/(3\cdot2^{14})\). Their first bad bare exponent is exactly two. This is a descent to a smaller base with a bounded exterior exponent. The minimum \(w\) concerns the positive shift, so it does not itself contradict either new bad bare exponent.

The even-valuation depth-five crossing can produce an actual bad \(2V+1\), hence \(w\le c(V)\). When this upper bound puts \(w<v\), the theorem applies to the least positive translate base. It does not locate the first bad exponent for an arbitrary larger base. The earlier crossing proofs treat the minimum for the negative shift and supply the physical good and bad inputs. [Depth-five crossing](SHIFTED_CORE_AND_RESIDUAL_DESCENT.md) · [Depth-six positive translate](../sibling/DEPTH_SIX_POSITIVE_TRANSLATE.md) · [Exact integer replay](check_first_positive_translate.py)
