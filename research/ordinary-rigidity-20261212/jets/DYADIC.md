# A finite convolution power for the inverse parity law

**PROPOSED written theorem.** A Bernoulli law on Collatz parity strings gives a measure on the 2-adic integers by reading the corresponding starting residue. Even when this measure is singular, a finite additive convolution power has a continuous density. The power can be chosen uniformly over any closed bias interval inside \((0,1)\), including the critical bias \(\log_3 2\). A quantitative form below controls the **sum** of Fourier powers over the entire primitive shell, and allows bounded weights on the total number of odd steps.

Use shortcut steps \(T(x)=(3^b x+b)/2\) with parity b. For n independent bits of probability \(\theta\) of a one, let
\[
     R_n=-\sum_{j<n} b_j 2^j 3^{-Q_{j+1}}\pmod {2^n},\qquad Q_i=\sum_{j<i} b_j .
\]
The consistent residues specify an element of \(\mathbb Z_2\). This is the usual parity bijection, also seen by solving the n-step affine equation at the initial end. Write
\[
    F_n(a)=\sum_{k=0}^n
    \left|\mathbb E\left[{\bf1}_{Q_n=k}\exp(2\pi i a R_n/2^n)\right]\right|.
\]
Fix \(0<\eta<1/2\). For every \(A>0\) there exist finite \(p,C\), depending only on \(\eta,A\), such that
\[
 \sup_{\eta\le\theta\le1-\eta}
        \sum_{a\bmod2^n,\ a\ \mathrm{odd}} F_n(a)^p \le C (1+n)^{-A}.      \tag{1}
\]
The exponent p is not claimed to be small. The proof needs the classical lower bound for a linear form in two logarithms. No estimate at an unproved Diophantine exponent is used.

For background, [Paper 30](https://rstation.ai/problems/collatz/papers/30) treats binary entropy and characters, [Paper 50](https://rstation.ai/problems/collatz/papers/50) studies near-critical ternary renewal, and [Paper 279](https://rstation.ai/problems/collatz/papers/279) considers restricted 2-adic languages. Pairing adjacent letters and estimating a Fourier majorant are familiar ideas. The challenge here is to make the exponent p independent of n after summing over all odd a. Unlike the [coprime case](EXPONENTIAL.md), the conductor is consumed in one pass. We use a code for that one pass. We also allow a deep initial cold interval to end by real growth even if it began extremely close to zero. For this case we follow the real lift **past** its first return to an ordinary size.

## 1. The walk, the code and the desired estimate

Retain one or two final bits so that n decreases by pairs to a final exponent 1 or 2. Write M for the number of pairs, \(d_i=2^{n-2i}\) for the conductor at date i. The initial position is \(r_0=[3^{-1}a]_{2^n}/2^n\), using centered representatives in \([-1/2,1/2)\). Under the independent pair counts \(l_i\sim\mathrm{Bin}(2,\theta)\), the normalized positions obey
\[
       3^{l_i}r_{i+1}=4r_i+w_i,\qquad
       r_i=y_i/d_i,\quad y_i\ \mathrm{odd},\quad |w_i|\le7.             \tag{2}
\]
Indeed \(y_{i+1}=3^{-l_i}y_i\bmod d_{i+1}\). Given the counts, each mixed pair has two equiprobable orders with difference \(3^{-1}\) up to sign in its own starting residue. The modulus of its mean phase is \(|\cos(\pi r_i)|\). All pairs use the same conditioning, the placements are independent and the totals are determined after the remaining bits are fixed. The triangle inequality thus gives
\[
       F_n(a)\le \mathbb E P,\qquad
       P=\prod_{i<M} f_{l_i}(r_i),\quad
       f_0=f_2=1,\quad f_1(r)=\max(1/2,|\cos(\pi r)|).
\]
Put \(\delta=1/32\), call a site hot when \(|r_i|\ge\delta\), and denote the number of hot sites, including the last, by H. At a hot source the row average of f is bounded away from one. By conditioning successively, for some \(\kappa>0\) depending only on \(\eta\),
\[
                         \mathbb E(P e^{\kappa H})\le e^\kappa.         \tag{3}
\]

Here is the coding claim. For each fixed n there is a finite prefix-free set of descriptions that decode the initial position, with one description available for every realized walk. If Q denotes the number of bits used on this walk then
\[
             Q\ge c_0\log(1+M),\qquad
             \sup_{r_0}\mathbb E e^{sQ-\kappa H}\le C_0               \tag{4}
\]
for constants \(s,c_0>0\). Natural logs are used throughout.

To see that this suffices, let \(q(a)\) be the minimum description length for each starting frequency. By (3), (4), Cauchy–Schwarz and \(P\le1\),
\[
               F_n(a)\le C_1 e^{-s q(a)/2}.
\]
Different a require different descriptions because \(3^{-1}\) is a unit. Thus \(\sum_a 2^{-q(a)}\le1\). Extract this sum from the p-th powers and use the lower bound in (4) with p sufficiently large. This proves (1).

## 2. The rule for a single segment

Starting at the first unused edge, reset the local dates to zero. Write d for the current conductor and m for the remaining number of edges. At a hot start consume one edge, recording its label and wrap. At a cold start write \(y_0=3^h v\) with \(3\nmid v\), and set
\[
 S_i=\sum_{j<i}l_j,\qquad A_i=i\log4-S_i\log3,\qquad
                      x_i=e^{A_i} r_0 .
\]
While \(S_i\le h\), the position \(r_i\) is exactly \(x_i\) modulo one. This uses the original numerator divided by \(3^{S_i}\) as an integer representative. The lift is valid even if the intervening positions have wrapped.

Stop the first part at the first of the following events.

* **Division.** An edge i has \(S_i\le h<S_{i+1}\). Use the position **before** this edge as the end of the lifted segment.
* **Return.** At a date j with \(S_j\le h\), one has \(|x_j|\ge\delta\) for the first time. Thus \(\delta\le |x_j|\le4\delta\), so j is hot. If edge j would cause division, first register the return.

One event must occur because the final site is hot. In the division case without prior return, i is cold and its next site is hot. Otherwise \(w_i=0\) by (2) and \(13\delta<1\), forcing \(3^{l_i}\mid y_i\) when \(y_i=3^{h-S_i}v\), impossible.

In the division case set the scale K to the largest power of two at most \(i+1\). In the return case take the largest power of two at most j. We describe the rule for large K. The threshold is a fixed constant. For smaller scales one can simply stop on arrival at the return site or just after the division edge, using bounded space. The absolute constants below do not have to be effective.

Fix \(\lambda=1/8\), and take a small constant \(b>0\) specified below. Put
\[
            T=\lceil K^\lambda\rceil,\qquad t=\lfloor(\log K)/10\rfloor,
                       \quad B=b\log K .
\]
If the remaining distance from i or j to the end is at most \(T+t+2\), stop at j in the return case and just after i in the division case. Call this a near-end event. Otherwise use the following extensions.

* A division at i takes a buffer of t edges starting with edge i.
* After a return at j, follow the real lift for at most T more steps. Stop upon the first rise \(A_{j+u}-A_j\ge B\), provided the lift remains valid. If instead division interrupts the extension, end the lift just before the offending edge i, then take the t-edge buffer there. If the crossing would occur on the same step as division, use division. With neither event, stop at \(j+T\).

Each rule reads a stopping segment, without peeking at unused labels. Every cold-start segment consumes at least one edge and includes a hot destination. Its length is \(O(K)\). Throughout the lifted part, with last date u, the final nearest integer \(a_u=x_u-r_u\) has magnitude \(O(K^b)\), since a rise overshoots by at most \(\log4\). Record u, \(S_u\), \(a_u\), and the labels and wraps on the optional buffer or single extra division edge. Also record the case and K. This costs at most \(C_2\log(2K)\) bits, for example using a unary binary-length field followed by the binary digits for each nonnegative integer and a sign for signed integers. Lengths and cases are explicitly decodable. In particular **no intermediate wraps in the lifted part need recording**. The reverse map there is exactly
\[
                       r_0=3^{S_u}4^{-u}(r_u+a_u).
\]
Use (2) backwards on individually recorded edges. A final constant-size code gives the terminal position of conductor 2 or 4. Concatenate until the known M edges have been covered, with the terminal code at the end. These descriptions are prefix free. One can prepend a redundant self-delimiting encoding of M, but it is unnecessary and we do not do so. The field for K pays at least a constant times the log of one plus the segment length. Summing gives the first bound of (4).

We show for every sufficiently large dyadic K that, uniformly in m and the initial cold site,
\[
          \mathbb E[{\bf1}_{\mathrm{scale}\ K}e^{-\kappa J}]
                           \ll K^{-c}                                \tag{5}
\]
for some \(c>0\), where J counts hot **destinations** in the segment. This and the code just given imply (4). Indeed the unmodified expected discount at a cold start is at most \(e^{-\kappa}\). The excess \(e^{sQ_{\rm seg}}-1\) times the discount tends uniformly to zero in expectation as \(s\downarrow0\), by dyadic summation of (5). This yields an expected factor bounded strictly below one. For a hot start we instead need to charge the source. To avoid double counting, apply the cold-start proof with \(\kappa/2\), and pay each hot-start edge \(\kappa/2\) from its source. The total cost charged is at most \(\kappa H\). A sufficiently small s works for both. Induct on the remaining horizon using independence after each stopping time. The terminal description costs only a constant.

## 3. Division and the near end

At a specified return date j the sum \(S_j\) lies in an interval of bounded length determined by \(r_0,j\), since \(\delta\le |x_j|\le4\delta\). At a division i, \(S_i=h-r\) for \(r=0,1\). Each event thus has probability \(O(K^{-1/2})\) for a fixed date comparable with K, by the binomial maximum atom estimate. The near-end exception costs \(O((T+t+2)K^{-1/2})\).

In a full division buffer, \(K-1\le i\le 2K+T\), and \(a_i=x_i-r_i\) is an integer of magnitude \(O(K^b)\). Except with probability smaller than any inverse power of K, \(i\) belongs to the interval
\[
                 |i-h/(2\theta)|\le C_\eta\sqrt K\log K .             \tag{6}
\]
This follows by applying the binomial deviation estimate at all candidate i. At fixed i the next t labels are independent of \(S_i\). Their sum a is at least \(\eta t\), except with probability \(O(e^{-c_\eta t})\). After summing over (6) the latter error is \(O((\log K)e^{-c_\eta t})\) because one still requires \(S_i=h-r\).

If at least \(\epsilon t\) destinations in the buffer are hot, the discount gives a power. Otherwise only \(2\epsilon t+1\) wraps can be nonzero, since adjacent cold sites give zero wrap. For every small \(\zeta>0\), by taking \(\epsilon\) small the number of possible wrap strings is at most \(e^{\zeta t}\) for all large K. Fix the relative buffer labels and wraps, and let W be their integer correction in
\[
                 3^a r_{i+t}=4^t r_i+W .
\]
All positions are dyadic rationals. Reducing this identity modulo \(3^a\) gives
\[
       4^i3^r v/d\equiv a_i-4^{-t}W\pmod {3^a}.
\]
Since d and v are units, fixing r and \(a_i\) confines i to at most one class of period at least \(3^{\eta t-2}\), by the order of 4 modulo powers of three. This last elementary lifting is also used in the [clock arithmetic](FORMAL.md). Counting candidate dates in (6), using the atom bound for each date and summing the probabilities of the fixed relative strings, the remaining cost is at most
\[
      C K^b e^{\zeta t}\left((\log K)3^{2-\eta t}+K^{-1/2}\right).
\]
Choose \(\zeta<\eta\log(3)/4\) and \(b<\eta\log(3)/40\). This gives (5) on all divisions including ones in the return extension.

## 4. The clock of a real return

Let \(\mu=\log4-2\theta\log3\) and \(\theta_*=\log_3 2\). We need two elementary facts, with absolute constants allowed to depend on \(\eta\).

First, for the centered walk at \(\theta_*\), the probability of staying strictly on one specified side of zero for the first u steps is \(O(u^{-1/2})\). To see this, change sign if necessary so that survival means positivity. At the minimum of the first failure time and u, the stopped expectation is zero. The overshoot on failure is bounded, so on survival the positive terminal value has bounded first moment with the indicator included. Values above \(\xi\sqrt u\) cost \(O(1/(\xi\sqrt u))\). For smaller values condition on the first \(\lfloor u/2\rfloor\) steps. The probability of the final interval is at most \(C(\xi+u^{-1/2})\) by the binomial atom bound on the remaining steps. Multiply by the previous survival probability. Choosing fixed small \(\xi>0\) gives the claim by induction. We will also use that staying below \(B>0\) up to u costs \(O((B+1)u^{-1/4})\), by the same stopped first moment and the unconditional atom bound on the last interval of length \(u^{1/4}\).

Second, let \(j\in[K,2K)\) be a potential first return, and \(D_0=\log(\delta/|r_0|)>0\). The event in question implies \(A_j\in[D_0,D_0+\log4]\) with all earlier partial sums strictly below \(D_0\). Cases with
\[
                     |\mu j-D_0|> C\sqrt K\log K
\]
have total probability \(O(K^{-100})\) by binomial concentration (enlarge the constant or take K large). On the other dates,
\[
       \Pr(\text{first return at }j)
                  \ll K^{-1/2}(K^{-1/2}+|\mu|\log K).                \tag{7}
\]
For this, the last u steps read backwards have strictly positive partial sums. Choose
\[
         u=\min\big(\lfloor K/2\rfloor,\lfloor 1/(\mu^2\log^2 K)\rfloor\big)
\]
using the first term for \(\mu=0\). If \(u<1\), the atom bound alone suffices. Otherwise the survival probability on this last portion is \(O(1/\sqrt u)\). Indeed for its total label count within \(\sqrt u\log K\) of \(2u\theta\), the log likelihood ratio to the critical bias is \(O_\eta(u\mu^2+|\mu|\sqrt u\log K)=O_\eta(1)\), by Taylor's formula on a compact interval inside \((0,1)\). The discarded probability is \(O(e^{-c\log^2 K})\). Apply the first fact, and condition on these last u labels. The remaining independent part must still give a sum in an interval of bounded length, costing \(O(1/\sqrt K)\). This proves (7).

The retained dates therefore lie in a consecutive interval of length at most
\[
       W\ll\min(K,\sqrt K\log K/|\mu|),
\]
where at zero drift use K. We may pad this interval to length at least \(\sqrt K\). The bound (7) multiplied by W is \(O(\log^2 K)\). This controls the summation loss when counting a sparse set of return dates.

If the extension lasts all T steps **without a rise**, this already costs a negative power of K. When \(\mu\ge0\), the walk on the extension stochastically dominates the centered one by coupling bits, so the first fact applies to \(B,T\). When \(\mu<0\) and \(|\mu|\le K^{-1/4}\), the probability of a label change in the same coupling on T steps is \(O(TK^{-1/4})\). For more negative drift the initial return at any \(j\ge K\) costs \(O(K e^{-c\sqrt K})\) on the specified scale. The post-return labels are fresh by stopping, so no factor K is lost in the first two cases.

## 5. A rise with few hot sites

We spell out a real-variable discrepancy argument, because division need not have interrupted the lift by this time. Set \(\omega=\log4/\log3\). There exists a fixed \(\sigma>0\) such that on every interval of W consecutive integers the sequence \(j\omega\bmod1\) has interval discrepancy \(O(W^{-\sigma})\), uniformly under translation. In fact the [linear forms in logarithms theorem of Baker and Wüstholz](https://webspace.science.uu.nl/~beuke106/diophantine/LinearForms.pdf) gives \(\|q\omega\|\ge c q^{-C}\) for integers \(q\ge1\), since 4 and 3 are multiplicatively independent. By the pigeonhole approximation with parameter \(\lfloor\sqrt W\rfloor\), after reducing the fraction obtain \(q\le\sqrt W\), \(q\gg W^{1/(2C)}\) and \(|q\omega-a|\ll W^{-1/2}\) with \((q,a)=1\). Within each block of q dates compare to the translated rational grid, leaving at most q unused dates. This gives the assertion.

Condition for the moment on a fixed string of T labels **relative to** the date j of a return. For any proposed j it has the same product probability, independent of the labels before j. Suppose this string reaches a relative rise of B. Until the first such rise, the factors
\[
      \lambda_u=\exp(A_{j+u}-A_j)
\]
are determined by the string alone. For \(1\le i\le k=\lfloor B/\log32\rfloor\), take the first u with \(\lambda_u\ge32^i\). At these selected dates the factors \(L_i\) satisfy \(32^i\le L_i\le4\cdot32^i\), so successive ratios are at least 8 and at most 128. Whenever the lift is still valid up to the rise, the tested hot conditions are exactly
\[
                  \|L_i x\|\ge\delta,\qquad x=|x_j|\in[\delta,4\delta].
\]
If at least \(\epsilon k\) tests are hot, their discount proves (5). Otherwise the admissible x belong to a union of \(O(K^b)\) intervals of total length \(O(e^{-c k})\), with fixed small \(\epsilon>0\). Here are details of the covering. Fix the missed cold tests, numbering at most \(\epsilon k\). At the retained cold tests cover by intervals centered at multiples of \(1/L_i\), of length \(2\delta/L_i\). Between two retained levels with ratio R, each earlier interval meets at most \(2\delta R+2\le(2\delta+1/4)R\) later intervals. The first test costs \(O(L_i)\) intervals. Thus at the last retained level l there are at most \(C L_l(2\delta+1/4)^{(1-\epsilon)k-1}\) intervals. Summing over the binomial choices of missed tests preserves exponential decay for small \(\epsilon\), and \(L_l\le4K^b\). This proves the covering bound.

At the return \(\log_3 x=\log_3 |r_0|+j\omega-S_j\), with x in the fixed interval \([\delta,4\delta]\). Mapping the exceptional cover to \(\log_3 x\bmod1\) multiplies its total length and interval count by bounded factors. Thus the proportion of admissible j in the padded interval of Section 4 is at most
\[
                   O(e^{-c k}+K^b W^{-\sigma}).
\]
Choose \(b<\sigma/4\) in addition to the division restriction, so this is a negative power of K. Multiply the number of these dates by (7), then sum the product probabilities of all relative T-label strings. The factor \(O(\log^2 K)\) is harmless. Although the lifted segment can stop before T, testing a full independent string for this upper bound only enlarges the event and changes no conditional future in the algorithm. This proves (5) in the last case, completing the proof of (1).

## 6. What (1) implies

Let \(\nu_\theta\) denote the inverse parity law on \(\mathbb Z_2\). For any prescribed \(A>1\) take an integer \(k\ge p\) from (1). Then the convolution of k independent copies, each multiplied by any odd 2-adic unit and each with its own allowed bias, has a continuous density with respect to normalized Haar measure. Indeed the sum of absolute Fourier coefficients at conductor \(2^n\) is \(O((1+n)^{-A})\) by Hölder and permutation of primitive frequencies. Sum over n and apply Fourier inversion on the finite quotients. The resulting functions converge uniformly. The density changes by \(O((1+n)^{1-A})\) between points equal modulo \(2^n\).

Increasing k further makes the density uniformly as close to one as desired. The tail of the absolute sum is already uniformly small from the fixed number of factors just proved. On the finitely many remaining nontrivial characters the modulus is uniformly less than one by full support on each finite quotient and compactness of the bias interval. This works for all unit multipliers.

The sum over exact grades inside \(F_n\) in (1) gives additional test functions, but passing to an individual conditioned grade costs its reciprocal probability. In particular no uniform pointwise estimate for every fixed-grade law is asserted. The theorem also does not give positivity or boundedness of a **single** singular measure at an ordinary integer. Convolution permits independent starting residues. A Collatz counterexample would involve repeated observations of the same residue.

