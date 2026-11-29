# Paired first landings on the two sides of an ordinary cut

**Proposed written theorem, conditional on the published analytic input below.** Put $U(x)=(3x+1)/2^{v_2(3x+1)}$ on positive odd integers. A cut has integer center $n$ and real radius $H$. Write $Y=\lceil4N/H\rceil$. There are absolute constants $c,C,\epsilon>0$ with the following conclusions as $H,N/H\to\infty$. Apart from at most
\[
 C N\{\exp(-c\sqrt{\log H})+(H/N)^c\}                                 \tag{1}
\]
centers in $[N,2N]\cap\mathbb Z$, there are at least $cH$ **pairwise site-disjoint pairs** of odd integers, one site in each of
\[
 [n-H,n-\epsilon H],\qquad[n+\epsilon H,n+H].                         \tag{2}
\]
Both members of each pair have the *same first odd landing* at or below $Y$, at the *same* odd depth and *same* shortcut depth. Among all ordered left/right choices there are at least $cH^2/\sqrt{\log H}$ such pairs, allowing reuse of sites in this second count.

More precisely, there are at least $c\sqrt{\log H}$ distinct depths $d=\log H/\log(4/3)+O(\sqrt{\log H})$ where one common target $y=y(n,d)$ has at least $cH/\sqrt{\log H}$ distinct first-landing sources in **each** shoulder in (2). Every constituent odd step contributes its valuation to the shortcut depth, which here is exactly $s_d=\lceil d\log_2 3+\log_2 H\rceil$. The full, unshortened clock to this odd target is $s_d+d$. If the threshold is checked after every shortcut or unshortened step, both starts first reach the same, possibly even, value $2^j y$, where $j=\lfloor\log_2(Y/y)\rfloor$. Their common dates at this earlier landing are $s_d-j$ and $s_d+d-j$, respectively. The constants are absolute and may be small.

## Retained central words

Define $S_i=e_1+\cdots+e_i$, $A_i=3^i2^{-S_i}$, $B_i=\sum_{j=1}^i3^{j-1}2^{-S_j}$ for a word of positive exponents in **inverse** order, beginning at its target. The $i$-th inverse state at an admissible target $z$ is $(z-B_i)/A_i$. A complete congruence $z\equiv B_k\pmod{3^k}$ makes every odd inverse step integral, by reducing modulo $3^i$ and successively dividing out the odd prime. Each reconstructed parent is odd. Definiteness of the gap word follows from the valuation of $3x+1$.

We use Weaver's retained floor at equation (39). There are a fixed unit cylinder $\mathcal C=z_0+3^q\mathbb Z_3$ and constants $R_0,B_0,c_0,k_0>0$ such that, for every $z\in\mathcal C$, $k\ge k_0$, and integer $|t-2k|\le2\sqrt k$, at least $c_0 2^t/(3^k\sqrt k)$ compatible words of length $k$, total $t$, satisfy $A_i\le R_0$ for all $i\le k$ and $B_k\le B_0$. This count follows from (39), since the geometric product probability of each word is $2^{-t}$, and on this window $2^{-t}\binom{t-1}{k-1}\gg k^{-1/2}$. The quantifier over $z$ includes every positive representative, and the same cylinder and constants work simultaneously. Weaver's Theorem 14 uses this input for octave-scale one-target first-landings. Here the two different first inverse moves and local success frequency supply different conclusions. The underlying analytic estimate has a written external proof. No Lean compilation of it is asserted. [Lyapunov Weaver, *First-landing bounds and canonical inverse laws for Collatz*, Lemma 13 and Theorem 14](https://rstation.ai/problems/collatz/papers/12).

## Two separated banks at one target

Choose fixed, sufficiently large $e_-<e_+$ congruent modulo $\varphi(3^{q+1})$. Write $a=2^{-e_-}$. Require
\[
 a(1+3B_0)\le1/10,\qquad 3a\max(1,R_0)<1/40,\qquad
 2^{-e_+}(1+3B_0)\le a/8.
\]
With $M=2\cdot3^{q+1}$, choose the odd residue $y_0\bmod M$ defined by $2^{e_-}y_0\equiv1+3z_0\pmod{3^{q+1}}$. Thus for each $y\equiv y_0\pmod M$, both first inverse parents $(2^{e_\pm}y-1)/3$ belong to the required cylinder. Put $J=[a/3,a/2]$ and
\[
 h_d=2^{s_d}/3^d\in[H,2H),\qquad
 |d-\log H/\log(4/3)|\le c_1\sqrt{\log H}.                          \tag{3}
\]
Take $c_1>0$ small and absolute. For large $H$, both $t=s_d-e_\pm$, $k=d-1$ obey the retained-word central condition. This follows by writing $s_d-2d=\log_2 H-d\log_2(4/3)+O(1)$.

A favorable depth at $n$ has $y\equiv y_0\pmod M$ with $y-n/h_d\in J$. Such a $y$ is unique and lies in $[N/(2H),2N/H+1]$. Attach each compatible suffix to its chosen first inverse move. At full depth the offset for the resulting word is $\beta=2^{-e_\pm}(1+3B_k)$, so that both types have $0<\beta\le1/10$. The smaller $e_-$ gives $\beta\ge a$, the larger $e_+$ gives $\beta\le a/8$. Hence the actual starts $h_d(y-\beta)$ are in opposite shoulders (2), with $\epsilon=a/8$ sufficient. On every nonempty inverse prefix the forward multiplier is at most $3a\max(1,R_0)<1/40$, and its offset is at most $1/10$ by monotonicity. Every reconstructed state on these prefixes therefore exceeds $40(y-1/10)>Y$ once $N/H$ is larger than an absolute constant. The final forward target $y$ is below $Y$. This proves the first odd landing. Every even state on a previous complete run exceeds the next odd state, which is still above $Y$. The last run descends past $Y$ by successive halvings on the way to $y$, from a first even numerator $2^{e_\pm}y=3I_{e_\pm}(y)+1>3Y$. Hence both trajectories have the stated common first landing when even states are tested as well. Here $I_e(y)=(2^e y-1)/3$. Both banks have size at least
\[
 c_0\,\frac{2^{s_d-e_\pm}}{3^{d-1}\sqrt{d-1}}
    \gg \frac{H}{\sqrt{\log H}}.                                     \tag{4}
\]
Distinct words at fixed $d$ give distinct sites. A site used at two different depths would have two different first-landing depths below the same $Y$, which is impossible.

## Many favorable dates for most centers

The test at date $d$ is
\[
 \left\{\frac{3^d n}{M2^{s_d}}\right\}\in I,\qquad
 I=(y_0-J)/M\pmod1.                                                   \tag{5}
\]
Choose an interval $I'$ strictly inside $I$ with half its length. Consider consecutive dates $[u,v]$ of (3) and the real period
\[
 P=M h_u 2^{s_v-s_u}\ll H\exp(C(v-u)).
\]
On every full real period, a uniform center $x$ gives variable $z=x/P\bmod1$ uniform on the circle. Test (5), using $I'$, becomes $3^{d-u}2^{s_v-s_d}z\bmod1\in I'$. Write $z=(b+\xi)/2^{s_v-s_u}$, where $b$ is uniform on the corresponding complete integer residue system and $\xi$ is independent uniform on $[0,1)$. At date $d$ the tested fractional part equals
\[
 \left\{3^{d-u}(b+\xi)/2^{s_d-s_u}\right\}.
\]
Fix a constant $R$ with $2^{-R}\le |I'|/4$. On dates separated by $R$, conditional on $\xi$ and the previously exposed lower $s_{d-R}-s_u$ bits of $b$, the new bits form an independent uniform block of length $s_d-s_{d-R}\ge R$. Since $3^{d-u}$ is odd, the displayed fraction is uniform on a translated mesh of spacing at most $2^{-R}$. Its conditional probability of falling in $I'$ is at least $|I'|/2$. Start these tests at $u+R$. Consequently the portion of a full period with fewer than $c_2(v-u+1)$ successes is at most $C\exp(-c_3(v-u+1))$. For instance this follows by applying the bounded-difference martingale inequality to the sum of the success indicators minus their conditional expectations, on the filtration of exposed bits and $\xi$.

For integer $n\in[N,2N]$, a failure to reach this count for $I$ implies failure for $I'$ on every $x\in[n,n+1]$, provided $H$ is large. Indeed each argument moves by at most $1/(MH)$, less than the margin from $I'$ to the complement of $I$. Integrating on $[N,2N+1]$ costs at most $O(P/N)$ additional relative error for incomplete periods.

Partition the entire central window (3) into consecutive blocks of lengths between $K$ and $2K$, where $K\asymp\min(\sqrt{\log H},c_4\log(N/H))$, taking the implicit constants and $c_4$ small. Then $P/N\ll(H/N)^{1/2}$ in each block. The mean fraction of failed blocks, over the integer centers, is $O(\exp(-c_3 K)+(H/N)^{1/2})$. Markov's inequality bounds the fraction of centers failing at least half the blocks by the same expression up to an absolute factor. This proves (1) and gives at least $c\sqrt{\log H}$ favorable dates outside that set. Use (4) at each date and take any matching between its two banks of the indicated size. Disjointness across dates proves the first count. Taking every left/right choice at each date and adding proves the second.

## Fixed macroscopic ratios, including prescribed low targets

For each fixed $A\le B$ with $A$ larger than a sufficiently large absolute constant, the same counts hold for **every** center once $H\to\infty$, $A\le N/H\le B$. The onset may depend on $B$. To see this, keep $t=n/H\in[A,2B]$ fixed for the current center. As $d$ ranges in (3), $n/h_d=t2^{-\{ -d\log_2 3-\log_2 H\}}$. The irrational rotation by $-\log_2 3$ has interval discrepancy tending to zero on long consecutive blocks, uniformly in the starting phase and in interval endpoints. On $0\le v<1$, the successful set $t2^{-v}\in y_0+M\mathbb Z-J$ is a union of $O_B(1)$ intervals, of total length bounded below by an absolute positive constant when $t\ge A\gg M$. In fact the segment $[t/2,t]$ contains $\gg t/M$ full translated copies of $-J$; pulling back each copy to $v$ costs a Jacobian bounded below by $1/(t\log 2)$. This proves the assertion. For a *specified* $y\equiv y_0\pmod M$ with $y-J\subset[t/2,t]$, the same calculation gives at least $c\sqrt{\log H}/B$ dates at that particular $y$, for sufficiently large $H$ depending on $B$. The path and disjointness proofs remain valid.

## Scope for component boundaries

For any invariant binary label, an opposing pair of pure shoulders of the form (2) is impossible at a good center. More quantitatively at least $cH$ sites in their union must disagree with the assignment of one color to the entire left and the other to the entire right: each site-disjoint matching edge forces an error. This bounds a specified pair of nearly pure shoulders. A single adjacent boundary or a persistent path of refined adjacent boundaries does not entail such shoulder purity. Secondary crossings inside either shoulder might supply all the errors.

For $N/H\to\infty$ the common target itself tends to infinity, and all preceding odd states exceed $Y$. Thus the constructed matching preserves every label satisfying $f(x)=f(U(x))$ outside a fixed finite set. In particular the nonconstant visit-to-five mark passes the mesoscopic matching test. A proof contracting true persistent boundaries would need an additional mechanism that distinguishes the actual low edges or forces enough regularity on *all* subsidiary crossings. At a fixed macroscopic ratio the prescribed-target result can instead see a fixed ordinary low target; its positive density in both shoulders alone leaves room for other terminal marks.

The PR222 isolation argument transports two selected inverse words under an existing monochromatic-shoulder hypothesis. The present theorem counts many actual first-landing sources at common dates and targets, without a monochromatic hypothesis. Its exceptional set is a density bound, and can contain every center selected by a particular persistent path. [PR222, isolated-boundary congruences](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/arithmetic/ISOLATED_BOUNDARY_CONGRUENCES.md).
