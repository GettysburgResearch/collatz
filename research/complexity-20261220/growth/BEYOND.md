# Surviving both merger clocks beyond the input length

**Proposed theorem.** Use the shortcut Collatz map, $\lambda=\log_2 3$ and $\alpha=1/\lambda$. For every fixed $\alpha<p<1$ there exists $\epsilon_p>0$ such that, for $N=n+\lfloor\epsilon_p n\rfloor$, there are at least
$$
                           2^{(h_2(p)-o(1))n}                         \tag{1}
$$
ordinary positive integers $x<2^n$ satisfying
$$
 \begin{split}
 T^i(x)&>x &&(1\le i\le N),\\
 T^i(x)&\ne T^j(m) &&(1\le m<x,\quad 0\le i,j\le N).
 \end{split}
$$
For the restricted test $j\le i$ the lower bound already holds on $2^{n-1}\le x<2^n$. Consequently, for **any** $N=n+o(n)$ with $N\ge n$, the cumulative count in the full test is $2^{(h_2(\alpha)+o(1))n}$. The order of limits matters. This does not assert the critical exponent at any fixed positive proportional extension.

The main result below is exponential decay for **first failure** of a comparison test under positive parity drift. It allows prescribing the high zero digits of a positive integer. The mismatch process is based on [PR 244, OVERLAP §§2–4](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/OVERLAP.md) and [REMATCH](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/REMATCH.md). We use a different estimate in the positive-drift regime, based on the real size of a translation and independent swaps at nonzero count gaps.

## 1. Quantifiers and first failure

Use the notation of [Synchronous](SYNCHRONOUS.md) and [Records](RECORDS.md). The symbols are independent, with probability p of one. A length-t word passes if, at every ternary endpoint of its cylinder, it beats every different eligible word of length at most t, by larger score $S=\lambda q-t$ then larger intercept D. Equivalently one can test only competitors with at most the same count. Indeed from a competing higher-count word drop the prefix through its excess ones. Its suffix has the same count as the tested word, strictly shorter length, and remains eligible at the endpoint.

Passing is prefix closed. Dropping an initial segment having negative score proves that a passing word has every nonempty prefix score strictly positive. [Records §2](RECORDS.md#2-proof-of-the-first-assertion) proves that the probability of passing at all lengths is positive. Our goal is
$$
          \Pr(\text{first failure at length }t)\le C_p e^{-c_p t}.  \tag{2}
$$
All positive constants in the proof may depend on p and may decrease in successive bounds.

Suppose first failure occurs for w of length t. Choose a better eligible history v at a witnessing endpoint, of length $s=t-d$ and count $b\le q(w)$, maximizing score within those restrictions. Thus v is positive, since removing a negative-score prefix improves the score without increasing its count. Write $w=zu$ with $|z|=d$, $|u|=s$. Then
$$
          \ell=b-q(u)\ge q(z)-\alpha d=S(z)/\lambda,
          \qquad \ell\le q(z)\le d .                               \tag{3}
$$
For $d=0$ we have $\ell=0$ and the competitor has larger intercept. For $0<d<t$ we have $\ell>0$. The case $d=t$ requires $S(w)<0$ and has exponentially small probability by the binomial tail bound.

Fix a small $\delta_0>0$. For $d\ge\delta_0 t$ the event $q(z)<(p+\alpha)d/2$ costs exponentially little, even after summing over d. Otherwise (3) gives linear count advantage. The suffix u and v at equal length have a common eligible endpoint, hence their intercepts agree modulo $3^{q(u)}$. The same-length higher-count estimate in Records §2 makes the cost exponentially small, again summable over d at fixed t.

It remains to analyze $0\le d<\delta_0 t$. Since every proper prefix of w is positive, $R(w)\le t$, even at the first failing date. Also $R(v)\le t$ and $R(u)\le 2^{S(z)}t$ by concatenation. Therefore
$$
                  k=\frac{D(u)-D(v)}{3^{q(u)}}\in\mathbb Z,
                        \qquad |k|\le 2t\,3^d.                     \tag{4}
$$
The last symbols of u and v must differ. If equal, delete the common last symbol from w and v. Applying its inverse at the common endpoint gives a common eligible endpoint of their truncated words, with the same score comparison or intercept preference. This contradicts first failure.

## 2. A uniform collision estimate

Fix any $\ell\ge0$ and integer k. Run s steps from X and $Y=3^{-\ell}(X+k)$, with X having the Bernoulli-p parities u. This can be done on binary residues, since the denominator is odd. Write v for the second parity stream. With $U_i,V_i$ the counts through the first i steps, write
$$
         Y_i=3^{e_i}X_i+c_i,\qquad e_i=V_i-U_i-\ell,
                     \qquad c_0=k/3^\ell.
$$
The update for symbols $a=u_i, b=v_i$ at position i starting at zero is
$$
        b=a\mathbin{\rm xor}(c_i\bmod2),\qquad
        c_{i+1}=(3^b c_i+b-3^{e_{i+1}}a)/2 .
$$
In particular mismatches are known before reading the next bit. At every $e_i=0$, $c_i$ is integral. Indeed the direct formula for $2^i c_i$ has only integer terms at equality of adjusted counts, and the recursion keeps $c_i$ integral at two.

For the words in §1, v is exactly this second stream. The formal affine maps agree at time s by (4), with $V_s-U_s=\ell$. A wrong parity earlier would give a denominator divisible by two which later steps can never clear. Thus $(e_s,c_s)=(0,0)$. This is a first visit, since the last symbols differ and equality persists.

**Uniform estimate.** For every choice of $\ell,k$, a first visit to $(0,0)$ at s has probability $O_p(e^{-c_p s})$.

### Many mismatches

At each mismatch the exponent increases by $1-2a$. The exposed mismatch bits are fresh Bernoulli-p samples. More precisely the probability of seeing a prescribed first r mismatch signs, requiring all r mismatches to occur, is at most their product probability, by conditioning successively before each mismatch. To end at exponent zero, their sum of increments must be $\ell\ge0$. For any fixed $\delta>0$ the cost for at least $\delta s$ mismatches is bounded by the sum over $r\ge\delta s$ of binomial lower tails at $r/2$, exponentially small.

### Few mismatches force many matches at nonzero exponent

Take $a_0=(\lambda p-1)/2>0$. We may discard the event $S(u)<a_0s$ at exponential cost. Let m count positions which are mismatches or start with nonzero exponent. Then $S(u)\le3m$ on a first visit.

To prove this, consider the successive dates with exponent zero. Before the final date the translation at each such date is a nonzero integer, with nonnegative logarithmic size $\log_2|c|$. A single matched step between two of these dates changes this logarithm by exactly $\lambda a-1$. Each other interval between consecutive zero-exponent dates consists entirely of positions counted in m. If its length is l, its two local words have equal count q and
$$
      c_{\rm start}=2^l3^{-q}c_{\rm end}+R(u_{\rm loc})-R(v_{\rm loc}).
$$
As both local R values lie in $[0,2^l]$, the decrease of the logarithmic size is at most $l+1\le2l$, assigning size zero at the final zero translation. A matched step at exponent zero cannot itself reach zero from a nonzero translation. Thus the total score on the matched zero-exponent steps is at most $2m$ by telescoping. The initial stretch before any exponent zero and all remaining positions together contribute at most $(\lambda-1)m$. This proves the inequality.

For $\delta<a_0/12$, fewer than $\delta s$ mismatches now require at least $\gamma s$ matching positions with nonzero exponent, where $\gamma=a_0/4$.

### Independent swaps on separated scales

Fix the set of mismatch positions, of size at most $\delta s$. In this step v is defined by flipping exactly those bits of u. We may ignore whether this guessed pattern obeys the recursion. The necessary endpoint identity is
$$
                 R(v)-3^{-\ell}R(u)=-k/3^\ell .                    \tag{5}
$$
Define
$$
             P_i=\lambda\min(V_i,U_i+\ell)-i .
$$
A mixed adjacent pair (01 or 10) of u at positions $i,i+1$ that are both matches can be swapped, also swapping the corresponding pair of v. All later counts remain fixed. The absolute change on the left of (5) is
$$
 \frac{2^i}3\left|3^{-V_i}-3^{-U_i-\ell}\right|
           \in [2/9,1/3]\cdot2^{-P_i}
                 \qquad\text{if } e_i\ne0 .                       \tag{6}
$$
Here $[2/9,1/3]\cdot2^{-P_i}$ denotes the interval with both endpoints scaled by that factor.

We give the selection details to ensure independence. Divide the s positions into disjoint full blocks of a large fixed even length L, ignoring an incomplete end. Pair the positions in each block consecutively and disjointly. Expose the sums of the two bits in each pair except in blocks containing a guessed mismatch, where all bits are exposed. Thus all block-boundary $P_i$, the exponent on a mismatch-free block, and the positions of the mixed pairs are known. The orientations of mixed pairs in mismatch-free blocks remain independent fair bits.

Put $b_0=a_0/8$. Call a full block good if it has no mismatch, has score at least $a_0 L$ on u and contains a mixed pair among its first $\lfloor b_0L/2\rfloor$ pairs. Apart from blocks touched by the guessed mismatches, the chance to fail one of these tests tends to zero exponentially in L. For any sufficiently small fixed $\xi>0$, choose L so large that, except at cost $O(e^{-c s})$, at most a fraction $\xi$ of the full blocks fail the two tests on u. This is a binomial bound on disjoint blocks. It is **independent of the guessed mismatch set**. Next take $\delta$ small enough that at most a further fraction $\xi$ of blocks contain mismatches. These statements apply for large s.

Across a good block P increases by at least $a_0L$. Across any block it decreases by at most L. Among the good blocks at most $(1+1/a_0)$ times the number of bad blocks start below the previous running maximum of P at block boundaries. Indeed the drawdown increases by at most L per bad block. Each good block starting below the maximum pays at least $a_0L$ of drawdown or clears it, and the number of clearances is at most the number of bad blocks.

Choose $\xi$ sufficiently small in terms of $a_0,\gamma$. As at least $\gamma s$ matches occur at nonzero exponent, at least $\gamma s/(2L)$ good blocks start at a running maximum with nonzero exponent, for large s. Take the first indicated mixed pair per such block. From one selected block start to the next the increase in P is at least $a_0L$. Inside the first $b_0 L$ positions the change in P has magnitude at most $b_0L$. The selected $P_i$ thus increase by at least $(a_0-2b_0)L\ge3$, enlarging L if necessary.

Expose all unselected orientations. The changes (6) from the remaining independent choices add linearly since counts before later pairs are fixed. Each magnitude exceeds the sum of all later ones by the spacing just proved. Thus at most one orientation vector satisfies (5), of probability at most $2^{-\gamma s/(2L)}$. There are at most $2^{h_2(\delta)s}$ guessed sets. Choose $\delta$ yet smaller so $h_2(\delta)<\gamma/(4L)$. Summing over guesses proves the uniform estimate.

## 3. Exponential first failure and ordinary inputs

At each $d<\delta_0 t$ condition on z. The remaining u has its original independent law before testing the witness. By (3)–(4) there are at most $(d+1)(4t3^d+1)$ possible $(\ell,k)$. Apply the uniform estimate at $s=t-d$ and choose $\delta_0$ sufficiently small that this exponential saving absorbs $3^{\delta_0 t}$ and polynomial factors. Together with the large-d case this proves (2).

Now $N=n+\lfloor\epsilon_p n\rfloor$. Among parity words of length $n-1$ a positive probability pass and have count within $n^{2/3}$ of $p(n-1)$. Each has a unique continuation through N giving top input bit one at position $n-1$ and all subsequent input bits zero, by the parity bijection. That continuation has conditional probability at least $(1-p)^{N-n+1}$. By (2) the mass of passing prefixes for which this particular extension fails is at most
$$
                  (1-p)^{-(N-n+1)}\sum_{t=n}^N C_p e^{-c_p t}.
$$
This tends to zero for sufficiently small fixed $\epsilon_p>0$. Thus at least $2^{(h_2(p)-o(1))n}$ distinct n-bit launches pass through N and have strictly positive prefix scores. By taking $\epsilon_p$ smaller if necessary we have $(3/2)^N/2^n$ exponentially small. The arithmetic comparison in [Full clocks §2](FULL_CLOCKS.md#2-many-early-safe-launches) therefore excludes every smaller competitor arriving on the earlier or equal clock through N.

Finally apply [Full clocks §§3–4](FULL_CLOCKS.md#3-delayed-arrivals-form-decreasing-chains-of-early-safe-launches) with horizon N and starting range $[1,2^n)$. Every step of the chain moves to a smaller integer, so restricting this range is harmless. The loss is polynomial in N. Small terminals below the polynomial threshold and their preimages contribute at most polynomially many starts. This proves (1), with strict growth as there. For $N=n+o(n)$ take $p\downarrow\alpha$ after the lower exponential limit. The upper limit already follows from the ordinary count at n.

**Finite replay.** Run `python3 -B check_beyond.py` with assertions enabled. It enumerates all ordered pairs of word lengths 1 through 10 with compatible intercepts, nonnegative excess and different last symbols. The 12,899 couplings and 9,335 available mixed swaps verify the exact recursions, zero-exponent integrality, the score inequality and (5)–(6) at those finite lengths. They do not establish the exponential rates.
