# A Gaussian cutoff for every integer endpoint of the rational grid

**Proposed written theorem, conditional on the named real Fourier estimates.** We obtain a relative local law for the rational array of [SCALE](SCALE.md), with a uniform Gaussian cutoff through exponentially growing integer endpoints. The result also covers the joint law with a logarithmic block of binary digits of the numerator and a polynomial subdivision of the initial real interval.

The main inputs are [PR 229, DENSITY (1) and (3)][density] and the block-count conditional Fourier estimate [PR 238, REAL_COUNTS (5)][counts], with their own inputs. We take these statements as hypotheses. We work through the translation, evaluation and passage steps below. The problem of controlling the subsequent ordinary steps from an integer endpoint remains open.

The geometric law \(3\cdot4^{-a}\) and analogous Gaussian transitions under other conditionings already appear in earlier work, including the comparison sources listed by [PR 244, Prior][prior] and the large-gain result [Cutoff][cutoff]. Here the moving parameter is the specified **integer landing** y of a rational array. We make no priority claim.

## 1. Statements

Use binary logarithms. Write \(\gamma=\log_2 3\), \(v_*=\gamma-4/3=0.251629\ldots\), and let \(\Phi\) denote the standard normal distribution function. Put
\[
          F_m(y)=\Phi\!\left(
                \frac{v_* m-\log_2 y}{(2/3)\sqrt m}\right).
\]
Let p be the real stationary density of the equiprobable affine maps \(x/2,(3x+1)/2\), as in [FRACTIONAL](FRACTIONAL.md). For \(Q=3^m\), take n uniform over the Q positive odd integers below \(2Q\). Let \(U_m(n)=S^m(n/Q)\), where S is the shortcut from an odd rational to its next odd state. Then
\[
   \boxed{\quad \sup_{y>0\ {\rm odd\ integer}}
       \left|\frac{\Pr(U_m(n)=y)}{2p(y)}-F_m(y)\right|=o(1).\quad}    \tag{1}
\]
For any fixed \(C>0\), uniformly over \(1\le b\le C\log m\), over all partitions \(\mathcal I\) of \((0,2)\) into at most \(m^C\) intervals, and over all positive odd integers y, we have the stronger estimate
\[
 \sum_{I\in\mathcal I}\ \sum_{r\bmod 2^b,\ r\text{ odd}}
   \left|\frac{\Pr(U_m(n)=y,\ n/Q\in I,\ n\equiv r\bmod 2^b)}{p(y)}
               -\frac{|I|F_m(y)}{2^{b-1}}\right|=o(1).             \tag{2}
\]
Endpoint assignments in the partition are arbitrary. In particular (1) gives \(\Pr(U_m=y)\sim2p(y)\) uniformly for \(\log y\le(v_*-\epsilon)m\) at any fixed \(\epsilon>0\).

We use the inverse chain starting at an arbitrary positive real \(Y_0=y\), with transitions
\[
 \Pr(A_{i+1}=a\mid Y_i=x)
         =\frac{p((2^a x-1)/3)}{3p(x)},\qquad
 Y_{i+1}=(2^a x-1)/3,\qquad a\ge1 .
\]
This is the real inverse word read from the outside in. Write \(D_m=\sum_{i=1}^m A_i\). In bits each successive gap a consists of \(a-1\) zeros and then one. Thus the word has a one at each position \(D_j\). When y is odd integral, \(Y_m=N_m/3^m\) with \(N_m\) positive odd, and the reversal of the first \(D_m\) bits is the parity history from \(Y_m\) through its m-th odd departure. The exact chain law for odd n is
\[
 \Pr_y(N_m=n)=\frac{p(n/Q)}{Qp(y)}
             \mathbf1_{S^m(n/Q)=y} \qquad(n>0\text{ odd}),
\]
by the telescoping and unique history argument of [FRACTIONAL §2](FRACTIONAL.md).

Our intermediate result holds **without any arithmetic hypothesis** on \(y>0\). Uniformly for \(0<y\le m^D\) at any fixed D and \(b\le C\log m\), the last b bits through \(D_m\), including the final one, have law within \(O_{B,C,D}(m^{-B})\) in sum norm of \(b-1\) independent fair bits followed by one, for every \(B>0\). This estimate also holds jointly with \(Y_m\) in an arbitrary partition of the positive axis into \(\le m^C\) intervals, compared to the product of the bit law and density p.

## 2. A short prescribed word after an arbitrary prefix

We first prove a translation estimate under fair independent real bits. Let \(R\) be the real stationary limit, reading the bits from the outside in. Write \(Q_k\) for the count of ones in its first k bits. Retain any bounded mark \(c(Q_k)\), \(|c|\le1\), then condition on a prescribed word w of length b in the next b positions. Use g for this marked density, normalized by the word probability \(2^{-b}\) but not divided by the mean of c. Uniformly over \(k,b,w,c\),
\[
     \sup_{|u|\le 2^{-s}}\|g(\cdot+u)-g\|_{L^1(\mathbb R)}
                    \ll_A 2^b(1+s)^{-A},\qquad s\ge1.              \tag{3}
\]
The placement of the word does not cost a factor depending on k. We spell out the step that permits a fully prescribed word inside a random-count estimate.

For a fixed sufficiently large block length L, condition the fair word on the sequence \(\omega\) of its successive full L-bit counts and denote the conditional law of R by \(\mu_\omega\). The input [REAL_COUNTS (5)][counts] asserts for one \(q_*\ge2\), for every B,
\[
 \mathbb E_\omega
 \left(\int_{e^i\le|\xi|\le e^{i+1}}
                    |\widehat\mu_\omega(\xi)|^2\,d\xi\right)^{1/q_*}
                   \ll_B(1+i)^{-B}\qquad(i\ge1).                 \tag{4}
\]
Condition first on any initial \(k\bmod L\) bits and remove them. This only applies an affine map to the density with slope at least \(2^{-L}\), so it suffices to prove (3) for aligned k with the count mark shifted accordingly.

First suppose the prescribed segment has length M a multiple of L and contains a multiple of L ones. Compare its effect with a rearranged word consisting of full one-blocks and full zero-blocks, with exactly the same number of each bit. Given the counts of all **other** blocks, the moduli of the two conditional Fourier transforms are identical. Indeed the affine multiplier of the prescribed word is unchanged. Its intercept changes by a deterministic amount multiplied by the multiplier of the preceding k bits, which is known from their counts. For the rearranged word, prescribing the counts on those M bits forces every one of the bits. Thus (4) applies to the modified conditional measures, with the expectation over the other counts and a loss at most \(2^M\), the reciprocal probability of the prescribed full-block counts. The preceding count mark is constant given those counts and has modulus at most one.

Here are details of the smoothing consequence, as in [REAL_COUNTS §1][counts]. Choose a Schwartz kernel \(\phi\) with transform supported in a bounded interval and identically one on a neighborhood of zero, and set \(\phi_i(x)=e^i\phi(e^ix)\). Each conditional measure convolved with \(\phi_{i+1}-\phi_i\) has bounded \(L^1\) norm, and squared \(L^2\) norm at most a constant times the sum of the Fourier integrals on a bounded number of shells near i. Interpolate to \(L^{q_*/(q_*-1)}\) and average using (4). Summing i gives for the marked conditional density of the prescribed segment
\[
            \|g-g*\phi_i\|_{q_*/(q_*-1)}
                          \ll_B 2^M(1+i)^{-B}.
\]
The limiting density is identified by weak convergence. Take \(i=\lfloor(\ln 2)s/2\rfloor\), treating bounded s separately. Translating the smoothing by \(u\) costs \(O(e^i|u|)\) in \(L^1\) by its derivative. For the remainder, on \([-s^D,s^D]\) use Hölder and increase B. Outside that interval use \(|g|\le 2^M p\), the tail \(p(x)\ll(1+x)^{-2}\) on the positive axis, and rapid decay of \(\phi\). With D and then B large, this proves (3) with \(2^M\) in place of \(2^b\) for every desired exponent.

For the original word w, expose further fair bits until the length of the prescribed portion and its count of ones are both multiples of L. First reach an aligned boundary. At each additional full block, whatever the count deficit modulo L, there is a fixed positive probability to correct it, because the binomial count has all values from 0 to L. Thus after at most \(C_A\log(2+s)\) additional bits the probability of noncompletion is \(O_A((1+s)^{-A})\) for a sufficiently large constant. This part has at most twice that cost in the translation norm. For each actual completion the word has the preceding form, with \(2^M\le2^b(2+s)^{C_A}\). Increase the exponent in the aligned estimate and average over completions. This proves (3).

## 3. Few odd departures at a specified real point

We need control far below the central clock. For now let the starting point v be any positive real. For all \(r\ge1\) and \(0<\delta\le1\) we have
\[
               \Pr_v(Y_r\le\delta)
                    \ll (1+v)^2(1+r)^4(\delta+3^{-r}).                  \tag{5}
\]
To see this, an inverse word through its r-th one, of total length t, gives
\[
       Y_r=(2^t v-C_w)/3^r,\qquad
       C_w=\sum_{j=1}^r3^{j-1}2^{t-D_j}.
\]
The numerator \(C_w\) is odd, has \(O(r^2)\) binary ones, and for fixed \(r,t\) determines the word by successive removal of the lowest set power with its known coefficient. If \(0<Y_r\le\delta\), put \(a=\lfloor2^t v\rfloor\). Then \(a=C_w+d\) for \(0\le d\le3^r\delta\), so a has at most \(O((1+r)^2)\) binary ones by subadditivity. It also has at most \(O((1+r)^2)\) trailing zeros. For \(d=0\) this follows from oddness. Otherwise subtracting a positive d from a multiple of \(2^s\) leaves at least \(s-\lceil\log_2(d+1)\rceil\) ones in the last s positions. Apply this with \(s=v_2(a)\).

The binary prefixes \(\lfloor 2^t v\rfloor\) successively append bits. The nonzero ones with at most B ones and at most B trailing zeros can occur at at most \(O((1+B)^2)\) dates. For each possible location in the order of the most recent one there are at most \(B+1\) following dates, counting the initial integer digits as well. Thus there are \(O((1+r)^4)\) possible t here. For each t there are at most \(1+3^r\delta\) choices of \(C_w\), each path having probability at most \(C(1+v)^2 3^{-r}\) by telescoping the transitions. This proves (5).

Take \(0<y\le m^D\), \(k=\lfloor m/2\rfloor\), \(l=m-k\), \(i_0=\lfloor l/100\rfloor\), \(M=\lceil l^{1/4}\rceil\). We claim
\[
                \Pr_y(D_{k+M}-D_k>i_0)\ll_{A,D}m^{-A}
                          \qquad\text{for every }A>0 .             \tag{6}
\]
Indeed take \(L=\lfloor i_0/M\rfloor\). At each of the M transition dates from \(k,\ldots,k+M-1\) the probability of a state below \(2^{-L/2}\) is smaller than every power of \(1/m\), by (5) from y. At any state \(x\ge2^{-L/2}\) the conditional probability of a gap above L is \(O(2^{-L})\), by summing the geometric bound from the density envelope. A union bound proves (6). Skipping the first half of the inverse trajectory gives this estimate even for starting values arbitrarily close to a dyadic point.

## 4. Evaluating at a random intermediate state

Start afresh at an arbitrary \(v>0\), with l remaining gaps. Use any test of modulus at most one on the last b bits through the l-th one, where \(b\le C\log m\), and first set the test to zero when \(D_l>4l\). Multiply also by the good event \(Q_{i_0}\ge M\), with \(Q_i\) counting inverse ones through bit i of this fresh word. Call the resulting mark G. Under the fair unconditioned real word, write \(p_G\) for its marked real density. It is the finite word sum from the affine formula, with the left-continuous version inherited from p. The weight of each bit prefix at v is its density contribution divided by \(p(v)\). Indeed the residual argument after a word of length i with q ones and intercept \(C_w\) is \((2^iv-C_w)/3^q\), and the unnormalized weight is \(3^{-q}\) times p there. These are consistent by the two-branch density identity. Stopping each successive block at a one recovers the transitions of §1.

We show
\[
  p_G(v)=2^{i_0}\!\int_{v-2^{-i_0}}^v p_G(x)\,dx
                                     +O_B(m^{-B})                 \tag{7}
\]
for every B, uniformly over v and the tests. The same holds with the good-event indicator alone.

Telescope over successive left intervals as in [CLOCK §4](CLOCK.md). At scale i the difference from a word w of i bits with q ones is a difference of two half-interval masses of its residual marked law on
\[
           ((2^i v-C_w-1)/3^q,(2^i v-C_w)/3^q].
\]
At fixed q the intervals are disjoint as w varies, by the distinct intercepts. The good event is already fixed for each prefix under consideration, and \(q\ge M\) on nonzero terms.

The test through the l-th one is a linear combination with coefficients of modulus at most one of at most \(4l2^b\) events. Each prescribes a word u ending in one, of length b in positions \(t-b+1,\ldots,t\), together with \(Q_{t-b}=l-Q_b(u)\), for \(l\le t\le4l\). At a fixed i,q the residual test for each such event is either zero or the same for all contributing prefixes. It is a count mark followed by a prescribed word, just a prescribed word, or no condition. Thus the absolute sum of differences for this q is at most
\[
                     C_A l 2^{2b}(1+q)^{-A}
\]
by (3) applied at shift \(1/(2\cdot3^q)\). This rough bound allows the full cost of each prescribed word even before multiplying by its probability. For \(i_0\le i\le4l\), summing q and i with A large costs \(O_B(m^{-B})\).

For \(i>4l\), the mark is fixed by the prefix. The uniform absolute bound [DENSITY (3)][density] sums these same unmarked half-interval differences in absolute value over all words with q ones and all \(i\ge q\), at cost \(O_A((1+q)^{-A})\). The fixed marks of modulus at most one preserve that bound. Sum over \(q\ge M\). This proves (7) by left continuity.

For the coarse interval use \(R_t\), the real variable from \(t=\lfloor l/2\rfloor\) outer fair bits applied to zero. We have
\[
                  \mathbb E|R-R_t|^{1/2}\ll\chi^t,
          \qquad \chi=(1+\sqrt3)/(2\sqrt2)<1
\]
by the affine multiplier and the finite half moment. Replacing R by \(R_t\) in the coarse interval test costs exponentially little after multiplication by \(2^{i_0}\). Indeed take displacement threshold \(2^{-2i_0}\), use Markov and the bounded density in the boundary neighborhoods. We have \(2^{2i_0}\chi^t\le 2^{-c l}\) for some \(c>0\). The cutoff \(D_l\le4l\) may be removed in this coarse experiment, since its fair complement has binomial probability at most \(e^{-l/2}\).

The good event and real prefix test are now fixed by t bits. More than b ones are still needed. The last b bits through the l-th one have the law of \(b-1\) independent fair bits followed by one. Indeed the remaining independent geometric gaps may be read in reverse order, and filling gaps back from the last one uses independent fair bits until the remaining list is exhausted. At most b gaps are needed. This gives exact factorization in the coarse experiment. Apply (7) also to the good event alone. Taking the constant bit test first shows that the omitted tail on the good event at v costs \(O_B(m^{-B}/p(v))\). Thus at v the sum-norm error of the terminal bit approximation is
\[
           O_B(m^{-B}/p(v))+O(\Pr_v(Q_{i_0}<M)).
\]

To average this bound over \(v=Y_k\), we need an upper tail. The density input gives \(\lim_{x\to\infty}x^2p(x)\in(0,\infty)\). The transition probabilities from x therefore tend, termwise as \(x\to\infty\), to \(3\cdot4^{-a}\) and are bounded by \(C4^{-a}\) for \(x\ge2\). In particular
\[
        \lim_{x\to\infty}
            \frac{\mathbb E_x\sqrt{Y_1}}{\sqrt x}
             =\frac{\sqrt3}{2^{3/2}-1}<1 .
\]
On \(0<x\le R_0\) the half moment after one step is bounded in terms of \(R_0\). Indeed only boundedly many a have \(1<2^a x\le4\), and for larger values the geometric tail applies. Consequently for some \(\lambda<1\),
\[
                 \mathbb E_y\sqrt{Y_k}\ll1+\lambda^k\sqrt y.       \tag{8}
\]
To attain any prescribed power saving for \(y\le m^D\), discard \(v\) above a sufficiently large power of m by (8), then increase B to absorb \(1/p(v)\) on the retained set. The other error is covered by (6). This proves the terminal bit estimate in §1.

## 5. Joint approximation with the real coordinate

For \(0<y\le m^D\) fix a desired accuracy \(m^{-B}\). Increase all exponents in the terminal bit bounds as necessary. Continue the inverse trajectory to gap \(m+j\), with \(j=\lceil K\log m\rceil\) and K a sufficiently large fixed constant. Its terminal block of \(b+4j\) bits has the fair comparison law up to the same prescribed accuracy, increasing C. Read backwards to recover the last j complete gaps, then the b bits through the m-th one. Under the fair comparison the j gaps have independent positive geometric laws of parameter \(1/2\), independent of the earlier \(b-1\) free bits. The chance that they require more than \(4j\) positions is exponentially small in j by a binomial tail. Thus the actual j gaps and b bits can be coupled with this product law up to any prescribed polynomial accuracy.

The exact expansion is
\[
         Y_m=\sum_{i=1}^j 3^{i-1}2^{-(D_{m+i}-D_m)}
                 +3^j2^{-(D_{m+j}-D_m)}Y_{m+j}.
\]
Use the fair comparison gaps followed by an independent residual real variable of law p. This gives a variable of law p independent of the comparison b bits, by the fair series representation. On successful coupling the two sums match. By an exponential tail for the fair geometric sum the common multiplier is at most \(2^{-c j}\), except on a set of probability \(e^{-c'j}\), since \(2>\gamma\). The half moment (8) and the corresponding moment for p bound the two residual terms without a conditional independence requirement. Thus choosing K sufficiently large makes the discrepancy smaller than \(m^{-B-C-2}\) except on a set of probability \(O(m^{-B})\). The comparison law has bounded density, so crossing any of \(O(m^C)\) interval boundaries costs \(O(m^{-B})\) more. This proves the claimed joint approximation.

## 6. High starting points and the Gaussian transition

Let \(H=m^3\) and let \(\tau=\inf\{j\ge0:Y_j\le H\}\). Uniformly over all \(y>0\), for \(t=m\) and for \(t=m-\lceil m^{2/5}\rceil\),
\[
                        \Pr_y(\tau\le t)=F_m(y)+o(1).              \tag{9}
\]
For \(y\le H\) this follows immediately. For \(y>H\) compare with independent gaps of law
\[
                          \Pr(A=a)=3\,4^{-a}\quad(a\ge1),
\]
running the same state recursion through \(\tau\wedge m\). Every stopped word of length d has actual probability \(3^{-d}p(Y_d)/p(y)\) and independent probability \(3^d4^{-D_d}\). At every date through the stopping time we have \(Y_i\ge (2H-1)/3\) and
\[
   Y_i=2^{D_i}3^{-i} y
           \prod_{j=1}^i\left(1-\frac{1}{2^{A_j}Y_{j-1}}\right)
       =2^{D_i}3^{-i} y(1+O(m/H)).
\]
The ratio of stopped word probabilities tends to one uniformly, by the exact density tail in [DENSITY (1)][density]. Hence one can use the independent experiment for (9).

Write \(W_i=D_i-\gamma i\) in this experiment. The event of reaching H by t is sandwiched between
\[
 \{\min_{i\le t}W_i\le \log H-\log y\},\qquad
 \{\min_{i\le t}W_i\le \log H-\log y+O(m/H)\}.
\]
For the lower inclusion, a path with no crossing obeys the displayed comparison throughout and \(Y_i\le y2^{W_i}\). For the upper inclusion apply the comparison at the first crossing.

The increments of W have mean \(-v_*<0\) and variance \(4/9\). The difference \(W_t-\min_{i\le t}W_i\) has an exponential upper tail uniformly in t, by reversing the independent increments and summing the exponential moment bound at a small positive parameter. Thus replacing that minimum by \(W_t\) costs \(o(1)\) in the probability, by allowing a shift \(O(\log m)\) and applying the central limit theorem. The standardized distribution converges uniformly because its limit is continuous. Since \(\log H=O(\log m)\) and \(m-t=o(\sqrt m)\), replacing the normalizing center and scale by those at m changes the normal probabilities by \(o(1)\) uniformly over the threshold. This proves (9).

On \(\tau\le m-\lceil m^{2/5}\rceil\), the remaining length \(l=m-\tau\) satisfies \(l\ge m^{2/5}\) and \(Y_\tau\le m^3\le l^{15/2}\). Apply §5 from this state with l steps left, increasing its fixed exponents for the interval count and the b bits. The probability of a crossing in the excluded final segment is \(o(1)\) by (9). If \(\tau>m\), the final real state is above H, so it contributes nothing to any test supported on \((0,2)\). We obtain the joint law on that interval, in sum norm over partition elements and b-bit words, given by \(F_m(y)\) times the independent product in §1 with error \(o(1)\), uniformly over all \(y>0\).

## 7. Returning to the array

When y is an odd integer, the b terminal bits in reverse order determine \(Y_m\bmod 2^b\) by the finite parity bijection. They also determine \(N_m\bmod2^b\) by multiplication by \(3^m\). These maps carry the comparison law to uniform odd residues.

To remove the weight in the exact grid law of §1, test also against \(1/p(x)\) on \((0,2)\). This function is bounded and Riemann integrable by [DENSITY][density]. For any prescribed accuracy one can sandwich it between step functions on a fixed partition with arbitrarily small difference of their integrals. Refine the supplied partition by this fixed one, and apply the joint law from §6, increasing C if necessary. The step-function errors summed over all intervals and residues are bounded by the fixed sandwich error against p and \(o(1)\). Taking the sandwich error to zero gives (2), and hence (1).

The argument retains a specified integer endpoint but averages over the initial numerator in the real and binary windows. It provides no relative estimate after imposing a simultaneous long prescribed ternary residue on that numerator. Resolving this additional conditioning would address the obstruction in [SCALE](SCALE.md) and [CLOCK](CLOCK.md).

[density]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[counts]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/REAL_COUNTS.md
[prior]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/dual/PRIOR.md
[cutoff]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/audit/CUTOFF.md
