# Fresh parity bits after conditioning on Collatz survival

**Research proposal · 20 December 2026.** A written argument for review and an exact finite experiment. The central claim concerns a uniform choice among rare ordinary starts. The part about least ancestors uses two counting statements from [PR 248](https://github.com/GettysburgResearch/collatz/pull/248), pinned below. No independent certification of that entire input chain, Lean verification, or claim of priority is intended. The all-time question remains open.

## 1. The experiment and the proposed result

Use the shortcut $T(2v)=v$, $T(2v+1)=3v+2$. Write $e_i(x)=T^i(x)\bmod 2$. Put

$$
G_n=\{1\le x<2^n: T^i x>x\quad(1\le i\le n)\},
$$

$$
A_n=\{x\in G_n: T^j m\ne T^n x\quad(1\le m<x,\ j\ge0)\}.
$$

Thus $x$ in $A_n$ is the least positive ancestor of its endpoint, with no deadline for the smaller competitor. A meeting at an earlier target date would advance to one at date $n$. The two arms may use different clocks. This minimum concerns the integer launch itself, distinct from optimizing a scaled intercept at a fixed odd depth.

Take $X$ uniform on either $G_n$ or $A_n$. From the first $n$ parity symbols, form a record $Z$ as follows. Keep all symbols outside the interval $[\lfloor n/3\rfloor,\lfloor n/2\rfloor)$. Inside, pair consecutive positions from the left, retaining the sum of each pair and the final unpaired bit if present. Thus $Z$ retains the total count $q$ and hides only whether mixed pairs are 01 or 10.

**Proposed theorem.** For every fixed pair of nonnegative integers $b,s$, with $U_j$ denoting the uniform law on $j$ bits,

$$
d_{\rm TV}\left(\mathcal L\left(Z,\lfloor 2^b X/2^n\rfloor,
(e_n,\ldots,e_{n+s-1})\right),\ \mathcal L(Z)\otimes U_b\otimes U_s\right)\longrightarrow 0. \tag{1}
$$

For $G_n$, one may also retain $X\bmod 3^K$ as an independent uniform variable for every fixed $K$. For $A_n$ we allow the ancestor test to bias these trits. The proof allows retaining them in the record with their actual joint law with $Z$. No remaining high input bits have been sampled above position $n-1$. In particular, one can restrict the population to the entire top half $[2^{n-1},2^n)$ by taking $b=1$ and conditioning on that bit being 1.

The TV claim means that the *average* error conditional on the retained record vanishes. It gives no bound for the worst record. If all orientations were also given away, the launch and its future would be fixed.

### A consequence about the length of survival

For either choice $E=G,A$, write $E(t;N)$ for the same tests run through $t$ on $1\le x<2^N$, so $E(n;n)=E_n$. For each fixed $s\ge0$, (1) applied with $n+s$ in place of $n$ and $b=s$ gives

$$
\frac{|E(n+s;n)|}{|E_n|}=(2^{-s}+o_{n\to\infty}(1))\frac{|E_{n+s}|}{|E_n|}. \tag{2}
$$

This uses the top $s$ *zero* input bits of surviving words at the later horizon. With $p=\log_3 2$, $H=h_2(p)$ the binary entropy, and $M_n=2^{Hn}(1+n)^{-3/2}$, the bounds $|E_n|\asymp M_n$ give positive absolute lower and upper multiples of $2^{-(1-H)s}$ for the liminf and limsup of the left side. Here $1-H\approx0.05004$. The constants can be taken independent of $s$ in this **iterated limit**. There is no claim of a constant prefactor, uniform convergence in $s$, or a geometric distribution at individual dates.

### Which results are being combined?

The following links freeze [248 at b4dd6c17](https://github.com/GettysburgResearch/collatz/tree/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220).

- [Renew](https://github.com/GettysburgResearch/collatz/blob/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220/prediction/RENEW.md) studies ordinary unconditioned inputs, with a cutoff near $(\log_2 3)n/2$ further symbols. [Future](https://github.com/GettysburgResearch/collatz/blob/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220/prediction/FUTURE.md) and [Ancestors](https://github.com/GettysburgResearch/collatz/blob/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220/prediction/ANCESTORS.md) use an unbounded reserve $h=n-r$ after testing through $r$. Here $r=n$ and the conclusion is for every fixed word size.
- [Phase §1](https://github.com/GettysburgResearch/collatz/blob/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220/prediction/PHASE.md) suggests mixing by interchanging 01 and 10. The argument below uses a different obstruction to long stretches with tiny phase changes. It works at zero average log drift under the tilted law.
- [Critical §5](https://github.com/GettysburgResearch/collatz/blob/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220/logspace_audit/CRITICAL.md), [Sharp §§2–3](https://github.com/GettysburgResearch/collatz/blob/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220/logspace_audit/SHARP.md) and [Strip §2](https://github.com/GettysburgResearch/collatz/blob/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220/critical/STRIP.md) supply the ideas of ballot bounds, arithmetic spacing and predictable mismatches. The needed arguments are included below.
- For $A_n$ only, take from [Tail (1) and §4](https://github.com/GettysburgResearch/collatz/blob/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220/growth/TAIL.md) the proposed lower bound $|A_n|\gg M_n$ and the upper bound

$$
\#\{1\le m<2^n:\ T^i m\ge m/2\ (0\le i\le n+B)\}
\ll M_n e^{-c\min(n,B)}. \tag{3}
$$

- The external arithmetic input is [Evertse, Theorem 11.1.2](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2), the $p$-adic Subspace Theorem. The resulting mixing argument gives no usable rate.

## 2. A tilted walk with a positive prefix constraint

Set $\lambda=\log_2 3$, $p=1/\lambda$. For a word $w$ of length $l$, let $Q_i$ count ones before $i$, $q=Q_l$, and put

$$
S_i=\lambda Q_i-i,\qquad S(w)=S_l,\qquad
D(w)=\sum_{i<l}w_i2^i3^{q-Q_{i+1}},\qquad R(w)=3^{-q}D(w).
$$

The affine output is $2^{S(w)}(x+R(w))$. Concatenation gives $R(zu)=R(z)+2^{-S(z)}R(u)$. A parity word of length $n$ selects a unique $x\in[0,2^n)$, since increasing $x$ by $2^i$ leaves the first $i$ departures alone and changes $T^i x$ by $3^{Q_i}$, always an odd integer. At fixed count, $D$ distinguishes words by this same congruence. For a positive word, defined by $S_i>0$ for every nonempty prefix, $R\le n/3$ by summing $2^{-S_i}/3$ at one positions.

We can work with positive words in place of $G_n$ up to $o(M_n)$ errors. Indeed take $x\ge 2^{0.8n}$, since the smaller range is negligible. While all previous heights are at least $x$, the logarithmic correction through $n$ steps is $O(n/x)$. Nonzero scores of words of length at most $n+O(1)$ are separated from zero by $2^{-o(n)}$. For this last estimate apply the Subspace Theorem to $(2^l,3^q)$ using $X-Y,Y$ at infinity and $X,Y$ at 2 and 3. The product is $|2^l-3^q|/2^l$, and along each exceptional line the ratio fixes the exponents. This also handles later comparisons of two multipliers, by subtracting exponents when the differences have the same sign. Opposite signs give immediate separation. Positivity ensures growth, and a first negative score forces a drop. The same argument applies to competitors staying weakly above their own launch if that launch is also at least $2^{0.8n}$.

Let $\mathbf P_p$ be the independent Bernoulli-$p$ law and $\rho=(1-p)/p<1$. To turn probability into counts, multiply the mass of a word by $2^{Hn}\rho^{S_n/\lambda}$. We use the estimates

$$
\mathbf P_p(h+S_j\ge0\ \forall j\le l,\ h+S_l\in[a,a+1])
\ll(1+h)(1+a)(1+l)^{-3/2},\qquad h,a\ge0. \tag{4}
$$

Indeed a centered bounded walk started at $h$ stays nonnegative for $r$ steps with probability $O((1+h)/\sqrt{1+r})$. Stop on exiting $[0,\sqrt r]$ or at date $r$. The upper exit probability is bounded by the stopped martingale, and the expected stopped time by the quadratic $(x+C)(\sqrt r+C-x)$, with $C$ bounding the increments. Apply the bound to the first third and, with signs reversed and initial height $a+1$, to the last third. The middle count has maximum atom $O((1+l)^{-1/2})$. For a lower bound at $q=\lceil pn\rceil$, rotate each word after its minimum partial score. At least one rotation is positive, giving a factor at least $1/n$ times the binomial atom of order $n^{-1/2}$.

It follows that $|G_n|\asymp M_n$ and we can discard terminal scores above a fixed $H_0$ at an arbitrarily small relative cost by taking $H_0$ large. For the remaining finitely many counts, the number of positive words with $R>L$ is $O_{H_0}(M_n/L)$. At date $j$, height in $[a,a+1)$ costs at most

$$
C_{H_0}(1+a)^2(1+j)^{-3/2}(1+n-j)^{-3/2}
$$

together with positivity and the prescribed ending, by (4) on each side. Sum against $2^{-a}$ and over $j$, then use Markov's inequality. The same bound shows that a visit to height at most 2 in the middle pairing interval costs $O_{H_0}(n^{-1/2}M_n)$ words.

## 3. Mixing by changing the orientation of pairs

Fix $s,K$. For $q$ the total count define a point on the unit circle by

$$
W=[2^{-(n+s)}D(w)]_{3^{q+K}},\qquad
\theta=W/3^{q+K},
$$

where the bracket means the least nonnegative residue and negative powers of two mean modular inversion. We show that for every fixed integer $h\ne0$,

$$
\mathbf E_{G_n}\left|\mathbf E_{G_n}[e^{2\pi i h\theta}\mid Z]\right|\longrightarrow0. \tag{5}
$$

The same estimate holds under positive-word counting. We prove it there. Given $Z$, the allowed mixed-pair orientations are independent and uniform on their allowed choices, since only the intermediate prefix within each pair changes. With negligible exceptions, the pair-start heights are above 2 by §2, so both orientations are allowed. A mixed pair starting at $j$ changes the phase $h\theta$ by

$$
\frac{g_j}{M_j'}\pmod 1,\qquad M_j'=3^{Q_j+1+K},\qquad
g_j\equiv h2^{-(n+s-j)}\pmod {M_j'},\quad |g_j|\le M_j'/2 .
$$

This follows from the difference $2^j3^{q-Q_j-1}$ of the two numerators. Define these quantities even for nonmixed pairs. Call a date active if $|g_j|> M_j'/100$. Activity is known before the pair is drawn. Each active mixed pair reduces the absolute conditional Fourier coefficient by a factor at most $\cos(\pi/100)<1$.

**Arithmetic step.** As long as $Q_j\ge c_0 n$ at the first pair for fixed $c_0>0$, the minimum number of active dates over all continuations tends to infinity. On consecutive inactive dates, $g_{j+2}\equiv 4g_j\pmod {M_j'}$. Since $M_{j+2}'\le9M_j'$, smallness forces equality over the integers. If $j$ through $k$ are inactive pair starts in a row, define

$$
U=2^{n+s-j}g_j=2^{n+s-k}g_k.
$$

Then $U\equiv h\pmod {M_k'}$, and $|g_j|\le 2^{-(k-j)}M_k'/100$. Apply the Subspace Theorem to $(U,h)$ with forms $X,Y$ at infinity and 2, and $X-Y,Y$ at 3. Their product is at most $|h|\,|g_j|/M_k'\ll_h 2^{-(k-j)}$. The height is at most $2^{O(n)}$. A stretch of length at least $\epsilon n$ would thus lie on finitely many lines for any fixed $\epsilon>0$. But $g_j\ne0$ for all large $n$ because $M_j'>|h|$, and $|U/h|\to\infty$ since $j\le n/2$. This is impossible. A bounded number of active dates would force such a stretch.

**Passing through the rare conditioning.** Under $\mathbf P_p$, uniformly over histories before the paired interval with $Q_j\ge c_0 n$ there, a diverging number of active pairs are mixed in probability. Indeed sample at active dates from a separate independent sequence of pairs, each mixed with probability $2p(1-p)$. The deterministic minimum supplies an increasing number of guaranteed draws.

The error here need only be $o(1)$. Positivity of the initial third costs $O(n^{-1/2})$ and ensures the initial count condition for a small enough $c_0$. Reversed positivity on the last quarter from the prescribed bounded terminal height costs $O_{H_0}(n^{-1/2})$. After exposing those parts and the paired interval, the untouched positions between the pairing interval and the last quarter must supply one binomial count, at cost $O(n^{-1/2})$. Hence having only a bounded number of active mixed pairs on a positive word of this count costs $o(n^{-3/2})$ in tilted probability. Restoring counting weights, then removing the cutoff $H_0$, proves (5).

**Decoding.** For every fixed finite interval partition of the circle, (5) implies vanishing mean conditional TV error against interval lengths, by trigonometric approximation of upper and lower continuous envelopes of the interval indicators. Set $Y=T^n X$. For an integer $d$,

$$
2^s3^K\theta=Y/3^q+d=(X+R(w))/2^n+d,\qquad
d\equiv-Y3^{-q}\pmod{2^s},\qquad
d\equiv-X2^{-n}\pmod{3^K}. \tag{6}
$$

The identities follow by clearing denominators in $2^nY=3^q X+D(w)$. The error $R/2^n\le n/(3\cdot2^n)$ only affects decoding within a vanishing neighborhood of fixed partition boundaries, including wraparound. Partition into $2^{b+s}3^K$ equal intervals. The integer part modulo $2^s3^K$ gives the two residues by the Chinese remainder theorem, with $q$ retained in $Z$. The fractional part gives the leading $b$ bits. Finally $Y\bmod 2^s$ permutes the next $s$ parity symbols bijectively. This proves the stronger version of (1) for $G_n$.

## 4. Does the least-ancestor test see the hidden orientations?

This is the main step to scrutinize. We argue that, for every $\epsilon>0$, there is a **fixed** $K$ and a test $F_n(Z,X\bmod 3^K)$ whose disagreement with membership in $A_n$ on $G_n$ has size at most $\epsilon M_n$ for all sufficiently large $n$. It need not be efficient. By §3, conditioning on such a test leaves the two uniform variables of (1) asymptotically independent of the record for fixed $K$. Approximation in symmetric difference and $|A_n|\gg M_n$ then give (1) on sending $\epsilon$ to zero. For any fixed number of trits to retain in the record one can increase $K$.

Work up to an arbitrarily small multiple of $M_n$. By §2, discard small $x<2^{0.8n}$, nonpositive words, and words with $S(w)>H_0$ or $R(w)>L$, taking $H_0,L$ large in that order. These are **analysis exceptions**. The test does not have to recognize them. It can accept or reject arbitrarily on inputs where its required data, such as enough ones in the final quarter, are unavailable. For a specified endpoint $Y$ there are $O_{H_0,L}(1)$ remaining launches. Indeed there are boundedly many counts $q$, and at a fixed one the identity $x=2^{-S(w)}Y-R(w)$ leaves an interval of length $L$.

### 4.1. Very late competitors

First compare only against clocks $l\le n+B$ for large fixed $B$. Discard launches not falling below $x/2$ by $n+B$ using (3). If a smaller competitor is missed, take the last value $m<x$ on its path before meeting $Y$. Its remaining length $j$ exceeds $n+B$ and $x/2\le m<x$ since $T(m)\le2m$. Its path stays at least $x$ from step one through $j$, so (3) gives $O(M_n e^{-cB})$ possibilities for $m$. Its first drop below $m$ occurs after $j$ and by $j+B$ by following the common path from $Y$. This determines $j$ up to $B$ choices. Each gives boundedly many retained launches by the endpoint bound. The overall error is $O_{H_0,L}((1+B)e^{-cB}M_n)$.

Among competitors reaching $Y$ by $n+B$, take the smallest launch $m$ and one arrival length $l$. If $m<x$, it stays at least $m$ through $l$ by minimality. Cases with $m<2^{0.8n}$ cost $O_{H_0,L}((n+B+1)2^{0.8n})$ by the endpoint bound. Otherwise its word $v$ is positive. Also $S(v)\ge S(w)$, since $R(v)\le(n+B)/3$ and unequal multipliers are separated as in §2. If $S(v)<S(w)$, the deficit on a launch of size $x$ is much larger than this correction.

### 4.2. Competitors with both length and lag large

Suppose $l\le n$, $d=n-l$, and split $w=zu$ with $|z|=d$. Fix the terminal count $q$ of $w$. For fixed $z,v$, the count $q_u=q-Q_d$ is determined. The common endpoint implies

$$
3^{q_u}D(z)+2^dD(u)\equiv 2^dD(v)\pmod {3^{\min(q,q(v))}}.
$$

Both $q(v)-q_u$ and $q-q_u$ are at least $S(z)/\lambda$, the former by $S(v)\ge S(w)$. Differences of possible $R(u)$ are therefore multiples of $3^{\min(q,q(v))-q_u}\ge2^{S(z)}$. Since $0\le R(u)\le L2^{S(z)}$, at most $1+L$ words $u$ are possible. The count of $u$ was fixed, so distinct words have distinct numerators.

For each such $u$, the tilted weights satisfy

$$
\mathbf P_p(u)=\mathbf P_p(v)\rho^{(S(z)+S(v)-S(w))/\lambda}.
$$

Summing over positive $z,v$ with (4) and the decaying factors in both scores, then converting to counts for $w$, costs at most

$$
C_{H_0,L}2^{Hn}(1+d)^{-3/2}(1+l)^{-3/2}
$$

at each length. Thus all lengths with $d,l\ge D_0$ together cost $O_{H_0,L}(M_n/\sqrt{D_0})$. Choose $D_0$ large.

### 4.3. Bounded competitor length

For $l<D_0$ test every such word $v$ directly. The condition $2^lY\equiv D(v)\pmod{3^{q(v)}}$ tests integrality. An integral inverse follows the indicated word by the parity bijection, and is positive here since $Y$ is large. The comparison to $x$ is decided by $S(v)>S(w)$, using separation and $l\ne n$. We know $Y\bmod3^{D_0}$ from the retained final quarter of the word if it contains at least $D_0$ ones. The affine identity kills the initial term modulo this power. The exceptional case costs exponentially little under the tilted law, also negligible after enforcing bounded terminal score and converting to counts. This test uses only $Z$.

### 4.4. Nearly equal lengths

There remain $n-D_0\le l\le n+B$. We may restrict to $S(v)\le J$ for a sufficiently large fixed $J$. Otherwise $m\le 2^{H_0-J}(2^n+L)$ by the endpoint formula. Choose $r=\lfloor J-H_0\rfloor-2>D_0$. Then $m<2^{n-r}$ and it survives at least $n-r$ steps above its own launch. For the large $m$ under consideration the score is strictly positive through that date. There are $O(M_{n-r})$ such $m$ by §2. Charge each through the boundedly many choices of $l$ and the bounded endpoint multiplicity. The resulting error relative to $M_n$ can be made arbitrarily small by increasing $J$ after $B,D_0$.

Align the right ends. Write $w=zu$, $v=z'u'$ with $|u|=|u'|=\min(n,l)$, and $a=|z|$, $a'=|z'|$. One of $a,a'$ is zero and both are bounded. For $t=T^a x$, $t'=T^{a'}m$ we have

$$
t=3^g t'+c,\quad g=q(u')-q(u),\qquad c=3^g R(u')-R(u). \tag{7}
$$

In particular $|g|=O(1)$ by the score restrictions. From the integer states, $c\in 3^{-\max(0,-g)}\mathbb Z$. It has magnitude $O(n)$ since only bounded prefixes were deleted from positive words. Thus only $O(n)$ choices for the entire comparison, including the short words $z,z'$, are needed. Constants throughout this subsection may depend on the fixed cutoffs.

**Claim.** Except on $o(M_n)$ launches, any such comparison that actually meets at its advertised length already agrees as an affine identity on the corresponding prefixes within the first $\lfloor n/5\rfloor$ aligned steps.

For each candidate relation run the two parity words from $t$ and $t'=3^{-g}(t-c)$, initially on binary integers (2-adics). The first word $u$ is supplied with independent Bernoulli-$p$ symbols before imposing its constraints. After fixing $z$, these are the remaining symbols of the original tilted word. The second word is a triangular function of the first, since the affine multiplier is odd in the 2-adic sense. More explicitly at aligned date $i$,

$$
t_i=3^{j_i}t'_i+c_i,\qquad j_i=g+Q_i(u)-Q_i(u').
$$

Here $c_i$ is known from the past, is 2-adically integral, and satisfies $c_{i+1}=(3^{e_i}c_i+e_i-3^{j_{i+1}}e'_i)/2$, with symbols indexed within the aligned words. Thus a mismatch is predictable before drawing $e_i$. For the total number of mismatches $N$ and $\Delta=q(u')-q(u)$, choose $0<\tau<\log(p/(1-p))$ and $\eta>0$ so that

$$
e^\eta((1-p)e^\tau+p e^{-\tau})\le1.
$$

Iteration gives $\mathbf E_p\exp(\eta N+\tau\Delta)\le1$, since on a mismatch $\Delta$ increments by $1-2e_i$. An actual candidate needs $\Delta=g$. Hence $N\le C\log n$ except at arbitrarily small inverse-polynomial cost by choosing $C$ large. This absorbs the polynomial list, the factor $n^{3/2}$ for the conditioning and counting conversion, and any fixed number of count choices.

For a successful comparison with this mismatch bound we have $|j_i|\le C\log n+O(1)$. During a run of agreements with $j_i\ne0$, a run of length $r$ requires $t_i\equiv t'_i\pmod {2^r}$. This fixes $t_i$ modulo $2^{\max(0,r-v_2(3^{j_i}-1))}$ if soluble. The valuation is $O(1+\log(1+|j_i|))$ by factoring powers of 3, also for negative $j_i$. The fixed residue prescribes that many next symbols of $u$, with conditional probability at most $p$ to that power. A union bound over candidates and dates excludes runs longer than $C'\log n$ at the same negligible cost. This estimate is taken before conditioning on success or on the mismatch bound, testing only the current gap range.

At $j_i=0$ with $c_i\ne0$, an actual comparison has a nonzero integer difference $c_i$. The agreement length is at most $\log_2|c_i|$. To bound it, discard original words with $\max_i |S_i(w)|>n^{2/3}$ at exponentially small cost in $n^{1/3}$ under the centered tilted walk. For the aligned prefixes $u_i,u'_i$ of length $i$,

$$
c_i=2^{S(u_i)}(c+R(u_i)-3^g R(u'_i)).
$$

Both intercepts are $O(n)$ by positivity of the original two words and bounded deleted prefixes. Thus every such run has length at most $n^{2/3}+O(\log n)$. With at most $C\log n$ mismatches all these runs together cover only $o(n)$ steps. The remaining case $j_i=c_i=0$ must occur before $n/5$. This proves the claim.

**Implementing the test without the hidden pairs.** Enumerate the stated bounded gaps, short prefixes and the $O(n)$ possible constants in (7). Solve for the ordinary candidate

$$
m=2^{a'}3^{-q(z')-g}\left(2^{S(z)}(x+R(z))-c\right)-R(z').
$$

This is an affine expression with denominators dividing a fixed $2^C3^K$. Integrality and compatibility with $z'$ use only these residues, increasing $C$ to check $m\bmod 2^{a'}$. The initial parity prefix supplies the binary residue of $x$. The slope belongs to a fixed positive finite list, and the intercept is $O(n)$, so $0<m<x$ is decided from the slope and, at equality, the intercept, for all retained large $x$. The first $n/5$ aligned steps are visible in the retained initial third. Test for $j_i=c_i=0$ there. Any positive detection gives an actual smaller meeting by extension to date $n$, even if some other formal competitor constraints were relaxed. Conversely the claim detects every needed comparison apart from the charged errors.

Combining the three length ranges and (3) proves the stated approximation. Only fixed cutoffs are used before taking $n\to\infty$. This completes the proposed proof.

## 5. How I would try to break or extend the argument

1. **Review §4.4 first.** It must give an actual early equality with the correct offset of clocks. Agreement of parity words alone is insufficient. The second sensitive point is paying for late competitors in §4.1 with the original target fixed.
2. **Test the range of the leading-zero law.** Define $R_n(s)=2^s|A(n+s;n)|/|A_{n+s}|$. The prediction for each fixed $s$ is $R_n(s)\to1$. Study its largest useful range in $s$ and the distinct question of a one-sided bound on highly atypical prefixes. A longer history under $A_{n+s}$ is a new conditioning event, so iterating a fixed-block statement as independent trials would be unjustified.
3. **Measure how the estimate deteriorates for fixed ordinary sources.** If this route gets only a bound for a small linear fraction of leading bits, it remains far from ruling out a single exceptional source. The next calculation quantifies the gap.
4. **Keep a second, component-sensitive test.** [PR 250, Rotation](https://github.com/GettysburgResearch/collatz/blob/d125a0f98e556a322b4c3b06eff39ca3eb7c9132/research/tate-20261220/adjacent/ROTATION.md) and the newer [Window](https://github.com/GettysburgResearch/collatz/blob/1a502e7693f7783b56fdfd5b3653688060bfedb8/research/tate-20261220/adjacent/WINDOW.md) propose that full Collatz is equivalent to a little-oh improvement on the inverse-square-root nonmeeting rate after adjacent rational histories land on the integers, for any deterministic diverging meeting budget. [PR 248, Lags](https://github.com/GettysburgResearch/collatz/blob/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220/coupled/LAGS.md) gives another component-sensitive criterion on ordinary starts. Neither follows from (1). The exceptional pair law after failed early synchronization is the relevant conditional experiment.

### Why the all-zero prefix matters

Let $A^*_t$ use weak growth $T^i x\ge x$ and exclude 1, keeping the least-ancestor condition. Then $|A^*_t|\ll M_t$ by §2. The large-launch argument there shows that replacing $A_t$ by $A^*_t$ adds at most $2^{0.8t}$ points for large $t$, so (1) holds for this version too under the same inputs. If any positive integer fails, choose the smallest failing integer. Its entire orbit stays at or above it. No smaller input can ever reach a point on this orbit. Thus this one integer belongs to $A^*_t$ for every sufficiently large $t$, even if the orbit returns to equality.

Take $X$ uniform in $A^*_t$. To rule out both kinds of counterexample it suffices to have $n\to\infty$, $t>n$, along some sequence with

$$
\Pr[X<2^n]\ll 2^{-(t-n)},\qquad t/n>1/(1-H)+\delta
$$

for fixed $\delta>0$. Indeed the number of such launches is then $O(2^{n-(1-H)t}t^{-3/2})=o(1)$. The critical ratio is about 19.98. More generally one can lose some accuracy at greater ratios. The desired probability is the product of successive probabilities of a zero given that all previous leading bits were zero. With $t/n\to\infty$, even a bound on their **geometric mean** strictly below $2^{-H}\approx0.51765$ by a fixed margin would suffice. If a prefix already has zero probability the count is zero without further conditioning.

These sufficient conditions are extremely strong. They demand control on exponentially rare events. Even a TV bound tending to zero on long words would be insufficient unless its error were small relative to the event of interest. The source of randomness retained in §3 also has a strict limit. With $Z$ fixed there are at most $2^{n/12+O(1)}$ possible orientations. Uniformity of a much longer word conditional on this same record is impossible by support size. A proof must expose less information or exploit a one-sided arithmetic obstruction peculiar to the all-zero prefix. As a check on overly general claims, [PR 248, Ones](https://github.com/GettysburgResearch/collatz/blob/b6340f3ad37a8c43cca75526ef0cd37284bd189e/research/complexity-20261220/response/ONES.md) shows how padding with ones can transmit signed dynamics in a related coupled parity experiment.

## 6. Finite diagnostic

The following counts are from the embedded C++17 program. TV compares all 64 six-bit parity patterns with uniform. One can count $T^n x\bmod64$ instead because the parity bijection merely permutes those bins. These are marginal diagnostics, not a numerical test of the full conditional theorem.

| $n$ | Growth survivors | Least ancestors | Odd next in $A_n$ | Odd fraction | Six-bit TV |
|---:|---:|---:|---:|---:|---:|
| 16 | 2,114 | 646 | 327 | 0.506192 | 0.108940 |
| 18 | 7,495 | 2,222 | 1,130 | 0.508551 | 0.055609 |
| 20 | 27,328 | 7,656 | 3,822 | 0.499216 | 0.037030 |
| 22 | 93,222 | 25,234 | 12,653 | 0.501427 | 0.020873 |
| 24 | 286,581 | 83,305 | 41,706 | 0.500642 | 0.009413 |
| 25 | 573,162 | 155,250 | 77,559 | 0.499575 | 0.006136 |

There is also a useful check of the input side. At $t=25$ the least-ancestor population has 155,250 elements. Here are the counts with the first $s$ high bits all zero.

| $s$ | Observed | $155250/2^s$ |
|---:|---:|---:|
| 1 | 77,692 | 77,625 |
| 4 | 9,774 | 9,703.125 |
| 8 | 602 | 606.445 |
| 10 | 153 | 151.611 |
| 12 | 32 | 37.903 |
| 16 | 3 | 2.369 |
| 20 | 1 | 0.148 |

The last point is 27. Its first contact with the orbit of a smaller launch is at shortcut date 59, at 23. Thus it can represent a large relative deviation even in an experiment with a very fair next-bit marginal. This is a finite illustration, not evidence against the fixed-size limit.

Process all sources in increasing order. Mark their full forward orbits through the first previously seen point. Each older orbit already has its entire future marked. A new cycle would trip an assertion. Thus in the tested range the first contact with a marked state decides the unrestricted ancestor test. The program prints $n$ followed by three groups for $G_n$, $A_n$, and the top half of $A_n$. Each group gives size, odd count, odd fraction, three-bit TV and six-bit TV. The remaining entries are counts in $A_n$ with at least $k$ leading zeros for $k=1,\ldots,n-1$. Compile with assertions enabled using e.g. `g++ -O3 -std=c++17 survivor.cpp -o survivor`.

```cpp
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iomanip>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
U step(U x){
    assert(x <= (UINT64_MAX-1)/3);
    return (x&1)? (3*x+1)/2:x/2;
}
struct Row{
    array<U,64> hits{};
    U tot=0,odd=0;
    void add(U y){++hits[y&63]; ++tot; odd+=y&1;}
    double tv(unsigned b) const{
        int m=1<<b;
        U s=0;
        for(int i=0;i<m;++i){
            U h=0;
            for(int j=i;j<64;j+=m)h+=hits[j];
            s+=llabs((long long)(m*h)-(long long)tot);
        }
        return double(s)/(2*m*tot);
    }
    void show(){cout<<" "<<tot<<" "<<odd<<" "<<double(odd)/tot<<" "<<tv(3)<<" "<<tv(6);}
};
int main(){
    constexpr int N=25;
    vector<bool> lo(1ULL<<(N+5));
    unordered_set<U> hi;
    auto insert=[&](U y){
        if(y>=lo.size())return hi.insert(y).second;
        if(lo[y])return false;
        lo[y]=true; return true;
    };
    insert(1);insert(2);
    vector<U> path;
    U lead[N+1][N+1]={};
    Row a[N+1],g[N+1],b[N+1];
    for(U x=2; x<(1ULL<<N); ++x){
        U y=x;
        path.clear();
        while(insert(y)){
            path.push_back(y);
            assert(path.size()<5000);
            y=step(y);
        }
        // Require a hit in an older orbit, never a new cycle.
        for(U t:path)assert(t!=y);
        if(x==27)assert(path.size()==59 && y==23);
        if(!(x&1))continue;
        int h=64-__builtin_clzll(x);
        y=x;
        for(int i=1;i<=N;++i){
            y=step(y);
            if(y<=x)break;
            if(i<h || i<8)continue;
            g[i].add(y);
            if(i<(int)path.size()){
                a[i].add(y);
                if(i==25 && x<32)assert(x==27);
                ++lead[i][i-h];
                if(i==h)b[i].add(y);
            }
        }
    }
    cout<<setprecision(6);
    for(int n=8;n<=N;++n){
        cout<<n;g[n].show();a[n].show();b[n].show();
        U c=a[n].tot;
        for(int k=1;k<n;k++){
            c-=lead[n][k-1];
            cout<<" "<<c;
        }
        cout<<endl;
    }
}
```
