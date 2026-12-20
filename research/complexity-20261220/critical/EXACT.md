# Polynomial excursions and unrestricted ancestry through the full bit length

**PROPOSED counting theorem.** This is a separate statement from the complexity reduction. It strengthens the *trajectory restrictions* in the lower count of [TAIL](../growth/TAIL.md). The price is an arbitrarily small loss in the exponential rate. It works in the exact top octave. The proof uses [LOG](LOG.md), the first affine meeting estimate in [DOUBLE §2](DOUBLE.md), and hence the ineffective arithmetic separation of TAIL. It does not use the local path filter of DOUBLE.

## 1. Statement

Let $X$ have exactly $n$ binary digits, $T(2z)=z$, $T(2z+1)=3z+2$, $S_i(X)=\lambda Q_i(X)-i$ where $Q_i$ counts odd departures in $i$ steps, $\lambda=\log_2 3$, $p=1/\lambda$, $H=h_2(p)$. Fix any $\epsilon>0$ and $c\ge0$. Write $a=\lceil\log_2 n\rceil$ and $t=n+\lfloor ca\rfloor$.

For a sufficiently large constant $C=C(\epsilon,c)$, for all sufficiently large $n$, **at least $2^{(H-\epsilon)n}$** such $X$ simultaneously satisfy
$$
 \begin{aligned}
 &0<S_i(X)\le C a &&(1\le i\le t),\\
 &T^i(X)\ne T^j(Z) &&(0<Z<X,\quad 0\le i\le t,\quad j\ge0).
 \end{aligned}                                                      \tag{1}
$$
One may additionally require $T^i X>n^{10}X$ throughout $Ca\le i\le t$ and a visit below $X/2$ by $n+\lfloor n/2000\rfloor$. In particular these launches stay strictly above $X$ at each positive date tested and below a polynomial multiple of $X$, and are the smallest ancestors of their terminal values at **any** incoming time.

The usual entropy upper bound $2^{Hn+O(\log n)}$ follows by counting the first $n$ parities, since $S_n>0$ and each word has at most one launch below $2^n$. Thus one approaches the unrestricted growth exponent inside polynomial height bands. The band exponent in (1) is allowed to depend on $\epsilon$. The theorem concerns finite trajectories on varying ordinary inputs and supplies no infinite escaping orbit.

## 2. A high plateau with a short change near the start

Use the notation $R(w),D(w)$ and eligibility order of [STRIP](STRIP.md). A positive word has all nonempty prefix scores strictly positive. Choose
$$
 0<\xi<\min(\epsilon/10,10^{-7}),\qquad
 b=\lceil A a\rceil,\qquad N=n-b,\qquad k=\lceil B a\rceil .
$$
The constants $A$ and then $B$ will be taken sufficiently large, in that order, with $B\gg A+c+1$. Other constants selected before $A,B$ can depend on $\xi$.

We need a word of length $N$ with restricted trit preference. Instead of conditioning directly on such words we obtain them from a simpler reference law. Choose $p_*=p-\eta>1/2$, $p^*=p+\eta<1$ with $\eta$ so small that the atomwise probability cost against Bernoulli-$p$ is at most a factor $2^\xi$ per step. For a large constant $D_0$ to be specified, put
$$
 L=N+\lceil D_0 a\rceil,\qquad F=a^4,\qquad P=F^3.
$$
Sample $w$ of length $L$ with the first $k$ bits one. On the remaining symbols use LOG §2a's feedback law, choosing probability $p_*$ for a one when the score of that remaining part so far is nonnegative and $p^*$ otherwise. With probability $1-o(1)$ the score of that part never leaves $[-C_0 a,C_0 a]$ for an absolute $C_0$ once $\xi$ is fixed. Thus $w$ is positive and its scores after $k$ are within $C_0 a$ of $(\lambda-1)k$ for $B$ sufficiently large. Below, constants in polynomial factors $n^{O(1)}$ are independent of $A,B$ unless stated otherwise. The threshold in $n$ may depend on these two constants.

We record two properties of the reference law.

### 2a. An early alignment with a winning word

For a set of $w$ of probability at least $1/2$ we can select a word $w_*$ of length $N$ satisfying three conditions.

1. It is positive. All its scores are $O_B(a)$. For every $i\ge k+O(a)$ its score is within $C_1 a$ of $(\lambda-1)k$, with $C_1$ independent of $A,B$.
2. On a Haar fraction at least $n^{-C_1}$ of trit launches it wins against **all** eligible histories at its endpoint. In particular the restricted test up to count $q(w_*)+K$ passes on at least this fraction of the $3^K$ residues for every $K$.
3. There is a collection of at most $n^{C_1}$ descriptions of the change $w\mapsto w_*$, independent of the sampled words. For a specified description, the first $2F$ letters of $w_*$ are determined by an initial segment of $w$, and at all indices $i\ge2F$ the letter of $w_*$ is just that of $w$ at index $i+\sigma$, with a fixed $|\sigma|\le D_0 a+1$. In particular after date $2F$ a prefix through any date $i$ uses only $w$ through date $i+\sigma$.

Here are the details to justify the constants and the locality in the last assertion. Give the reference word an independent Haar trit launch $x$ and take the winning word $v$ at its endpoint as in LOG §2.

* For a winner shorter by $d\ge0$, delete the first $d$ letters from $w$, forming $u$. We have $g=q(v)-q(u)\ge S_d(w)/\lambda\ge .4\min(k,d)/\lambda$ on the score event. For each $d,g$ there are $O(n)$ possible offsets in $U=3^g V+c'$ given the deleted prefix and $x$, by [STRIP (5)](STRIP.md). Here $U,V$ are binary starts for the aligned words. The mismatch estimate [DOUBLE (3)](DOUBLE.md) with the conditional probabilities bounded below by $p_*$ shows, by union over these parameters, that $d>D_0a$ is negligible for large $D_0$ and $B>D_0$. It also bounds the aligned mismatch count by $C_2a$ outside a negligible event.
* For a longer winner use (2)–(3) of LOG and the independent trit launch. The probability of excess length $d>D_0a$ is $o(1)$ by the sum there. For $d\le D_0a$ delete the first $d$ letters of $v$ to align to $w$. Conditional on $x$, for each $d$ and total count difference there are $O(n)$ possible original offsets. Each fixes the deleted letters and aligned affine relation as proved in LOG §2b. The aligned count difference is at least $-d$. Applying the same mismatch estimate and increasing $C_2$ gives at most $C_2a$ mismatches.

The constants $D_0,C_2$ can thus be fixed **before** $A,B$. In either alignment there is an affine meeting by the end, since the two cylinders intersect (DOUBLE §2). At ties in the aligned words the offsets in DOUBLE (2) are integers of magnitude $2^{O_B(a)}$. This follows using the $O_B(a)$ score range of $w$, positivity of $v$, its deleted length $O(a)$, and the aligned count gap of magnitude at most $C_2 a$. If there were no affine meeting by $F$, apply DOUBLE (4) to the first $F$ aligned positions, with its block length $a^2$. This dominates the possible initial deterministic ones and the logarithm of the offset bound for large $n$. The mismatch count $C_2a$ is smaller than $F/(8a^2)$. The loss is exponentially small in $F$ per candidate, and summing over the candidates above leaves $o(1)$.

Consequently the remaining letters agree verbatim. Take $w_*$ to be the first $N$ letters of the winner. Its scores satisfy assertion 1 by the alignment and mismatch bounds. A description in assertion 3 consists of the signed length difference, counts changed and the offset of the affine comparison. In the shorter case $g=O(a)$ and $|c'|\le 2L3^g$, with $c'$ integral. In the longer case use the original integer offset of LOG (2) of magnitude at most $2(L+d)3^e$ with $e\le d+C_2a$. Thus the number of descriptions is polynomial independently of $A,B$. From each description the odd-slope binary transformation on the aligned words and the deleted prefix of $v$, if any, are known. After the first $F$ aligned positions use the copied tail. A description may be applied as a formal rule even when the result fails the desired conditions. This permits upper bounds by summing over a fixed list of rules.

Finally, on a fraction at least $1/2$ of the words the conclusions just proved hold on a trit fraction at least $1/2$, for large $n$. For each such word some described winner occurs on at least an inverse-polynomial fraction. The cylinder measures of winner and original differ by at most a polynomial factor independent of $A,B$ because their counts differ by $O(a)$ with constant independent of $A,B$. Passage to its Haar launch and projection to the first $N$ letters preserve assertion 2 as in LOG §2c. Select any such winner as a function of $w$. Increase $C_1$ once to cover all three assertions.

### 2b. No long unjoined comparisons at small count gap

We also require the following typical property of $w$. For every segment $u'$ of length $l\ge P$, there is **no** comparison $U=3^g V+c'$ with partner word $v'$ of this length satisfying all of
$$
 \begin{aligned}
 &|g|\le10F,\qquad |c'|\le2^{100F},\qquad
      3^{\max(0,-g)} c'\in\mathbb Z,\\
 &R(v'_{:i})\le2^{20F}\quad(0\le i\le l),\qquad
      q(v')-q(u')\ge-10F,\\
 &\text{no affine meeting at any date strictly before }l .
 \end{aligned}                                                     \tag{2}
$$
This estimate does not require a meeting at the last date. To prove it, restrict to the score event of §2. At ties the offsets of DOUBLE (2) are integral and smaller than $2^{200F}$ by its formula. Apply DOUBLE (4) with block size $200F$. If the number of mismatches is at least $l/(1600F)$ use DOUBLE (3) with the lower bound on count difference. The probability per comparison is at most $e^{-c_3 l}+\exp(O(F)-c_4 l/F)$. There are $2^{O(F)}$ choices including all segments. Since $P/F=F^2$, the lost probability tends to zero.

## 3. Lift and exclude short delays all the way to $t$

Take the reference law restricted to the good words of §2, with probability renormalized by a factor at most three. With $K=\lfloor b/(2\lambda)\rfloor$, choose uniformly among **all** $n$-bit launches $X$ for $w_*$ passing the restricted preference test up to count $q(w_*)+K$. There are at least $2^{b-2} n^{-C_1}$ such lifts by complete intervals of length $2^N3^K$ starting at $2^{n-1}$. The $t-N\le b+ca$ further symbols can now be arbitrary. For $B$ large enough all scores at dates from $k+O(a)$ through $t$ exceed $10a$ and are bounded by $O_B(a)$. Positivity up to that range follows from §2a. This proves all the height assertions except the later fall below half the launch.

A meeting at an earlier target date extends to date $t$. If a smaller ancestor exists, take the last value $W<X$ before arrival there and let its remaining clock be $t+u$. Then $(2X-1)/3\le W<X$ and all its following values through the meeting are at least $X$. For any common date pair $i,i+u$ before or at that meeting, with $i+u\le2n$, put $e=Q_{i+u}(W)-Q_i(X)$. As in [LOG (4)](LOG.md),
$$
                  -o(1)\le\lambda e-u\le\log_2(3/2)+o(1).          \tag{3}
$$
Here and below the height $X$ is exponentially large in $n$ and the correction terms are uniform.

Suppose $u\le b/3$. There can be no meeting by target date $N$. Otherwise extend it to $N$, so the partner clock is $N+u$. Apply the integral multiplier gap argument of DIP §4a with $N+2u\le n$. Preference requires $e>K$ at that date, impossible by (3). Thus the **first** meeting at delay $u$ is at some $N<i\le t$.

Set $d=\max(0,-u)$, $z=\max(0,u)$ and $l=i-d$. This aligns the paths starting at target date $d$ and partner date $z$. Their aligned count difference is
$$
                 g_0=e+Q_d(X)-Q_z(W)=O_B(a)                         \tag{4}
$$
by (3), the target strip and $z\le b/3$. There are two cases.

**Long alignment.** If $l\ge P+4F$, remove $2F$ more letters from each aligned path. The target between dates $d+2F$ and $N$ is now an exact segment of the original $w$ of length at least $P$, by §2a and $t-N=O_B(a)$. The partner has used $z+2F$ letters at its start. Write $U,V$ for these two new starts. Terminal equality at $i$ gives $U=3^gV+c'$ with $|g|\le |g_0|+2F\le 10F$, where $g$ is the count difference through the meeting from these new starts. The partner's normalized intercepts from its original start were at most $O(n)$ because all its states were at least $W$ and the relative correction is $1+o(1)$. Hence after deletion all remaining prefix intercepts are at most $O(n)2^{z+2F}\le 2^{20F}$ by concatenation. The target has the same bound by its score range. Thus $c'=3^g R(v_{\rm end})-R(u_{\rm end})$ for the two remaining words through the meeting has magnitude at most $2^{100F}$. The denominator condition follows directly from $U,V$ being integers. At the truncation at $N$ the count difference is at least $g-(i-N)\ge-10F$. There has been no affine meeting because that would already give an ordinary meeting. This contradicts (2).

**Short alignment.** If $l<P+4F$, then $u<0$ and $d\ge N-P-4F$ for large $n$. By (3),
$$
                   \lambda g_0\ge S_d(X)-o(1).
$$
Taking $B$ sufficiently large compared to $A+c+1$, the score bound at this late date gives $g_0\ge .1k$, hence $l\ge g_0> t-N$ and $d<N$. Let $U=T^d X$, $V=W$. At the meeting $U=3^{g_0}V+c'$ with $c'$ integral and $|c'|\le 10n3^{g_0}$ since the aligned target intercept is at most $O(n)2^{S_d(X)}\le O(n)3^{g_0}$. Since $Q_d(X)\ge g_0$, the class
$$
                        c'\equiv T^d X\pmod{3^{g_0}}
$$
is determined by the target departure prefix through $d$. Thus there are only $O(n)$ possible $c'$ given this prefix and $g_0$. Truncate the aligned comparison at target date $N$. The remaining count advantage there is at least $g_0-(i-N)\ge .05k$.

Fix a description from §2a and condition on the reference prefix through $d+\sigma$. This fixes the needed target prefix. The segment from $d$ through $N$ is a copied segment of the reference word. For each candidate apply DOUBLE (3) **before** restricting the reference process to the good set. The probability of the required count advantage is at most $e^{-.05\theta k}$. Sum over dates, counts, descriptions and offsets and then allow the bounded renormalization. The cost is $n^{O(1)}e^{-.05\theta k}=o(1)$ with $B$ sufficiently large. Fixing a description means testing its formal rule, not conditioning on its selection. This excludes the remaining short delays.

## 4. Prescribed residue classes in a feedback process

For $b/3<u\le s=\lfloor n/2000\rfloor$, use the residue list of [LOG §3](LOG.md) at the meeting $t,t+u$. By (3) we have $3^e\asymp 2^u$. The proof there gives at most $O(n^2)2^{Hu}$ possible classes of $X$ modulo $3^e$, since all prefix intercepts up to this meeting are $O(n)$. For clarity $2^u X-3^e W$ is an integer of magnitude $O(n2^u)$, and the partner's first $u$ parities have at least $pu-2$ ones and determine it modulo $2^u$.

Fix one class and put $N'=n-u$. As in LOG §4, fixing the first $N'$ target letters leaves at most $O(1)$ launches in the class. At $u\le b$, fixing the entire $w_*$ leaves at most $O(2^{b-u})$ lifts in the class. This costs probability at most $n^{O(1)}2^{-u}$. For $u>b$, sum over the fixed descriptions of §2a, using the original reference law and the lift probability bound $n^{O(1)}2^{-b}$ per launch. Each suffix of length $u-b$ between target dates $N'$ and $N$ is copied from the reference word, after the deterministic ones. Its score increment has absolute value at most $2C_0a$ on the retained event. Given any past, the probability of each such suffix under the reference feedback law is thus at most
$$
                        2^{-(H-\xi)(u-b)+O(a)}.                     \tag{5}
$$
This follows by comparison to Bernoulli-$p$. Any unused letters of $w$ beyond the copied suffix may be summed freely. The $O(a)$ here is independent of $A,B$ because this is a **difference** of post-ascent scores.

For $b<u\le300 b$, condition on the reference prefix through $N'+\sigma$ and apply (5) to each of at most $O(1)$ possible continuations in the class. Summing all classes through $300b$ therefore costs $n^{O(1)}2^{-.01 b}$, as in LOG §4.

### A further saving past $300b$

For $300b<u\le s$ we need an extra exponential saving. We give the details justifying the two-block argument under feedback, since conditioning on a trit class need not leave any fresh digits.

* Use [LOG §4a](LOG.md) with $N'$ as its shortened horizon, range parameter $\delta=1/10$, $D=\lfloor .99u\rfloor$ and spacing one. The condition $u\le n/2000$ fits. Both blocks lie inside the copied portion of the reference word through $N'$. The good-location argument there needs only the total count $q_*=Q_{N'}(X)\ge pN'-O(1)$ and suffix increments in $\{0,1\}$. It supplies two positions at which (6) there has no solutions. We can sum over the two positions, block counts and total counts at polynomial cost. We need not condition on a search for good positions.
* For those positions the block numerator bound in LOG §4b follows because each suffix score of either block has magnitude at most $2C_0 a$, so the bound $D2^{D+2C_0 a}<2^{.995u}$ holds for $A$ large. Both block counts differ from $pD$ by $O(C_0a)$ and lie in $[.629D,.632D]$. At fixed external letters and counts, use the full binomial classes for the size bounds, allowing only words satisfying the numerator restriction in the qualifying pairs. Log cardinality $S$ of the product of the full classes lies between $1.87u$ and $2H D+O(a)$ by Stirling and the entropy tangent. The injectivity and conditional XOR estimate apply to the qualifying words. As in LOG, for the fixed trit class the two contributions occur modulo $3^{q_*+e}$ with a fixed remainder and boundedly many wraps. The remaining $u$ steps of $T^{N'}X$ must have at least $p(u-b)-O(C_0a)\ge .625u$ odd departures by the retained suffix count. Thus the number of qualifying pairs is at most $O(2^{2H D+O(a)-.01u})$.
* To sum the probabilities, fix the external letters of the reference prefix through $N'+\sigma$. It is enough to use the nominal positions, counts and good-location tests just described. In the feedback process the product of the transition probabilities for letters **outside** the two blocks is independent of the two interiors once their counts are fixed. This is because the next transition depends only on the score from the end of the initial ones. These products sum to one over all exterior strings by jumping the score by its specified increment at each deleted block and using the original probability kernel elsewhere. The copied-word description uses only the earlier reference letters and introduces no restriction needed in this upper sum.
* Given the preceding letters, each allowed interior contributes probability at most $2^{-(H-\xi)D+O(a)}$ by the same calculation as (5). Multiply the two factors, the qualifying pair count and (5) for the at most $O(1)$ possible continuations per pair in the class. Include the per-launch lift bound.

The probability in one fixed class is at most
$$
                    n^{O(1)}2^{-.01u+2\xi D-(H-\xi)(u-b)-b}.
$$
All polynomial exponents here are independent of $A,B$. In particular the initial plateau height has canceled from the three interval scores used in the comparison with Bernoulli-$p$. Summing the residue list gives $n^{O(1)}2^{-.009u}$. Choose $A$ sufficiently large and $B$ as above, so the total losses through $s$ tend to zero.

## 5. No deadline on incoming time

For any given $X$ the probability of producing it in the lift construction is at most $2^{-(H-2\xi)n}$ for all sufficiently large $n$. Indeed its first $N$ departures give $w_*$. There are at most polynomially many choices for its winning extension $v$ of length at most $N+2\lceil D_0 a\rceil$. At fixed length and count an original $w$ with intersecting cylinder has intercepts spaced by $3^{-O(a)}$ in $[0,O(n)]$, since its count differs from that of $v$ by $O(a)$. Thus the number of original words is polynomial. Their reference probability is at most $2^{-(H-\xi)(L-k)+O(a)}$ since the post-ascent walk has terminal score bounded by $C_0 a$. All polynomial factors and the $O_B(a)$ initial and terminal lengths are absorbed in $\xi n$.

Discard $X$ that stay above $X/2$ through $n+s$, including equality at the threshold. By [DIP §4c](DIP.md) there are at most $2^{Hn-.02s+o(n)}$ such starts. For any remaining meeting with $u>s$, the last-entrance partner $W$ also stays above $W/2$ through $n+s$ by its own path and the shared future through $t+u$. It too lies in the range $[2^{n-2},2^n)$ of that estimate. Its first strict descent date $D(W)$ satisfies
$$
                       t+u<D(W)\le t+u+n+s .
$$
There are at most $O(n)$ possible delays per $W$. The endpoint $T^{t+u}W$ specifies at most $O(n^2)$ possible targets $X$, since there are $O(n)$ possible odd counts at $t$ and the normalized target intercept belongs to $[0,t/3]$. Thus these last losses also tend to zero by the point probability bound and $.02/2000>2\xi$. A fraction tending to one of the lift distribution survives. Its point probability bound proves (1).

The estimates do not imply $2^{Hn}$ up to polynomial factors for a fixed polynomial band. They also do not assert computational hardness on the set in (1), since the first descent decision by $n$ is already determined there.
