# Exponential individual-modulus range for the scalar numerator

**PROPOSED written theorem.** Fix \(0<\eta<1/2\) and \(A>0\). There exists \(c>0\) such that for all sufficiently large N, all integers \(\eta N\le h\le (1-\eta)N\) and **every** \(d\le\exp(cN)\) coprime to 6, a uniformly chosen length-N parity word w of weight h satisfies
\[
 \max_{a\bmod d}\left|d\,\Pr(C_w(2,3)\equiv a\bmod d)-1\right|
       \le N^{-A}.                                                   \tag{1}
\]
Here \(C_w(2,3)=\sum_{i=0}^{h-1}2^{s_i}3^{h-1-i}\), with the ones at the zero-based positions \(s_i\). The result also holds on primitive words and with a prescribed bounded prefix or suffix. This is a scalar result. The [joint Taylor coefficient result](MIXING.md) has a smaller modulus range.

The argument builds on [Paper 260](https://rstation.ai/problems/collatz/papers/260) and [Paper 263](https://rstation.ai/problems/collatz/papers/263). The [numerical question in Post 143](https://rstation.ai/r/collatz/posts/143) concerns the total mass of a related majorant at a constant times log d. We give the proof for the scalar pair weights below. The estimates explain how a logarithmic half-life can be compatible with a much smaller total mass after a sufficiently large multiple of that time.

## 1. The walk and its mass

Take \(d>1\). For bias \(\theta\in[\eta,1-\eta]\) write
\(p_l=\binom2l\theta^l(1-\theta)^{2-l}\) for \(l=0,1,2\). Characters are represented by centered nonzero integers modulo d. Starting from any such y, take the walk
\[
             4y_{i+1}=3^{l_i} y_i+d w_i,\qquad |w_i|\le 6,            \tag{2}
\]
with independent labels of law p. Each step is a permutation for each label. The weights are
\[
 f_0(y)=f_2(y)=1,\qquad
 f_1(y)=\max(1/2,|\cos(\pi y/d)|).
\]
For M steps put
\[
 S_M=\sum_{y_0\ne0}\mathbb E\prod_{i=0}^{M-1} f_{l_i}(y_i).
\]
The absolute sum of the nonconstant Fourier coefficients of the independent-bit numerator law, including any twist by the total weight, is at most \(S_{\lfloor N/2\rfloor}\). Indeed, read pairs from the end of the word in the affine action as in [the Fourier path calculation](MIXING.md). Use frequency y equal to the character of the pair output times \(4^{-1}\). The two pair numerators with one one differ by 1, yielding the displayed cosine. A possible unmatched first bit costs at most one.

We will prove that for each \(B>0\)
\[
             M\ge C_{\eta,B}\log d,\quad M\text{ sufficiently large}
             \quad\Longrightarrow\quad S_M\le M^{-B}.               \tag{3}
\]
Taking \(B>A+2\) proves (1) by extracting the weight using \(\theta=h/N\), since the probability of the mode is at least \(1/(N+1)\). The primitive and bounded-end restrictions follow as in the joint result, decreasing c to make the imprimitive fraction times d negligible.

## 2. How many bits specify the frequency?

Write \(z_i=3y_i\bmod d\), centered. It follows the same walk (2), with its own wrap integers. A site is hot if \(|z_i|\ge\delta d\), where \(\delta=1/32\), and cold otherwise. Count all M+1 sites. Let H be the number of hot sites and let
\[
 Q=H+\sum_{\text{cold runs }I}\log(1+|I|).
\]
Use natural logarithms. Consecutive cold sites have zero wrap, since \(13\delta<1\).

For a block of b sites with \(4^{b-1}\ge d\), the internal labels and wraps determine its initial frequency. Subtracting two solutions with the same wraps shows the initial difference divisible by \(4^{b-1}\), hence zero. Comparison with zero also shows every such block contains a hot site. Even when labels are unknown there is a prefix-free binary code of length at most \(C Q_{\rm block}+C\) specifying the initial frequency. Encode each cold run length between successive hot sites, allowing zero, with a self-delimiting integer code of length \(O(1+\log(1+L))\), including both end runs. Stop once all b sites are accounted for. Send the labels and wraps on the at most 2H edges incident to hot sites using six bits each. On a cold run of length L additionally send just the **sum** of its internal labels, in \(O(1+\log(1+L))\) bits. This suffices because the whole cold run obeys \(4^{L-1}z_{\rm last}=3^{\rm sum}z_{\rm first}\), so two paths with this code have the same homogeneous difference relation used above even if their internal label orders differ. This gives the claimed bound. For clarity one may encode \(1+L\) by first sending its binary length in unary terminated by zero, then its binary digits.

Partition the first mb sites into m equal blocks of b sites, discarding any remainder. This gives
\[
 \sum Q_{\rm block}\le Q+m\log(M+2),\qquad
 Q\ge m\log(1+b) .                                           \tag{4}
\]
The first inequality charges at most one extra run cost for each new cut. Every run of cold sites has length less than b whenever \(4^{b-1}\ge d\), and \(L\mapsto\log(1+L)/L\) decreases. Thus **directly**, if \(m b\le M+1\), then \(Q\ge (M+1)\log(1+b)/b\ge m\log(1+b)\). This last argument is what we use, with equal length blocks, discarding a remainder.

## 3. Three kinds of long gap

Consider a complete run of L cold sites with a hot site on either side.

* It ends by a binary obstruction if the last cold representative is not divisible by 4.
* It begins by a ternary obstruction if the first cold representative is not divisible by \(3^l\) for the incoming label l.
* If neither happens, the first cold absolute value is at least \(\delta d/4\) and the last at least \(4\delta d/9\). Call this a real return.

Indeed in the absence of a binary obstruction, the unwrapped next value is already a centered representative because \((9/4)\delta<1/2\). In the absence of a ternary obstruction the same holds for the unwrapped preceding value since \(4\delta<1/2\). The first two classes can overlap. Denote the sums of \(\log(1+L)\) for the three classes by \(Q_2,Q_3,Q_\infty\), respectively.

We prove the following moment estimates. Here \(\mathbb E_+\) starts at a fixed nonzero state with independent forward labels, and \(\mathbb E_-\) starts at any fixed nonzero terminal state with independent labels in reverse order and inverse permutations. For **any** fixed \(\kappa>0\) there exist \(s>0,C<\infty\), uniform for the biases in the theorem and for \(M\ge\log d\), with
\[
 \begin{split}
 \mathbb E_+ \exp(s Q_2-\kappa H)&\le (M+2)^C,\\
 \mathbb E_- \exp(s Q_3-\kappa H)&\le (M+2)^C,\\
 \mathbb E_+ \exp(s Q_\infty-\kappa H)&\le (M+2)^C.                 \tag{5}
 \end{split}
\]
Only modest polynomial penalties for individual long runs are required. The entropy argument in Section 7 uses the number of blocks to amplify them.

### Real returns

From an eligible first cold site, put \(t=L-1\). During the run,
\(\log(|z_j|/|z_0|)=S_j=(\sum_{i<j}l_i)\log3-j\log4\).
Thus \(S_j\le\log4\) up to t and \(S_t\) lies in a fixed compact interval. At the critical bias \(\theta_*=\log_3 2\), this is a centered random walk with bounded increments. The probability of staying below the upper level through n is \(O((1+n)^{-1/4})\): stop at its first strict upcrossing or at n. On survival the expectation of the distance below the level, multiplied by the survival indicator, is bounded by the level plus the maximum overshoot by the stopped mean identity. The distance exceeding \(n^{1/4}\) costs \(O(n^{-1/4})\) by Markov's inequality. The remainder costs the same by the maximal atom bound \(O(n^{-1/2})\) for the binomial sum.

This tail estimate for real returns transfers to every allowed bias. At each possible length t, the ratio of prefix probabilities to those at \(\theta_*\) is bounded by a uniform constant when \(|\sum l_i-2t\theta_*|=O(1)\). This follows from the nonpositive relative entropy term in the log likelihood ratio. Include the next label deciding exit at bounded extra cost. The exit events are disjoint, so summing for \(L\ge n\) costs at most a constant times critical survival for the first \(n-1\) steps.

For each cold run ending before the horizon charge one hot date at its exit. The conditional expectation of the extra factor \((1+L)^s-1\) on completed real returns tends uniformly to zero as \(s\downarrow0\), by the tail bound. Hence paying \(e^{-\kappa}\) on a completed run suffices for an expected factor at most one, with one qualification. For a truncated horizon, use the following precise convention. If too few steps remain to bound the completion probability from below, continue on an infinite independent string. The next hot site is almost surely finite (in fact bounded by the deterministic block length). Use that hot site's cost and, if the run crosses the terminal boundary, discard its gain and refund the single cost at the end. This costs at most \(e^\kappa\). Multiplication over successive stopping times proves the last estimate in (5).

## 4. The buffer after the binary clock

Begin at any cold site z, put \(h=\max\{j:4^j\mid z\}\), \(v=z/4^h\). Write \(S_j=\sum_{i<j}l_i\) from this point on. A binary ending requires exactly \(h+1\) cold sites since there are no internal wraps. At the last such site the value is \(3^{S_h}v\).

Use a buffer of \(t=\lfloor(\log(h+2))/10\rfloor\) steps starting there, including the exit step. Take h large. If there are fewer than \(\epsilon t\) hot sites among the t destinations, at most \(2\epsilon t\) wraps can be nonzero. For fixed buffer labels the number of wrap lists is bounded by
\[
                \sum_{j\le2\epsilon t}\binom tj 12^j\le e^{a t},    \tag{6}
\]
where a can be chosen arbitrarily small by choosing \(\epsilon\) small and t sufficiently large. Unrolling the t identities, each list determines
\(3^{S_h}v\bmod 4^t\), since 3 is a unit. As \(4\nmid v\), this specifies \(S_h\) in one residue class of period at least \(2^{2t-3}\) for large t. Indeed the order of 3 modulo \(2^j\) is \(2^{j-2}\) for \(j\ge3\), by squaring starting with \(3^2-1=8\).

The probability that a binomial sum with \(2h\) trials lies in one class of period P is \(O(1/P+1/\sqrt h)\), uniformly in our biases. Bound the largest selected atom on each side of a mode separately, then compare each further selected atom with the average on its preceding P positions toward the mode. The buffer labels are independent of the first h labels. Ignoring all further restrictions on those first labels, (6) therefore gives
\[
 \Pr(\text{binary ending and fewer than }\epsilon t\text{ hot destinations})
                     \le C(h+2)^{-c_1}                             \tag{7}
\]
for some \(c_1>0\). Otherwise any fixed positive discount per hot site already gives a negative power on a binary ending. This holds even when starting inside a longer cold run.

## 5. The buffer after the ternary clock

Read the inverse walk \(3^{l_i}z_{i+1}=4z_i+d w_i\) with independent labels. At a cold start write \(z=3^h v,\ 3\nmid v\). A ternary ending in this direction occurs after j internal cold steps, with
\[
                  S_j=h-r,\qquad r\in\{0,1\},\qquad l_j>r.
\]
The last cold value is \(4^j3^r v\). For large h again take \(t=\lfloor(\log(h+2))/10\rfloor\) steps starting at that value, the first of them the exit.

Except with probability \(O(e^{-c\log^2 h})\), j lies within \(\sqrt h\log h\) of \(h/(2\theta)\). Indeed on a ternary ending j is the index of the first label taking the sum strictly past h. Test the binomial sum at the two ends of the interval. For each fixed j in this window and each r, \(\Pr(S_j=h-r)\ll h^{-1/2}\).

For the next t labels write \(a'=\sum_{i=j}^{j+t-1}l_i\). The probability that \(a'<\eta t\) is \(O(e^{-c_\eta t})\). This event is independent of \(S_j\) at each fixed j. Otherwise, for each wrap list in (6), unrolling the inverse steps determines
\[
                         4^j3^r v\bmod 3^{a'}.
\]
The order of 4 modulo \(3^k\) is \(3^{k-1}\), by cubing from \(4-1=3\). Thus j lies in a single residue class of period at least \(3^{\eta t-2}\). Hold the **relative** t-letter buffer string and the wrap list fixed. The congruence is identical for every candidate j because v, r and the relative string are fixed. Multiply the number of candidate j's by the binomial atom bound and then sum the probabilities of the relative strings. The total probability of a ternary ending with fewer than \(\epsilon t\) hot destinations is at most
\[
 C\left(e^{-c\log^2 h}+(\log h)e^{-c_\eta t}
             +e^{at}\left(\frac{\log h}{3^{\eta t-2}}+\frac1{\sqrt h}\right)\right).
\]
This is \(O((h+2)^{-c_2})\) for some \(c_2>0\). The dependence of the crossing time on the labels causes no independence assumption here.

For later use, the first j with \(S_{j+1}>h\) satisfies
\(\Pr(j>u)\le C e^{-c_\eta u}\) for \(u>C_\eta(h+1)\), again by the binomial tail bound. In particular on ternary endings the cold length \(j+1\) can be used in moment estimates in place of \(h+1\), at the cost of an exponentially small tail.

## 6. Paying for overlapping buffers

For the first two bounds in (5), in the relevant direction skip hot sites, and begin at the first unread cold site. Follow the run to the first hot site. If the exit is of the designated arithmetic type, read through a buffer of \(t=\max(1,\lfloor(\log(h+2))/10\rfloor)\) steps from the last cold site, with h as at the start of this scan. Otherwise read only through the first hot site. Then repeat starting at the next unread site. Thus the charged stretches are disjoint. The type is determined at the first exit step and the additional length is known there.

Let J be the number of hot sites consumed by this scan, at least one. On a designated exit attach the gain
\[
                      (1+L)^s e^{2st},
\]
where L is the number of cold sites read up to that exit, possibly only the suffix of a longer run. On other exits attach gain 1. In both cases multiply by \(e^{-\kappa J}\).

The conditional expectation is at most 1 for sufficiently small fixed \(s>0\). The base factor is at most \(e^{-\kappa}\). For large h the expected **whole** discounted gain on designated exits is \(O((h+2)^{-c_3})\) uniformly for \(0<s\le s_0\) for some \(c_3,s_0>0\). Indeed (7) or its inverse version controls few hot sites. Otherwise use \(e^{-\kappa\epsilon t}\), and in either case absorb \((1+L)^s e^{2st}\) by decreasing \(s_0\), using the exponential tail for \(L>C_\eta(h+1)\) in the inverse case. Choose the large-h threshold so this is smaller than \(1-e^{-\kappa}\). For bounded h, the expected excess of gain over one tends uniformly to zero by the same length bounds.

A run cut by a previous buffer has its logarithmic cost bounded by the log cost of its unread suffix plus the number of its sites skipped. A fully skipped run costs at most its length. The classification of the arithmetic exit does not change when starting later in the run. The extra \(2st\) therefore more than pays for all skipped cold sites in the buffer. Ignore runs touching the two global boundaries if they were not complete.

Start scans while there are unread sites and use an infinite label continuation for the last scan if necessary. The number of scans is bounded by \(M+1\), so the expectation of their product is at most one by conditioning (pad with factors 1). In the reverse case an infinite cold run has probability zero since the label sum tends to infinity almost surely. An overshooting last scan needs only the refund of the hot-site cost outside the horizon. This costs at most \(e^{\kappa t}\). Here \(h\le\log_2 d\), and in the application \(M\ge\log d\), so the refund is polynomial in M. This proves (5) for \(M\ge\log d\), the only range needed.

## 7. Entropy of the starting frequency

Use the probability law \(\nu\) on paths proportional to their mass in \(S_M\). Write \(D_+\) for the conditional relative entropy of all labels given the initial state, relative to the product law of the labels, averaged over that state. Define \(D_-\) in the same way given the terminal state. Set \(W=-\mathbb E_\nu\sum_i\log f_{l_i}(y_i)\). All are nonnegative. With \(\mathcal H\) denoting Shannon entropy in nats, direct expansion gives
\[
 \log S_M=\mathcal H(y_0)-D_+-W=\mathcal H(y_M)-D_--W.               \tag{8}
\]
The paths are determined in either direction. The endpoint entropies differ by at most \(\log(2M+1)\), as one endpoint and the sum of labels determine the other.

Each hot source has \(|y|\ge\delta d/3\). Thus the one-step row sum of the weighted matrix is at most \(1-\rho\) there with \(\rho=2\eta^2(1-\cos(\pi\delta/3))>0\), and at most 1 elsewhere. Starting at any frequency the product of weights times \(\exp(\lambda(H-1))\) has expectation at most 1 for \(\lambda=-\log(1-\rho)\). The entropy inequality \(\mathbb E_\nu F\le D(\nu\|\mu)+\log\mathbb E_\mu e^F\), used conditionally, gives
\[
          \lambda(\mathbb E_\nu H-1)\le D_++W=:P .
\]
By (8), \(D_-\le P+\log(2M+1)\). Applying the same entropy inequality to (5), for example with \(\kappa=1\), yields
\[
                   \mathbb E_\nu Q\le C_0(P+\log(M+2)).             \tag{9}
\]
The at most two boundary runs cost at most \(2\log(M+2)\).

Partition the first mb sites into m disjoint blocks of length \(b=\lfloor(M+1)/m\rfloor\), with \(4^{b-1}\ge d\). For each block i, the code in Section 2, plus the sum of labels preceding it, specifies the **original** state. Hence
\[
          \mathcal H(y_0)\le C\,\mathbb E_\nu Q_i+C+\log(2M+1).
\]
This follows from the prefix code entropy bound since the state is a function of the code. Averaging the m bounds and using (4), (9) gives constants depending only on \(\eta\) such that
\[
           \mathcal H(y_0)\le C_1\log(M+2)+(C_2/m)P.
\]
At the same time (4), (9) give \(P\ge m\log(1+b)/C_0-\log(M+2)\). Choose fixed m larger than \(2C_2\) and then large enough in terms of B and \(C_0,C_1\). For all sufficiently large M the two inequalities and (8) imply \(\log S_M\le-B\log M\). Taking \(C_{\eta,B}\) sufficiently large ensures \(4^{b-1}\ge d\). This proves (3).

## Scope

All constants may deteriorate with the requested accuracy. In particular the proof does not take \(\log d\) near \(N\log2\). There can be fewer words than residues for the full determinant in a critical row. A proof of cycle exclusion would need information specific to residue zero beyond uniform distribution in this range. The argument concerns finite words, without any conclusion on divergence of a single integer trajectory.
