# A single ordinary count separates cycles from escape

**PROPOSED.** This is a population statement for the positive shortcut $T(2v)=v,\ T(2v+1)=3v+2$. The one-input results use [Renewal](../flip_audit/RENEWAL.md), the one-arm part of [Window](../flip_audit/WINDOW.md) and the maximal bound [Uniform (1)](UNIFORM.md). These written inputs need review. The comparison of bit flips in §5 uses the additional path and mark comparisons of [Single](../flip_audit/SINGLE.md). There is no assumption that the frequency of odd departures has a limit on an escaping trajectory.

Choose $X$ uniformly on the positive integers in $[2^n,2^{n+1})$. Use
$$
  \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad k=\lfloor n/\mu\rfloor,
  \qquad
  Y_n=\frac{(k-2Q_k(X))_+}{\sqrt k},
$$
where $Q_k$ counts odd departures up to but excluding date k and $v_+=\max(v,0)$. This reads **one integer at one deterministic date**. No starting point is classified by the test.

## 1. Law of the shortfall

Let C range over the positive cycles. Give each cycle with P steps and q odd departures the number
$$
                 c_C=\frac{1-\gamma q/P}{\mu}
                     =\frac{\log_2(2^P/3^q)}{\mu P}.             \tag{1}
$$
For the $1,2$ cycle this is 1. On any other cycle it lies strictly between 0 and $1/1600$. Indeed on a cycle there is a positive additive correction, hence $2^P>3^q$. Every nontrivial cycle avoids the integers through 4096 by [exhaustion](check_counts.py). The base-two log correction per step is therefore less than $1/8192$, by $\log 2>2/3$. Use $\mu>1/5$.

Define a random variable H with mass $p_C$ at $c_C$, where $p_C$ is the natural density of the basin of C, and the remaining mass $p_{\rm esc}$ at zero. When distinct cycles have equal odd frequencies the masses at that location are added. Write p for the mass at 1. The assumptions give $p>0$ and $p=1$ if and only if all positive inputs reach one.

Then for a standard normal Z **independent** of H,
$$
 \boxed{\displaystyle Y_n\ \Longrightarrow\ H\,(-Z)_+ .}         \tag{2}
$$
All fixed positive moments converge. More precisely, if
$j=k-\lfloor n^{2/3}\rfloor$ and $W_n=(j-2Q_j(X))_+/\sqrt k$, then
$$
            (W_n,Y_n)\ \Longrightarrow\
                       \big((-Z)_+, H(-Z)_+\big) .                \tag{3}
$$
Thus at any $a>0$ the limiting lower-count probability is
$$
          F(a)=\lim_n\Pr(Y_n>a)
                     =\sum_C p_C\Phi(-a/c_C).                     \tag{4}
$$
The cyclic part is a mixture of **narrower** Gaussian tails with a single possible full-width component. An escape contributes nothing. At threshold 1,
$$
       p\,\Phi(-1)\le F(1)\le
           p\,\Phi(-1)+(1-p)\Phi(-1600).
$$
The tiny term must not be set equal to zero in an exact formula. The [guarded test](TWO_COUNTS.md) removes it entirely and has finite soundness.

## 2. Proof including arbitrary escaping paths

Associate to each actual trajectory the fixed number $H(X)$ from (1) for its eventual cycle, or zero if it escapes. A nonperiodic trajectory escapes every finite interval since a repeated state would give a cycle. The weight of any unclassified tail of components can be controlled by truncating at a finite floor. In detail, take all components meeting $[1,M]$. They are finitely many and their union includes all starts visiting that interval. By Renewal §3 the limsup frequency of omissions vanishes as M increases. Densities for these components follow from Renewal §6 for invariant indicators. This proves the escape density assertion by finite approximation. Every nonempty component has positive density by Renewal §7 applied to a unit reached on it, with the basin of 5 used for the usual cycle.

In the proof of [Window (4)](../flip_audit/WINDOW.md) replace the failure mark by each of these finitely many invariant labels. The proof uses only the uniform convergence of the endpoint mean on the retained ternary progressions and invariance. Thus the normalized earlier clock
$$
         Z_n=(S_0-k)/(\sigma\sqrt n),\qquad
                     \sigma=\gamma/(2\mu^{3/2})
$$
is asymptotically standard normal jointly with $H(X)$, independently. One can use the finite floor where the sampled width first drops below a fixed large cutoff as in Window §3. Its date S differs from $S_0$ by $O(n^{1/4})$ and its endpoint y belongs to a fixed finite list, outside an arbitrarily small exceptional probability. Throughout the calculation first fix the cutoff, let n grow, and then increase the cutoff. The initial formula, from Window (5) and (7), is
$$
       \frac{2Q_S-S}{\sqrt k}=Z_n+o_{\Pr}(1),\qquad
       \frac{k-S}{\sqrt k}=-\frac{\gamma}{2\mu} Z_n+o_{\Pr}(1).
                                                                    \tag{5}
$$
Window (7) also gives $(2Q_j-j)/\sqrt k=Z_n+o_{\Pr}(1)$. If $S\ge k$ the same holds at k. Since then $Z_n\ge-o(1)$ on the retained sample, $Y_n=o_{\Pr}(1)$ there.

If $S<k$ put $l=k-S$. On any of the finitely many cyclically attracted paths from y, $Q_l(y)=(q/P)l+O_y(1)$. Substituting into (5) gives
$$
          \frac{2Q_k-k}{\sqrt k}
             =\left(1-\frac{\gamma}{\mu}(q/P-1/2)\right)Z_n
                    +o_{\Pr}(1)
             =c_C Z_n+o_{\Pr}(1).
$$
On an escaping path all states are distinct and above 4096. By [Two counts (4)](TWO_COUNTS.md), $1\le T^l y\le2^{64}3^{Q_l(y)}2^{-l}y$, so $Q_l(y)\ge l/\gamma-O_y(1)$. Substitution gives $(2Q_k-k)/\sqrt k\ge-o_{\Pr}(1)$ because the coefficient at $q/P=1/\gamma$ is zero. Even the elementary $O(\log(l+2))$ log correction from distinctness by a harmonic sum would suffice. No upper bound on escape speed enters.

We have proved $Y_n-H(X)W_n\to0$ in probability. By Uniform (1) the two variables have bounded moments of every fixed order, giving convergence also in every fixed finite $L^r$ for this difference. This proves (2)–(4).

## 3. Two tests with no unknown normalizing density

Write $M_d=\lim_n\mathbb E[Y_n^d]/\mathbb E[(-Z)_+^d]$ for $d>0$. Then $M_d=\mathbb E H^d$. In particular
$$
 \begin{aligned}
 M_1&=\sqrt{2\pi}\lim_n\mathbb E Y_n,\qquad
 M_2=2\lim_n\mathbb E Y_n^2,\\
 M_1-M_2 &=\sum_{C\ \mathrm{nontrivial}}p_C c_C(1-c_C),\\
 M_2-M_1^2 &=\operatorname{Var}(H)\ge p(1-p)(1-1/1600)^2 .         \tag{6}
 \end{aligned}
$$
The last inequality follows by retaining the pairs involving the known cycle in the independent-copy variance identity.

* A subsequential upper bound $M_1\le M_2$ rules out **every nontrivial cycle**, even allowing escape. Equivalently for any $0<a<b$ it suffices that $F(b)/\Phi(-b)\ge F(a)/\Phi(-a)$. Indeed for $0<c<1$ the ratio of the two Gaussian densities at scale c and at scale 1 is strictly decreasing at positive arguments. Averaging that ratio over the tail preserves strict decrease.
* A subsequential upper bound
$$
             \mathbb E Y_n^2\le\pi(\mathbb E Y_n)^2+o(1)          \tag{7}
$$
would imply **all** positive trajectories reach one. The opposite inequality holds asymptotically by (6). Thus the target is sharp. A bound on the second moment alone by its fair value $1/2+o(1)$ is compatible with any amount of failure.

These are equivalences under the stated inputs. A loss of mass to zero and a narrowing of some tails are different phenomena.

## 4. How much can be reconstructed?

* The positive integer moments $M_d$, together with total mass one, determine the distribution of H on $[0,1]$ by polynomial approximation. This determines total mass at each odd frequency but cannot distinguish cycles sharing a frequency. Equivalently
$$
      p=\lim_{d\to\infty}M_d,\qquad
      p_{\rm esc}=1-2\lim_{a\downarrow0}F(a).
$$
There is also a direct boundedness certificate from a count alone. Test $2^k>2^{64}3^{Q_k(X)}X$. If true a distinct orbit above 4096 is impossible by (4) of Two counts. Hence the orbit either enters a cycle directly or hits the verified range. The test accepts asymptotically half the bounded population. Indeed on any fixed cyclic component with $Z_n<-\epsilon$ the logarithm of the left/right ratio grows at least on the scale $c_C\epsilon\sqrt n$, by (5) and the cyclic formula. At $Z_n>\epsilon$ it tends to minus infinity. Use truncation as in §2. This gives $p_{\rm esc}$ without an iterated small-threshold limit.
* There is a simple no-escape criterion via a **single** shortfall experiment with a moving threshold. For $v_n\downarrow0$ and $v_n\sqrt n\to\infty$, $\Pr(Y_n>v_n)\to (1-p_{\rm esc})/2$. For an escape, (4) of Two counts applied from the original X forces $(k-2Q_k)_+=O(1)$ uniformly since $\mu k=n+O(1)$. Every fixed cycle has $c_C>0$, so the cyclic part follows by the same truncation and the continuous normal marginal. Thus obtaining $1/2$ excludes all escapes by their positive basin mass. It would still allow nontrivial cycles.
* These identities involve limits. They do not detect a universally bounded set or a guaranteed minimum positive mass in a finite sample.

## 5. A comparison of ordinary one-bit flips

Use the same random middle-third toggle in X at both dates. Write
$$
            I_n(V)=\frac{\mathbb E[(V(X)-V(X^i))^2]}
                                  {2\mathbb E[V(X)^2]}.
$$
This is normalized by the **raw** second moment. Both denominators for $V=Y_n,W_n$ are eventually positive. Let $(Z_0,Z_1)$ be the standard-marginal Gaussian-path endpoints in [Two counts §4](TWO_COUNTS.md), with z uniform in the middle third. The pair is not jointly Gaussian. Write $w_i=(-Z_i)_+$ and
$$
        K=\mathbb E[w_0w_1\,1_{\{Z_0\ne Z_1\}}]>0 .
$$
Then
$$
 \boxed{\displaystyle
    \lim_n\big[I_n(Y_n)-I_n(W_n)\big]
                     =2K\,\frac{M_2-M_1^2}{M_2}.}                \tag{8}
$$

To verify (8), keep both grades as in Window §5 and retain a finite component label. On the diagonal the labels coincide. On the off-diagonal part the label pair has product law by the same box integration as Single §4, separately for each pair of indicators. Each marginal label has law independent of position also **on the diagonal**. This follows by subtracting the off-diagonal law from the joint law of one position and its own mark, or by averaging the common mark against the ordinary phase density in Single §4. Truncate large $w_i$ by the moment bounds and let the omitted component mass go to zero. Thus
$$
 \lim_n\mathbb E[Y_n(X)Y_n(X^i)]
       =M_2\,\mathbb E[w_0w_1\,1_{\{Z_0=Z_1\}}]+M_1^2 K .
$$
Use $\mathbb E w_i^2=1/2$ for the normalization. The density of distinct positions is positive on any open box off the diagonal, hence $K>0$.

This gives a target on the primary one-bit question with **no external numerical constant**. Prove that the normalized sensitivity to the very same toggle does not increase from $k-\lfloor n^{2/3}\rfloor$ to k, even along a subsequence. The earlier observable has nonzero sensitivity even if Collatz is true. The later one has exactly the same limiting sensitivity in that case. The desired upper bound and (7) remain open.

[Finite algebra checks](check_spectrum.py) test the scale mixture, both moment gaps and the flip identity with artificial component masses, and test the boundedness and count inequalities on literal trajectories.

## 6. A finite monotonicity attempt

For each of the ten complete octaves $6\le n\le15$ the difference in (8) is strictly **negative** at finite n. This would be the useful direction if it held on an unbounded sequence. The proof cannot simply telescope a nonincrease at each intervening date. On the octave $256\le X<512$ the middle third consists of bits $3,4,5$. With $V_t=(t-2Q_t)_+$, the exact normalized changes are
$$
 I_8(V_{38})-I_8(V_{34})=-4/339,\qquad
 I_8(V_{38})-I_8(V_{37})=7/876 .
$$
The positive last change violates that stronger claim even on ordinary positive launches. These ten signs and two rational differences are exhaustively replayed in the script above. The scale factor $1/\sqrt k$ cancels in each normalized comparison. A proof would have to address accumulated changes or allow a vanishing error.
