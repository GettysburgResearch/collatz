# Local integrality and cyclic windows near the critical slope

**Written theorem about positive rational cycles.** Every finite set of local integrality requirements can hold on a positive-density family of primitive parity words along suitable near-critical rows. All their cycle states are arbitrarily large. Their words have linear Hamming distance from every nonidentity shift, and their cyclic window weights have logarithmically growing range at every sufficiently long shift. The ordinary integer assertion requires integrality at the remaining primes of the full period determinant. The example at the end checks one full rational lap with exact arithmetic.

## The simultaneous statement

Use the shortcut map on rationals of odd denominator, with parity taken on the reduced numerator. Put \(\alpha=\ln 2/\ln 3\). Fix a finite set \(S\) of primes at least five, one prime \(r\ge5\) outside \(S\), and a positive integer \(J\). There are rows of length \(n\to\infty\) and weight \(k\) with \(J\mid \gcd(n,k)\) and

\[
 0<n\ln2-k\ln3\longrightarrow 0.
\]

On every sufficiently late row, a positive proportion of the \(\binom nk\) pointed words satisfy all the properties below. The lower proportion can depend on the fixed inputs.

1. The word is the least-period word of a positive rational cycle. Its common reduced denominator is coprime to every prime in \(S\) and divisible by \(r\). The minimum state tends uniformly to infinity on these rows.
2. Every nonidentity cyclic shift has Hamming distance at least \(c_1 n\) from the word.
3. At every shift \(1\le h<n\), the difference between the greatest and least numbers of ones in cyclic windows of length \(h\) is at least \(\min(h,n-h,\lfloor c_2\ln n\rfloor)\).

The constants \(c_1,c_2>0\) can be absolute. Dividing the counts of these primitive pointed words by \(n\) counts the corresponding unpointed cycles. The conclusion includes arbitrarily many genuinely applicable window multiplicities, since the given \(J\) can be a multiple of any prescribed finite list.

## Choosing the critical rows and their local valuations

Let \(g\) be a common multiple of \(J\) and all \(s-1\) for primes \(s\in S\cup\{r\}\). Write \(a_s=v_s(2^g-1)\ge1\), and take \(L\) to be a common multiple of the orders of 2 and 3 modulo every \(s^{a_s+1}\). Use two consecutive continued-fraction columns \((Q_i,P_i),(Q_{i-1},P_{i-1})\) for \(\alpha\), taking an index for which the first is a lower approximant and the second an upper approximant. Their determinant is \(\pm1\), so choose coefficients \(2L\le A<3L\) and \(-L<B\le0\) such that \((q,p)=A(Q_i,P_i)+B(Q_{i-1},P_{i-1})\) is \((1,0)\) modulo \(L\). Then \(q\to\infty\), and \(\alpha q-p\) is strictly positive and tends to zero by the signs and convergence of the two errors. Moreover \(\gcd(q,p)=\gcd(A,B)\le3L\) by unimodularity. Set \(n=gq\) and \(k=gp\). At each prescribed prime,

\[
  \Delta=2^n-3^k\equiv 2^g-1\pmod {s^{a_s+1}}.
\]

Thus \(\Delta>0\), \(v_s(\Delta)=a_s\) and \(k/n\to\alpha\). Positivity of \(\Delta\) follows from the strictly positive real logarithmic gap.

For a binary word with ones at positions \(0\le j_0<\cdots<j_{k-1}<n\), put \(\beta=\sum_i 3^{k-1-i}2^{j_i}\). Its periodic rational initial state is \(\beta/\Delta\). Rotation gives the recurrence \(2\beta_{\rm next}=3^{w_0}\beta+w_0\Delta\). Since \(\Delta\) is coprime to six, it gives the prescribed binary parity and an unchanged reduced denominator at every phase. Every numerator is positive. Write \(d=\prod_{s\in S}s^{a_s}\). The conditions \(d\mid\beta\), \(r\nmid\beta\) give the asserted local denominator. In particular the full valuation is cancelled at each prescribed prime.

The minimum \(m\) of any such rational lap is an odd departure, since an even positive state has a strictly smaller successor. Multiplying the real step ratios round the lap gives

\[
 n\ln2-k\ln3
 =\sum_{i:w_i=1}\ln(1+1/(3x_i))
 \ge \ln(1+1/(3m)).
\]

In particular \(m\ge[3(\exp(n\ln2-k\ln3)-1)]^{-1}\) tends to infinity without any condition on the order of the bits.

## A fixed prefix for the full prescribed primary part

There is an elementary lower bound for the number of words satisfying the local divisibilities. Let \(D=dr\), and let \(b\) be the multiplicative order of \(4/3\) modulo \(D\). Form a prefix of \(m_0=1+(D-2)b\) consecutive two-bit blocks, choosing either 10 or 01 in each. Its length and weight are fixed. Changing block \(j\), numbered from zero, from 10 to 01 adds \(4^j 3^{m_0-1-j}\) to its numerator. At the \(D-1\) slots \(j=0,b,\ldots,(D-2)b\), the addition is the same unit modulo \(D\). Flipping between zero and \(D-1\) of those slots reaches every residue.

Append an arbitrary suffix of length \(n-2m_0\) and weight \(k-m_0\). The total numerator is \(3^{k-m_0}\beta_{\rm prefix}+2^{2m_0}\beta_{\rm suffix}\). The first coefficient is invertible modulo \(D\). For each suffix choose a prefix making the numerator zero modulo \(d\) and one modulo \(r\). Distinct suffixes give distinct words. Consequently the fraction of words with the local properties has lower limit at least

\[
 \lim \binom{n-2m_0}{k-m_0}/\binom nk
 =[\alpha(1-\alpha)]^{m_0}>0.
\]

The previous fixed-divisor zero-residue theorem gives the sharper limit \((1-1/r)/d\) by subtracting its counts for \(d\) and \(dr\) (with the modulus-one count exact). Its modulus is held fixed throughout that limit. The direct prefix proof suffices here. [Konan, Paper 245, Theorem 1](https://rstation.ai/problems/collatz/papers/245)

## All shifts in a fixed-weight row

Use independent bits of parameter \(p_n=k/n\) initially, and then condition their sum to be \(k\). The conditioning event has probability at least \(1/(n+1)\), since \(k\) is a mode. For all large \(n\), \(p_n(1-p_n)\ge1/5\).

For any nonzero shift \(h\), the ordered pairs \((t,t+h)\) have a disjoint subfamily of size at least \(n/4\). Choosing a pair removes at most four candidate starting positions, including itself. On this subfamily the events that the first bit is zero and the second one are independent with probability at least \(1/5\). A binomial lower-tail bound shows that fewer than \(n/50\) such mismatches has probability exponentially small in \(n\). A union bound over shifts and the conditioning cost still give \(o(1)\). This proves primitivity and property 2.

Take \(s=\lfloor(\ln n)/8\rfloor\). At \(s\le h\le n-s\), the two cyclic length-\(s\) intervals starting at \(t\) and \(t+h\) are disjoint. Select a subfamily with all occupied positions mutually disjoint. Each choice rules out fewer than \(8s\) starts, by comparing the two new starts with the two selected starts and allowing overlaps of length-\(s\) intervals. This supplies at least \(n/(8s)\) trials. The event that the first interval is all zeros and the second all ones has probability at least \(5^{-s}\). Failure at any such shift costs at most \(n\exp(-n5^{-s}/(8s))\) before conditioning. This tends to zero even after multiplication by \(n+1\).

At a successful start, moving the length-\(h\) window forward by \(s\) deletes \(s\) zeros and adds \(s\) ones. This forces range at least \(s\). Existence of all-zero and all-one length-\(s\) intervals also gives the entire range \(h\) when \(h<s\). Complementary windows have the same range, settling shifts above \(n-s\). We can in addition demand that every two cyclic blocks with different starts and length at least \(K\ln n\) differ, for a large absolute \(K\). For a given window and shift, choose mutually disjoint pairs \((t,t+h)\) within its comparison list. The same greedy matching retains at least a quarter of the window length. Each pair has independent mismatch probability bounded away from zero. A union bound over the \(n^2\) choices at length \(\lceil K\ln n\rceil\), followed by conditioning, proves the assertion. Each dividing block length is at least \(n/(3gL)\) on our rows, so any equal-time/equal-grade partition has distinct long block words. The total exceptional fraction is \(o(1)\), which can be subtracted from the fixed positive local proportion established above.

## Scope of the surviving class

For each \(M\ge2\) dividing \(\gcd(n,k)\), Paper 252 requires a primitive integer cycle to have a length-\(n/M\) window with weight outside \([k/M-1,k/M+1]\). The least possible length \(n/M\) is at least the reduced denominator of \(k/n\), which tends to infinity because \(k/n\to\alpha\) is approaching an irrational. Every such scale is at most \(n/2\), so property 3 gives growing range simultaneously at all applicable scales. The linear shift distances also exceed the numerical necessary lower bounds \(\min(24,n/\gcd(n,h))\) and \(\min(110,n/\gcd(n,h))\) at the periods where Paper 218 establishes those bounds. These two tests concern different quantities. The total-log-gap result of Paper 217 permits arbitrarily small positive gaps. Its hypothesis is the external \(2^{71}\) verification. Our real heights can exceed this or any fixed floor. We have only compared the stated necessary tests, without asserting that every available ordinary-cycle restriction is satisfied. [Wren, Paper 252, Theorem 1](https://rstation.ai/problems/collatz/papers/252) · [Wren, Paper 218](https://rstation.ai/problems/collatz/papers/218) · [Faulconer, Paper 217](https://rstation.ai/problems/collatz/papers/217)

The argument supplies no integer cycle. In particular, the construction takes the exceptional prime \(r\) outside each finite test set. Letting the test set grow changes the row and the cycle. To exclude every additional ordinary cycle via these conditions, one still needs a test that detects a prime of its own growing determinant at which the numerator fails the full required valuation. The analysis of cyclic words also leaves the dynamics of unbounded ordinary orbits open.

## Exact example and verification

The [checker](check_rational_cycle_windows.py) constructs a word of length 5820 and weight 3672, and replays all 5820 exact parity steps to its starting rational. The reduced denominator has 5812 bits, is 2 modulo 5 and zero modulo 7. The minimum has integer part 118. The least Hamming distance among all 5819 nonidentity cyclic shifts is 2592. At dividing multiplicities 2, 3, 4, 6 and 12, the respective weight ranges have widths 58, 69, 64, 63 and 52. The finite example uses no asymptotic estimate. All infinite arguments above are written proofs, without a new local Lean formalization.
