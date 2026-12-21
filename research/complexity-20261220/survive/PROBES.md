# Adaptive reads of the surviving launch

**PROPOSED.** A consequence for prediction, strengthening [PR 252, Predict](https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/PREDICT.md). Here the observer may also inspect a bounded number of contiguous blocks of the actual input, chosen adaptively and possibly deep inside the launch. We get a multiplicative estimate for guessing a **linear** number of future symbols.

## 1. Model and claim

Use $T(2x)=x,\ T(2x+1)=3x+2$ and the notation of [Survival](SURVIVAL.md). Fix a nonnegative integer $r$. For some $\delta_r>0$, suppose
$$
                 k+s+\lambda K+u\le\delta_r t.
$$
Draw $X$ uniformly from $G(t;t-k)$ or $A(t;t-k)$. The latter conclusion uses the proposed $|A_t|\gg M_t$ of [Profile §6](PROFILE.md#6-recovering-the-bit-horizon-lower-bound-within-this-argument) and [Ancestors](ANCESTORS.md).

* Give the observer $X\bmod3^K$ and the record $Z$ from Ancestors §5. This includes **every** departure through the first $t$ steps except for orientations of pairs in the interval from one third to one half, and even there all pair sums are given.
* Have it predict $F_s=(T^{t+i}X\bmod2)_{0\le i<s}$ in order, revealing the true symbol after every prediction.
* Allow at most $r$ reads of contiguous blocks of the $t$ binary digits of $X$, padded by leading zeros. The total length read is at most $u$. Positions, lengths and timings can depend on everything learned so far. There is no computation bound.

For every fixed $D>0$ the **optimal** probability of at most $d$ mistakes, uniformly for $0\le d\le s$, is
$$
                  \left(1+O_{D,r}(t^{-D})\right)
                     2^{-s}\sum_{j=0}^d\binom sj.                \tag{1}
$$
For example, even for predicting a single symbol at distance $s-1$ after all earlier symbols were revealed, the optimal advantage over $1/2$ is smaller than every fixed inverse power of $t$. This follows by the same proof with a success set of size $2^{s-1}$.

This is a restriction on how input bits can be read. It does not give a lower bound for unrestricted arithmetic, a growing number of scattered probes, or a worst-case conditioned record.

## 2. Frequencies from several digit intervals

The following extension of [Phase (14)](PHASE.md) is useful. Use its full band geometry, optionally with the visible exceptions of Phase §7. Let $a_*$ be $t+s$ minus the letter position of the start of the last pair of the full band. Fix $R$ and $\gamma>0$. For some sufficiently small $\xi>0$, the same averaged sum bound (14) holds over **distinct** nonzero frequencies
$$
        h=\sum_{j=1}^{R}2^{e_j}u_j,\qquad
 0\le e_j\le a_*-\gamma t,\qquad u_j\in\mathbb Z,\ |u_j|\le2^{\xi t}.       \tag{2}
$$
The constants $\xi$ and the size exponent of the band do not depend on the fixed number of visible exceptions.

Here are all changes to the proof. Keep the same number of subbands as in Phase §5. The low starting-count error can still be discarded since (2) has at most $2^{R\xi t+o(t)}$ elements. In the description and minimum-length arguments the relevant $d$ is either $h$ or a nonzero difference of two frequencies. Thus $d$ has at most $2R$ summands. We have $|d|=o(2^{a_*})$ by taking $\xi<\gamma$. In any proposed infinite sequence of exceptions, pass to a subsequence fixing the number of nonzero summands. Write $d$ as a fixed rational linear combination of some of them, denoted $z_j$, with **no** nontrivial fixed rational linear relation among the $z_j$ holding infinitely often on the subsequence. Indeed whenever such a relation occurs, pass to it and eliminate one coordinate. There are at most $2R$ eliminations.

The product of the ordinary and 2-adic absolute values of the $z_j$ is at most $2^{2R\xi t}$. Hence $3^{\lfloor c_0t\rfloor}\nmid d$ eventually, where $c_0$ is the starting-count constant of Phase. Otherwise use the coordinate forms on these summands at infinity and 2, replacing one coordinate at 3 by the linear form for $d$ with that coordinate's coefficient nonzero. The product is at most $2^{2R\xi t}3^{-\lfloor c_0t\rfloor}$, violating the Subspace Theorem for small $\xi$ by choice of coordinates. In dimension one this follows directly from the product formula. In particular the centers are nonzero and differ from the frequency.

For the bounded interval cover argument of Phase §7 use coordinates $(C_i,z_j)$, with $C_i-d$ in place of $C_i$ at 3. The product bound is now $2^{2R\xi t-2N+o(t)}$ for a subband of $N$ pairs. Choose $2R\xi$ below every $N/t$ for large $t$. In a resulting fixed rational relation clear denominators. Every $C_i$ is divisible by $2^{a_*}$ while any fixed integer combination of the $z_j$ has size $o(2^{a_*})$. Thus the relation splits into separate relations on the centers and the summands. Both are impossible by the separated valuations in Phase and the choice of $z_j$. This proves both description and minimum length. The arrival tests of Phase §§3–5 need no bound on $h$ beyond the center conditions already checked. This proves the extension.

## 3. Reading several blocks after the band

Fix at most $r+1$ disjoint intervals of input bits, each at positions at least $\gamma t$ **after** the last pair, with positions numbered from the low end starting at zero. Include the top $k$ positions if required. Suppose the sum of their lengths plus $s+\lambda K$ is at most $\epsilon t$ for sufficiently small $\epsilon>0$ depending only on the fixed geometry and $r$. Then Survival (6) holds on positive words, replacing the leading bits by all these input bits and adjusting the label count $m$ accordingly. As there, the maximum over labels is inside the sum over records. Additional visible tests and per-pair restrictions are allowed.

To verify this, merge blocks separated by fewer than $4\epsilon t$ bits, including a possible gap to the top of the input. Equivalently start with an empty top block if necessary. This adds at most $4(r+1)\epsilon t$ bits, and the final estimate can be projected by summing over them. Write $b_0$ for the resulting top length, and $[d_j,d_j+b_j)$ for the other blocks from high to low. Use the angle $\theta$ of Phase. Apart from its error $R(w)/(2^{t+s}3^K)$ it equals the ideal angle
$$
               \theta_0=(d+X/2^t)/(2^s3^K)
$$
modulo one as in Survival §3. At fixed word count, the label of the top block, $F_s$ and $C_K$ specifies an interval for $\theta_0$ of length $1/m_0$ where $m_0=2^{s+b_0}3^K$. Each further block specifies an interval of length $1/m_j=2^{-b_j}$ for
$$
             A_j\theta_0\bmod1,\qquad
             A_j=3^K2^{s+t-d_j-b_j}.
$$
Put $A_0=1$. At each coordinate replacing $\theta_0$ by $\theta$ changes it by at most $t2^{-\gamma t}$ on positive words. Decrease $\gamma$ first if needed to have $\gamma<\nu$, where $\nu$ is the band margin from Phase.

For clarity we give the Fourier approximation. Put $H_j=\lceil m_j2^{\epsilon t}\rceil$. The sums $\sum_j A_j h_j$ for $|h_j|\le H_j$ are all distinct. Indeed $A_j\mid A_{j+1}$, and each ratio is at least $m_j 2^{4\epsilon t}$ by the gaps. Reduce a difference successively modulo the next ratio. All nonzero sums are in (2) with $R=r+2$ by decreasing $\epsilon$, absorbing $3^K$ into each $u_j$. In particular the exponent bound in (2) is ensured by the distance of the blocks from the band.

For each coordinate take $\tau_j=2^{-\epsilon t/2}/m_j$, larger than the angle error for small enough $\epsilon$. Upper and lower envelopes are obtained by enlarging or trimming the interval by $2\tau_j$ on both ends and convolving with $J$ copies of uniform measure on $[-\tau_j/J,\tau_j/J]$. An unrestricted coordinate can use constant 1. The integrals are $m_j^{-1}(1+O(2^{-\epsilon t/2}))$ and coefficient magnitudes are bounded by
$$
 \frac{2}{m_j}\min\big(1,(J/(\tau_j|h|))^J\big)\qquad(h\ne0).
$$
Truncating at $H_j$ costs $O_J(2^{-(J/2-1)\epsilon t})$ in supremum norm by summing the tails. Choose $J$ large enough depending only on $r$ to make this exponentially smaller than $1/m=1/\prod_j m_j$. Thus the product polynomial has the desired constant term up to exponentially small relative error and its coefficients are $O_r(1/m)$ without multiplicities. Now use (2) and the counting weight of Survival. This proves the assertion.

## 4. Adaptive transcripts

For $G_t$ use the positive words as a model. For $A_t$ use the positive words passing $P_t$ of Ancestors §5, making the following one-sided convention. Accept when there are too many low blocks or insufficient visible letters or ones to run a test. Reject only on a detection which satisfies the stated soundness checks. In particular every actual member of $A_t$ with $x\ge2^{0.85t}$ is included. The estimates of Ancestors allow this convention. By taking the accuracy there arbitrarily high, the model size differs from $|A_t|$ by $O(t^{-D'}M_t)$ for any prescribed $D'$. The model can depend on $D'$.

Fix an **address pattern**, listing the start and length of each read, and the number of predictions already made at that read. There are only polynomially many patterns for fixed $r$. For each pattern choose a deterministic subband of whole pairs inside the original paired band, avoiding all the queried source bit positions and the top $k$ positions, and separated from them by $\gamma_r t$ on each side for some $\gamma_r>0$. This is possible by taking $\delta_r$ sufficiently small and using the middle of a largest uncovered gap. Bits queried before that subband are visible from the earlier parities by the parity bijection. Use §3 for the queried bits after it and the top $k$ bits.

For the ancestor model, fix also the pattern of low blocks. Reveal the short extra intervals prescribed there within the chosen subband, and include the $O_{D'}(\log t)$ trits needed to run $P_t$ in addition to any requested trits. For the case of too many low blocks, the decision to accept is visible from pair sums and no additional intervals are needed. The parameter $\delta_r$ can be fixed before $D'$ by Phase §7. In all cases the test on trits and the refined record can be imposed by keeping the appropriate labels. The only restriction on the remaining orientations is positivity. If necessary include in the record the extra revealed letters outside the chosen subband.

In detail let $R_*$ comprise the original record, given trits and all read answers for the fixed addresses. On the model, denote by $\mu(z,f)$ the **count** with $R_*=z$, $F_s=f$, and $k$ leading zeros. Write $\mu(z)=\sum_f\mu(z,f)$. Then
$$
       \sum_z\max_f|2^s\mu(z,f)-\mu(z)|
                      \ll 2^{-k}t^{-D'}M_t .                     \tag{3}
$$
Indeed keep the finer record initially and apply §3 with all later queried bits, trits and the top $k$ positions, requiring zero there. Sum over later query answers and trit values. Their number cancels their factors in $m$, leaving $2^k$ from the zero condition. Compare both sides with the resulting common uniform-label approximation, using the triangle inequality. Forget any extra data, and absorb the polynomially many low-block patterns by increasing the accuracy in §3. The same proof works with no reads. The total count under $k$ leading zeros agrees with $|E(t;t-k)|$ to $O(2^{-k}t^{-D'}M_t)$ by Survival and Ancestors, with $E=G,A$ respectively.

Fix a deterministic strategy. For any given address pattern and $R_*$, at most $L=\sum_{j\le d}\binom sj$ future tapes can both follow that pattern and succeed. The mistake string reconstructs the tape successively with the supplied read answers. Thus (3) bounds the error in the successful count for this pattern, relative to replacing only the future by fair independent bits, by $O(2^{-k-s}L t^{-D'}M_t)$. Summing over patterns costs only a polynomial, absorbed by the choice of $D'$. In the fair experiment, conditional on any launch, the mistake string is exactly uniform even with adaptive reads. The total fair success fraction is $2^{-s}L$.

The models contain all true launches except at most $2^{0.85t}$, negligible even at the scale $2^{-k-s}t^{-D}M_t$. Hence the upper bound holds on the true populations. It extends by averaging to randomized strategies. Independent fair guesses attain the lower bound, and averaging gives a deterministic strategy at least as good. This proves (1).
