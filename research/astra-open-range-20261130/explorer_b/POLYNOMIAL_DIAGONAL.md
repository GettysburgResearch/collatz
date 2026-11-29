# The actual square diagonal and fixed polynomial families at their native clocks

**PROPOSED written theorem, pending independent review.** Let $T$ be the one-halving shortcut map. For binary Haar-almost every $x$, the synchronized pair of parity streams from $x$ and $x^2$ has every specified pair of length-$k$ words with limiting frequency $4^{-k}$. The same holds for $F(x),G(x)$ for any two nonconstant integer polynomials whose derivative ratio $G'/F'$ is nonconstant. All such pairs can be imposed at once. For fixed polynomials $F_1,\ldots,F_m$ with these pairwise hypotheses, the vector of odd-count processes on the true $m$ trajectories, centered at half the elapsed time and divided by $\sqrt N/2$ on a horizon of $N$, converges in law to $m$ independent Brownian motions. In particular $x,x^2,\ldots,x^m$ have independent Brownian grade fluctuations in this sense. Full joint word normality for triples is not deduced from pair normality.

The proof extends the [paired affine entropy argument](AFFINE_JOINT_NORMALITY.md). The curved case uses an elementary polynomial sublevel bound in place of lower bounds for linear forms in logarithms. The final section states ordinary and prime specializations. None assumes any claim about convergence of squares.

## Correcting the clock of each polynomial separately

Exclude the finite set of exact roots of all $F_j'$. For each remaining $x$, choose a cylinder $x=a+2^h z$, with $a$ its least representative, on which $e_j=v_2(F'_j(a))<h$ is constant for every $j$. The least such $h$ gives a countable disjoint partition up to the excluded null set. Condition on one cell, so $z$ is Haar. The first $h+e_j$ shortcut bits of $F_j(x)$ are fixed there. Indeed
$$
 \frac{F_j(a+2^hz)-F_j(a)}{2^{h+e_j}}
       = \frac{F_j'(a)}{2^{e_j}}z+2^{h-e_j}P_j(z),
$$
where $P_j$ has integer coefficients and only terms of degree at least two. Apply the affine formula for the fixed $h+e_j$ bits. The new initial $j$-arm is the integer polynomial
$$
  f_j(z)=T^{h+e_j}F_j(a)
        +3^{q_j}\,\frac{F_j(a+2^hz)-F_j(a)}{2^{h+e_j}},
$$
with $q_j$ the number of odd departures in those bits. Its linear coefficient is odd and every higher coefficient is even. Each $f_j$ preserves binary distances, since its divided difference at two arguments is odd; it permutes every binary residue ring. The ratio $f_j'/f_i'$ differs from $(F'_j/F'_i)(a+2^h z)$ by a nonzero rational constant, so remains nonconstant.

For odd $x$, the second arm of the square pair is advanced one tick further than the first, since $v_2((x^2)')=1$. Even $x$ uses its own finite valuation cell. Equal valuations of $x$ and $x^2$ would give the wrong clock on the odd cell. After proving the aligned pair conclusion, desynchronize by applying $T^{e_{\max}-e_i}$ and $T^{e_{\max}-e_j}$ in the respective coordinates. These continuous transformations preserve product Haar. Removing the resulting common finite prefix recovers the claimed original synchronized pair. For grade fluctuations each finite clock change costs only a fixed number of terms. The constants here may depend on the conditioned cell, which has been fixed before taking $N\to\infty$. Bounded convergence over the countable partition gives the unconditioned assertions.

## The derivative along the one free input

Fix two normalized arms $f,g$ from the preceding section and set $\theta(z)=g'(z)/f'(z)\in\mathbb Z_2^\times$. Use the filtration of the first $t$ bits of their common parameter $z$. On a cell $z=r+2^t w$, with $w$ fresh Haar and $A_t,B_t$ the current odd grades, the actual states are respectively
$$
 u_0+3^{A_t}(f'(r)w+2^t P(w)),\qquad
 v_0+3^{B_t}(g'(r)w+2^t Q(w)),                                       \tag{1}
$$
where $P,Q\in\mathbb Z_2[w]$ have no terms of degree below two. The identity uses binomial expansion and the exact prefix affine formulas. Both parities at the next date are separately fair, interchangeable with the next common free bit. For $t=0$ this follows from the initial even nonlinear coefficients. Thus their mismatch is predictable. The sequence $S_i$ of their grade differences at successive genuine jumps is the simple symmetric random walk. All its waiting times are finite: at any fixed prefix the two transformed polynomials in (1) cannot be identically equal under the derivative-ratio hypothesis. Indefinitely agreeing parity words require equality of their current states, which holds on a null set of parameters by the finite root bound. The jump sign is fair conditional on the history just before its impending jump.

For an actual parameter $z$, define $V_z(s)=v_2(3^s\theta(z)-1)$. Almost surely there is a finite constant $C_z$ such that
$$
                V_z(s)\le C_z\log(2+|s|) \qquad(s\in\mathbb Z).       \tag{2}
$$
To see the uniform sublevel estimate, write $\theta=A/B$, where $A,B$ are the two derivative polynomials and $B$ is everywhere a unit. Their coefficient vectors have a nonzero $2$-by-$2$ minor since their ratio is nonconstant. For each $b\in\mathbb Z_2^\times$, the maximum binary absolute value of the coefficients of $A-bB$ is at least $2^{-C}$ with $C$ fixed, by the minor and $B$'s coefficient bound. Let $D=\max(\deg A,\deg B)\ge1$. If $D+1$ elements satisfying $v_2(A(z)-bB(z))\ge l$ occupy distinct classes modulo $2^j$, their pairwise differences have valuation at most $j-1$. Interpolation at these elements bounds the binary norms of every coefficient of $A-bB$ by $2^{-l+D(j-1)}$, since the Lagrange basis numerators have integral coefficients. For $j=\lfloor(l-C)/(D)\rfloor$ and large $l$, this contradicts the coefficient lower bound. Thus the Haar measure of that set is $O_F(2^{-l/D})$, uniformly in $b$. Take $b=3^{-s}$ and $l=\lceil3D\log_2(2+|s|)\rceil$. These probabilities are summable over signed $s$. Borel–Cantelli and the exclusion of countably many finite exact-root sets prove (2).

At a jump-period start $t$ with current grade $s=S_i$, if $v_2(3^s g'(r)-f'(r))=V<t$, the valuation agrees with $V_z(s)$ on the entire cell. In the difference of (1), factor $2^V$ from all nonconstant terms. The resulting polynomial has odd linear coefficient and even higher coefficients, hence permutes every residue ring. The full waiting time $W_i$, including its concluding jump, therefore satisfies the conditional tail bound
$$
                  \Pr(W_i>u\mid\text{past})\le \min(1,2^{V-u}).        \tag{3}
$$
If the constant term has incompatible valuation the probability can be zero. This argument controls even $u>t$ on these good cells. Linearization modulo $2^t$ alone would not do that.

Here are details for the random derivative in the residence-time proof. For integer $K\ge1$, retain a jump period in the martingale sum only on the *predictable* event that its start has the preceding $V<t$ and $V\le K\log(i+2)$. On this event multiply the difference between $W_i$ and its conditional mean by the indicator of $S_i=c\bmod M$, for any fixed $c,M$. One can center $1_{\rm retained}W_i$ directly, without using an untruncated mean on the complementary event. Conditional second moments for these retained variables are $O_K(\log^2(i+2))$ by (3), so their centered averages tend to zero a.s. simultaneously for every $K,c,M$. On each sample satisfying (2) choose an integer $K$ sufficiently large. Since $|S_i|\le i$, the jump date $t\ge i$, and $f'(r),g'(r)$ agree with the actual derivatives modulo $2^t$, all its sufficiently late periods are retained. The omissions are finitely many finite physical intervals.

For this fixed sample, the level predicate $V_z(s)\ge l$ still picks at most one residue modulo $2^{l-2}$ for $l\ge3$. Its class is allowed to depend on the entire random parameter. The simple-walk concentration (5) of the affine proof holds *simultaneously for all classes*, so its pathwise intersection and truncation argument applies unchanged to these classes, with the $O_z(\log n)$ bound of (2). Thus the physical level occupation satisfies the same universal $C(k+1)2^{-k}$ bound at modulus $2^{k-2}$ (enlarging $C$). Using an expectation estimate for a residue chosen after seeing the walk would have been insufficient.

At a fixed conductor $2^k$ and any $t\ge k$, the nonlinear terms of (1) vanish modulo that conductor. Conditional character averages at primitive pair frequencies $(u,v)$ therefore vanish unless
$$
                         u+v3^{D_t}\theta(z)=0\bmod 2^k.               \tag{4}
$$
On a given path the required residue of $D_t$ is fixed for all $t$ at this conductor, since $\theta(z)$ is fixed. At each date it is already determined by the revealed prefix. The simultaneous occupation bound, delayed martingale centering of the character, Parseval inequality and invariant block entropy argument in the affine proof now yield product Haar for every empirical limit. This proves pair normality.

On the common normalized cell the vector of centered next parity bits across any fixed finite list of arms forms a bounded vector martingale difference. Every diagonal conditional variance is $1/4$. Every off-diagonal conditional covariance is $+1/4$ on predictable agreements, $-1/4$ otherwise, and its time average vanishes by the pair theorem. The martingale functional CLT gives the independent Brownian limit, then the finite clock shifts above recover the original processes. In particular correlations of three or more one-step signs need not be evaluated for this Gaussian claim.

## What transfers to positive ordinary integers

Let $n$ be uniform on $(X,2X]$ and use positive-leading polynomials for positive ordinary trajectories. Fixed synchronized length-$k$ pattern frequencies evaluated over the first $N=N(X)\to\infty$ dates tend in probability to the asserted value whenever $2^{N+k}=O(X)$. For the nondegenerate functional grade law the sufficient hypothesis is $2^{N+k}=o(X)$. The source is a parameter $n$ of size $X$ even when a polynomial value is of size $X^m$. Every test depends on that parameter modulo $2^{N+k}$: integer polynomials preserve congruences and a shortcut parity prefix consumes one bit per step. The direct ordinary transfer thus requires no uniform bound on the random local normalization shifts; it applies to the original synchronized observation.

For uniform prime $n$ in the same octave the frequency conclusion holds unconditionally at $N\le(1-\epsilon)\log_2 X$ for any fixed $\epsilon>0$, by the single-class Brun–Titchmarsh domination in the affine proof. Under Dirichlet GRH the independent Brownian laws transfer for $N\le(1/2-\epsilon)\log_2 X$. Indeed the standard GRH prime count on each odd class modulo $2^{N+k}$ differs from its common main term by $O(\sqrt X\log^2 X)$ even in the Chebyshev-weighted formulation. Summing the absolute error over the $O(2^{N+k})$ classes and dividing by $X$ gives $o(1)$. Prime powers cost $o(X)$ in total, and partial summation or the near-constant octave logarithm converts to the uniform prime law. The reference law is Haar conditioned on odd input, which we may impose by a fixed initial cylinder in the preceding argument. Dirichlet GRH only enters this last prime Gaussian statement. [Davenport, *Multiplicative Number Theory*, §§19–20, explicit formula](https://doi.org/10.1007/978-1-4757-5927-3) · [Sutherland's external independent verification record for ShortGRH at commit 72fead102f663d5c7a407964a13dc0cf9d977207; no local rebuild](https://math.mit.edu/~drew/shortgrh/).

For example on the prime-square diagonal the ordinal count of dates with one odd departure and one even departure on the two synchronized paths is $(1/2+o_{\Pr}(1))N$. For ordinary parameters the two native log-descent fluctuations also have independent Gaussian limits on these horizons if every observed path stays polynomially large. This latter condition holds, for example, at $N\le(1-\epsilon)\log_2 X$ when both polynomials have positive degree and grow at least linearly: throughout the observed interval all inputs exceed a constant times $X^\epsilon$, bounding the sum of additive log tolls by $O_F(NX^{-\epsilon})$.

**OPEN.** This result reaches the exact square and prime-square sources under a growing ordinary parameter. Its clock is controlled by the number of binary digits of the parameter. It does not supply a visit to an arbitrarily prescribed fixed low target from a square, the component density on squares, or a property of the full forward trajectory of any fixed integer. The near-equal prime-product first-landing theorem of PR224 has a different strength and applies to a different source set.

## Local finite checks

Lean 4.36.0 with Std and warnings as errors compiled the six finite integer declarations in [JointParity.lean](JointParity.lean). They include the exact affine lift at every integer clock and the unequal-clock square lift on odd classes modulo four. The printed axioms for the six roots were contained in propext, Classical.choice and Quot.sound. No asymptotic assertion was checked by Lean. Ordinary and optimized Python both ran [check_joint_parity.py](check_joint_parity.py) successfully with 8,032 cells, 59,968 signed or positive lifts and 507,936 exact character histograms; the complete sample digest was 21b76e127da5fc67b3678a33e4d7afd02b9bdefbd1fd55a446325134299a9156. Frequencies were certified by full residue histograms, without floating-point root-of-unity comparisons.
