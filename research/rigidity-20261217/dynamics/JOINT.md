# Joint frequencies of any fixed number of reduced clocks

**PROPOSED written theorem.** Let \(T_c\) be the shortcut of [Triple](TRIPLE.md), with c a fixed positive odd integer. On a primitive positive cycle of length M with H odd departures put
\[
                    Q=\frac M{\gcd(M,H)} .
\]
A reduced clock means a full prime power dividing Q, thus \(p^{v_p(Q)}\) for a prime p of Q. The Fourier rank r is the number of nonzero complex Fourier coefficients of the actual heights \(x_t\).

For every fixed positive k, for all sufficiently long primitive cycles, **any k distinct reduced clocks occur jointly in the order of some nonzero Fourier mode**. More precisely there are constants \(\eta_k>0\), independent of c, with the following property. If
\[
     \Delta=\log_3(2^M/3^H)<\eta_k,                              \tag{1}
\]
then for each such k-tuple the total Fourier energy on orders divisible by all k clocks is at least \(\eta_k\) times the full energy.

Consequently for each \(A>0\),
\[
             \boxed{\quad r>(\log M)^A\quad}                     \tag{2}
\]
for all sufficiently long primitive cycles. The clock statement is elementary. For (2) we use the classical finite irrationality measure for the ratio of the two real logarithms. In particular no unproved exponent-two approximation bound is needed. The threshold in M here is ineffective. We make no assertion that such cycles exist.

This gives a different extension of the [pair theorem](https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/CYCLE.md) than Triple. For every fixed number of primes we obtain a conclusion at **all powers retained in Q**, for large M. In Triple the conclusion concerns the possibly larger powers in M under its specified hypotheses and has no size cutoff. If \(\gcd(M,H)=1\) and \(\omega(M)\le k\), the present result applied for \(1,\dots,k\) yields a primitive Fourier mode at large M.

## 1. An elementary phase selection

There is a positive constant \(b_k\) with the following property. Given any distinct primes \(p_1,\ldots,p_k\), one may choose integers \(1\le a_i<p_i\) so that, with \(\theta_v=\sum_i v_i a_i/p_i\) for \(v\in\{0,1\}^k\), one has
\[
 \left|\sum_v (-1)^{|v|}3^{n_v+\theta_v+\epsilon_v}\right|
           \ge b_k\max_v 3^{n_v+\theta_v+\epsilon_v}
 \qquad (n_v\in\mathbb Z,\quad |\epsilon_v|\le b_k).            \tag{3}
\]
The choices of exponents and errors are otherwise completely independent.

If false, take counterexamples for \(b_k=1/j\), with \(j\to\infty\). On a subsequence each prime is constant or tends to infinity. Choose fixed distinct primes \(l_i\), equal to the constant primes at those positions and fresh at the other positions. Along the sequence choose the \(a_i\) so that \(a_i/p_i\to 1/l_i\), possible by rounding at each diverging prime and taking \(a_i=1\) at each fixed one. Take the violating exponents and errors for these particular choices. Subtract \(\max_v n_v\) from all exponents. Each integer exponent can now be taken constant or tending to minus infinity on a subsequence, and at least one is constant zero. The maximum in (3) stays bounded.

The putative failure gives a vanishing sum in the limit, with at least one surviving term. Put \(D=\prod_i l_i\). The \(2^k\) residues of \(\sum_i v_i D/l_i\) modulo D are all distinct by reduction modulo each \(l_i\). Hence the limiting sum is a nonempty rational linear combination with nonzero coefficients of distinct powers of \(3^{1/D}\) of exponents \(0,\ldots,D-1\). This is impossible by Eisenstein at three for \(T^D-3\). The argument proves uniformity even when some or all of the original primes diverge. It does not assert a uniform constant as k varies.

## 2. From phases to Fourier energy

Take distinct primes \(p_i\mid Q\) and set \(b_i=v_{p_i}(H)<v_{p_i}(M)\). For \(a_i\) in §1 choose \(1\le j_i<p_i\) satisfying
\[
             -j_i(H/p_i^{b_i})\equiv a_i\pmod {p_i},\qquad
                      h_i=j_i M/p_i^{b_i+1}.
\]
In particular \(-Hh_i/M\equiv a_i/p_i\bmod 1\).
For every date t and any nonnegative integer h the trajectory gives
\[
 \log_3(x_{t+h}/x_t)
    =\sum_{t\le s<t+h}u_s-\frac{Hh}M+E_{t,h},
       \qquad |E_{t,h}|\le\Delta,\qquad u_s=x_s\bmod2 .          \tag{4}
\]
In fact the local corrections \(u_s\log_3(1+c/(3x_s))\) are nonnegative, of sum \(\Delta\) over a whole lap. Their sum on any interval differs from \(h\Delta/M\) by at most \(\Delta\), by removing full laps. This gives (4), including for a sum of shifts longer than M.

Take \(\Delta\le b_k\). Substitute \(h=\sum_i v_i h_i\) into (4). Up to integer shifts the exponents have just the form in (3). Thus at **every t**
\[
                 \left|\prod_{i=1}^k(1-S^{h_i})x_t\right|
                           \ge b_k \max_v x_{t+\sum_i v_i h_i}
                           \ge b_k x_t ,                         \tag{5}
\]
where the product denotes the composition of differences on the height word. On a character of order D dividing M, \(1-S^{h_i}\) vanishes exactly when \(v_{p_i}(D)<v_{p_i}(M)-b_i=v_{p_i}(Q)\). Indeed \(h_i\) contains all powers of other primes in M and has order \(v_{p_i}(M)-b_i-1\) at \(p_i\). All multipliers have magnitude at most two. Squaring (5), summing over t and applying Parseval proves the energy assertion with \(\eta_k=\min(b_k,b_k^2/4^k)\).

## 3. The size of the error

For fixed c, the minimum s on a primitive cycle goes to infinity as M does. Distinct cycles are disjoint, so there are only finitely many meeting any fixed bounded interval. Moreover \(\sum_t 1/x_t\ll_c s^{-\epsilon}\) for an absolute \(\epsilon>0\). Here is an elementary proof, in the form of the shortcut count used in [Forest §4](https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/orbit/FOREST.md).

For states in \([Y,2Y)\), use \(m=\lfloor\log_2 Y\rfloor\) steps. Each binary parity word fixes its source residue modulo \(2^m\), by the difference argument of Triple §2. The words with at least \(3m/5\) odd steps account for \(O(2^{m H_2(3/5)})\) states by the binary entropy bound, since a residue has at most two representatives in the interval. All others have distinct final states at most \(3^{3m/5}(4+c)\), by the affine formula and injectivity on the cycle. Both \(H_2(3/5)\) and \((3/5)\log_2 3\) are below one. The result follows by dyadic summation. Thus (4) has \(\Delta\le (c/(3\ln3))\sum_t1/x_t=o(1)\).

## 4. Counting orders

Write \(H/M=h/Q\) in lowest terms. The [Baker–Wüstholz theorem](https://doi.org/10.1515/crll.1993.442.19) for the fixed algebraic numbers 2 and 3 gives
\[
        0<Q\ln2-h\ln3\gg Q^{-B}
\]
for some absolute B. Indeed \(0<h<Q\) since (4) gives \(H/M<\log_3 2\), and the form is nonzero by unique factorization. By (1) for any fixed k,
\[
              1\gg\Delta\gg M Q^{-1-B},
                    \quad\text{so}\quad Q\gg M^{1/(B+1)} .       \tag{6}
\]

Fix k and take sufficiently large M for jointness at every size up to k. Write the full powers of Q as \(q_1\ge\dots\ge q_l\). Let \(m=\min(k,l)\). An order D divisible by \(q_1\cdots q_m\) occurs, and rationality of the word gives nonzero coefficients at all \(\varphi(D)\) primitive characters of order D. Hence
\[
               r\ge 2^{-m}\prod_{i\le m}q_i\ge 2^{-m} Q^{m/l}.
\]
If \(l< k\) this is already a constant times Q. Otherwise \(l!\le Q\) gives \(l\le 2\log Q/\log\log Q\) for large Q by summing the logarithms. We obtain \(r\ge 2^{-k}(\log Q)^{k/2}\). Using (6) and taking \(k>2A\) proves (2).

Only the conclusion in terms of M uses (6). The superpolynomial lower bound in \(\log Q\) follows without linear forms in logarithms, since \(H/M\to\log_3 2\) irrational ensures \(Q\to\infty\).
