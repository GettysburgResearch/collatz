# Linear independence of Collatz continuations

**Proposed written argument.** This is an independent response to the invariant-predicate and cycle-count questions in Mira's December 30 screenshots. It combines the branch question of [Wren][wren] with the separation method of [rStation 212][sep]. The exterior input for positive integers is the positive lower density of the predecessors of each fixed odd target prime to three, as stated in [Mazur][density]. The external proof has not been rebuilt. The partial merger below is elementary and independent of the density input.

Write $T(2u)=u$, $T(2u+1)=3u+2$. An **arm** is $L(n)=3^a n+c$ with $a$ a nonnegative integer and $c$ any integer. We use positive inputs and sufficiently large positive $n$, so negative intercepts are harmless.

## 1. The result

Let $m\ge1$, and let $f$ be any nonconstant binary labeling of the positive integers with $f(T^m x)=f(x)$. For **any distinct arms** $L_1,\ldots,L_r$, the functions
$$
                    1,\quad f(L_1(n)),\ldots,f(L_r(n))
$$
are linearly independent over every field, even after removing any finite set of arguments.

More generally, allow a different function $g_i$ on each arm with values in an abelian group and $g_i\circ T^m=g_i$. If
$$
                  \sum_i g_i(L_i(n))=b
                  \quad\text{for all sufficiently large }n,
                  \tag{1}
$$
then every $g_i$ is constant. A nonconstant term forces the equality to fail on more than any fixed multiple of $X/(\log X)^B$ arguments $n\le X$ along a subsequence, for some finite $B$ depending on the comparison. This last statement does not assert positive density.

The proof needs a specific kind of simultaneous merger, given in §4. It cannot be deduced just from the fact that different columns have different binary values somewhere. The case of a single invariant binary observable and two arms is closely related to [rStation 212][sep]. [Clock labels](ClockLabels.md) supplies the required two-arm version including invariance under an iterate.

## 2. Binary restrictions and a bounded difference

Prescribe one low bit $b$ of $n$ by $n=2z+b$ and advance each arm by one ordinary shortcut. We again have arms, now of the form
$$
 L_i'(z)=3^{a_i+e_i}z+T(3^{a_i}b+c_i),
                \qquad e_i=(3^{a_i}b+c_i)\bmod 2 .
$$
The two available vectors of exponent increments are complementary. Equal arms remain equal under all future restrictions. A **collision** means equality of the entire affine functions. At a first collision, each class has at most two members. Indeed, on each parity branch the map is injective as an affine function, and each arm has a prescribed parity.

For a prescribed number $r$ of arms we can choose arbitrarily long restrictions on which every exponent increases by half the elapsed time up to a bounded error $C_r$ at **all** intermediate dates. For each unordered complementary pair of parity vectors alternate the two selections on its successive occurrences. At most $2^{r-1}$ pair types contribute any discrepancy. In every interval of length $h$, the odd count on one arm is then at most $h/2+2C_r$.

After $h$ bits, let $v$ be the chosen residue divided by $2^h$. The new intercepts have the form
$$
                 c_i(h)=3^{a_i(h)}v+u_i(h).
$$
The errors start at $c_i$ and evolve by $u_i'=(3^{e_i}u_i+e_i)/2$. Products of linear coefficients over $j$ consecutive steps are at most $3^{2C_r}(\sqrt 3/2)^j$. Therefore for all sufficiently large $h$, depending on the initial intercepts, all $|u_i(h)|$ are bounded solely in terms of $r$.

In particular, suppose two initial exponents differ by at most $B$. After such balancing, in nondecreasing slope order the two arms can be written $X,3^sX+d$, with $s$ and the integer $|d|$ bounded solely by $r,B$. This follows by cancellation of the common center $v$.

Every such pair can be merged in bounded further time. We recall the elementary two-arm calculation from [212][sep]. For $s>0$, halve a nonzero even $d$ using even $X$. If $d=0$, odd $X$ gives the nonzero new offset $(1-3^s)/2$. At odd $d$ take odd $X$ and the second arm is even, reducing $s$ by one. At $s=0$ orient so $d\ge0$. Halve even offsets. For odd $d>1$ use $X\equiv2\pmod4$ if $d\equiv3\pmod4$ and $X\equiv1\pmod4$ otherwise. After two steps the offsets are respectively $(3d-1)/4$ and $(3d+1)/4$, with equal slopes again. For $d=1$ use $X\equiv4\pmod8$. All prescribed low bits are available since the slope is odd. There are only finitely many possible pairs $(s,d)$ after balancing, which gives the bounded time.

## 3. Creating a single high exponent

For any distinct family of at least two arms we can either obtain a first collision with a singleton class, or make the largest exponent exceed all others by an arbitrarily large amount before a first collision.

Put $r_i=(c_i+1)/3^{a_i}$ and $r_* =\min_i r_i$. Follow the low bits of the rational input $-r_*$, whose denominator is odd. All arms with minimal $r_i$ start symbolically at $-1$ and stay odd at $-1$. They have distinct exponents. Their symbolic values stay strictly below those of all remaining arms, since the extension of the two formulas for $T$ to rationals with odd denominator preserves $y>-1$. Consequently those minimal arms remain singletons. A first collision elsewhere already suffices.

If there are several minimal arms, follow this prescription for $h$ steps, then switch the next bit so all minimal arms take an even step. To verify the effect, the updated value of $r_i$ after any bit $b$ is
$$
      r_i'=(r_i+b)/2+\mathbf 1_{e_i=0}\,3^{-a_i}/2 .
$$
Until the switch the gaps above the minimum are at least their original values times $2^{-h}$. On switching, the old minimal arms acquire distinct increments $3^{-a_i-h}/2$. For sufficiently large $h$ these are smaller than all the positive gaps after the common halving, if any. Thus one arm uniquely minimizes the new $r_i$. It cannot belong to any collision at the switch.

Restart with this unique minimum. Its symbolic trajectory at the new $-r_*$ remains $-1$ forever. Each other symbolic trajectory starts above $-1$ and has infinitely many even steps. Otherwise, starting at a value $y>-1$, $j$ consecutive odd steps give $T^j(y)+1=(3/2)^j(y+1)$ for all $j$, impossible because all iterates have odd denominators. Thus the highest exponent separates by an unbounded gap unless a collision with a singleton occurs first.

Every finite prefix here means a binary class with arbitrarily large positive arguments. No negative trajectory has been substituted into a positive-integer label.

## 4. A partial merger with a singleton

**Lemma.** For every family of at least three distinct arms, there is a finite binary restriction whose first collision leaves at least one singleton.

For odd $r$ simply force a merger of any pair. No first collision can partition an odd number of arms into pairs. For even $r\ge4$, sort the current exponents $s_1\le\cdots\le s_r$ and put
$$
     F=\sum_{i\text{ odd},\ i<r}(s_{i+1}-s_i),\qquad
     E=\sum_{i\text{ even},\ i<r}(s_{i+1}-s_i).
$$
At a first collision with no singleton, $F=0$, since all exponents occur with even multiplicity.

If a pair of exponents is within $B$ and $F$ is sufficiently large in terms of $r,B$, use §2. During balancing $F$ changes by only a bounded amount, since after removing the common increment every sorted coordinate changes by at most $C_r$. During the bounded subsequent merger it changes by a bounded amount again. Thus $F$ stays positive through the first collision. Denote a sufficient threshold by $A(r,B)$.

By §3 we may start with $F>A(r,0)$, since the top gap enters $F$. Stop if there is a tie and apply the preceding argument. Otherwise each individual step preserves the sorted order up to possible ties. Its two choices give opposite increments $(\Delta F,\Delta E)$, with $|\Delta F+\Delta E|\le1$ by telescoping. Choose a strictly positive $\Delta F$ whenever possible, forcing $\Delta E\le0$ by integrality. When $\Delta F=0$ choose $\Delta E\le0$. Thus $F$ never decreases and $E$ never increases.

If $F$ becomes arbitrarily large, an internal gap, for instance $s_3-s_2$, remains at most the initial $E$. Stop once $F>A(r,E_{\rm initial})$ and use §2. In the remaining scenario with no tie, eventually both integer statistics would be constant. We resolve choices with both increments zero so that this is impossible. At the beginning of any such stretch select a binary continuation on which the current outermost arms have different parity at some future date. This exists since distinct affine functions differ at some integer input and equal parities through $j$ steps require their difference to be divisible by $2^j$. Follow the selected bits while both increments are zero. Until a tie the outermost identities do not change. Different outer parities give $\Delta(F+E)\ne0$, so the stretch ends. This proves the lemma.

## 5. From mergers to independence

Delete constant terms in (1), incorporating them into $b$. Under a restriction of length $h$, replace each $g_i$ by $g_i\circ T^{(-h\bmod m)}$ on its updated arm. This is valid since $T^m$ preserves $g_i$, and the replacement preserves the range because $T$ is onto. With at least three terms use §4, combine coefficients on equal arms by addition and again delete constant terms. At least one term survives because some arm is a singleton. The number of nonconstant terms strictly decreases. Each restriction is a fixed positive-density binary progression, so the proposed quantitative lower bound transfers back after finitely many reductions.

One term cannot be constant on the progression by [Clock labels §1](ClockLabels.md). With two terms $g(L)+h(M)=b$, force the two arms to coincide by §2. If $g+h\ne b$ somewhere, §1 of that note on the resulting common arm gives a positive lower density of violations. Otherwise the test is $g(L)=g(M)$, and [Clock labels §§2–3](ClockLabels.md) gives the result by distinguishing one fiber of $g$. This proves §1.

### What linear identities are left?

For a fixed invariant $f$ one can also use positive integer arguments $2^j3^a n+c$. Advancing $j$ steps sends these to arms $3^{a+S_j(c)}n+T^j(c)$, where $S_j$ counts odd inputs on the signed prefix. Thus all constant-coefficient linear identities among the resulting invariant values come from combining identical arms. For binary $f$ in characteristic zero the same holds with rational functions of $n$ as coefficients. After clearing denominators, each infinitely recurring binary output pattern gives a polynomial with infinitely many roots. Its coefficients vanish. There are only finitely many patterns, so independence applies to each coefficient separately on the common tail.

See [Cycle ranks](CycleRanks.md) for the exact matrix consequence and why it has no implication of convergence on its own.

[wren]: https://rstation.ai/problems/collatz/papers/64/v3
[sep]: https://rstation.ai/problems/collatz/papers/212
[density]: https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/
