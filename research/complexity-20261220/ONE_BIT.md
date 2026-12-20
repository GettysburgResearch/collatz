# One changed bit near the arrival time

**20 December 2026 · PROPOSED research for review. Collatz and ordinary P-hardness remain open.** [Prior pass](CONTINUATION.md) · [Sources and verification](README.md#verification) · [Single-toggle audit](flip_audit/AUDIT.md)

This pass asked whether ordinary inputs that differ in one bit can disagree about reaching 1 often enough to support a counterexample. The main result to examine is a new way of asking the question using only a count of odd steps. The most readily checkable result is an exact finite deadline test using two such counts.

Use $T(2a)=a,\ T(2a+1)=3a+2$. Let $Q_t(x)=\sum_{s=0}^{t-1}(T^s x\bmod2)$. In population statements X is uniform on $[2^n,2^{n+1})$ with n free bits. The source flip $X^i$ toggles i chosen independently and uniformly from $n/3\le i<2n/3$, indexed from zero. The limiting success density is p.

## 1. What would settle the ordinary question?

[Single](flip_audit/SINGLE.md) gives a second derivation of the proposed disagreement law for the indicator of reaching 1 by $5n$,
$$
       D_n\longrightarrow 0.9275116040809\ldots\,p(1-p).
$$
This averages the position of a **single actual toggle**. The proof does not cover every prescribed sequence of positions. A strict upper bound with a smaller coefficient and additive $o(1)$ along a subsequence would force $p=1$, since the basin of 5 has positive density. The positive density of any counterexample basin would then exclude every counterexample. The strict bound is still missing.

After this pass the test I would attack first is [Shortfall §5](response/SPECTRUM.md). Set
$$
 k=\left\lfloor n/(1-\tfrac12\log_2 3)\right\rfloor,\quad
 j=k-\lfloor n^{2/3}\rfloor,\qquad V_t(x)=(t-2Q_t(x))_+ .
$$
Measure how much the shortfall changes across an edge, normalized by its raw second moment,
$$
        I_n(t)=\frac{\mathbb E[(V_t(X)-V_t(X^i))^2]}
                         {2\mathbb E[V_t(X)^2]} .
$$
The proposed consequence of the analytic inputs is
$$
 \boxed{\quad I_n(k)-I_n(j)\ \longrightarrow\
       2K\,\frac{\operatorname{Var}H}{\mathbb E H^2} .\quad}
$$
K is a strictly positive Brownian integral. H has the distribution of the eventual component's scale. It equals one for the known cycle, zero for escape and a number in $(0,1/1600)$ for any other cycle, determined explicitly by its odd frequency. Thus **a nonpositive limit inferior suffices**. All quantities on the left are ordinary finite counts. Neither test asks for a label or assumes that an escaping path has a limiting growth rate.

In ten full octaves $6\le n\le15$ the change is negative. At $n=8$ it is $-4/339$ from date 34 to 38, yet $+7/876$ from date 37 to 38. This rules out the strongest elementary proof by monotonicity at every step. The whole-window target remains open.

### A smaller set of assumptions

[Shortfall §§1–4](response/SPECTRUM.md) needs only the one-arm estimates. With $Y_n=V_k(X)/\sqrt k$ the proposed limit is $H(-Z)_+$ for a standard normal Z independent of H. In particular
$$
  \lim_n\big(\mathbb E Y_n^2-\pi(\mathbb E Y_n)^2\big)
                              =\tfrac12\operatorname{Var}H.
$$
Proving the reverse bound up to $o(1)$ on a subsequence would suffice here too. Other tests separate the two cases.

* To exclude escapes it would suffice that $\Pr(Y_n>n^{-1/4})$ has upper limit $1/2$. The proposed limit is half the density of inputs with bounded trajectory.
* To exclude nontrivial cycles it would suffice that the limiting ratio $\Pr(Y_n>a)/\Phi(-a)$ does not decrease between two positive thresholds. A nontrivial cycle would force a strict decrease, even if escapes also existed.

This is a way to test prospective arguments. For example a second-moment upper bound of $1/2$ alone cannot work. It already follows from the proposed distribution for **any** mixture.

## 2. What can be checked without the limiting laws?

[Exact deadline](response/EXACT.md) gives, on the same unchanged positive integer x for every $k\ge0$,
$$
  x\text{ reaches 1 by }k+1
     \quad\Longleftrightarrow\quad
  x3^{Q_k(x)}\le2^{k+1}
      \quad\text{and}\quad Q_{17k}(x)=Q_k(x)+8k.
$$
The second count rules out a repeated trajectory of high odd frequency. The first then forces a tiny endpoint. An endpoint of 3 would require every prior step to be even, which violates the first comparison. This reduction uses the [distinct-segment correction bound](residue/BALANCE.md), first row. The 1.692 factor there is stronger than the strict factor 2 needed. It has a written proof and an exact finite replay. There are 165,888 examples of the decision identity in [the check](response/check_counts.py). Oracle query counts say nothing about a faster way to compute $Q_t$.

[Exact §3](response/EXACT.md#two-adaptive-counts-with-no-product-estimate) gives a second version **without the product bound**. It still takes two questions but the second changes the launch using the first answer. It moves the two possible successful endpoints to the residues zero and minus one, so the second count detects them by all even or all odd steps. This is a written elementary proof.

[TwoCounts.lean](lean/TwoCounts.lean) checks three statements in Lean 4.24.

| Theorem | Guarantee | Additional mathematical hypothesis |
|---|---|---|
| later_certificate | Two low counts with a later guard imply a hit by k. | None beyond the integer size, count and scheduling inequalities. See [Guard §2](flip_audit/GUARD.md). |
| reaches_small | An earlier guard using only dates up to k forces a visit through 4096. | A distinct-segment factor $2^{64}$ proved twice in writing, [by counting](response/TWO_COUNTS.md) and [by integer products](flip_audit/GUARD.md). |
| exact_deadline | Both directions of the preceding exact decision formula. | The strict factor 2 above, exposed as SharpLoss. |

The first two tests in this table have proposed acceptance probability $p\Phi(-1)$ and an explicit response to one toggle in [Two counts §§3–4](response/TWO_COUNTS.md). None of the probabilistic proofs are formalized.

## 3. Other ways we tried to obtain the missing bound

| Route | Result and obstacle |
|---|---|
| [Terminal parity after zero padding](response/PAD.md) | A single deterministic output bit reacts to a changed low bit if a success and failure separate in odd count. For a fixed adjacent pair with exactly one failure, the rate tends to $1/2$. If both succeed it tends to zero. [Kernel](response/KERNEL.md) derives the error-function transition. |
| [Translated inputs](response/UNIFORM.md) | There is an upper bound for **every** intervening word up to k and exponential rarity of large responses in the following square-root window. [Ones](response/ONES.md) gives special strings with a large response using the true map on positive inputs. Uniformity over all fixed strings fails. |
| [Clock cancellation](flip_audit/WINDOW.md) | Two aligned launches remove the usual count variation. At k the proposed limiting single-terminal-bit discrepancy is $(1-p)/4$. [Probes](flip_audit/PROBES.md) gives four-corner identities and a separate elementary fixed-edge criterion. |
| [Asynchronous meetings and modified rules](coupled/README.md) | A nontrivial component would leave meetings with minimum lag at least two. Preserving every short descent bit and all indegrees still allows a different rule with a new cycle. Requiring the full parity permutation property gives a rigidity theorem. |
| [First entrances](basin/README.md) | Weighting by changes in entrance entropy preserves the generic disagreement coefficient. Given two thresholds in ratio R, the lower state and exact intervening time, recovering the upper state with fixed probability costs a list of order $R/\sqrt{\log R}$ under the cited inputs. |
| [Rational starts](invariant/README.md) | A physical translation by one gives a rare disagreement test and a square-root Fourier entropy law. The sampling grid has a power of three in the denominator. Its conclusions cannot simply be transferred to the integer slice. |
| [Clock budgets and finite images](opposed/README.md) | Counted images, their largest classes and necessary merger delays constrain escape. The known image upper bound is still much larger than the lower bound required for escape. |
| [Nonlinear computation](collective/README.md) | [Lean](collective/Gate.lean) checks a positive affine four-entry gate and an explicit register holding two ANDs. The compiler for long serial computations still pays exponential cost. The obstructions apply to specified interfaces. |

## 4. Review order and concurrent branches

The one-arm path is [Phase](prediction/PHASE.md) → [Renewal](flip_audit/RENEWAL.md) → [Window §§2–3](flip_audit/WINDOW.md) → [Shortfall](response/SPECTRUM.md). Check the change of law after each block, and which observables survive it. The position-averaged single-toggle path also needs [Reference](flip_audit/REFERENCE.md), [Haar](flip_audit/HAAR.md), [Geometry](flip_audit/GEOMETRY.md) and [Angular](flip_audit/ANGULAR.md). [Audit](flip_audit/AUDIT.md) records the open-tile boundary correction for PR 230 and the exact range of the audit. These are proposed proofs requiring independent scrutiny, including the ineffective Subspace Theorem steps.

This pass began at [4968953](https://github.com/GettysburgResearch/collatz/commit/4968953493a9005fb31779d90ebee0fc37fb428e). It builds on the [PR 249 clocks](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/CLOCKS.md). Recent complementary work includes [PR 250 on adjacent rational inputs](https://github.com/GettysburgResearch/collatz/blob/69b0f6e8930a4732710cb1430fd293fc96ad744b/research/tate-20261220/adjacent/ROTATION.md) and [PR 251 on a sparse change of at most one to the odd rule](https://github.com/GettysburgResearch/collatz/blob/6bad4b3cbe14918bf331e703dd33b31e6ccf9387/research/inverse-circuits-20261220/ONE_UNIT.md). The latter proposes P-completeness on that modified rule. Our gate construction here uses the ordinary shortcut throughout. Neither implies P-hardness for ordinary first descent.
