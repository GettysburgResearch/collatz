# Trit erasure while the entire walk stays below a barrier

**21 December 2026 · PROPOSED written proof.** We use the positive shortcut. The inputs are [PR 248, Bands §§1–4][bands] and [PR 251, Flux §§2–3][flux]. Only one ternary digit is needed in the comparison below. The purpose is to handle a fixed barrier as small as one. A bound on the final grade alone would not justify the comparison. See [Catalan](CATALAN.md) for the application.

## 1. A restriction on paired orientations

Write $Q_i$ for the number of odd departures before date $i$, $b_i=2Q_i-i$. Let $X$ be uniform on any interval of $H$ positive consecutive integers, and let $l\to\infty$. Add an arbitrary deterministic barrier test $b_i<B_i$ for every $0\le i\le l$. Compare the **subprobabilities** of
$$
      (Q_l(X),T^l X)\quad\text{on passing all the tests}
$$
with and without first conditioning $X$ on one class modulo 3. Their sum distance is $O_A(l^{-A}+2^l/H)$ for any fixed $A>0$, uniformly in the barriers and interval position, whenever the class is present. The same holds with both upper and lower deterministic barriers. There is no division by the probability of passing.

Here are the details of the extension of Bands. In each aligned block of length $3\cdot2^l$ take $X=3U+d$ with $U$ uniform on $[0,2^l)$ and $d=0,1,2$. The word is fair. One can include zero in this calculation with the even rule. In the paired phase estimate of Bands (2), condition on all pair sums. Each even-time barrier is then decided. Every remaining barrier concerns just one orientation, because the entering count at its pair is known. A mixed pair contributes either the usual average of two phases, half of one phase or zero. At a white mixed date the modulus is therefore still at most $\cos(\pi/100)$, which exceeds $1/2$. Elsewhere use one. The same bound by the expectation of the product over **unconditioned** pair sums proves Bands (2) with the full indicator inserted, including fixed count and any unpaired letter. No regularity probability is divided by the chance of a boundary event.

For clarity, in the passage to total variation restrict $q=Q_l$ to $[.45l,.55l]$ and put $r=q+1$. The only extra trit in
$$
            2^{-l}(3^q d+D(w))\pmod{3^r}
$$
is erased by comparison with the uniform lift from level $q$ as in Bands §4. Here $D$ is the affine numerator of [One grade](ONEGRADE.md). Split the word into a prefix and a suffix of length $s=\lfloor1.75r\rfloor$ for the suffix. At fixed suffix count the barriers split, because the prefix count is fixed too. Each primitive Fourier coefficient of the prefix factor is $O_F(l^{-F})$ by the preceding paragraph with the extra denominator exponent one. Indeed $D(w)=3^{q_1}D(w_0)+2^{l-s}D(w_1)$ for suffix count $q_1$, and $D(w_0)/3^{q-q_1}$ is the phase series of Bands. The prefix has length at least $.03l$ for large $l$. Discard $D(w_1)/2^s>l^C$ at cost $O(l^{-C/2})$ by the unconditional square-root moment. At that count the suffix numerators are distinct modulo $2^s$, so each residue modulo $3^r$ has retained mass at most $2^{-s}(1+2^s l^C/3^r)$, including with the barriers. The suffix Fourier vector has Euclidean norm $O(1+l^{C/2})$ by Parseval. Multiplying the factors, summing over possible counts, and choosing $C$ and then $F$ proves the sum norm bound on each block. Indeed in measure normalization the Euclidean norm of the primitive coefficients bounds the sum distance to the lift, by Parseval and Cauchy–Schwarz. The lift is independent of $d$.

The actual output on the base block equals its representative outside a negligible event, since divided by $3^{q+1}$ it is $(U+d/3)/2^l+(D(w)/2^l)/3^{q+1}$. Use the same moment and a short strip at the top of the block. On translated blocks the output is shifted at each $q$ by the same multiple of $3^{q+1}$ for each class. The two partial end blocks cost $O(2^l/H)$, or use the trivial bound for short intervals. This proves the comparison.

## 2. The exact half-line heat equation with a summable error

Use strict records of $d_i=11i-20Q_i$ with cutoff 2, as in Flux. For $h,k\ge1$, $y>2$, let $U_J(h,k;y)$ be the sum of $1/x$ over positive launches with
$$
    T^J x=y,\quad d_J>d_i\ (0\le i<J),\quad
             h-b_i>0\ (0\le i\le J),\qquad h-b_J=k .
$$
Time zero is allowed. Put $U_J(0,k;y)=0$. Let $P$ denote the nearest-neighbor kernel on the positive integers with probabilities $1/2$ and killing at zero, acting on the first argument. Write
$$
  E_0=U_0,\quad E_J=U_J-PU_{J-1}\quad(J\ge1).
$$
Then, for every $A$,
$$
 \sup_{h,k\ge1,\ y>2} y|E_J(h,k;y)|\ll_A(1+J)^{-A}.              \tag{1}
$$
Only $|h-k|\le J$, $h-k\equiv J\bmod2$ occur. This support condition also holds for the error.

To verify (1) add a predecessor to a length-$n$ strict record from $z$ to $y$, $n=J-1$. The even predecessor $2z$ has exactly half the weight, using starting distance $h+1$ for the suffix. The odd one $(2z-1)/3$ uses distance $h-1$, requires $z\equiv2\bmod3$ and needs $d_n(z)>9$. At $h=1$ that term is absent. The remaining grade $j$ is fixed by $h,k,n$ and the choice of predecessor. As in Flux (5)–(7), put $R=2^n3^{-j}\ge 2^{\lambda n}$ where $\lambda=1-(11/20)\log_2 3>0$. The possible $z$ lie in an interval of length $O(R)$ with $z\asymp Ry$. For an odd predecessor replacing $3/(2z-1)$ by $3/(2z)$ costs $O(1/R)$ after multiplication by $y$ and summation.

For $0<d_n\le\eta n$, the first $\lfloor\lambda n/3\rfloor$ parities have odd density bounded above $1/2$ by a fixed margin if $\eta$ is sufficiently small. This follows from $d_i<d_n$. The parity bijection on full periods in the enclosing interval and the two end pieces give exponentially small normalized mass, even on dropping the barriers. For larger $d_n$, use $l=\lfloor c_0 n\rfloor$ with $0<c_0<\min(\lambda/2,\eta/22)$. Up to $l$ the strict record comparisons are automatic. Thereafter the remaining tests, including all barriers, depend just on $(Q_l,T^l z)$ and the fixed parameters. Use §1 on each subinterval of the enclosing interval, with the barriers through $l$. Its discrepancy for $3\,1_{z=2\bmod3}-1$ is $O_A(Rl^{-A}+2^l)$ by the interval estimate and the elementary class count. Partial summation for the decreasing weight $y/z\ll1/R$ proves (1). This step uses the explicit $2^l/H$ error on arbitrary subintervals.

There is a periodic counterpart $V_J(h,k;y)$ obtained by replacing $1/x$ by $1/R_J$, where $R_J=2^J3^{-Q_J}$. Then $V_J$ depends only on $y\bmod 3^J$ and
$$
        |V_J-yU_J|\ll y^{-1}V_J,\qquad
        \sup_{J,h,k,y} V_J<\infty.                              \tag{2}
$$
Indeed at fixed word the inverse launch is integral exactly on one class modulo $3^{Q_J}$, and is positive with the required parities by reversing the word one letter at a time. The first comparison follows from Flux (6). The uniform bound follows by dropping the barriers and using Flux §3. The errors $F_0=V_0,\ F_i=V_i-PV_{i-1}$ satisfy (1) with the factor $y$ removed. This also follows by sending $y$ to infinity on each fixed trit class using (2). The uniform average of $V_J$ over the classes is exactly the fair-word probability of the record, barrier and final distance tests. A word with $j$ ones has mass $3^j/2^J$ on a proportion $3^{-j}$ of those classes.

## 3. Starting one unit from absorption

Write $H(y)$ for the unrestricted limit of Flux, before imposing any $b$ barriers. For every $B>0$ we have
$$
 U_J(1,k;y)\ll_B {1+k\over y(1+J)^{3/2}}
              (1+k/\sqrt{1+J})^{-B}.                            \tag{3}
$$
For $J\to\infty$, $J\equiv k-1\bmod2$, uniformly on $\delta\le k/\sqrt J\le M$ for fixed $0<\delta<M<\infty$,
$$
 yU_J(1,k;y)= yH(y)\,{4k\over J^{3/2}}\varphi(k/\sqrt J)
                                         +o_{\delta,M}(1/J),     \tag{4}
$$
with $\varphi$ the standard normal density. The error is uniform in $y$.

In fact the exact expansion is
$$
    U_J(1,k;y)=\sum_{i=0}^J\sum_{v\ge1}P^{J-i}(1,v)E_i(v,k;y).
$$
By reflection $P^N(1,v)$ at compatible parity is
$$
      {2v\over N+v+1}\ 2^{-N}\binom{N}{(N+v-1)/2}.
$$
It vanishes otherwise. In the range $i\le J/2$ use the Gaussian bound, $|k-v|\le i$ and (1) with all polynomial weights. For $i>J/2$ the errors alone give any inverse power and nonzero terms have $k\le J+1$. This proves (3). For (4) truncate to fixed $i$ first, with uniform control of the tail after multiplying by $Jy$. The displayed probability is $4kJ^{-3/2}\varphi(k/\sqrt J)+o(1/J)$ there by Stirling. For each fixed $i$ and large $k$, the barriers throughout those $i$ steps are void at all contributing $v$. As $v$ varies, $j=(i+v-k)/2$ runs once through $0,\ldots,i$. Thus
$$
 \sum_v E_i(v,k;y)=H_i(y)-H_{i-1}(y)
$$
where $H_i$ sums unrestricted grade weights on the strict record at date $i$, and $H_{-1}=0$. Both predecessor choices in $P$ sum over all their grades. The telescoping sum gives $H(y)$ on removing the truncation. This proves (4).

[bands]: https://github.com/GettysburgResearch/collatz/blob/115c956643a5cb21435eee5f069cd200be97cdb9/research/complexity-20261220/strike/BANDS.md
[flux]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/FLUX.md
