# Rare disagreement fixes the entropy order

**PROPOSED, conditional.** This gives a matching square-root Shannon bound for invariant landing signs, beyond the exponent in [DIFFUSE](DIFFUSE.md). The lower bound uses [PR 237, FUSION (1)–(2)][F] for the rare translated paths and [TRANSITION §§3,5](TRANSITION.md) for their terminal labels. It does not use the arithmetic two-toggle estimate or the damping argument. The finite crossing bit needs only the translated path law for its lower bound.

## 1. A translation in the physical variable

Use $N=2^n,\ n=2d+s\sqrt{2d}+o(\sqrt d)$ and uniform $N\le m<2N$ as in [TRANSITION](TRANSITION.md). Let L be one of
$$
                 F,\quad W,\quad WF,\quad (1-W)F .
$$
Here $F=f(Y_d(m))$ with a globally invariant Boolean mark as there, and $W=1_{\{Q_n(m/3^d)\ge d\}}$. Associate to L the two numbers $(p_+,p_-)$ given respectively by
$$
                 (p,\beta),\quad (1,0),\quad(p,0),\quad(0,\beta).
$$
If using the failure mark one may throughout substitute the **finite miss test** after the displayed landing, with any deadline at least n. Use the same means for the eventual mark. Define
$$
   g_s(z)=\begin{cases}p_+&z>-s,\\ p_-& z\le-s,\end{cases}\qquad
   A_s=\frac{\sqrt\pi}{2}\mathbb E\!\left[|Z-Z'|
                 (g_s(Z)+g_s(Z')-2g_s(Z)g_s(Z'))\right],          \tag{1}
$$
with Z and $Z'$ independent standard normals. The prefactor normalizes the weight since $\mathbb E|Z-Z'|=2/\sqrt\pi$. This is a size-biased comparison, unlike the independent-color formula for a typical large perturbation.

For a nonzero fixed integer c, put
$$
       H(c)=\lim_{l\to\infty}\mathbb E|Q_l(X+c)-Q_l(X)|
$$
with binary Haar X, as in FUSION. Write $\oplus$ for cyclic translation within the octave. Then
$$
       \boxed{\displaystyle
           \sqrt n\Pr[L(m)\ne L(m\oplus c3^d)]
                      \longrightarrow \frac{2H(c)}{\sqrt\pi}A_s .} \tag{2}
$$
The assertion holds along every sequence with the displayed standardized offset converging to s. In particular the error after using the actual offset $(n-2d)/\sqrt{2d}$ in (1) tends uniformly to zero on compact sets by continuity and subsequences. For W alone,
$$
                               A_0=1/\sqrt2 .                     \tag{3}
$$
Indeed on opposite signs $|Z-Z'|=|Z|+|Z'|$, giving expectation $\sqrt{2/\pi}$ after multiplication by the indicator. This gives an explicit test of the change in normalization from an independent sign comparison.

### A single physical increment and no unknown capacity

At $s=0$, sign symmetry in (1) yields
$$
        A_0=p_+(1-p_+)+p_-(1-p_-)
                              +(p_+-p_-)^2/\sqrt2 .
$$
Write $D(L)$ for the finite disagreement at **just $c=1$** in (2), and $\ell_n=\mathbb E L$ on the same octave. The ratio below involves only finite counts for computable L. Dividing (2) by its W instance and using (3) gives
$$
 \boxed{\displaystyle
     \frac{D(L)}{D(W)}-2\sqrt2\,\ell_n(1-\ell_n)
                  \ \longrightarrow\ (1-1/\sqrt2)(p_+-p_-)^2 .} \tag{6}
$$
In particular, take $n=2d$ and
$$
         L=1_{\{Q_n(m/3^d)<d\}}
             1_{\{T^jY_d(m)\ne1\ \text{for }0\le j\le n\}} .
$$
The limit in (6) is then $(1-1/\sqrt2)\beta^2$, strictly positive if any failure exists by full support of the limiting odd law and the correspondence of an even failure with its odd part. The denominator $D(W)$ is positive eventually by (2)–(3) and $H(1)\ge1$. Thus even a nonpositive liminf for the left hand side of (6) would suffice under the inputs. This comparison uses neither an arithmetic average over locations nor a separate estimate of $H(1)$. The excess is quadratic in a potentially very small stationary mass. We do not have the needed upper bound.

## 2. Conditioning on the rare paths

Replacing cyclic by ordinary translation costs $O_c(3^d/N)$, exponentially small. The two input rationals differ by the integer c. On the first n parity digits they have exactly the common Haar model. Write $\sigma$ for the first counted merger, equality of state and count, and take
$$
              u=n-\lfloor K\sqrt d\rfloor
$$
with K fixed and large. This merger is an exact prefix event on the Haar tape by cancellation of the slopes at equal grades. By FUSION the probability of $\sigma>u$ is asymptotic to $2H(c)/\sqrt{\pi n}$. Given this event, the two standardized counts at u, centered at $u/2$ and scaled by $\sqrt u/2$, converge to the law of $(Z,Z')$ reweighted by $\sqrt\pi |Z-Z'|/2$. Indeed the two orientation capacities are equal since the initial grade gap is zero. The sum of the two kernels in FUSION (1) is
$$
              \frac{4|i-j|}{u+1}\pi_{u+1}(i)\pi_{u+1}(j)
$$
where $\pi_v$ is the fair binomial mass with v trials. The weighted normal limit follows by the ordinary central limit theorem with uniformly integrable standardized differences. The total variation error in that formula is $o(n^{-1/2})$ for fixed c.

On this conditional population the last-bit comparison of [TRANSITION §3](TRANSITION.md) applies with the above biased count distribution. We detail the error scaling.

* The discarded prefix intercept event has probability $O(n^{-4})$ under the original law by square-root contraction, hence negligible even after conditioning. The change in the untouched leading word caused by the numerator addition costs $O_c(3^d/2^u)$, also negligible after conditioning. The addition carry is a prefix event.
* Restrict the two standardized counts to a large compact set, away from each other and from $-s$. The biased limiting measure has a density, so the cost under the conditional law tends to zero as the restrictions are relaxed. Take K sufficiently large for the retained compact set, so both residual depths are positive and the fresh leading word is large enough for the comparison.
* All restrictions so far are decided by the prefixes. The leading word remains exactly uniform on its full interval. The two translated row labels with separated residual depths obey the terminal estimate of TRANSITION §3 **uniformly on the retained prefix data**, in its stated successive limits. No division of its qualitative error by the rare event probability is needed. The last word changes each standardized count by $o_{\Pr}(1)$ from its value at the cut, after accounting for the deterministic mean increment. Thus the conditional means on the two arms are $g_s(Z)$ and $g_s(Z')$ and the joint product uses their product. For the finite replacement the argument of TRANSITION §5 is also uniform on the retained prefixes. It uses ordinary time tightness at the rounded height on the early side and tightness of the compact odd landing on the late side. Increasing the deadline only reduces the replacement error.

It follows that the contribution from $\sigma>u$, after multiplication by $\sqrt n$, has the limit in (2) after K tends to infinity.

For W or a globally invariant label the merged paths necessarily agree. For the finite replacement we check that the contribution from $\sigma\le u$ is negligible on this same scale. A counted merger before either d-th departure gives the **same displayed odd integer**. To have a different one, some arm must have reached d by u and the pair must have stayed unmerged at least until that arm's d-th departure. Reaching d by $l=\lfloor n/2\rfloor$ costs exponentially little by the marginal binomial tail. Otherwise $\sigma>l$, of probability $O_c(n^{-1/2})$. Given this latter event, both counts at l are tight about $l/2$ on the scale $\sqrt n$ by FUSION. From l to u, each marginal increment still has the fair binomial law conditionally on the initial prefixes. The cost of reaching d by u on this conditional population tends to zero as K grows, by tightness and the binomial tail. This proves (2) also for the finite label and its masked versions.

## 3. Entropy of the sign on the entire octave

Let $b_s=\Phi(s)p_++(1-\Phi(s))p_-$ and let $\mathsf H_n$ be the Shannon entropy in bits of the cyclic squared Fourier law of the sign $2L-1$. If $0<b_s<1$, then
$$
                   \boxed{\displaystyle
                        \mathsf H_n\asymp_s\sqrt n .}              \tag{4}
$$
Constants in the lower bound may also depend on the mark. In particular W has this order without any condition on Collatz, and the **computable** finite miss sign has this order if any counterexample exists, using the support and positivity hypotheses of [TRANSITION](TRANSITION.md). The upper bound is [FREQUENCIES (1)](FREQUENCIES.md) and its entropy assertion. The conclusion relies on the sign normalization for a probability law.

For the lower bound use the true conditional distributions $p_{i,a}$ of [FREQUENCIES §2](FREQUENCIES.md) for the sign. Let $E_i$ be their entropy averaged over the prefix a. The coordinate there may be translated to the **actual binary state residue** without changing squared Fourier magnitudes. Project the parent frequency at level $i+1$ modulo $2^i$. Its conditional law is the equal mixture of the two child laws, one unchanged and the odd-departure child multiplied in frequency by three. Entropy cannot increase under projection. Thus $E_{i+1}-E_i$ is nonnegative and is bounded below by the average over parents of the entropy of this mixture less the mean child entropy. In particular $E_0=0$, $E_n=\mathsf H_n$ since the final coordinate permutation just permutes frequencies.

As in [STREAM §4b](../space/STREAM.md), postprocess a projected frequency h to a random bit of success probability $(1-\cos(2\pi c h/2^i))/2$. If the two resulting success probabilities are $u_1,u_2$, the entropy gain for that parent is at least
$$
          \frac{(u_1-u_2)^2}{8\ln(2)\max(u_1,u_2)},               \tag{5}
$$
interpreted as zero when both vanish. Indeed the gain is mutual information between the fair child index and the sample. Passing to a bit can only decrease it. The convexity gap for $x\log_2 x$ on the success probabilities alone gives (5) by the second derivative. By Parseval these probabilities are precisely the two conditional label disagreement probabilities under cyclic shifts of the child **state** residue by c and $3c$, respectively.

We justify using (2) at both children. Take $n/3\le i\le 2n/3$. Under the uniform prefix of length $n-i-1$ a positive proportion of the parents, bounded below independently of i, have count within $2\sqrt n$ of its mean and both children's physical intercepts at most $n^{10}$. This follows from Chebyshev's inequality and the fair intercept bounds for a uniformly chosen child, taking a union bound over the two children. For either such child let r be its remaining depth. We have
$$
       r=i/2+O_s(\sqrt n),\qquad
                       s'=(i-2r)/\sqrt{2r}=O_s(1).
$$
The two $s'$ differ by $O_s(n^{-1/2})$. The conditional table at this child, as a function of the state residue, agrees except on an exponentially small fraction with its canonical table on numerator $[2^i,2^{i+1})$ at depth r. This is the interval comparison of [DIFFUSE §3](DIFFUSE.md), applied directly at this one cut. Explicitly, with $t=n-i$, lower word $a'$ and affine intercept I, the numerator is $2^i+v+a'2^{-t}+3^r I$ for uniform $0\le v<2^i$. The fixed integer offset is at most $1+3^r n^{10}=o(2^i)$ exponentially. The count mask uses at least r more departures in i steps. A finite miss deadline at least n is also at least i. Thus both labels and both shifted comparisons can be transferred. In canonical coordinates the two physical shifts give the numerator shifts $c3^r$ and $3c3^r$ with the respective child depths r.

Applying (2) uniformly on the resulting compact range gives
$$
     \sqrt i\,(u_1,u_2)
          =\frac{2}{\sqrt\pi} A_{s'}\big(H(c),H(3c)\big)+o(1),
$$
where either child's standardized offset can be used by continuity. If $0<b_s<1$, the nonnegative integrand in (1) is positive on a set of positive measure for **every** finite offset. Thus $A_{s'}$ is bounded below on this compact set.

There exists a fixed positive integer c with $H(c)\ne H(3c)$. For completeness, $H(3^j)$ is unbounded. At level l choose $3^j$ uniformly on its full multiplicative orbit modulo $2^l$, $l\ge3$. This is uniform on residues congruent to 1 or 3 modulo eight, since $v_2(3^{2^a}-1)=a+2$ for $a\ge1$ by repeated squaring. With X uniform independently, conditional on the two low three-bit words of $X,X+3^j$ their remaining high words are independent uniform by direct counting. Thus the count difference at l is a bounded initial shift of a difference of two independent $\mathrm{Bin}(l-3,1/2)$ variables. Its mean absolute value is $\gg\sqrt l$ by the central limit theorem. For some j at each l the same lower bound therefore holds for that fixed displacement at l. At fixed displacement the count difference is a martingale on the common binary tape, so its mean absolute value is nondecreasing and bounded above by its limit $H(3^j)$. Finiteness for each fixed displacement follows from FUSION.

Fix such c. On the indicated positive proportion of parents the lower bound (5) is $\gg_s i^{-1/2}$ for all large n. Summing the entropy increments over the middle third proves (4).

[F]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/probe/FUSION.md

## 4. Finite check

The replay `python3 -B check_frequencies.py --depth 7` checks the entropy projection inequality with both child branches, the bit postprocessing bound (5), and the exact Parseval identities for W at three physical translations. It also prints the entropy in bits of the finite crossing sign and checks the ratio in (6) by two calculations. The finite late miss disagreement counts are 2, 2 and 0 at depths 5, 6 and 7, respectively. A miss through a short cutoff has no implication for eventual failure. These checks use double precision for Fourier quantities and do not verify the asymptotic input estimates.

## 5. Prescribing a short initial trajectory

There is a version of (6) **within each fixed unmerged binary cylinder**. Fix t and prescribe $m/3^d$ modulo $2^t$, equivalently its first t departure bits. Compare with $m/3^d+c$ for fixed $c\ne0$. If the two prescribed trajectories have already merged in state and count by t, both disagreements are zero apart from possible cyclic wrapping. Otherwise all of the following limits hold with the original m conditioned on this prescription.

* The mean $\ell_n$ tends to $b_s$.
* The ratio (6) holds at $s=0$ with both disagreements and $\ell_n$ taken on the cylinder.
* At every fixed s, for $L=(1-W)F$ the chance that the **late arm** has label one conditional on $W$ differing tends to $\beta$. For $WF$ the corresponding chance on the early arm tends to p. Both statements include the finite miss replacement.

Indeed, at date t order by grades $q_0\le q_1$, and use the lower-grade state as the common variable. The other is $3^h$ times that variable plus an integer $c'$, with $h=q_1-q_0$. Both h and $c'$ are fixed by the prescription. Integrality follows by multiplying through by $2^t$ and using binary integrality, as in [RECODING §2](RECODING.md). The lower-grade state is uniform on the next $n-t$ binary digits. Nonmerger means $(h,c')\ne(0,0)$. The conditional marginal mean follows from the same fair count and one-arm terminal comparison. FUSION applies starting at t with these affine data, and its capacity $H_++H_->0$ gives the new leading survival constant. The standardized counts can now have unequal weights on the two orderings. Their sum after symmetrization is unchanged since the two kernels are transposes. Every disagreement integrand in (1) is symmetric, as are the opposite-side event and the outcome of its uniquely specified late or early arm. Thus the same factor cancels from (6). On opposite sides the terminal conditional mean on the selected arm is just its corresponding population mean. The errors for the finite test and cyclic wrapping are handled as in §2. Here t is fixed before n tends to infinity. This gives no estimate uniform in a prescription of length comparable to the input.
