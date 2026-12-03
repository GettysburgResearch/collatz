# A tripling tower within six percent of the least positive-translate base

Retain the hypothesis of the signed-ancestor enclosure. Let \(K=6w+1\) be bad, write \(W=w+1\), and suppose \(w\equiv23\pmod{243}\). For \(h=v_2(W)\ge29\), put
\[
 U=(256W-69)/243=(256w+187)/243.
\]
Then \(3^{13}U\) and \(3^{14}U\) are both bad, and hence \(u\le c(U)\le(256w+187)/243\). This is a pointwise upper bound on the original, unshifted minimum.

Indeed, the two signed controls \(-23\cdot3^9\) and \(-23\cdot3^{10}\) first reach \(-5\) in 37 shortcuts with 13 and 12 odd starts respectively. The native control completes ten laps in 30 shortcuts. The corresponding positive states satisfy
\[
 T^{37}(3^{13}U)=T^{37}(3^{14}U)=T^{30}K
                   =6(9/8)^{10}W-5 .
\]
Integrality, the indicated parity words, and positivity follow from the assumptions on \(W\).

**Nearby powers.** At \(h\ge109\), the ordinary site \(3^{12}U\) is good. More specifically \(T^{117}(3^{12}U)=2^{-109}3^{70}W-1\), whose upper neighbor has the smaller cofactor \(c(W)<w\). This gives an actual good term followed immediately by two bad terms of the same positive tripling tower.

For \(w\equiv23\pmod{3^{15}}\) and \(h\ge288\), the first bad bare exponent at \(U\) is either **4 or 13**. This alternative uses an additional common-future argument in the signed cycle at \(-17\). In the first case the actual \(64W-17=T^2(81U)\) is bad. In the second, the first thirteen terms of the tower, through exponent 12 inclusive, are good.

Here are the full checks. The initial signed controls at \(3^jU\) are the odd-denominator rationals \(-23\cdot3^{j-4}\). For \(j=0,1,2,3,5,6,12\) their first hitting data \((\text{endpoint},\text{steps},\text{odd inputs})\) are
\[
 (1,7,4),(0,4,3),(-1,4,2),(-1,6,2),(-1,14,5),(-1,14,4),(-1,117,63).
\]
An endpoint \(s\in\{-1,0,1\}\) after \(t\) steps with \(o\) odd inputs lifts to \(2^{8-t}3^{j-5+o}W+s\). The smooth term there is an integer with cofactor \(c(W)\). This pays each site using the relevant original minimum.

For \(j=10,11\), the two controls first reach \(-17\) after 59 steps with odd counts 31,30. The signed cycle through \(-17\) takes 11 steps and seven odd inputs per lap. At \(h\ge51\) the true ordinary lifts satisfy
\[
 T^{59}(3^{10}U)=T^{59}(3^{11}U)=T^{55}(48W-17).
\]
The source on the right is good since its lower neighbor \(48W-18\) has core at most \((8W-3)/27<w\) on the specified ternary cylinder.

For \(j=7,8,9\) the signed controls first reach \(-17\) after 21 steps, with odd counts 10, 9, 8. Let \(M=73649\cdot3^{37}-1\) and \(y=2^{22}3^{36}W-M\). The signed control \(-M\) first reaches \(-17\) in 310 shortcuts with 151 odd starts. At the advertised height,
\[
 T^{310}y=T^{296}(3^7U)=T^{296}(3^8U)=T^{296}(3^9U).
\]
This compares the first arrival on the left with the 21-step arrival followed by 25 signed laps on the right. Since \(w\equiv23\bmod3^{15}\), the positive lower neighbor \(y-1=3^{36}(2^{22}W-220947)\) has cofactor at most \((2^{22}W-220947)/3^{15}<w\). These three powers are therefore good. Together with the earlier signed traces, this leaves exactly the stated two candidates for the first bad exponent.

The checker replays each signed trace and compares the true positive lifts at every stated height threshold. The surviving fourth power has a different signed future from the thirteenth and fourteenth powers, so the latter common-future identity does not assign its color.
