# A uniform lower bound using just the first odd departure

**PROPOSED, conditional on the finite-policy theorem below.** Fix any odd $m\ge33$. Keep only dates 0 and 1 of the [ternary inverse test](Collatz-ternary-holes.md). Use binary logarithms, $L=\log_2 3$, $\kappa=L-1$ and $H_g=g\log_2 g-(g-1)\log_2(g-1)$.

With $g_0=11/6$ the bounds are
$$
 \begin{aligned}
   P_J^{[1]}(m)&\ge 2^{-(2g_0-H_{g_0}-L+o(1))J}
                  =2^{-(0.25931544\ldots+o(1))J},\\
   d_J^{[1]}(m)&\le ((g_0-L)/\kappa+o(1))J
                  =(0.42459274\ldots+o(1))J.
 \end{aligned}                                                     \tag{1}
$$
The errors tend to zero uniformly in $m$. The same inequalities hold on allowing all dates. In the first line, a single word with the second line's cost would give a much weaker bound. We add distinct ancestors and many continuations per ancestor.

## 1. Exact input and comparison

Use [PR #244, Policy](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/POLICY.md), at $p=6/11$. Its [Carry](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/CARRY.md) and the Haar regeneration argument are proposed mathematical inputs. The use of a large initial gap follows [Every row §2](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/EVERY_ROW.md). No effective onset or formal certification of these inputs is claimed.

More generally suppose that for some $g>L$, every $\epsilon>0$ and all sufficiently large $n$, every supplied ternary unit has at least $2^{(H_g-L-\epsilon)n}/2$ legal inverse words of $n$ gaps staying in the units, with every prefix sum $S_j$ satisfying $|S_j-gj|\le\epsilon n$. This is the only input needed. The policy theorem gives it at $g_0$ by dividing the probability of the typical set by the maximum probability of a word there. The derivation below also works with any lower count exponent $h$ in place of $H_g-L$.

The [finite-window obstruction](WINDOW.md) needs no policy hypothesis. With the rates there, (1) brackets the best uniform exponential rates. In particular an extension of the policy input down to all $g>g_*$ close to $g_*$ would match **both** obstruction exponents in the limit. Such an extension is open here.

## 2. An ordinary family with aligned clocks

Start at $y_1=(3m+1)/2$. Apply $A$ to get $z=3m+1$. Use $J+1$ inverse gaps $x\mapsto(2^a x-1)/3$, each implemented by $a-1$ doublings followed by $B$. They will be legal for every $U$ since $Q_1(m)+J=J+1$.

Fix $\epsilon>0$ small. Start with a gap in $[3\epsilon J,3\epsilon J+6]$ giving a unit. Next use the supplied family with $n=J-1$. End with one gap from 1 through 6 mapping the last unit to 1 modulo three. The first and last choices use that 2 generates the units modulo nine. At each gap boundary the cumulative halving total $S_i$ satisfies
$$
                  S_i-Li\ge 2\epsilon J-O(1).
$$
The final total $D$ is at most $(g+4\epsilon)J+O(1)$. Retain a most numerous value of $D$, losing at most a linear factor. For any word remaining, the state at the $i$-th gap is
$$
      \frac{2^{S_i}}{3^i}\left(z-\sum_{j=1}^i3^{j-1}2^{-S_j}\right).
$$
The sum is $o(1)$ uniformly as $J$ grows at fixed $\epsilon$. Hence every new state is above both marks, including all doublings. Put $R=2^D/3^{J+1}$. The cut states $a$ are odd, $a\equiv1\bmod3$, and
$$
          R(z-1)\le a\le Rz,\qquad
          \#\{a\}\ge2^{(H_g-L-\epsilon-o(1))J}.
$$
Distinct words have distinct $a$ by deterministic forward recovery at the fixed length. The trit coordinate at each cut is $a+2^D U$.

## 3. Uniform addition with no factor depending on the launch

Applying $B$ repeatedly after a cut gives nonintegral real states, so no discard is possible. The first hit costs at most $1+\log_{3/2}((a+1)/(m+1))$ extra trits. The upper bound on $D$ proves the second line of (1) on sending $\epsilon$ to zero.

For the first line use [Overlap §§3–5](OVERLAP.md), taking $B$ for the preliminary letter and using the **same** threshold $X=2Rz/m$ in the stopping lemma for every cut. The real terminal value is
$$
         b=\frac{2a-1}{3M_w}-R_w < m.
$$
The total labeled mass is $\gg\#\{a\}R^{-2}$. We explain why the overlap bound holds here with an absolute constant. The effective clocks are $L_{\rm eff}=D+1+|w|$. At two intersecting events of relative trit depth $e\ge0$ and effective clock difference $\Delta$, one has
$$
           M_{w'}/M_w=3^e2^{-\Delta}.
$$
Consequently the contribution of the first terms of $b,b'$ to $3^e b'-2^\Delta b$ equals $2^\Delta 2(a'-a)/(3M_w)$. Its absolute value is $O(2^\Delta)$ since $|a'-a|\le R$ and $M_w>X\ge 6R$. The correction terms obey the same bound. For negative $\Delta$ rescale by $2^{-\Delta}$. Thus the interval count in Overlap (5) has no factor $m$. For $\Delta\ge0$ the positive prefix can even be taken of length $\Delta$ since $\Delta=|w'|-|w|$. The unique-length argument there applies, or one can use that here the length is already fixed by $\Delta$.

Cauchy–Schwarz now gives $P_J^{[1]}(m)\gg\#\{a\}R^{-2}$. Inserting the bounds and taking $\epsilon\downarrow0$ proves (1). The words used after the cut have length $O(J)$ by the stopping lemma, uniformly in the launch. None of this treats the extra trits as independent across words.
