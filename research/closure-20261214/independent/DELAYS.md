# Variable output times and finite lookahead

**Proposed extension of [COMPANIONS](COMPANIONS.md).** The ordinary shortcut is $T(y)=(3^e y+e)/2$, $e=y\bmod2$. At the boundaries of triples $110$ or $101$ write $x=2z-5$ and $z'=(9z+\delta)/8$ with input bit $\delta=0$ or $1$. Every finite input string is realized at arbitrarily large positive launches. All claims about an actual infinite input are conditional.

A finite machine proposes companions $y=az+b$ from a finite list of integral pairs, $a>0$. On each input bit it may output **any number $t\ge0$ of shortcut steps**, including zero. The required identity is

$$
             T^t(az+b)=a'(9z+\delta)/8+b'.                         \tag{1}
$$

One may have multiple possible transitions, use future bits to select them, and carry unrelated extra finite memory. A transition must be an affine identity on its input cylinder. Equivalently, it suffices that (1) hold on an infinite set of compatible ordinary launches. For the theorem the initial formula must work for every finite input string, with some selection of transitions on each. The selections need not be consistent across string lengths.

## Complete test for a launch

Given $(a,b)$, take $n=v_2(a)$, and let $q$ count the odd departures in $n$ steps from $b$, allowing signed integers. Form

$$
                N(a,b)=(3^q a/2^n,\ T^n b).
$$

**A launch works if and only if**

$$
         N(a,b)\in\{(3,-7),(5,-5),(9,-19),(9,-18)\}.             \tag{2}
$$

In particular no such launch at $z\ge3$ has $y<2z-5$. This leaves the disjoint companion of slope five, which works with the original fixed timing.

To prove the test, fix a transition. The first $t$ parity bits at the output have finitely many possibilities. On an infinite subset one pattern occurs and comparison of slopes gives $3^p a/2^t=9a'/8$, where $p$ counts its odd steps. Thus

$$
                    t+v_2(a')=3+v_2(a).                            \tag{3}
$$

In fact $t\le3+n$, so knowing $z\bmod8$ already fixes those parities. Advancing the output by $n$ steps replaces $(a,b)$ by $N(a,b)$ on every integer $z$, because $az+b\equiv b\bmod 2^n$. Advancing (1) by $v_2(a')$ more steps now gives a three-step identity on the normalized formulas. Their slopes are odd. The time shift telescopes along any path, so the total elapsed time after $k$ bits differs from $3k$ by a bounded amount.

The normalized three-step successor for a given formula and bit is unique by comparison of affine functions, even when chosen with lookahead. Hence the subset reachable from the normalized initial formula is a total table. Indeed for any reaching word one can append either bit, then every realization has the same normalized path up to that word. The odd slopes in the classification in [COMPANIONS](COMPANIONS.md) give exactly (2). Conversely one can output $n+3$ steps on the first input bit, then use three steps forever in that table. This proves the test.

For the comparison of launches, if $T^n y=w$ uses $q$ odd steps then

$$
                y\ge 2^{n-q}\left[(2/3)^q(w+1)-1\right].
$$

This follows by putting all odd steps last to maximize the affine offset in the forward formula. Moving a one in the parity word past a zero from left to right increases the offset. Also $q$ is at most the power of three dividing the normalized slope, expressed as an exponent. For the first choice in (2) we have $w=3z-7$, $q\le1$, so the bracket is at least $2z-5$. For the second we have $w=5z-5$, $q=0$. For either other choice we have $w\ge9z-19$, $q\le2$, so the bracket is at least $4z-9$.

## One orbit

An actual pair of ordinary trajectories could also give identities with variable times along just one bit string, using a finite list of formulas and a bounded set of step counts. When $z_i\to\infty$, eventually every observed transition satisfies (3) and the normalized identities. Indeed any other transition on a specified parity pattern permits at most one $z_i$, and the list of possibilities is finite. If the input contains every finite bit string, the deterministic partial graph argument at the end of [COMPANIONS](COMPANIONS.md) applies to the normalized labels. Eventually the output at the adjusted times is always $3z_i-7$ or always $5z_i-5$. This is stronger than a bound on the time drift.

This argument leaves open rational labels relying on a prescribed past residue, as well as exceptional inputs omitting a word. The finite replay [delays.py](delays.py) constructs all accepted launches for $n\le12$ by reverse steps and verifies the timing and ordinary comparison. The unbounded part uses the proved time identity and the finite classification cited above.
