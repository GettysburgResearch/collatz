# A ternary anchor survives every single direct reverse floor

Retain the least ordinary bare, negative-shift, and positive-shift core minima \(u,v,w\), with \(w<\min(u,v)\), and suppose \(K=6w+1\) is bad. For \(2^{14}\mid w+1\), the known residual requires \(w=14,23\bmod27\). On either residue the global numerical minimum is \(s=(16w+1)/3\). We consider the rational ternary anchor \(w_3=1/2\), which belongs to the first residue. [The identified ordinary minimum](FIRST_POSITIVE_TRANSLATE.md)

**Claim.** No fixed direct reverse word from \(K\), on a ternary cylinder containing \(w_3=1/2\) and all sufficiently deep binary lifts near \(-1\), supplies an affine witness \(y<s\) or an elementary smooth-divisor bound \(c(y+e)<w\), for any \(e\in\{-1,0,1\}\). For the bare and upper-neighbor floors the weaker bound \(c(y+e)\le w\) would suffice and is also excluded. This includes affine formulas with rational signed intercepts. The numerical and positive-shift equality cases exactly recover already marked sites. The claim concerns a fixed single direct word and uniform smooth factors. Reversing from a later true forward landing or subdividing among adaptive words is a different test.

Use a compressed odd predecessor \(x\longmapsto(2^k x-1)/3\), \(k\ge1\). Start with an odd source \(y\), allowing also the empty word. Let \(t\) be the sum of exponents and \(r\) their number. Then
\[
 y=(2^t K-B)/3^r,\qquad B\ge0,
\]
where \(B>0\) if \(r>0\). Suppose the word is admissible on the chosen ternary cylinder. At \(w_3=1/2\), the formal terminal is \(K_0=4\). The successive reversed sites are genuine positive integers: divisibility through the ternary cylinder gives integer numerators divisible by three at each stage, and every successful predecessor starting from a positive integer remains positive. Thus \(y_0=(2^t4-B)/3^r\) is an ordinary ancestor of 4. The standard cycle \(1,2\) does not visit 4, so \(y_0\ge3\). The same formulas evaluated at the binary center \(w=-1\), whose \(K_*=-5\), give a dyadically integral signed rational \(y_*\). Their difference is
\[
 y_0-y_* =9\,2^t/3^r .
\]

Let \(3^k\) be any ternary factor guaranteed for \(y+e\) throughout the chosen cylinder, and let \(d=v_2(y_*+e)\). All finite binary divisors valid on every sufficiently deep lift have exponent at most \(d\), allowing \(d=\infty\). If \(d\le t\), both \(2^d\) and \(3^k\) divide \(y_0+e\). Therefore the slope in \(w\) of the proposed upper bound after division satisfies
\[
 \frac{6\,2^t}{3^r 2^d3^k}
 \ \ge\ \frac{3y_0}{2(y_0+e)}
 \ \ge\ \frac{3y_0}{2(y_0+1)}>1 .
\]
If \(d>t\), the difference formula implies \(2^t\mid y_0+e\). For \(r\ge2\), we have \(t\ge2\) and \(0<y_0+e<4\,2^t/9+1<2^t\), a contradiction. If \(r=1\), the unique gap \(t\) has to be positive and even by ternary admissibility at 4. Now \(y_*=(-5\cdot2^t-1)/3\). The only case with \(d>t\) is \(t=2,e=-1\). This gives \(y=8w+1\) and \(c(y-1)=w\). At the empty word \(y=K\), the lower neighbor gives the same tie \(c(K-1)=w\); the upper neighbor has normalized slope at least \(3/2\). The bare state has slope at least six. Allowing an initial even multiplier on \(y\) gives the same bare core. Its shifted neighbors have dyadic valuation zero, and the preceding \(d\le t\) bound applies to the extended reverse word. An initial even multiplier cannot improve a proposed numerical descent.

Finally \(6\,2^t/3^r\ge(3/2)y_0\). If \(y_0\ge4\), this slope already exceeds \(16/3\). The remaining value \(y_0=3\) follows the unique route \(3,5,8,4\), with no later return to 4. Its lift is precisely \(y=(16w+1)/3=s\). Thus the direct reverse approach also has no strict numerical witness below the identified least integer at this anchor.

## The two explicit anchors do have physical exclusions

At \(w\equiv1/2\bmod3^7\), \(2^{17}\mid W=w+1\), use six actual forward signed laps from \(K\) first. The positive site
\[
 y=36864W-15929
\]
satisfies \(T^{29}y=T^{18}K\). The signed pilot \(-15929\) reaches \(-5\) at date 29 with eleven odd departures. The native pilot makes six three-step, two-odd laps. Their slopes agree because \(36864\cdot3^{11}/2^{29}=6\cdot3^{12}/2^{18}\). Also \(2\cdot3^9\mid y-1\): substituting the ternary center gives \(36864\cdot(3/2)-15930=39366=2\cdot3^9\), and \(3^2\mid36864\) supplies the two extra trits. The quotient \((36864W-15930)/(2\cdot3^9)\) is strictly below \(w\). This excludes the entire stated cylinder. The witness is one of the [integer signed-pilot census rows](SIGNED_ANCESTOR_ENCLOSURE.md).

For the other branch, suppose \(w\equiv23\bmod3^{18}\), with no binary depth assumption. Direct reversal from \(K\) through the successive gaps
\[
                     (2,3,4,2,2,1,2,2,1,2,2)
\]
gives the actual positive odd integer
\[
 y=(2^{24}W-15232695)/3^{10}.
\]
At \(w=23\) the word reverses 139 to 6561. A lift by a multiple of \(3^{18}\) changes the last site by a multiple of \(3^8\) and preserves integrality at each intermediate stage. All positive lifts have \(3^8\mid y\) and \(c(y)\le(2^{24}W-15232695)/3^{18}<w\). Hence \(K\) is good on the whole cylinder under the stated minima. The signed intercept at \(W=0\) is rational, so this witness lies outside the integer-intercept search that missed this same center through 2,500 trits.

At ternary depth 12, adding direct reverse words through 27 shortcut ticks to the full integer-intercept census leaves at most 4,263 out of 354,294 unit residues when \(h\ge245\). The additional words use positive integer ancestors, their two adjacent cofactor floors, and the numerical bound \(s\ge(16w+1)/3\). Generate the census with `python signed_ancestor_census.py 12 --json /tmp/ancestor12.json`, then run `python check_mixed_inverse_cover.py 12 27 /tmp/ancestor12.json`. [Explicit physical checks](check_two_mixed_anchors.py) · [Mixed residue replay](check_mixed_inverse_cover.py)

The argument identifies a limit of direct reversal even when a comparison can use arbitrarily many ternary digits. It assigns no bad label to any ordinary integer on these cylinders.
