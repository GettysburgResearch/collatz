# No short frequency list predicts a nonconstant invariant landing

**PROPOSED, conditional.** Combine [TRANSITION](TRANSITION.md), [SHIFTS](SHIFTS.md) and their stated inputs with [PHASE](../prediction/PHASE.md) and [PATHS](../prediction/PATHS.md). We use the latter's operator method with a changing denominator depth and an **arbitrary initial table**. A long run with no frequency wrap can retain information from this table, so damping alone is insufficient. We remove that contribution by comparing two arithmetic displacements at the original input. The upper bound [FREQUENCIES](FREQUENCIES.md) needs much less.

## 1. Result

Set $n=2d$, $N=2^n$. Use the binary numerator octave $N\le m<2N$ and the displayed odd landing $Y_d(m)$ of [TRANSITION §1](TRANSITION.md). For a Boolean mark on positive integers with ordinary mean p, invariant under the shortcut **at every positive integer**, put
$$
      F(m)=f(Y_d(m)),\qquad b=(p+\beta)/2,\qquad \beta=\pi(f).
$$
With probability normalization on $m-N\bmod N$, for every fixed $0<\rho<1/2$,
$$
   \boxed{\displaystyle
   \sup_{|E|\le\exp(n^{1/2-\rho})}
               \sum_{k\in E}|\widehat{F-b}(k)|^2=o(1).}           \tag{1}
$$
The same conclusion holds for the finite miss test in [TRANSITION (7)](TRANSITION.md), with p and $\beta$ the means of the eventual failure mark. In that case every individual table in the assertion is computable.

In conjunction with [FREQUENCIES (1)](FREQUENCIES.md), if $b(1-b)>0$ then capturing any fixed strictly positive fraction below one of the variance needs and suffices with lists of size $\exp(n^{1/2+o(1)})$ in the sense of the exponent of the log size. In particular there is no such approximation by a polynomial number of ordinary additive phases from the Fourier grid. The proof gives a statement about **mass**, stronger than a lower bound on Shannon entropy. It does not prove the variance vanishes.

One application is a communication test with cyclic addition. Give Alice and Bob independent uniform residues $x,y\bmod N$ and ask for the finite miss on $m=N+((x+y)\bmod N)$. Improving by any fixed amount over the better constant answer requires $\Omega_\rho(n^{1/2-\rho})$ bits of interactive classical communication. Indeed the centered answer matrix has squared singular values after normalization by N exactly $|\widehat{F^{\rm miss}-b}(k)|^2$ by Fourier diagonalization and reflection. A deterministic protocol of cost q has a prediction sign matrix of rank at most $2^{q+1}$ by the transcript rectangles. Fixing the public and private random tapes preserves at least the average success for some fixing. The normalized Frobenius norm of the sign matrix is one, so Cauchy–Schwarz after projection onto its column space bounds correlation with the centered answer by the square root of the sum of the largest $2^{q+1}$ squared singular values. The mean alone gives at most the success of the better constant up to $o(1)$. This use of a cyclic sum is a different input model from a split into high and low bits.

## 2. Removing a family of near resonances

Use $u=3^{-d}(m-N)\bmod N$ as the cyclic coordinate, so original frequency k corresponds to the centered representative h of $3^d k\bmod N$. Write $P(h)$ for the squared Fourier mass of $F-b$ in u. Put $\gamma=\log_2 3$, $\mu=1-\gamma/2$, choose $0<\theta<\mu/10$, and take $R=\lceil\theta n\rceil$.

**Claim.**
$$
    \lim_{\theta\downarrow0}\limsup_{n\to\infty}
       \sum_{\substack{3^{d-R}\mid h\\ |h|\le 2^{n(1-\mu/2)}}}
                                P(h)=0.                           \tag{2}
$$
In fact take independent uniform integers $i,i'$ in $[\theta n,2\theta n]$. On the indicated set
$$
             \exp(2\pi\mathrm i k2^i3^R/N)
               =\exp(2\pi\mathrm i (h/3^{d-R})2^i/N)=1+o(1)
$$
uniformly. By nonnegativity and Parseval it suffices to show
$$
  \lim_{\theta\downarrow0}\limsup_n
       \mathbb E_{m,i,i'} (F(m)-b)
              (F(m+3^R(2^i-2^{i'}))-b)=0.                        \tag{3}
$$
The sum can be cyclic, at an exponentially small cost relative to ordinary addition. For the cyclic sum its frequency multiplier after averaging is the squared modulus of the mean phase above.

Here are details extending [SHIFTS §§2–3](SHIFTS.md) to this two-term displacement. Discard equal positions and by symmetry take $i<i'$. Reverse the overall sign by exchanging inputs if needed. In the rational variable the displacement now has denominator $3^j$, $j=d-R$, and numerator $2^i-2^{i'}$. Before $i'$ use just the first term for parity histories. From $i'$ use the two-term argument of [TRANSITION §2](TRANSITION.md), with the displacement depth j in place of d in its tie equation (3). In particular the partial multiplier $D_0=1-2^{i'-i}$ has fixed offset in each spatial sum, the Subspace Theorem estimate there includes the two separated digits, and $j-Q$ replaces $d-Q$ in its grid. At fixed $\theta$ one may remove $|i-i'|\le\eta n$ at cost $O(\eta/\theta)$, then let $\eta$ decrease to zero. The good interior margins are exactly those for the rational branch in SHIFTS, from $z=i/n$ to $l=2j/n$. There is no real-size obstruction. On every strict terminal subinterval after l the two linear displacements at ties are exponentially small and their sum with the intercept difference is integral, since the common count has reached j. Thus the inactive coalescence argument there applies without change. The final fresh-word comparison in SHIFTS §3 is unchanged because the complete numerator displacement is exponentially smaller than the start of that word's place value.

Consequently the disagreement limit, in mean absolute error over these pairs for fixed $\theta$, is the F row of SHIFTS (3) with $z=i/n$ and $l=2j/n$. As $\theta\downarrow0$ its two factors $G,J$ converge uniformly to $1,1/2$ respectively. The limit of the disagreement is therefore
$$
      p(1-p)+\beta(1-\beta)+(p-\beta)^2/2=2b(1-b).
$$
Since both means tend to b by TRANSITION, this proves (3), hence (2).

## 3. One cut and an exact substitute for the table

Set $i_0=\lfloor\theta n\rfloor$. The levels i run from $i_0$ to n, with modulus $M_i=2^i$. At each level let r be a possible remaining denominator depth. Give r the probability weight
$$
                  w_i(r)=\Pr(d-\mathrm{Bin}(n-i,1/2)=r).
$$
The norm of a frequency array is its ordinary counting norm in h with these weights over r. We omit rows of weight zero. At level $i_0$ define the table in $u_0\bmod M_{i_0}$ by
$$
 A_{i_0,r}(u_0)=
 \begin{cases}
   f\left((M_{i_0}+[3^r u_0]_{M_{i_0}})/3^r\right)-b
                             & .45i_0\le r\le.55i_0,\\
   0                         & \text{otherwise}.
 \end{cases}                                                       \tag{4}
$$
Brackets denote least nonnegative residues, and f at a rational means its mark at integer landing. Global invariance permits the use of any later integer state. Recursively define the next table by
$$
    A_{i+1,r}(2x)=A_{i,r}(x),\qquad
    A_{i+1,r}(2x+1)=A_{i,r-1}(3x+2) .
$$
Its final row $A_{n,d}$ is within $o(1)$ in mean square of $F-b$ as a function of u. To see this, write $m=N+a+2^{n-i_0}v$ with $0\le a<2^{n-i_0}$. The trajectory from $m/3^d$ has initial binary residue u. At date $t=n-i_0$ its remaining depth r has law $w_{i_0}$, and its binary residue $u_0$ is exactly the argument of the recursively selected row. Outside an event of probability $o(1)$ the depth is in (4) and the affine intercept I is at most $n^{10}$ by the fair tape bound. The actual state then equals
$$
     \big(M_{i_0}+v+a2^{-t}+3^r I\big)/3^r.
$$
The offset $a2^{-t}+3^r I$ is a nonnegative integer fixed by a and $o(M_{i_0})$ uniformly on retained prefixes. Since v is uniform on $[0,M_{i_0})$ independently of a, the numerator modulo $M_{i_0}$ represents the actual state in the interval of (4) except with vanishing probability. The same comparison holds uniformly for cuts with $i\ge i_0$ using the corresponding retained range.

Write $V_i$ for the Fourier arrays of the recursive tables. Each row has norm at most one. The exact recurrence is
$$
 V_{i+1,r}(h')=\tfrac12
    (V_{i,r}(h'\bmod M_i)+e(\ell/M_{i+1})V_{i,r-1}(\ell\bmod M_i)),
       \quad \ell=3^{-1}h'\bmod M_{i+1},                         \tag{5}
$$
where $e(x)=\exp(2\pi\mathrm i x)$. Denote this map by $U_i$. The sum of squares over the two lifts cancels cross terms, and $w_i(r)=(w_{i+1}(r)+w_{i+1}(r+1))/2$. Thus the map is an isometry in the weighted spaces.

We also need
$$
            \|B_i V_i\|_2^2\ll_\theta n^{-1/2},\qquad
        B_i=\{h: |h|\ge M_i/16\},\quad i\ge i_0 .                 \tag{6}
$$
For a uniform true prefix through date $n-i$, regard the remaining table as a function of the actual binary state residue at that date. This is the coordinate of [FREQUENCIES §2](FREQUENCIES.md) up to a prefix-dependent translation. The table selected in the recursion at this prefix is exactly $A_{i,r}$. The previous cut comparison at $i_0$ shows that its mean squared difference from the true conditional table, averaged over these prefixes, is $O_\theta(n^{-4})$ by the same Markov, binomial and interval estimates. The frequency mass of the true conditional tables on $B_i$ is $O_\theta(n^{-1/2})$ by [FREQUENCIES (5)](FREQUENCIES.md) applied to $F-b$, with $A=4$. This proves (6) by Parseval. The coordinate translation here does not change spectral mass.

## 4. Deleting two regions and counting the sources

Choose a small fixed $\delta>0$, $D=\lceil n^\delta\rceil$, $s_0=i_0+D$. Beginning at $s_0$ delete the two regions of [PHASE (1)](../prediction/PHASE.md) at each level i,
$$
        3\nmid h,\quad |h|/M_i\le2^{-D}
             \qquad\text{or}\qquad
        3^D\mid h,\quad |h|/M_i\ge1/16.
$$
Call the retained projection $P_i$. The loss in norm per step on the true recursive array is $O_A(D^{-A})$ for every $A>0$, uniformly in r. Indeed the formula of PHASE §4 for a block of $l=2\lfloor D/8\rfloor$ departures uses $V_{i-l,r-a}$ for its column with count a. That column has norm at most one exactly as needed for the two injective restrictions in PHASE. The prefix phase is the same because the recurrence in the cyclic argument is exactly T. Thus the masked recursion starting with $P_{s_0}V_{s_0}$ and maps $P_{i+1}U_i$ has arrays $v_i$ within $O_A(nD^{-A})$ of $V_i$ in norm, by isometry. In particular (6) persists.

In (5) the two edges have exponents $a=0,1$, sending $(r,h)$ to $(r+a,h')$ with
$$
                         h'=3^a h+m M_i
$$
as centered integers. Call $m\ne0$ a wrap. Let $W_i$ be the wrap part of $U_i$ and $N_i$ the nonwrap part. The latter contracts the weighted counting $\ell^1$ norm since each input contributes at most one lift per exponent with modulus $1/2$ and the weights satisfy the identity following (5). Its unweighted row sums are at most one. Thus it contracts weighted $\ell^2$ by Cauchy–Schwarz. Its adjoint also contracts weighted $\ell^1$ by the row sums. In particular $\|W_i\|_{2\to2}\le2$.

The following two bounds are the needed last-wrap estimates. They hold if each step additionally multiplies the output on $B_{i+1}$ by any factor in $[0,1]$.

* For such a masked forward recursion $h_i^*$ starting with $v_{s_0}$, let $a_{i+1}$ be the part of the output from the wrap edges, including all masks. Then
$$
        \|a_{i+1}\|_2
              \ll \|B_i h_i^*\|_2+\|B_{i+1}h_{i+1}^*\|_2.          \tag{7}
$$
At output size below $M_{i+1}/8$ a wrap must originate in $B_i$. At or above it, subtract the nonwrap output from the actual output, since every nonwrap there also comes from $B_i$. This proves (7).
* At time n the sum of the contributions from last wraps at dates s in any set $\mathcal S\subset(s_0,n]$ has squared norm at most
$$
                 C D^2\sum_{s\in\mathcal S}
                            \frac{\|a_s\|_2^2}{\sqrt{1+n-s}} .     \tag{8}
$$
To verify this, every surviving wrap lands at nonzero frequency h with $v_3(h)\le D$ and $|h|/M_s\ge2^{-D}$. Indeed either the frequency is in $B_s$ or a small wrap used the odd branch with $0<|m|<3$ and hence $3\nmid h$, as in [PATHS §1](../prediction/PATHS.md). A wrap cannot land at zero by coprimality and the centered input range. Subsequent nonwrap steps preserve the signed three-free part of h. For a fixed final frequency, at most $D+1$ candidate h exist and each allows $O(D)$ dates by the size condition. The total exponent increase then fixes the row at s from the final row. For this exponent increase b and $l=n-s$, the propagation coefficient has modulus at most $p_l(b)=2^{-l}\binom lb$. Distinct b give distinct frequencies from any fixed nonzero h. On summing squared coefficients with the row weights use
$$
        \sum_b p_l(b)^2 w_n(r+b)
                   \le (\max_b p_l(b))w_s(r)
                   \ll (1+l)^{-1/2}w_s(r).
$$
Cauchy–Schwarz over the $O(D^2)$ candidate sources proves (8).

## 5. Damping only the earlier wraps

Let $E'$ be the list in the h coordinate after removing the set in (2). We give a bound for its norm uniform in lists of the size in (1). Take
$$
     m_*=\lfloor n^{1-6\delta}\rfloor,\quad j_*=n-m_*,
          \qquad \alpha=n^{-1/2+6\delta},
          \qquad 0<\delta<\min(1/20,\rho/7).
$$
Use the undamped recursion $v_i$ first. The contribution to its final vector from wraps at times $s>j_*$ as **last** wraps has squared norm
$$
      \ll_\theta D^2\sum_{s>j_*} n^{-1/2}(1+n-s)^{-1/2}
               \ll_\theta D^2\sqrt{m_*/n}=o(1)                   \tag{9}
$$
by (6)–(8). Therefore we may replace the last $m_*$ maps by $P_{i+1}N_i$. Denote their product by C. This is where a bound for the **true** arrays on the large band is needed.

Now damp forward up to $j_*$ only, by using
$$
         h^*_{s_0}=v_{s_0},\quad
         z_{i+1}=P_{i+1}U_i h^*_i,\quad
         h^*_{i+1}=(I-\alpha B_{i+1})z_{i+1}.
$$
Since the initial norm is at most one, the loss in squared norm gives
$\sum_{s_0<i\le j_*}\|B_i z_i\|_2^2\le1/\alpha$.
Continue with C. By (7)–(8) the contribution from all wraps after $s_0$ in this evolution has squared norm at most
$$
                          O(D^2/(\alpha\sqrt{m_*}))=o(1).         \tag{10}
$$
Any entirely unwrapped contribution to the final row d has frequency $h=3^{d-r}h_0$, where the row r at $s_0$ lies between $.45i_0$ and $.55i_0+D$ by (4). Thus $0\le r\le R$ and $|h|\le2^{s_0}3^d\le2^{n(1-\mu/2)}$ for large n. **All such frequencies are removed in $E'$.** This includes frequency zero.

We finish by checking that the damping costs little on a short list. For a unit vector g on $E'$ take $g_{j_*}=C^*g$ and propagate back by
$$
                      g_i=U_i^* P_{i+1}g_{i+1}.
$$
The norm at $j_*$ is at most one in weighted $\ell^2$ and at most $\sqrt{|E'|}$ in weighted $\ell^1$ by §4. Let $D_i$ restrict to rows with $w_i(r)\ge n^{-10}$. The [PATHS §2](../prediction/PATHS.md) estimate becomes
$$
             \sum_{s_0\le i\le j_*}\|D_i B_i g_i\|_2^2
                              \ll \log n+\log(1+|E'|).                 \tag{11}
$$
For clarity, in one adjoint step each row-weight ratio multiplying an edge is the output weight divided by the input weight of the forward step. Thus in the weighted column sum it cancels, and in a two-step column all four paths before masking have relative weight $1/4$. The two mixed paths end in the **same row**, lowered by one, and at the same frequency. Their phases are $e(-\ell/M_i)$ and $e(-2\ell/M_i)$ with $\ell=3^{-1}h\bmod M_i$. On $B_i$ they give the same relative column bound $w_*=(1+\cos(\pi/48))/2<1$ as in PATHS, including arbitrary intermediate deletions. The other columns have bound one. Interpolating the weighted $\ell^1$ and $\ell^2$ inequalities as in PATHS (6) gives for $1<p'<2$
$$
   \|g_{i-2}\|_{p'}^{p'}
       \le\|g_i\|_{p'}^{p'}-(1-w_*^{2-p'})\|B_i g_i\|_{p'}^{p'}.
$$
One needs a little care because the row weights can be very small, so a unit vector in the weighted norm need not be bounded pointwise. On retained rows it is bounded pointwise by $n^5$. Use $2-p'=1/(2+\log n+\log(1+|E'|))$. Then the squared magnitudes on those rows are bounded by a constant times their $p'$-th powers. Summing the preceding inequality on both parities and using interpolation at the last two dates gives (11). Indeed the last two weighted $p'$ powers are bounded by $|E'|^{1-p'/2}$ each, by the weighted $\ell^1$ and $\ell^2$ contractions. If the list is empty no estimate is needed.

In the telescoping identity for $\langle C(v_{j_*}-h^*_{j_*}),g\rangle$ we obtain terms $\alpha\langle B_i z_i,g_i\rangle$. Every **forward** row norm of $z_i$ is at most one since each squared output row norm before masking is the mean of the two squared input row norms. Thus the omitted rows of $z_i$ have combined norm $O(n^{-9/2})$, while the full weighted norm of $g_i$ is at most one. On retained rows use (11) and Cauchy–Schwarz. The result is
$$
        |\langle C(v_{j_*}-h^*_{j_*}),g\rangle|
           \ll \alpha n^{-7/2}
                  +\sqrt{\alpha(\log n+\log(1+|E'|))}=o(1).
$$
This proves the list estimate off the set in (2) by (9)–(10), and the comparison errors of §§3–4 are negligible. Send $\theta\downarrow0$ using (2) to prove (1). The replacement by the finite miss table follows by [TRANSITION §5](TRANSITION.md) and Parseval.

## 6. Why a terminal threshold can behave differently

The restriction on the mark is substantial. For a large fixed B, consider instead the following Boolean mark of the odd landing y,
$$
             g_B(y)=1_{\{y\ge B,\ y/2^{\lfloor\log_2 y\rfloor}<3/2\}}.
$$
This simple mark can retain a positive fraction of spectral mass at the **single** original frequency 1. Here is the argument under the late-side tightness input discussed in TRANSITION §5.

On reaching the d-th odd departure by date $t\le n-\epsilon\sqrt n$, the state at that crossing is $2^{-t}m+I$ with $I\le n^{10}$ except with vanishing probability. Its normalized mantissa therefore differs negligibly from $m/N$ away from the endpoints. Taking its odd part does not change that mantissa. Also the chance of an odd part below B on this event is $o(1)$ by [FREQUENCIES (7)](FREQUENCIES.md). The event of crossing by $n-\epsilon\sqrt n$ is independent of any fixed number of highest free bits for large n. Thus the contribution of the early side to the coefficient at 1, sending $\epsilon\downarrow0$ after n grows, tends to
$$
                     \tfrac12\int_0^{1/2} e(-x)\,dx
$$
of magnitude $1/(2\pi)$. The strip between that early cut and n has limiting probability tending to zero by the binomial law. On the late side the subprobability laws of the displayed odd integers are tight by the compact comparison of TRANSITION §5, so the remaining coefficient is arbitrarily small for sufficiently large B. In particular (1) fails for these marks. The operator comparison in §§3–5 permits a terminal table to carry such information through the nonwrapped part. Its removal for invariant marks was the extra step in §2.

## 7. A nonconstant test independent of the conjecture

The same small-list result (1) holds for the **finite** crossing bit $W=1_{\{Q_n\ge d\}}$ centered at $1/2$, and for $WF$ and $(1-W)F$ centered at $p/2$ and $\beta/2$. For (3) use the respective rows of SHIFTS (3). At $G=1,J=1/2$ each disagreement becomes twice the variance using the corresponding limiting mean. In (4) multiply the uncentered mark by the condition that the row input, interpreted in the actual rational interval there, makes at least r odd departures in $i_0$ steps, or by the complement as appropriate. For W take the uncentered mark identically one before multiplying. The comparison now also preserves the count condition, since the previous count was $d-r$. All subsequent estimates apply unchanged. For W this gives a square-root exponent for a nonconstant Boolean target with no assumption that counterexamples exist. For the last two tests the same finite miss replacement is available.

The operator argument has a useful scope distinction. For **any** bounded table of the pair $(Y_d,Q_n)$ one can modify (4) by computing the remaining r odd departures from the displayed rational and adding $d-r$ to the count over $i_0$ steps. Thus the conclusion off the frequencies in (2) still holds. For general tables there is no reason for (2) itself, as §6 shows. The arithmetic displacement comparison is the extra input that removes their mass for the specified tests.

## 8. Finite checks

Run `python3 -B check_frequencies.py --depth 7`. The script checks the conditional Fourier projections of [FREQUENCIES §2](FREQUENCIES.md), the one-cut comparison when the representative has not wrapped, the direct recurrence, weighted isometry and adjoint inversion, wrap arithmetic and the positive phase average in §2. It uses an arbitrary finite test depending on both the landing and the count. Input computations are exact and the Fourier comparisons use double precision. These identities do not quantify the asymptotic losses.

For the matching square-root **Shannon entropy** estimate for signs and a single-translation finite miss comparison, see [ENTROPY](ENTROPY.md).
