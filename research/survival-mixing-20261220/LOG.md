# Relative leading-zero probabilities and post-horizon mixing

**PROPOSED.** This strengthens [the first note](Collatz-Mixing-After-Survival.md), using the new [two-shift lemma](SCALES.md) and the same inputs for least ancestors. The first note is preserved as imported. Symbols in this file use its convention that $Q_i$ counts departures through $i$ individual shortcut steps. In the scale argument $Q_i$ instead counts the first $2i$ positions.

## 1. Claim

Use $G_n,A_n,Z$ from the first note and $T(2x)=x,\ T(2x+1)=3x+2$. For $X$ uniform on $E_n$, either $G_n$ or $A_n$, set
$$
L_b=\lfloor 2^bX/2^n\rfloor,\qquad Y=T^n X,\qquad W_s=Y\bmod 2^s .
$$
Let $U_k$ be the uniform law on $k$ bits. For **every fixed** $C,A>0$ and $0\le b,s,K\le C\log_2 n$, the proposed conclusion is
$$
d_{\rm TV}\big(\mathcal L(Z,X\bmod3^K,L_b,W_s),\
                 \mathcal L(Z,X\bmod3^K)\otimes U_b\otimes U_s\big)
                 \ll_{C,A}n^{-A}.                              \tag{1}
$$
On $G_n$ one may further replace $\mathcal L(Z,X\bmod3^K)$ on the right by $\mathcal L(Z)\otimes\mathrm{Unif}(\mathbb Z/3^K)$. There is no such assertion for $A_n$. The same bounds apply to the next $s$ parity symbols by the parity bijection. In particular a maximal coupling with independent uniform bits can retain the record and fail with the probability in (1), averaged over records. This is not a worst-record estimate.

For arbitrary fixed $C,A$ and $0\le k\le C\log_2 n$ it follows that
$$
 |E(n+k;n)|=2^{-k}|E_{n+k}|(1+O_{C,A}(n^{-A})).                \tag{2}
$$
Use (1) at length $n+k$ with $b=k$ and error exponent $A+C+1$. Thus with $H=h_2(\log_3 2)$,
$$
\frac{|E(n+k;n)|}{|E_n|}\asymp 2^{-(1-H)k}.
$$
The ratio of the two $n^{-3/2}$ factors stays bounded above and away from zero. Formula (2) gives the actual marginal at the longer horizon even when the counting prefactors oscillate. In particular the ratio at $k=\lfloor c\log_2 n\rfloor$ is of order $n^{-c(1-H)}$ for any fixed $c>0$.

The same statements hold with growth weak and 1 excluded. Only exponentially few relative exceptions are added by §2 of the first note. For $A_n$ we assume the two proposed inputs from [PR 248, Tail](https://github.com/GettysburgResearch/collatz/blob/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220/growth/TAIL.md) stated in §1 there. For plain $G_n$ the proof uses only elementary estimates and the Subspace Theorem. Constants are ineffective. Nothing below allows $k$ a positive fraction of $n$.

## 2. How to leave enough orientations free

We use $S_i=\lambda Q_i-i$, $\lambda=\log_2 3$, $p=1/\lambda$, $\rho=(1-p)/p$, $M_n=2^{Hn}(1+n)^{-3/2}$. A word is positive if every nonempty prefix has positive score. Write $S(w)=S_n$. We may discard sets of size $O_D(n^{-D}M_n)$ for an arbitrarily large prescribed $D$. Constants and all fixed numbers of subdivisions below may depend on $D$. The order of choices is important.

Partition part of the paired interval of $Z$ into $J$ disjoint windows of comparable lengths separated by gaps at least $c_J n$ for a fixed $c_J>0$. Endpoints are pair boundaries. In each window take the central third, rounded to whole pairs, as its inner band. We use any fixed threshold $F\log n$, $F>0$. Call a window clean if every pair-start score there exceeds $F\log n$. This event is measurable from $Z$. Except for $O_D(n^{-D}M_n)$ positive words, at least one window is clean if $J$ is sufficiently large in terms of $D$. This holds for each fixed $F$.

Indeed use tilted Bernoulli-$p$ probabilities as in §2 of the first note. Impose $S(w)\le H_0\log n$ with $H_0$ sufficiently large, using the factor $\rho^{S(w)/\lambda}$ for the omitted words. If every window contains a low date, fix one date in each. All $J+1$ segments from zero to these dates and then to the end have length $\gg_J n$. Starting at any permitted low height the ballot bound (4) in the first note costs $O_{J,H_0,F}(n^{-3/2}(1+\log n)^3)$ per segment, including the sum over the terminal height bins. There are at most $n^J$ date lists. Multiplying by $2^{Hn}$ to count words gives $O(M_n n^{-J/2}(1+\log n)^{3(J+1)})$ as required. In what follows choose the first clean window.

For a specified window let $Z'$ reveal everything but the orientations in its inner band. This is a refinement of $Z$. On a positive word with this window selected, **all** choices of its orientations are allowed. Intermediate scores change only inside individual pairs, and their start heights are above $F\log n$. Selection remains unchanged. Thus conditional on $Z'$ the orientations are independent fair coins under positive-word counting. The choice of an inner band starting at odd instead of even positions changes the definitions in Scales to $Q_i=Q_{2i+1}(w)$ and $a_i=N-2i-1$ there. Every difference of dates and the proof are unchanged.

For $K'\le C'\log_2 n$ with any fixed $C'$, use $\theta$ of the first note at parameters $s,K'$. For each fixed $P,D'>0$ and $0<|h|\le n^P$, on positive words in the selected window the estimate
$$
\mathbf E\big[{\bf1}_{\rm selected}
      |\mathbf E(e^{2\pi i h\theta}\mid Z')|\big]\ll n^{-D'}       \tag{3}
$$
holds, using the uniform positive-word law for both expectations. To see this, choose $L$ in Scales (1) making $\cos(\pi/100)^{L\log n}\le n^{-D'-1}$. Its exceptional probability under the tilted law can be taken smaller than $n^{-D'-3}$. Conversion to normalized positive-word counting costs only $O(n^{3/2})$, since $S_n>0$. There is no division by the probability of any specific record.

In particular on each selected window the joint subprobability distribution of
$$
                  (Z',X\bmod 3^{K'},L_b,W_s)
$$
differs from its own $Z'$ marginal times three independent uniforms by $O(n^{-D'})$ in sum norm, for arbitrary $D'$. Here is a direct quantitative justification. For the circle partition of size $m=2^{s+b}3^{K'}$, sandwich each indicator of a cell by continuous piecewise linear functions with slopes at most $1/\eta$, modifying only strips of length $O(\eta)$ at the two ends. Enlarge and shrink first by $\eta$ to cover the $O(n2^{-n})$ displacement in decoding (6) of the first note. Convolve with the Fejér kernel of order $R$. Its normalized first circular absolute moment is $O(\log(2R)/R)$ by bounding the kernel by $\min(R,C/(R\|x\|^2))$. Adding or subtracting $O(\log(2R)/(\eta R))$ therefore gives polynomial majorants and minorants with coefficients $O(1)$. Sum over the $m$ cells. Choose $\eta=n^{-P_1}$, $R=\lfloor n^{3P_1}\rfloor$ with $P_1$ large in terms of the degree bound on $m$ and $D'$, then apply (3) with exponent larger than $D'+3P_1+\log_n m+3$. The labeling of cells is a permutation given $Z'$ because $q$ is known. This proves the stated subprobability estimate. It gives (1) for $G_n$ after summing over windows and forgetting extra data.

## 3. The unrestricted ancestor test to inverse-power accuracy

Our objective is an event in $(Z',X\bmod3^{K'})$, on each selected window, differing from $A_n$ by $O_D(M_n n^{-D})$ words among positive words. The refinements $Z'$ may vary with the window and are forgotten at the end. We use the comparisons of §4 of the first note with growing cutoffs. We give the estimates explicitly to avoid assuming uniformity in its fixed cutoff statements.

For clarity, $D$ in the error exponent is a real constant, while $D(v)$ is the affine numerator of a word. Drop $x<2^{0.8n}$ and assume $0<S(w)\le H_0\log n$ as in §2. For each fixed endpoint $Y$ there are $O(n^2)$ candidate $x$ by $x=2^{-S(w)}Y-R(w)$, since $0\le R(w)\le n/3$ and there are at most $n+1$ counts. These and all subsequent discarded cases are error estimates only. They need not be detectable by the event.

As in §4.1, test clocks $l\le n+B$ with $B=\lceil B_0\log n\rceil$. By the last entrance argument and Tail (1) the cost of missing later competitors is $O((1+n^2 B)M_n e^{-cB})$, acceptable for sufficiently large $B_0$. Among the tested competitors take the smallest $m<x$ and an arrival word $v$ of length $l$. Cases with $m<2^{0.8n}$ cost $O(n^3 2^{0.8n})$ by endpoint multiplicity. Otherwise $v$ is positive and $S(v)\ge S(w)$ by §2 of the first note, since the lengths are at most $n+O(\log n)$ and the separation argument holds up to $2n$.

### Uniform score truncation at every possible cut

For $l\le n$ put $d=n-l$, $w=zu$, $|z|=d$. By §4.2 of the first note at fixed $q,z,v$, at most $1+n/3$ words $u$ are possible. In tilted probability
$$
\mathbf P_p(w)
=\mathbf P_p(z)\mathbf P_p(v)\rho^{(S(z)+S(v)-S(w))/\lambda}.
$$
If $S(z)$ or $S(v)$ exceeds $J_0\log n$, positivity of the other implies total count at most
$$
O\left(2^{Hn} n^3\rho^{(J_0-H_0)\log n/\lambda}\right)
$$
after summing over $q,l$ and using total probability at most one on each of $z,v$. Take $J_0$ sufficiently large. Empty $z$ has score zero.

For $n<l\le n+B$ a competitor with $S(v)>J_0\log n$ must have $m<2^{n-r}$ where $r=\lfloor(J_0-H_0)\log n\rfloor-2$. Its positive prefix through $n-r$ costs $O(M_{n-r})$ possibilities. Charge through $O(n^2(B+1))$ possibilities of clocks and endpoint multiplicity. Increasing $J_0$ suffices since $M_{n-r}/M_n\ll 2^{-Hr}$ in this range.

Now take $F>J_0+3$. For the chosen window no cut $d$ can lie in its interior, since the pair-start bound also gives all intermediate scores above $J_0\log n$. The excluded medium-length comparisons in the first note were treated only in aggregate. Here we **retain** them, using their low cut heights to choose the window.

### Cuts after the window

If $l\le n$ and $d$ is at or beyond the end of the window, the number of ones in the suffix **after the inner band** is at least $q(v)$ except on a negligible set. Indeed $q(v)-q(u)=(S(z)+S(v)-S(w))/\lambda=O(\log n)$, and the right margin of the window between the inner band and $d$ has $\gg_J n$ ones except at exponentially small tilted cost. Therefore the required trits of $Y$ are determined by $Z'$. Test all words $v$ in this length and score range by the endpoint congruence and the comparison $S(v)>S(w)$ as in §4.3. Here $l<n$, and an integral inverse is positive since $Y\ge x\ge2^{0.8n}$ and the bound $S(v)\le J_0\log n$ with positivity gives only a polynomial additive term. The test may be exponentially expensive.

### Cuts before the window, including longer competitors

Align the right ends as in §4.4, $w=zu$, $v=z'u'$, $|u|=|u'|$. Now $a=|z|$ can be linear, but $S(z)\le J_0\log n$, and $a'=|z'|\le B$. Most importantly, $z$ is already known from $Z'$. Put $t=T^a x$ and $t'=T^{a'}m$. Again
$$
 t=3^g t'+c,\qquad g=q(u')-q(u),\qquad c=3^g R(u')-R(u).
$$
Then $|g|=O(\log n)$ by the length and score bounds, $|c|\le n^{O(1)}$ by $R(u)\le 2^{S(z)}R(w)$ and the analogous bound for $u'$. Its denominator divides $3^{\max(0,-g)}$. For **each** $d$ expose the prefix $z$ first. Given this prefix there is only a polynomial list of candidates $(z',g,c)$, with degree depending on the chosen cutoffs. We do not sum over exponentially many choices of $z$ at unit weight.

Apply the mismatch argument of §4.4 under tilted independent symbols after this fixed prefix. For each candidate the chance of $\Delta=g$ and $N_{\rm mismatches}>C_1\log n$ is at most $e^{\tau |g|}n^{-\eta C_1}$. Choose $C_1$ to pay for the polynomial list, the $O(n)$ possible cuts, and conversion from tilted probability. For nonzero evolving gaps $|j_i|=O(\log n)$, a run of $C_2\log n$ agreements again costs at most $p^{C_2\log n-O(\log\log n)}$ for each tested position before selection. Choose $C_2$ sufficiently large. For gap zero and nonzero difference, the formula for $c_i$ gives magnitude at most $2^{n^{2/3}}n^{O(1)}$, excluding the negligible event $\max |S_i(w)|>n^{2/3}$. Indeed the two aligned partial intercepts are bounded by a polynomial even though $z$ may be long, since its **score** is logarithmic. These runs have length $O(n^{2/3})$. All steps before exact coalescence together cost $O(n^{2/3}\log n)=o(n)$ except for the stated errors. Since there is a buffer of length $\gg_J n$ before the inner band, this comparison can be read in time.

It remains to verify that the ordinary launch test is visible when $a$ is large. Compute
$$
m=2^{a'}3^{-q(z')-g}(t-c)-R(z').
$$
The needed trits of $t$ are known from $x\bmod3^{K'}$ and $z$ by the affine formula, using $K'=O(\log n)$ sufficiently large for the denominators. The needed binary digits of $t$ are supplied by the parity word **following** $z$, including the $a'$ bits needed to check $z'$. Thus integrality and compatibility are visible. As a function of $x$ the slope of $m$ is $2^{a'-a}3^{q(z)-q(z')-g}$ and the additive term is polynomial in $n$ by the score bounds. Comparison of the slope with one determines $0<m<x$ for retained large $x$ by the same separation at 2 and 3 as in the first note, using the intercept for the exact tie. All candidate score and magnitude restrictions can be imposed from the displayed data, or the test may simply accept an actual smaller meeting from any enumerated candidate. Detect affine coalescence inside the visible buffer. A detection is sound because it gives an actual meeting, and a missed comparison is covered by the preceding bounds.

This proves the claimed event approximation. Increase $K'$ to retain any requested $K$. In §2 the independent uniforms for $L_b,W_s$ survive restriction to this event, with errors controlled in sum norm. Forget all additional data and sum over the fixed windows. Use $|A_n|\gg M_n$ and take the error exponents sufficiently large. This proves (1) under the stated inputs.

## 4. Audit boundary

The count separation in [Scales §2](SCALES.md) and the variable initial cut in §3 here are the most important new steps to check. This argument gives no exponential error estimate for a single prescribed long prefix. It works for any **fixed** polynomial accuracy by changing a finite subdivision and constants, and those choices are not uniform in the requested accuracy. Reapplying (1) conditionally after an unbounded sequence of previous low-probability tests is unsupported.
