# Relative mixing for a small linear number of bits

**PROPOSED written theorem.** This builds on the mixed-pair experiment and arithmetic centers of [PR 252][src], with a new [two-way coding argument](TRACE.md). It allows frequencies up to an exponential in the word length with **summably small total** error. The only external Diophantine result here is the rational $p$-adic Subspace Theorem. All constants giving a linear range are small and the threshold is ineffective.

## 1. Claim

Use $T(2x)=x,\ T(2x+1)=3x+2$ on nonnegative integers. Fix a compact bias interval inside $(0,1)$ and $\epsilon>0$. Take n iid letters with probability p of one in that bias range. Equivalently p denotes the common bias, and the estimate is uniform in p. Let $X\in[0,2^n)$ be the integer whose first n shortcut departure parities are these letters. Such X is unique since changing bit i preserves earlier parities and changes the state at i by an odd multiple of the changed high word. Write $Y=T^n X$.

In a band of at least $\epsilon n$ disjoint consecutive pairs, at distances at least $\epsilon n$ letters from either end, retain the pair sums. Retain all letters outside it. Call this record Z. For integers $b,s,K\ge0$ put
$$
      m=2^{b+s}3^K,\qquad
      U=(\lfloor2^b X/2^n\rfloor,\ Y\bmod 2^s,\ X\bmod 3^K).
$$
Then **for each fixed $A>0$ there is a $\delta>0$** depending only on the bias interval, band margin and A, such that if $\log_2 m\le\delta n$ then
$$
       \mathbb E_Z\,\max_u\left|m\Pr(U=u\mid Z)-1\right|
                                      \ll_A n^{-A}.                \tag{1}
$$
The second entry can be replaced by the actual next s parity letters. In particular for $\log_2 m=o(n)$ every fixed inverse power is available. All statements are averaged over records. The maximum is over full cells **inside** this average. The relative normalization makes (1) useful on exponentially rare prescriptions such as setting all b leading bits to zero.

The transfer to growth and least ancestors is separate. The proof of (1) does not treat an arbitrary event depending on the hidden orientations as a record event.

## 2. Arithmetic separation on a fixed fraction of the word

Write $Q_i$ for the count before letter i (zero-based), $q=Q_n$,
$$
       D=\sum_{i<n} w_i 2^i3^{q-Q_{i+1}},\quad
       2^nY=3^q X+D,\quad
       \theta=\frac{[2^{-(n+s)}D]_{3^{q+K}}}{3^{q+K}}.
$$
Brackets denote least nonnegative residue and inverse powers use modular inversion. In the band give each pair beginning at letter j the exponents
$$
                a=n+s-j,\qquad b'=1+K+Q_j.
$$
These advance by $-2$ and the pair sum respectively, as in [Trace](TRACE.md). On swapping 10 to 01 the phase $h\theta$ changes by $g/3^{b'}$ modulo one with $g=[h2^{-a}]_{3^{b'}}$ centered. Indeed the change of D is $2^j3^{q-Q_j-1}$. For h fixed let $F_h$ be the product of $\cos(\pi/14)$ for every active mixed pair (use the activity of Trace). Conditional on Z all mixed orientations are independent fair choices. Consequently
$$
          |\mathbb E(e^{2\pi i h\theta}\mid Z)|\le F_h .            \tag{2}
$$

Fix any $\lambda,c_0>0$. Suppose $a,b'\ge c_0 n$ throughout and $a,b'=O(n)$. If $\delta_0>0$ is sufficiently small relative to these constants, then uniformly for all large n the following are impossible for any dates i and j at least $\lambda n$ **pairs** apart, $i<j$, using the Trace subscripts for exponents:
$$
  0<|d|\le2^{\delta_0 n+1},\quad 2^{a_i}\mid V,\quad
      3^{b_j}\mid V-d,\quad |V|\le2^{a_j}3^{b_j}.                \tag{3}
$$
Here $b_j$ uses the pair convention $b'$ above. Indeed $V=0$ is excluded by the trit bound. On $(V,d)$ use $X,Y$ at infinity and at 2 and $X-Y,Y$ at 3 in [Evertse, Theorem 11.1.2][ST]. The product is bounded by $|Vd|2^{-a_i}3^{-b_j}\le 2^{\delta_0 n+1-2\lambda n}$. This is a negative fixed power of the height or smaller, as the height is at most $2^{O(n)}$. The finitely many possible lines are excluded by $|V/d|\ge2^{c_0 n-\delta_0 n-1}$. This is the separation principle of [Scales §1][sc] with the frequency budget explicitly limited relative to a fixed date separation.

There are two applications of (3).

1. For $0<|h|\le 2^{\delta_0 n}$ there are no equal centers at the indicated separation. Take $V=U_i=U_j$ in the notation of Trace and $d=h$.
2. Given the increments on a block with these endpoints and the starting count, the sum of its retained jumps determines h **injectively** over this frequency range. Equal sums give $\Delta U_i=\Delta U_j=V$ for the difference of the two center paths. Use $d=h-h'$ and the bound on the two final centers. A nonzero d would contradict (3).

## 3. A square sum on one band

Take a subband of consecutive pairs of length proportional to n, with starting count given and $a,b'\ge c_0 n$. Use only the factors $F_h$ in this subband. The future pairs have their original iid law. We show for any prescribed $D_0>0$ that by taking $\delta_0$ sufficiently small,
$$
              \sum_{0<|h|\le2^{\delta_0 n}}(\mathbb E F_h)^2
                                          \ll n^{-D_0}.            \tag{4}
$$
The estimate is uniform in the admissible starting count. Split into J consecutive blocks of comparable length, J a large fixed integer. In each block of length L use dates $0,\ldots,L-1$ for the factors and include the following boundary date L for the trace, even if it is just past the last pair in the subband. Choose $\lambda$ in (3) smaller than the shortest $L/(5n)$, uniformly for large n. Thus Trace (6) applies to every block and h in the sum.

Write $S_v,m_v$ for the trace log cost and retained length in block v, $S_*=\sum S_v,\ m_*=\sum m_v$. Use $A_*$ for the number of active dates over the subband, counting the left endpoint of each transition exactly once. Thus $m_*\le2A_*+2J$ by Trace (1). Let $\beta>0$ satisfy $e^{-\beta}\ge 1-2p(1-p)\sin^2(\pi/14)$ on the entire bias interval. Predictability of activity gives
$$
    \mathbb E[F_h^2 e^{\beta A_*}]\le1,\qquad
    \mathbb E\,2^{S_*/32-C_*m_*}\ll_J n^{-J/8}.                  \tag{5}
$$
For the first assertion take the conditional expectation of each successive multiplier before drawing its pair. For the second, apply Trace (6) successively, conditioning only on past blocks. The common boundary date uses the count from completed pairs.

Choose $0<\tau<1$ with $2\tau C_*\log_e2\le\beta$, and put $\xi=\tau/64$. By Cauchy–Schwarz, (5), and concavity of the power $\tau$,
$$
 \begin{aligned}
   \mathbb E [F_h2^{\xi S_*}]
     &\le \left(\mathbb E [2^{2\xi S_*} e^{-\beta A_*}]\right)^{1/2}
          \ll_J n^{-\tau J/16},\\
   (\mathbb E F_h)^2
     &\le \mathbb E [F_h2^{\xi S_*}]\ \mathbb E [F_h2^{-\xi S_*}]
          \ll_J n^{-\tau J/16}\mathbb E 2^{-\xi S_*}.
 \end{aligned}                                                     \tag{6}
$$
The constants $\beta,\tau,\xi$ do not shrink as J increases.

To sum the last expression, fix the entire sequence of pair sums. On **each** block the first code of Trace is injective by §2. Since $m_v\le1+S_v$, its length is at most $C'(1+S_v)+\lceil\log_2(1+L)\rceil$. If $\xi J\ge C'$, Kraft's inequality gives
$$
          \sum_h 2^{-\xi J S_v(h)}\ll 1+L
$$
over the displayed nonzero frequencies. Hölder across the J blocks gives $\sum_h 2^{-\xi S_*(h)}\ll n$ pointwise. Inserting this in (6) and increasing J proves (4). This step uses different codes in different orders of conditioning. In particular a small power of an averaged frequency bound was never summed over exponentially many frequencies.

## 4. From two bands to absolute Fourier error

Use two adjacent subbands of comparable length inside the hidden band. Ignore other factors. The count at the first subband is at least $c_0 n$ except with exponentially small probability, for a sufficiently small fixed $c_0$ by the binomial bound. Decrease $\delta_0$ to make that exception negligible even after summing frequencies.

Conditional on a good initial prefix, split by the total count u of the first subband. The contribution at frequency h is
$$
         \sum_u\mathbb E[F_h^1 1_{\mathrm{count}=u}]\,
                                   \mathbb E_{\mathrm{start}(u)}F_h^2.
$$
Here superscripts name the two subbands. The second expectation is over fresh pairs with the starting count now determined. Bound the first factor by the unrestricted first expectation and sum in h by Cauchy–Schwarz and (4), losing at most $n+1$ choices of u. This is the two-band device of [Long §4][lo]. We obtain, for any fixed B and a sufficiently small exponential range depending on B,
$$
   \mathbb E\sum_{0<|h|\le2^{\delta_0 n}}
                |\mathbb E(e^{2\pi i h\theta}\mid Z)|\ll_B n^{-B}. \tag{7}
$$
In fact the same bound holds for the nonnegative product of the two subband factors. This form permits the use of two different pairs of subbands for conditioning tests.

## 5. Reading ordinary integer cells

We include the smoothing step because an absolute discrepancy at a fixed number of frequencies would not suffice. Write $R=D/3^q$. From the chronological positions of the q ones, $R/2^n<2^{-q}$, using that the jth one in one-based order is at position at most $n-q+j-1$. The exact integer identity is
$$
  2^s3^K\theta=(X+R)/2^n+d,\qquad
  d\equiv -Y3^{-q}\pmod{2^s},\quad d\equiv-X2^{-n}\pmod{3^K}.
$$
Indeed $d=(2^s[2^{-(n+s)}D]_{3^{q+K}}-Y)/3^q$ and the claims follow by clearing the denominators. Given q each triple corresponds to a distinct interval of length $1/m$ on the circle before adding the $R$ correction. On $q\ge c_0 n$, the event for that triple is bracketed by that interval shrunk or expanded at each end by $2^{-c_0 n}$. This handles wrapping at zero as well.

Here is an elementary uniform bound for the conditional interval error. Let $H=\lfloor2^{\delta_0 n}\rfloor$ and convolve the conditional law of $\theta$ with the probability kernel $H^{-1}|\sum_{j=0}^{H-1}e^{2\pi i jv}|^2$. The new density differs from one in sup norm by at most the sum inside (7). The kernel has mass $O(1/(H u))$ outside distance $u=H^{-1/3}$ of zero by the sine bound. Compare the unsmoothed interval probability with the smoothed probabilities on intervals enlarged and shortened by another u at each end, adding this tail on each side. Thus the absolute error is bounded by
$$
      O(u+2^{-c_0 n}+H^{-2/3})
       +O(1/m+u+2^{-c_0 n})\sum_{0<|h|\le H}
                              |\mathbb E(e^{2\pi i h\theta}\mid Z)|.
$$
The case $m=1$ is trivial. This inequality is simultaneous over all cells. Choose $\delta<\min(\delta_0/4,c_0/2)$ small enough also to pay for $m\Pr(q<c_0n)$, exponentially small. Multiply by m, average and apply (7) with $B>A$. This proves (1).

**Limit.** No claim is made for a prescribed large linear fraction. The number of subbands needed for (4) and the separation requirement (3) limit the present range. Independence after conditioning on all the input bits would be impossible.

[src]: https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/Collatz-Mixing-After-Survival.md
[sc]: https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/SCALES.md
[lo]: https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/LONG.md
[ST]: https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2
