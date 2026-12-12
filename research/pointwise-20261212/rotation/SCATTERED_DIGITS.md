# A linear number of scattered mantissa bits and the full moderate-deviation range

**Proposed written theorem.** Take \(N\ge S^\eta\) consecutive odd Collatz states \(x_i\ge S\) for fixed \(\eta>0\), with no upper bound on the states. Choose a date uniformly. Put \(n=\lfloor\log_2 S\rfloor\) and take the first n binary digits \(b_1,\ldots,b_n\) after the leading one of that state, in descending order of significance. We use the preceding high-frequency estimate [ROTATION.md](ROTATION.md) and obtain relative error for a growing number of prescribed digits. The bounded-order results and the Brownian limit appear in [DIGITS.md](DIGITS.md).

* For each fixed \(0<\delta<1/2\), there is \(c=c(\eta,\delta)>0\) such that **any** prescription on **any** \(r\le cn\) distinct positions in \([\delta n,(1-\delta)n]\) has probability
  \[
                            2^{-r}(1+O(e^{-cn})).
  \]
  The same comparison holds for any event determined by at most \(cn\) adaptive, possibly nonconsecutive queries to the interior bits.
* For any \(u=u(n)\to\infty\) with \(u=o(\sqrt n)\), and for either sign,
  \[
             \log\Pr\left\{\pm\sum_{j=1}^n(2b_j-1)\ge u\sqrt n\right\}
                             =-\big(\tfrac12+o(1)\big)u^2 .           \tag{1}
  \]
  Here and below unmarked logarithms are natural. The sum in (1) includes both end margins. We prove this by moments of order comparable to \(u^2\), including a lower bound using the odd moments to separate the signs.

The claims concern actual integer digits. They do not imply independence of the low parity code. The length hypothesis also matters. A short stretch high up a rapidly escaping path need not satisfy it.

## 1. The variable-margin estimate

For \(1\le m\le n/2\) put
\[
                          R=m/\log(2n/m).
\]
Suppose \(r\ge1\) specified positions are in \([m,n-m]\), and write \(w\) for the span from the first to the last, inclusive. Uniformly in positions and values, the prescription has probability
\[
       2^{-r}+O_\eta\left((4w/r)^r e^{-c_\eta R}\right) .              \tag{2}
\]
For a single consecutive run the factor \((4w/r)^r\) can be replaced by one. In particular \(r\log(8n/r)\le c_\eta R/2\) suffices for relative error \(O_\eta(e^{-c_\eta R/2})\). This proves the linear-size claim by choosing c small enough. For an adaptive deterministic procedure each leaf is a prescription on the bits it actually queried. Sum the relative comparison over its disjoint accepting leaves. Randomized procedures with independent random seeds follow by conditioning.

### A digit mask has small Fourier norm

Write \(M=2^w\), and let \(F\) be the \(0,1\) indicator on the M residues of the requested w-bit pattern, with unspecified positions left free. Use the normalized discrete Fourier transform. We claim
\[
                     \sum_{h\bmod M}|\widehat F(h)|\le (4w/r)^r .     \tag{3}
\]
For no free positions the sum is one. In general index the w positions from most significant, \(1\le j\le w\). Factorization over digits gives
\[
            |\widehat F(h)|=2^{-r}\prod_{j\ {\rm free}}
                                      |\cos(\pi h/2^j)|.
\]
Read the digits of h from least significant. After j digits let \(x=(h\bmod 2^j)/2^j\). Its two updates are \(x/2,(x+1)/2\). At a prescribed position the two weights are \(1/2,1/2\), so the total weight does not increase. On a free run of length g the descendant weights from any x sum to
\[
         \sum_{k=0}^{2^g-1}
            \frac{|\sin(\pi x)|}{2^g|\sin(\pi(x+k)/2^g)|}
                            \le 3+g .
\]
The identity follows by repeated double-angle formulas and continuity at removable singularities. Bound the two end terms by one and use \(|\sin(\pi v)|\ge2\min(v,1-v)\) for \(0\le v\le1\) on the remaining terms, summing the harmonic series. Both ends of the span are prescribed, so there are at most \(r-1\) free runs. Pad the list of lengths by zeros to r entries, use the product of \(3+g\) as an upper bound, and apply the arithmetic-geometric mean inequality. This proves (3). In particular a cost depending on the **gaps**, instead of a separate factor of order n for each bit, suffices even for linearly many bits.

### Real-frequency comparison

Let \(a\) be the first queried position, \(y=x_i/2^{\lfloor\log_2 x_i\rfloor}\), and \(t=\{2^{a-1}y\}\). The event is \(F(\lfloor Mt\rfloor)=1\). Here is the smoothing detail for this atomic law. Choose \(\epsilon=e^{-\kappa R}\) and \(H=e^{2\kappa R}\), where \(\kappa>0\) is small enough that \(H\le2^{m/2}\). We can assume \(\epsilon<1/4\) by handling bounded R trivially.

For each occupied residue k enlarge its interval \([k/M,(k+1)/M)\) by \(\epsilon/M\) at each end, or shrink it by the same amount. Sum the interval indicators in either case, allowing overlaps for the enlargement. Convolve on the circle with uniform probability on \([-\epsilon/(2M),\epsilon/(2M)]\). These continuous functions majorize and minorize the event everywhere. Their constant coefficients are \(2^{-r}(1\pm2\epsilon)\). At every nonzero integer h their Fourier coefficients have magnitude at most
\[
 C|\widehat F(h\bmod M)|\min(1,M/|h|)\min(1,M/(\epsilon|h|)),
\]
by translating the interval for \(k=0\) and using the two interval transforms. Grouping frequencies by residue, the full absolute sum is \(O((1+|\log\epsilon|)\sum|\widehat F|)\) and the tail above \(MH\) is \(O((\epsilon H)^{-1}\sum|\widehat F|)\).

The remaining nonzero frequencies in y satisfy
\[
                  2^{m-1}\le |2^{a-1}h|\le2^{n-m}H .
\]
By (1) of [ROTATION.md](ROTATION.md), their individual averages are \(O_\eta(e^{-c'_\eta R})\). Use the full angle interval there. The error from the tail is \(O(e^{-\kappa R}\sum|\widehat F|)\). Absorb the factor \(1+|\log\epsilon|\) by decreasing the exponential constant and use (3). This proves (2).

## 2. The two tails

Write \(s=u/\sqrt n\), so \(s\to0\), \(n s^2\to\infty\). Choose \(m=\lceil n s^{3/2}\rceil\). Thus
\[
       m=o(ns),\qquad
       n s^2\log(1/s)=o\big(m/\log(2n/m)\big)=o(R).
\]
Keep only the positions in \([m,n-m]\), call their number B and write \(U=\sum (2b_j-1)\) on these positions. Let \(V\) be the corresponding sum of B independent fair signs. By (2), for every fixed \(D>0\), uniformly for \(1\le j\le D n s^2\),
\[
                       |\mathbb E U^j-\mathbb E V^j|
                                 \le B^j O(e^{-cR}).               \tag{4}
\]
Indeed each product in the expansion uses at most j positions and \(j\log(8n/j)=o(R)\). Repeated indices cause no problem. The constant c can be fixed positive for all sufficiently large n.

For \(k\asymp n s^2\) the independent even moment lies between
\[
        (2k-1)!!\,B(B-1)\cdots(B-k+1)
              \quad\text{and}\quad (2k-1)!!\, B^k.
\]
Count index assignments where every multiplicity is two for the lower bound and all assignments to paired positions for the upper bound. Stirling's formula and \(k=o(B)\) give
\[
              \log\mathbb E U^{2k}= k\log(2k B)-k+o(k).            \tag{5}
\]
In fact the error in (4) divided by the lower bound is at most \(\exp(O(k\log(1/s))-cR)=o(1)\). Likewise the odd moments satisfy
\[
                    \frac{|\mathbb E U^{2k+1}|}
                     {\sqrt{2k B}\,\mathbb E U^{2k}}=o(1).          \tag{6}
\]

Take any \(z\sim ns\). For \(k\) nearest \(z^2/(2B)\), Markov's inequality in (5) gives \(\log\Pr(|U|\ge z)\le-(1/2+o(1))u^2\). For the reverse estimate fix \(\lambda>1\), take \(k\) nearest \(\lambda^2 z^2/(2B)\), and give outcomes probability weight \(U^{2k}/\mathbb E U^{2k}\) times their original probability. Write \(Z=U/\sqrt{2kB}\).

Under this weighted law, \(|Z|\to1\) in probability, with vanishing first moment on any tail \(|Z|>1+d\), \(d>0\). To verify both assertions fix \(0<b<1\) small and take \(l=\lfloor bk\rfloor\). Formula (5) at \(k\) and \(k\pm l\) gives
\[
       k^{-1}\log\mathbb E_{\rm weighted}|Z|^{\pm2l}
                  =(1\pm b)\log(1\pm b)\mp b+o(1)=O(b^2)+o(1).
\]
At zero the weighted mass is zero. Applying Markov at \(1+d\) or \(1-d\), for \(0<d<1\), costs a negative linear term in b, which dominates for b small. Replacing the exponent \(2l\) by \(2l-1\) in the positive tail threshold bounds its first moment as well. By (6), \(\mathbb E_{\rm weighted} Z\to0\), so each sign has limiting weighted probability \(1/2\).

For \(d>0\) with \((1-d)\lambda>1\), either sign therefore has original probability of exceeding z at least
\[
       (1/2-o(1))\,\frac{\mathbb E U^{2k}}
                                {((1+d)\sqrt{2kB})^{2k}} .
\]
Divide the logarithm by \(u^2\), use (5), then let d tend to zero and \(\lambda\) decrease to one. This proves the matching lower bound. The discarded positions change the sum by at most \(2m=o(ns)\), so the result for every \(z\sim ns\) gives (1).

## 3. A parity consequence on shorter sampled integers

Let \(\delta>0\) be fixed as above. Extract any ordered list of at most \(cn\) distinct interior digits, interpreting it as a binary integer in an order chosen in advance. The first r shortcut parities of that r-bit integer, using the even branch at zero, satisfy the **same** relative error for every parity word. The elementary parity bijection follows from \(T^j(v+2^j d)=T^j v+3^{Q_j(v)}d\) and the odd multiplier. The relative comparison permits union over an arbitrary set of words, including rare large deviations. For example the probability of at least \(3r/5\) odd ticks is \(O(e^{-c' r})\) for an absolute \(c'>0\). This applies to the extracted integer or any lift by \(2^r\) times an integer. The low bits of the original state are not in general such an extraction.

## 4. Fixed deviations on an interior interval

On any fixed positive-length fraction of the digits contained in \([\delta n,(1-\delta)n]\), let B denote the number of digits and U the signed sum on them. There is \(v_0>0\) depending only on \(\eta,\delta\) such that, for fixed \(0<v<v_0\),
\[
 \lim B^{-1}\log\Pr(\pm U\ge vB)=
 -\frac{(1+v)\log(1+v)+(1-v)\log(1-v)}2 .
\]
Indeed (2) compares every moment through order \(\lfloor c_1 B\rfloor\) with its fair counterpart to absolute error \(B^j O(e^{-c_1B})\) in degree j. Thus for all real \(|t|\le t_0\) with \(t_0\) small enough,
\[
                 \mathbb E e^{tU}=(\cosh t)^B+O(e^{-c_2B}).
\]
The Taylor comparison costs \(O(e^{-(c_1-|t|)B})\), and the remaining tails are exponentially small by \(j!\ge(j/e)^j\). Take \(v_0=\tanh t_0\). The upper bound is Chernoff at \(t=\operatorname{arctanh}v\), with the sign incorporated in U. For the lower bound tilt by \(e^{t'U}\) for \(t<t'<t_0\). In that law \(U/B\) concentrates at \(\tanh t'\), by Chernoff with a sufficiently small increment of either sign and differentiability of \(\log\cosh\). Restricting to a small neighborhood above v and removing the tilt gives the matching rate as the neighborhood shrinks and \(t'\downarrow t\).
