# A dimension test for several predictions at a prescribed moving lag

**PROPOSED written deduction.** We use [Endpoint (2), PR 236][E] including its stated counting input. For applications to *every* large primitive cycle, also use a finite irrationality measure for $\gamma=\log_2 3$. No exponent-two input, ABC or Vojta is needed here. The arguments of [Slopes, PR 244][S] and [Every length, PR 236][L] are particularly relevant. Slopes bounds how many lags can work well, leaving an unspecified finite exceptional set. Every length takes a stationary limit first. The test below addresses an individual lag moving with the finite path, through several of its multiples. It also allows a varying offset.

Use consecutive odd positive integers under
$$
       2^{a_i} x_{i+1}=3x_i+c,\qquad a_i\ge1,
$$
with c any fixed positive odd integer. Write
$$
   \gamma=\log_2 3,\qquad \kappa=1/\gamma,\qquad
   \theta=H_2(\kappa)=0.9499555\ldots<19/20
$$
with binary entropy $H_2$. Logs in accumulated corrections are natural. Our scale X tends to infinity. The paths have N observations satisfying, for fixed $\eta>0$,
$$
                N\ge X^\eta,\qquad
                \frac1N\sum_{i<N}1/x_i\ll 1/X .                   \tag{1}
$$
We allow a primitive cycle read cyclically. Other observations cannot wrap past the end of the path. Distinctness is unnecessary for the main counting argument.

## 1. One moving lag

Let $q=q_X$ be positive. Write
$$
   F_{i,q}=X\sum_{t=i}^{i+q-1}\log(1+c/(3x_t)),\qquad
   \beta=q\gamma-\operatorname{nint}(q\gamma).
$$
Suppose
$$
             \beta\to0,\qquad X|\beta|^{19}\to\infty,\qquad
             q=o(X|\beta|).                                      \tag{2}
$$
For any fixed $C,B>0$ and **every** center d, call a step from i to $i+q$ good if the observations exist and
$$
              x_i,x_{i+q}\le CX,\qquad |F_{i,q}-d|\le B .
$$
Then
$$
 \boxed{\begin{split}
   \#\{i:\text{all 19 steps at }i,i+q,\ldots,i+18q
                                  \text{ are good}\}&=o(N),\\
   \#\{\text{good steps}\}&\le(18/19+o(1))N.
 \end{split}}                                                    \tag{3}
$$
On an open segment one may add $O(q)$ to the last bound, or simply count starts with missing endpoints as bad as above. Even **different** centers for the 19 steps in the first assertion are allowed if each is $O(q+1)$ and the effective powers obey the independence test in §3. For a common center no extra test is required.

For long open paths one may for instance take $X$ the minimum, as long as the length requirement holds. On a primitive cycle take X the harmonic mean. Indeed for period p and total valuation A,
$$
    0<A-p\gamma=\sum_{i<p}\log_2(1+c/(3x_i))\ll_c p/X .
$$
Thus $p\ge X^\eta$ for some fixed $\eta>0$ by the classical finite type of $\gamma$, for which see e.g. [Log][B]. Growing primitive cycles have minima tending to infinity, since the minimum determines the cycle. To obtain examples of eligible lags without any optimal exponent, take convergent denominators $q\to\infty$ with $q=X^{o(1)}$ sufficiently small compared to N. Finite type ensures (2). These conclusions apply in particular to polynomially long high excursions of a putative escape and to the indicated moving lengths on all sufficiently large primitive cycles.

Here is the comparison behind 19. There are 20 observed heights in a successful chain. Their low binary digits have at most $20\theta$ bits of freedom per bit position in the counting sense below. The geometric progression of near-return slopes would require 19 full bits. The general result tests any number of observations with any real slopes.

## 2. The dimension test

Let $u_i=\{\log_2(x_i/X)\}$ and $Y_i=X2^{u_i}$. Use m further columns, taking any m paths obeying (1), possibly the same path repeatedly. At date i, column j may supply **any** entry $z_{j,i}$ from its path, provided each index of that path is used at most a fixed number of times in that column. Partial selections are allowed. All the choices can be made after seeing the data.

Take positive multipliers $d_j$ from a fixed finite list of powers of two, allowed to vary by date. Let $\lambda_j=\lambda_{j,X}$ be bounded real slopes. Let $b_{j,i}$ be real offsets, including zero. For offsets we require only that for each fixed rational row v the word of phases
$$
             e(v\cdot b_i),\qquad e(t)=\exp(2\pi\mathrm i t),
$$
at word lengths $n\to\infty$ with $n=O(\log X)$, can be covered up to $o(N)$ exceptional starts by $\exp(o(n))$ words at each fixed positive accuracy in the maximum norm. This includes arbitrary constants and signals from finite alphabets with $o(n)$ empirical word entropy. It suffices to impose the condition at the lengths used in the proof. Offsets are specified on the full index set, including dates not selected.

Suppose there is a fixed integral $r\times m$ matrix A such that, for every fixed $0\ne h\in\mathbb Z^r$,
$$
           h^T A\lambda\to0,\qquad
           X|h^T A\lambda|\to\infty .                              \tag{4}
$$
For each fixed C and K, the simultaneous hits
$$
    z_{j,i}\le CX,\qquad
         |d_j z_{j,i}-\lambda_j Y_i-b_{j,i}|\le K\qquad(1\le j\le m)
                                                                    \tag{5}
$$
have frequency tending to zero whenever
$$
                              r>m\theta.                          \tag{6}
$$

For example, along a subsequence where all the slopes converge and all the numbers $X|v\cdot\lambda|$ have limits in $[0,\infty]$ for rational rows v, one can take r to be the difference
$$
 \dim_{\mathbb Q}\{v:\lim v\cdot\lambda=0\}
    -\dim_{\mathbb Q}\{v:X|v\cdot\lambda|=O(1)\}.
$$
Simply choose a rational basis modulo the second subspace and clear denominators. This is an obstruction to predicting many integer observations with one real variable, even when the observations are permitted a bounded error each.

### Proof of the test

Fix $1/2<\alpha<\kappa$ sufficiently close to $\kappa$ that $mH_2(\alpha)<r$. Fix $\epsilon>0$ with $\gamma\alpha<1-2\epsilon$. Put $M=2^k$ for a large **fixed** k. As in [Slopes §1][S], outside
$$
                 O(k+(k+1)2^{-\epsilon k}N)
$$
dates in each supply path, every state $z\le CX$ has residue modulo M in a *common* set of size at most $2^{kH_2(\alpha)}$. Indeed discard the last k dates and those followed within k odd observations by a state below $2^{-\epsilon k}X$, including the current state in the test. Use (1) and a union bound. After k shortcut steps the value is at least $2^{-\epsilon k}X$ since the next odd state is that large. If j departures were odd then
$$
             2^{-\epsilon k}X\le 3^j 2^{-k} CX+O_{k,c}(1).
$$
Thus $j>\alpha k$ for k large and then X large. The parity words of that weight fix their starting residues modulo M by subtraction of the affine recurrences. Their number is at most $2^{kH_2(\alpha)}$ by the binary entropy bound. The bounded use of indices transfers the exceptional estimate to the selected dates.

If the list of powers of two contains negative exponents, use residues modulo $2^{k+k_0}$ instead, with a fixed $k_0$ clearing all denominators. The same proof with the new length costs a constant factor. The vectors $A(d_j z_{j,i})_j$ modulo M thus have $\ll 2^{kmH_2(\alpha)}$ possibilities on the retained hits. Each such hit puts
$$
                  \frac{A\lambda Y_i+A b_i}{M}\pmod 1
$$
in one of that many fixed boxes of side $O_{A,K}(1/M)$ on the r-torus. The list of possible boxes is independent of X at fixed k. Their total volume is $O(2^{-k(r-mH_2(\alpha))})$.

But these vectors over **all** i are equidistributed on this torus as X grows. At any fixed nonzero integer character h, apply [Endpoint (2)][E] with
$$
       S=X|h^TA\lambda|/M,\qquad w_i=e(h^TA b_i/M).
$$
This tends to infinite scale with $S=o(X)$ by (4). The base angles follow rotation by $\gamma$ with mean absolute error $O(1/X)$, so the hypothesis on errors holds. The length and weight hypotheses hold as well. The character average therefore tends to zero. Weyl's criterion proves the assertion. Taking first X and then k to infinity eliminates the exceptional dates as well as the volume term. This proves (6)'s consequence.

## 3. Applying the test along a progression

If the first assertion of (3) fails, pass to a subsequence where its event has proportion at least some fixed $\delta>0$. Since the total sum of the one-step corrections times X is $O(N)$ by (1), the average of $F_{i,q}$ over all N starts is $O(q)$, assigning zero to unavailable starts. Thus $|d|=O_\delta(q+1)$. By the harmonic bound we may retain a fixed positive proportion of the event where **all 20 heights** are at least $\epsilon_0 X$ for a fixed $\epsilon_0>0$. Use a union bound over the 20 translates. For these starts let $g_i=\lfloor\log_2(x_i/X)\rfloor$. The number of possible $g_i$ is bounded independently of X.

Put $a=\operatorname{nint}(q\gamma)$, $R=3^q2^{-a}\exp(d/X)$ and let $A_{i,jq}$ denote the total number of halvings on the first jq odd steps from i. Along the successful chain,
$$
       2^{A_{i,jq}-ja-g_i}x_{i+jq}
              =Y_i R^j\exp(O(jB/X)),\qquad 0\le j\le19 .
$$
The powers of two multiplying these states belong to a fixed finite list, since all the selected heights have been bounded above and below, $Y_i\in[X,2X)$ and $R\to1$. The error in each observation is bounded in absolute units. Thus (5) holds with $m=20$, $z_{j,i}=x_{i+jq}$, $\lambda_j=R^j$ and zero offsets. Each translate uses each index at most once in its own column.

Take as A the first through nineteenth forward differences at zero on the list of powers. Its product with the slope vector has entries
$$
                            (R-1)^j,\qquad 1\le j\le19 .
$$
These tend to zero and $X|R-1|^{19}\to\infty$ by (2), since $R-1\sim(\ln2)\beta$. Every fixed nonzero integral combination is asymptotic to the term of smallest degree that occurs. This proves (4). We have $19>20\theta$, so (5) is impossible at positive frequency. For different centers $d_j$ take instead the slope of index j to be $(3^q2^{-a})^j$ times the exponential of the sum of the first j centers divided by X. The same conclusion holds **if** (4) holds for the resulting list with $r=19$.

Finally let H be the set of good starts. On the cyclic index set of size N the intersection of the 19 translates of H has size at least $N-19(N-|H|)$. For an open segment take H empty at all starts whose q-step is unavailable. A chain in this cyclic intersection cannot wrap, since its first wrapping step would be unavailable. This proves the second assertion of (3).

## 4. Further consequences and limits

* Formula (3) is a uniform failure of concentration at a *particular* moving return. If all observations lie below $CX$, at least $1/19-o(1)$ of the starts fail any chosen fixed-width interval for the scaled correction, counting unavailable starts as failures. On a cycle there are no unavailable starts. The second inequality alone does not imply that the probability of a bounded interval tends to zero.
* A general version uses an arbitrary list of exponents $0=j_0<\cdots<j_{m-1}$, fixed independently of X. The matrix of Taylor coefficients of $t^{j_l}$ at $t=1$ through degree $m-1$ is invertible over the rationals. Its rows are the values of successive binomial polynomials at the distinct indices, so its determinant is a nonzero rescaled Vandermonde. One may take any $r>m\theta$, $r<m$, and form r integral rows on the power list with first nonzero Taylor orders $1,\ldots,r$ by clearing denominators. Thus if $R\to1$ and $X|R-1|^r\to\infty$, the observations $R^{j_l}Y_i$ cannot all have matches as in (5) on a fixed positive fraction of starts.
* The hypothesis on the scale of the return is essential to the test. If $X|R-1|^{19}$ stays bounded, the last difference may be entirely inside the observation error and need not cost any growing frequency. In particular substituting the full period of a cycle gives a geometrically corrected slope of exactly one and proves nothing. The proof does not supply any reason a counterexample must have a successful chain. Clocks with genuinely fluctuating reciprocal sums are still possible.

[E]: https://github.com/GettysburgResearch/collatz/blob/1714962ba4514f7578516fae401dfb30091fc14f/research/dec12_integral_orbits/tensor/ENDPOINT.md
[S]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/rotation/SLOPES.md
[L]: https://github.com/GettysburgResearch/collatz/blob/1714962ba4514f7578516fae401dfb30091fc14f/research/dec12_integral_orbits/tensor/EVERY_LENGTH.md
[B]: https://github.com/GettysburgResearch/collatz/blob/337a6a973bd4a9ef0b77d33d2c175caaeed4c3f8/research/pointwise-20261213/sorted/LOG.md

## 5. An exact replacement for the numerical entropy threshold

[NearCount.lean](NearCount.lean) checks a sufficient estimate without real logarithms for the 20 observations. Use length $k=233n$. The strict inequality $3^{147}<2^{233}$ permits the argument in §2 with $\alpha=147/233$, taking $\epsilon$ sufficiently small. For the residue set take the starts modulo $2^k$ with at least $147n$ odd shortcut departures. Writing v for its cardinality, the file proves
$$
 v(12^{147}7^{86})^n\le (19^{233})^n,\qquad
 (19^{233})^{20}<(2^{233})^{19}(12^{147}7^{86})^{20}.
$$
Thus $v^{20}/2^{19k}$ decays geometrically, enough for the volume estimate with $m=20,r=19$. One may take $k+k_0$ instead of k divisible by 233 when clearing denominators. The proof counts the exact mass of residue classes by pairing the two lifts at the next bit. It also proves the implication from a high k-step image to membership in this residue set with the precise inequality in `NearCount.enters`. The finite estimate even allows arbitrary nonnegative c in the shortcut formula interpreted with floor division.

The file is standalone with Lean 4.26.0 and Mathlib at [2df2f01](https://github.com/leanprover-community/mathlib4/tree/2df2f0150c275ad53cb3c90f7c98ec15a56a1a67). Run `lean -DwarningAsError=true orbits/NearCount.lean` from this packet with those dependencies on the search path. The Fourier estimate, geometric application and limits in this note are outside the formalization.
