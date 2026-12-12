# Word-frequency concentration on every simple trajectory

**Proposed consequence of the [shift inequality](CASCADE.md).** Consider P successive distinct positive odd Collatz states without any assumption on the minimum or the maximum. Allow any fixed \(\sigma\in(0,1]\) for which every such path has at most \(O(X^\sigma)\) states below X, with a uniform constant. One may always take \(\sigma=1\). A short proof below gives \(\sigma=H_2(\log_3 2)=0.9499555\ldots\). Under [PR229's proposed occupation estimate](https://github.com/GettysburgResearch/collatz/blob/0ef38ad5a2843bd892590e89bf2aca6f3032a391/research/pursuit-20261211/arithmetic/FREE.md) one may also take \(0.939\).

Fix \(0<\delta<1/\sigma\), and take
\[
                n=\lfloor(1/\sigma-\delta)\log_2 P\rfloor .
\]
There exists \(\eta>0\), depending on the fixed constants, such that the following assertions hold.

* Only \(O(P^{1-\eta})\) rows have fewer than \(n+1\) bits.
* Each consecutive string of up to \(\lfloor\eta\log_2 P\rfloor\) bits **after the leading one** in these leading \(n+1\) digits has the following law. For any fixed cut and length k in that range, the probability of each specified pattern at a uniform row is the corresponding Benford probability with relative error \(O(P^{-\eta})\). Missing rows may simply count as failures. The comparison uses the binary digits of \(2^U\) for U uniform on \([0,1]\), starting after the leading one.
* For any fixed binary word w of length r and fixed \(\epsilon>0\), the number of rows on which its frequency among all possible starting positions in these leading \(n+1\) bits differs from \(2^{-r}\) by more than \(\epsilon\) is \(O(P^{1-\eta'})\), for some \(\eta'>0\). This counts ordinary overlapping occurrences. One may impose any fixed finite list of such tests together.

In particular the conclusion holds along every simple initial portion of an escaping orbit, or over the odd states of a primitive integer cycle. Low positions in these prefixes may be very far above the actual units bit of an individual large integer.

## Occupation and conversion between clocks

A simple list of P consecutive odd states can be filled out by the intervening shortcut states through the last odd state. The filled list is simple: equality between two even positions forces equality of the next odd state, and positions preceding the same next odd state within one halving string are distinct. Thus any upper bound for the number of visits on a simple shortcut segment applies.

Here is an elementary argument at the entropy exponent for the interval \([1,X]\). Write \(A(X)\) for the maximal number of such visits on a finite simple shortcut segment, \(\rho=\log_3 2\), \(t=\lfloor\log_2 X\rfloor\). Discard the last t dates. At a remaining visit let q be the odd count of the next t steps. For \(q\le \rho t-2\) the state t steps later is at most \(X/9+(3/2)^t\le X/2\) for sufficiently large X. The additive bound follows by replacing the branches by odd steps. These visits contribute at most \(A(X/2)\) because the same date shift is used for all of them. All other visits lie in the binary classes for parity words with more than \(\rho t-2\) ones. Each occurs at most twice in \([1,X]\), and the binomial tail has at most \(O(2^{tH_2(\rho)})\) words, by giving each word its product probability at bias \(\rho\). Therefore
\[
        A(X)\le A(X/2)+t+O(X^{H_2(\rho)}),
\]
giving the bound by a geometric sum. This exponent is used only as a convenient self-contained baseline.

## Fourier estimate down to the last digit of the common prefix

Choose \(\delta'\in(0,\delta)\) and mark all dates with \(x_i<2^{n+\lfloor\delta'\log_2 P\rfloor}\). Their number is \(O(P^{1-\tau})\) for some \(\tau>0\). Write
\[
        Y_i=2^{n+\{\log_2 x_i\}},\qquad
       G(t)=P^{-1}\sum_{i<P}e(tY_i),\qquad
       G_0(t)=\int_0^1 e(t2^{n+u})\,du .
\]
Both Y and G are defined even on marked dates. On an interval of h steps with unmarked departures the error in the angle identity (4) of [the near-return argument](CASCADE.md) is \(O(h 2^{-n}P^{-\delta'})\). On replacing the interval by an arbitrary one of at most H steps, discard the at most \(O(HP^{1-\tau})\) initial dates for which a marked departure is encountered. This counting by the lengths of neighborhoods is independent of the heights at marked dates.

It follows that for some fixed \(d>0\), angular interval discrepancy is \(O(P^{-d})\). Indeed, divide the path into blocks of \(\lfloor P^v\rfloor\) dates, where \(0<v<\min(\tau,\delta',1)/4\). Discard whole blocks touching a marked date, and use rotation discrepancy within each other block from Section 1 of that argument. Reduce d as necessary. We have for some \(c>0\)
\[
          |G(t)-G_0(t)|\ll P^{-c}\qquad (|t|\le P^c).                 \tag{1}
\]
Here are details to justify the uniformity including small real frequencies.

For \(T=2^n|t|\le P^{d/2}\) use the variation bound \(O((1+T)P^{-d})\) directly, **without** dropping the integral. For larger T, \(|G_0(t)|\ll1/T\). Use (6) of the near-return argument on \(|G(t)|^2\), replacing the total cost other than the new amplitude by
\[
  O\big(1/J+Jq/P+JqP^{-\tau}+J|\beta|+P^{-d}
                         +|t|JqP^{-\delta'}\big).
\]
The exceptional dates include marked neighborhoods and \(O(Jq)\) terminal dates. On the remaining dates the lifted error costs \(O(Jq P^{-\delta'})\) on the Y scale.

Choose \(u>0\) with \(10u<\min(\delta',\tau,d,1)\) and use \(q\le P^{4u}\) with \(P^{-v_1}\le\|q\log_2 3\|\le2P^{-v_1}\) for a fixed sufficiently small \(v_1\in(0,u)\), by rotation discrepancy. Set \(J=\lfloor P^{v_1/2}\rfloor\). For \(|t|\le P^u\) the displayed cost is a negative power of P. Each new frequency reduces T by a factor between \(P^{v_1/3}\) and \(P^{2v_1}\) for large P. On the first passage to \(T\le P^{d/2}\), one still has \(T\ge P^{d/4}\), where both the variation error and the integral are small. The number of steps is bounded since initially \(T\le P^{1/\sigma+u}\). The bounded number of square roots leaves a power saving. This proves (1) on reducing c below u and the exponents obtained.

## From real frequencies to blocks and normality

Write \(Z_i=2^{-n}Y_i\). A block beginning after j of the fractional bits of \(Z_i\) lies in one specified dyadic interval of length \(2^{-k}\) for \(\{2^j Z_i\}\), with \(0\le j\le n-k\). Use integer characters of orders at most \(P^{c/2}\). Their frequencies on Y have magnitude at most \(P^{c/2}\), so (1) compares all the required Fourier coefficients with the reference law. The reference on \([1,2)\) has density \(1/(x\log 2)\), hence is bounded above and below by positive constants, as are all its fractional dyadic iterates.

For clarity about the discrepancy step, smooth both circle laws by the nonnegative Fejér kernel of order \(H=\lfloor P^{c/2}\rfloor\). Their smoothed densities differ by \(O(HP^{-c})\) in sup norm. Under convolution the probability of moving farther than \(H^{-1/2}\) is \(O(H^{-1/2})\), by the bound \(O(1/(H\|z\|^2))\). Enlarge and contract the test interval by this distance, using the bounded density of the reference law. This gives a uniform additive discrepancy \(O(P^{-c/4})\), with the marked rows costing another \(O(P^{-\tau})\). Taking \(\eta\) sufficiently small gives the stated relative comparison. The endpoint convention for dyadic rationals agrees with truncation toward the finite binary expansion.

For the last assertion partition the n fractional digits into a fixed number of consecutive blocks of lengths between \(c_1\log P\) and \(\eta\log_2 P\) with \(c_1>0\), for all sufficiently large P. Within any one block the upper probability of every string is at most a fixed constant times its fair-bit probability, on the unmarked rows. Under fair bits, split starting positions by their residue modulo r. The indicators on each class are independent, so Hoeffding's inequality bounds the chance of a deviation of fixed size by \(O(P^{-c_2})\). Sum over classes and blocks. The leading bit and the block boundaries affect only a bounded number of occurrences. This proves the last assertion.

## Limit

No independence between the different blocks is asserted. A deficiency in their joint entropy, or an exceptional set of choices at the bottom of the full integers, is compatible with this estimate. In particular the result supplies no parity law at the units bit of the odd states.

