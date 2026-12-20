# The basin of 1 from one residue of a balanced binary word

**PROPOSED.** This is a full-convergence target. It treats escape and cycles together. The reduction uses [Renewal](../flip_audit/RENEWAL.md), [Heat §§3–4](HEAT.md) and the elementary distinct-path bound in [Gap §2](GAP.md). There is no use of simultaneous trajectories, the angular spectrum, the Subspace Theorem or the sharp numerical correction bound 1.7. The main missing step is the reverse estimate in §1.

## 1. A finite sum with no trajectory test

Enumerate words $w=(w_0,\ldots,w_{2m-1})$ containing m ones, with $m\ge1$. Let $0\le i_1<\cdots<i_m<2m$ be their positions and set
$$
               D(w)=\sum_{r=1}^m 2^{i_r}3^{m-r}.
$$
Use the whole central binomial coefficient for normalization. Define
$$
 B_m^*=\frac{3^m}{\binom{2m}m}
       \sum_{\substack{w:\ |w|_1=m,\ w_{2m-2}=w_{2m-1}=0\\
                    D(w)\equiv 4^m\pmod{3^m}}}
                   \frac{1}{1-D(w)/4^m}.                          \tag{1}
$$
All displayed denominators are positive. The number is rational. Let $p$ denote the natural density of positive integers that reach 1 for $T(2u)=u,\ T(2u+1)=3u+2$. Then under the written inputs,
$$
       \boxed{\displaystyle
          \lim_{m\to\infty}B_m^*=p\log(2/\sqrt3).}                \tag{2}
$$
Here log without a subscript is natural. The normalizing constant is about $0.1438410362$. In particular the following one-sided target suffices for **all** positive integers to reach 1:
$$
                  \limsup_{m\to\infty} B_m^*
                          \ \ge\ \log(2/\sqrt3).                  \tag{3}
$$
The reverse upper bound follows already. Positivity of the basin of a fixed counterexample in this implication uses Renewal §7. More precisely, any failing input yields a visited unit $y\ge3$ and a deficit at least a positive absolute constant times $1/y$, by Renewal (13). No minimum size of the deficit independent of y is known.

The modular restriction has the scale of **one** out of $3^m$ classes for the unweighted experiment. This last statement about scale follows from (2), $p>0$ and the uniform weight bound proved below. It is not an assumption that this experiment is uniform modulo $3^m$. Replacing the congruence probability by $3^{-m}$ without also getting the joint distribution with the terminal zeros and the real weight right could change the answer by a fixed factor. An absolute error of $m^{-100}$ in total variation of the residue is far too large to justify such a substitution.

## 2. Why the last two zeros occur

Write $\tau(x)=\min\{t\ge0:T^t x=1\}$ with infinity allowed and let $Q_t$ count odd departures. Define a harmonic row for every $t\ge0$ by
$$
          u_{t,j}=\sum_{\tau(x)=t,\ Q_t(x)=j} 1/x .
$$
The word count identity is exact,
$$
                     B_m^*=\frac{4^m}{\binom{2m}m}\,u_{2m,m}.     \tag{4}
$$

In fact a word ending at 1 has to start at $(4^m-D(w))/3^m$. The congruence makes this an integer and the parity lifting rule makes it the start following the specified word. To see positivity directly, reverse the steps from 1. An even predecessor doubles a positive state and an odd predecessor is $(2y-1)/3$, positive whenever it is integral. Every such division is integral by reducing the affine identity modulo 3 at the last odd departure and iterating the same argument after its removal. Equivalently the integer from the formula realizes the parity word on the signed integers by the parity bijection, and no nonpositive start can reach 1. At time $t\ge2$ a **first** arrival at 1 is exactly $T^{t-2}x=4$. The two preceding states must be 4 and 2 since the alternative predecessor of 2 is 1 itself. This is precisely the final pair of zeros in a word ending at 1. Each start has a unique word. Summing $1/x$ proves (4).

[TwoCounts.lean](../lean/TwoCounts.lean) checks this correspondence as `bridge_word` and `bridge_unique` with no analytic premises. Its list is the prefix with the last two zeros removed. This leaves D unchanged and replaces $4^m$ by the equal quantity $2^{2m-2}\cdot4$. The sum and its limiting behavior are outside Lean.

For a first arrival the inputs are distinct. The elementary reciprocal estimate following [Gap (3)](GAP.md) gives an absolute $K<\infty$ such that
$$
         1\le \frac{2^t}{3^j x}\le K,\qquad
           R_{t,j}/K\le x\le R_{t,j},\qquad R_{t,j}=2^t3^{-j}.   \tag{5}
$$
Thus the weight in (1) is in $[1,K]$. Neither an ineffective period bound nor a rate for $\tau$ is needed in this step.

## 3. The passage to a local bin

The central strip will be $I_t=[.4t,.6t]\cap\mathbb Z$. Throughout that strip
$$
       u_{t,j}=\tfrac12(u_{t-1,j}+u_{t-1,j-1})
                      +O_B((1+t)^{-B})                           \tag{6}
$$
for every fixed B. In the even branch prepending a zero gives the first term exactly. In the odd branch starting with y in the $(t-1,j-1)$ row the predecessor exists for $y\equiv2\bmod3$ with weight $3/(2y-1)$. It cannot be 1 at large t. Replace its weight by $3/(2y)$ for a total error $O(1/R_{t,j})$ using (5) and summing $O(1/y^2)$. For the resulting class discrepancy note that membership in this earlier row is exactly
$$
                       Q_{t-3}(y)=j-1,\qquad T^{t-3}y=4 .
$$
Apply Renewal (14) over subintervals of the range (5), with $R_{t-1,j-1}=3R_{t,j}/2$. For lengths at least $\sqrt{R_{t,j}}$ their log lengths are comparable to t and the remaining date is sufficient. Use the trivial estimate on shorter subintervals. Partial summation with weight $1/y$ gives the error in (6). This proves a uniform bound on the error in each entry of the recurrence, without requiring a distribution of v at a first hitting date.

The proof of [Heat §§3–4](HEAT.md) now applies to this array. Here are both limiting operations, to make clear why a single atom has the same normalization as the whole strip. Start the killed fair walk at date 20. Let $s_{i,r}\ge0$ be the initial and incoming sources, $e_{i,r}$ the signed errors in (6), and $h_{i,r}$ the probabilities of never leaving the strip. The errors are absolutely summable, and $\inf h_{i,r}>0$. For $g_t=\sum_{j\in I_t}u_{t,j}$, summing the kernel identity Heat (6) over j gives the kernel of survival up to t. Its limit for each source is $h_{i,r}$. By positivity on the sources and dominated convergence on the errors,
$$
         \lim g_t=\sum h_{i,r}s_{i,r}+\sum h_{i,r}e_{i,r}
$$
in the extended reals, using divergence of finite lower sums if necessary. Divergence is impossible because
$$
           \sum_{t\le T}g_t\le \sum_{x\le2^T}1/x=O(T+1)
$$
by (5) and disjointness of first visits. Hence the sources are summable. The local kernel estimate Heat (7), with the domination at edge sites proved there, now gives
$$
            \lim_m\sqrt{\pi m}\ u_{2m,m}=\lim_t g_t .              \tag{7}
$$
The only structural properties of the array used here are nonnegativity, the bounded total harmonic average, the recurrence (6) and the location of new sources at the boundary. Its values at small times need not be close to a binomial profile.

## 4. Identify the average

Put $\mu=1-\tfrac12\log_2 3$. On the octave $[2^n,2^{n+1})$ the following hold outside a fraction $o(1)$ of **all** starts, restricting the statements to successes:
$$
         |\tau-n/\mu|\le\epsilon n,\qquad Q_\tau\in I_\tau
$$
for every fixed $\epsilon>0$. This follows from [Renewal §§3–3.1](../flip_audit/RENEWAL.md) at target 1. The count claim also follows from (5) and the time estimate by taking a smaller tolerance. Their exceptional harmonic weight per octave is $o(1)$, since each summand is at most $2^{-n}$. By natural density and partial summation, the harmonic weight of successes through $2^L$ is $pL\log 2+o(L)$.

For $0<\delta<\mu$, all successes below $2^{(\mu-\delta)T}$ contribute to the sum of $g_t$ through T except for $o(T)$ harmonic weight. Among those above $2^{(\mu+\delta)T}$ at most $o(T)$ weight can contribute, by taking $\epsilon$ small enough above and summing the exceptional costs through octave T. There is no contribution above $2^T$. Squeezing and sending $\delta$ to zero gives
$$
            \lim_{T\to\infty}\frac1T\sum_{t\le T}g_t
                      =p\mu\log 2=p\log(2/\sqrt3).
$$
Use (7), (4) and Stirling to obtain (2).

## 5. What a lower bound would need

[Replay](check_bridge.py) enumerates fixed-weight words and computes the equivalent sum by first arrival. The input to (1) is an ordinary bridge of binary words, the same size of ensemble at every m whether or not Collatz holds. Its output is a weighted probability under an exponentially selective congruence. Extracting a useful estimate from that ensemble is still open. In particular, the existence of the limit and of a positive density of successes does not imply (3).
