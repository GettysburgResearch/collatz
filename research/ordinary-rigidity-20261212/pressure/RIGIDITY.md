# Square integrability for prescribed-total Syracuse blocks

**Proposed written theorem.** Put \(\gamma=\log_2 3\) and let \(\theta_*\) be the positive root of \(h_2(\theta)=\gamma\theta\), with \(h_2\) in bits. Fix any \(0<\theta<\theta_*\). For all sufficiently large b put \(t=\lfloor b/\theta\rfloor\). Take independent blocks of b gaps, each formed by the independent choices

* an equiprobable ordered pair \((1,2)\) or \((2,1)\),
* a uniform composition of \(t-3\) into \(b-2\) positive parts.

With cumulative gap totals \(D_j\), the law of the series
\[
                   \sum_{j\ge1}3^{j-1}2^{-D_j}
                        \quad\text{on }\mathbb Z_3
\]
has a square-integrable density relative to Haar measure.

The proof uses [the Fourier reduction](TRANSFER.md), including [the carry estimate](../iris/CARRIES.md) and [the Rényi dimension formula](../noether/PADIC.md), then [delayed disclosure](DELAY.md) and [sparse convolution with dependence](../iris/DEPENDENT.md), the latter using [SPARSE §§1–2](../noether/SPARSE.md). The arithmetic input in the carry estimate is the quantitative Subspace Theorem. We give the argument assembling those results here, with all entropies in bits.

The block law is deliberately chosen. It supplies the hypothesis of the [ordinary inverse theorem](../ramanujan/SUPPLIED.md). In particular this route proposes an answer to the optimal inverse slope question at \(\theta_*\), without requiring absolute continuity of the critical geometric law. This does not settle forward convergence from all positive integers.

## 1. The impossible invariant measure

Use [TRANSFER §1](TRANSFER.md) with \(P=2^t,Q=3^b,R=P/Q\). By that reduction it suffices to exclude a measure as in [DELAY](DELAY.md) having positive entropy in (4) of TRANSFER. Use DELAY's notation \(W_d,S,F_d,A_d,a_d,D(d)\), with \(\nu(e_0\ne0)=1\). We would have
\[
     a_d=o(d),\qquad D(d)=\alpha d+o(d),\qquad 0<\alpha<\infty.
\]
Define the unconditioned word cost on the active restriction by
\[
           E(d)=a_d H_{\nu(\cdot\mid A_d)}(W_d).
\]
We do not assume that \(E(d)/d\) stays bounded.

Choose a fixed integer \(k\ge1\) with \(k\log_2 R>\log_2 Q\). Work on the restriction to \(A_{(k+1)n}\), normalized to probability, with mass before normalization \(v=a_{(k+1)n}=o(n)\). The two words in forward order are U of length n and V of length \(kn\). Their respective activity flags cost at most two bits. By stationarity,
\[
 \begin{split}
    vH(U)&=E(n)+O(v),\\
    vH(V)&=E(kn)+O(v),\\
    vH(U,V)&=E((k+1)n).
 \end{split}                                                     \tag{1}
\]
Indeed, whenever the subword is nonzero the larger restriction is automatic, and otherwise the subword is known.

There is a sequence \(n\to\infty\) for which
\[
                              v I(U;V)=o(n).                      \tag{2}
\]
To verify this, split instead into \(k+1\) consecutive words of equal length n. The sum of their marginal entropies minus their joint entropy is at least \(I(U;V)\). Thus
\[
  \frac{E((k+1)n)}{(k+1)n}
       \le\frac{E(n)}n-\frac{v I(U;V)}{(k+1)n}+o(1).
\]
Use \(n=(k+1)^j\). If the nonnegative term subtracted were bounded below away from zero eventually this would force a negative entropy. This proves (2). Henceforth take this sequence of n.

## 2. The two summands on the real line

Put \(N=kn\), and take T uniform on \([0,1)\) independently of all words. Use
\[
  Y=R^n S(U),\qquad X=S(V)+R^{-N}T,\qquad Z=X+Y,\qquad
                    B=(\lfloor Y\rfloor,{\bf1}_{V\ne0}).
\]
We have \(Z=R^n S(UV)+R^{-N}T\), by the concatenation identity. In particular \(vI(B;V)=o(n)\) and
\[
                      v I(Y;X\mid B)=o(n).                       \tag{3}
\]
To see the latter, \(I(U;V\mid f(U),g(V))\le I(U;V)\) by the chain rule, and the extra noise is independent. The marginal on the V word, with B as side information, has exactly the form required for DELAY by stationarity. More precisely the translated larger restriction contains \(A_N\) and adds mass only on the zero V word.

There is also the less direct estimate
\[
                      v I(Y;Z\mid B)=o(n).                       \tag{4}
\]
For a bounded discrete variable W and independent T as above one has
\[
   h(W+R^{-N}T)=H(\lfloor R^N W\rfloor)-N\log_2 R+O(1),
\]
where h is differential entropy. After rescaling, each conditional distribution given the integer part is a mixture of unit intervals supported in an interval of length two, and the smoothed sum leaves at most two candidate integer parts apart from endpoints. This reasoning also holds with extra discrete conditioning independent of the noise jointly with W.

The integer part of Y is known up to a bounded list from Z since X is bounded. So \(h(Z\mid B)\le h(Z)-H(\lfloor Y\rfloor)+O(1)\). Moreover \(h(Z\mid B,Y)=h(X\mid B,Y)\ge h(X)-I(U;V)-1\). The smoothing identity for Z uses \(F_{(k+1)n}(UV)\), while that for X uses \(F_N(V)\). The weighted entropies of the latter and of \(\lfloor Y\rfloor\) are respectively \(E(N)-D(N)+O(v)\) and \(E(n)-D(n)+O(v)\) by conditioning on the activity flag. Subtracting and using (1) gives
\[
 \begin{split}
 vI(Y;Z\mid B)
   &\le E((k+1)n)-E(n)-E(N)+vI(U;V)\\
   &\quad-D((k+1)n)+D(n)+D(N)+O(v)=o(n).
 \end{split}
\]
This proves (4).

## 3. The separated prefix still has positive information

For \(m_n=\lceil n\log_2 Q\rceil+1\) write \(H_{m_n}\) for entropy of the dyadic quantization at that precision. We claim
\[
                 v H_{m_n}(Y\mid B)\ge \alpha n-o(n).             \tag{5}
\]
Indeed Y is a multiple of \(Q^{-n}\), so the quantization determines it. We need to check the possible multiplicity from centered representatives in the real recurrence.

Fix a value of Y and one realizing path through n. Any other realization has endpoints changing by \(\Delta x_n=z\), \(\Delta x_0=R^{-n}z\). Each
\[
                         \Delta x_i-R^{i-n}z
\]
is an integer. Multiplying by \(Q^i\) gives an integer by the recurrence from the start, and multiplying by \(P^{n-i}\) gives an integer by the recurrence to the end. Apply coprimality. Thus modulo one the path at each date is determined by z. As the terminal representative varies over its half-open unit interval, the centered lifts are piecewise affine with at most one jump per date \(i<n\). On a common continuity interval all carries are constant. A jump at i requires
\(|x_i|\ge1/2-R^{i-n}\ge1/2-1/R\)
on the chosen reference path. This occurs at most \(C(1+\#\{j<n:e_j\ne0\})\) times, by geometric growth between nonzero carries. Counting even all breakpoints separately, the number of possible words is bounded by that same expression up to a constant, for **any** reference realization. Taking its log and averaging, the weighted cost is at most
\[
          C v+v\log_2(1+n/v)=o(n),
\]
since the integrated number of nonzero carries in U is n. Hence \(vH(U\mid Y)=o(n)\). The flag of V costs at most v and \(vH(U\mid\lfloor Y\rfloor)=D(n)+O(v)\). This gives (5).

An alternative lower bound is sufficient if only positivity is
wanted. Given the exact \(x_0\), Y specifies \(x_n\). These two
states determine the intervening centered path by coprimality.
Given \(x_0\) the integer part of Y has boundedly many choices,
and the other flag costs one bit. Therefore
\[
     v H_{m_n}(Y\mid B)\ge vH(U\mid x_0)-O(v).
\]
The chain rule of [DELAY (2)](DELAY.md) already gives a strictly
positive lower limit after division by n for this last expression.
This avoids any need to estimate the number of words per Y for
the contradiction, at the cost of possibly decreasing the
constant in (5).

## 4. Contradiction by sparse convolution

Apply [DEPENDENT (1)](../iris/DEPENDENT.md) at precision \(m_n\), in the probability laws conditional on B. Within each conditional law Y is in an interval of length one. X has the required sparse expansion with letters \(-e_i/P\), \(0\le i<N\), and noise at most \(R^{-N}\le2^{-m_n}\) eventually. Its weighted expected nonzero count is N by stationarity. Take \(\tau=1\), a fixed window size m and any \(\epsilon>0\). Summing the conditional inequalities with their original masses gives
\[
   v H_{m_n}(Y\mid B)
     \le C_{\epsilon,m}\big(v+vI(Y;Z\mid B)+vI(Y;X\mid B)\big)
        +\epsilon kn+2v\sum_{j=0}^{m_n-m}\Pr(G_{j,m}).             \tag{6}
\]
These events are precisely the near-uniform conditional X windows in [DELAY (8)](DELAY.md), with the same B and a fixed grid shift. The sum here is no longer than the one there. First take n to infinity along (2), then m to infinity, then \(\epsilon\downarrow0\). By (3), (4) and DELAY the upper limit after dividing (6) by n is zero. This contradicts (5).

This excludes the obstruction and proves the claimed block theorem subject to the indicated written lemmas. The distinction between physical length and the number of nonzero carries was essential. An error small only relative to the entire ambient length of a sparsely occupied path would not suffice.

