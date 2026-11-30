# Products of bounded-gap consecutive primes reach every prescribed ternary unit

**Source-qualified written theorem.** Fix \(m\ge2\). There are positive constants \(D_m,S_m,c_m,\xi_m\) and a fixed integer \(k=k(m)\) such that for all sufficiently large \(X\) and every \(a\le X^{\xi_m}\) prime to three, at least
\[
                          {c_m X\over a(\log X)^k}                     \tag{1}
\]
distinct clusters of \(m\) consecutive ordinary primes \(p_1<\cdots<p_m\) in \([X,2X]\) have diameter at most \(D_m\) and the following properties. All factors reach the same \(y\) after \(S_m\) shortcuts and two odd departures. **Every** product \(p_ip_j\), including the squares, reaches \(a\). In fact all the products coincide at a certified common raw clock and odd count before their subsequent common hit of \(a\).

There is a stronger statement including the factor trajectories. For \(0\le u,w\le S_m\), put \(P=(T^up_i)(T^wp_j)\), and let \(q_{i,u}\) be the number of odd departures in this factor prefix. In each cluster there are integers \(J,G\) and a common state \(z\gg X^{c'_m}\) such that for all the indicated choices
\[
        T^{J-u-w}(P)=z,\qquad
        Q_{J-u-w}(P)=G-q_{i,u}-q_{j,w}.                               \tag{2}
\]
The common trajectory after \(z\) reaches \(a\), and (after reducing \(\xi_m\)) that visit can be required to be the first entry into \([1,a]\) for every one of these products. In particular \(y^2\) and each \(p_i y\) belong to this same product continuation. The mark of the individual factor \(p_i\), shared with \(y\), need not be identified with the mark of the products by this argument.

This removes the RH hypothesis and reduces the prime separation to a constant in the earlier [PR224 near-equal distinct prime predecessors](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/NEAR_EQUAL_PRIME_PREDECESSORS.md). The quantitative counts are at the stated power of \(\log X\). No positive relative proportion among *all* bounded-gap prime pairs is claimed. The factor-side construction and grandparent cluster itself are prior in Paper 209 and PR224, with unconditional short-interval extraction proved [here by Explorer C](../explorer_c/BOUNDED_PRIME_GRANDPARENTS_WITHOUT_GRH.md). The idea of using the shared leading term on a bounded prime cluster was proposed by the coordinator.

## The common real parameter

Use the fixed admissible forms \(L_i(n)=g n+b_i\), \(1\le i\le k\), from [the grandparent construction, first two sections](../explorer_c/BOUNDED_PRIME_GRANDPARENTS_WITHOUT_GRH.md), choosing the nonnegative CRT representative. They have distinct positive intercepts, \(2^{S+1}\mid g\), and the prescribed factor prefixes all reach one grandchild in \(S=S_m\) steps with two odd departures. The CRT makes every interloper between the extreme forms composite at sufficiently large parameters. At a prescribed prefix time \(u\le S\), the factor state is exactly the affine integer form
\[
       A_{i,u} n+c_{i,u},\quad A_{i,u}=3^{q_{i,u}}2^{-u}g,\qquad
                         c_{i,u}=T^u b_i>0,
\]
since the first \(S\) parities are fixed by the intercept. Take every quadratic \(P(n)=(A_{i,u} n+c_{i,u})(A_{j,w}n+c_{j,w})\), whether those forms are eventually prime or not. There are only finitely many polynomials, all with positive integral coefficients and leading coefficient
\[
                     A_P=3^{q_0}2^{-d}g^2,\qquad
                     q_0=q_{i,u}+q_{j,w},\quad d=u+w.                 \tag{3}
\]

Take \(N=\lceil X/g\rceil\), \(L=\log N\), \(\nu=\log 2-\tfrac12\log3\), \(\beta=1/10\) and fix later \(R\). Put
\[
 t=\lfloor(2-\beta)L/\nu\rfloor,\quad k_*=\lfloor t/2-R\sqrt L\rfloor,
 \quad \alpha_*=3^{k_*}2^{-t},\quad Y=\alpha_*g^2N^2=N^{\beta+o(1)}.
\]
Use full parameter fibres
\[
                I_v=\{n:\ v\le\alpha_*g^2 n^2<v+1\},\qquad
                         Y\le v,\quad v+1\le2Y .
\]
Their real lengths \(M\asymp N/Y=N^{0.9+o(1)}\), and the prime forms in them lie in \([X,2X]\) eventually. On a particular \(P\) use clock \(t_P=t-d\) and baseline grade \(k_P=k_*-q_0\). The leading terms then agree *exactly*:
\[
                 3^{k_P}2^{-t_P}A_P=\alpha_*g^2 .                    \tag{4}
\]
Consequently \(3^{k_P}2^{-t_P}P(n)\in[v,v+1+O(Y/N)]\) throughout the fibre. The positive lower-order coefficients fix the sign at its lower endpoint.

For the prime input there are constants \(c_*,\rho>0\) such that **each fibre** contains at least \(c_*M/L^k\) parameters with \(m\) or more prime forms and all forms free of prime factors \(<N^\rho\). This is the same short-interval Maynard extraction as in C's note. Its proof applies verbatim to length \(N^{0.9+o(1)}\): the parameter level is \(1/12\), and the prime intervals are tiled by length \(\asymp N^{4/5}\), with the truncated endpoint included in the Perelli–Pintz–Salerno progression bound. All margins stay positive. The simultaneous roughness follows from the positive summands of Maynard's (6.2) with excluded-prime parameter one. [Maynard, Theorem 3.1 and proof (6.2)–(6.5)](https://arxiv.org/pdf/1405.2593) · [Perelli, Pintz and Salerno, (2), pp. 529–530](https://www.numdam.org/article/ASNSP_1984_4_11_4_529_0.pdf)

## Rough tuple counts for one prospective binary test

At a fixed stage \(L/5\le s\le t_P\), take \(|h_0-s/2|\le(3R/4)\sqrt L\), \(\alpha=3^{h_0}2^{-s}\). For small enough fixed \(c>0\) and \(h\le c\min(L,t_P-s)\), let \(F\) be any subset of the \(2^h\) classes, of fair rate \(b\). The number of \(N^\rho\)-rough tuple parameters in \(I_v\) for which \(\lfloor\alpha P(n)\rfloor\bmod 2^h\in F\) is
\[
                            \le C_0 bM/L^k+O_B(M/L^B)                 \tag{5}
\]
for each fixed \(B\). The transfer constant is independent of \(R\) and of \(v\); \(N\) may have to exceed an \(R\)-dependent onset. We check both signs of the progression approximation before the sieve.

For every residue class \(n\bmod q\), \(q\le N^{\delta_0}\) with \(\delta_0>0\) fixed sufficiently small, the count is
\[
                       (M/q)(b+O(e^{-\gamma_R\sqrt L}))+O(1).        \tag{6}
\]
Indeed let \(Y'=\alpha A_P N^2\). When \(Y'\ge N^{3/4}\), both \(\alpha A_P\ll N^{-\delta}\) and \(M^2\alpha A_P\gg N^\delta\) for an absolute small \(\delta>0\). In each class substitute \(n=q r+b'\); the second derivative of the quadratic phase is unchanged by the linear and constant terms. The second-derivative estimate and Erdős–Turán calculation in [the prime-square grid proof, §2](PRIME_SQUARE_FIXED_TARGETS.md) give a fixed power saving for the union of any \(2^h\) cells when \(\delta_0,c\) are small. When \(Y'<N^{3/4}\), the continuous image \(\alpha P(I_v)\) has length \(V=(Y'/Y)(1+O(1/N))\). Its inverse Jacobian varies by a relative \(O(1/Y)\). Equations (3)–(4) give
\[
         \log V\ge \nu(t_P-s)+(R\log3/4)\sqrt L-O_S(1).
\]
Deleting incomplete periods costs \(O(2^h/V)\). Counting the class in all the resulting preimage intervals costs \(O(1+V)\) endpoints, hence relative \(O(q/M+qY'/N)\). These give (6).

For an odd squarefree \(q\), divisibility \(q\mid\prod_iL_i(n)\) gives \(\nu(q)\le k^{\omega(q)}\) classes, multiplicatively. For all sufficiently large primes \(\nu(p)=k\), and \(\nu(p)<p\) by admissibility. The forms are odd, so ignoring 2 costs nothing. Use fixed-dimension upper-bound sieve weights \(|\lambda_q^+|\le1\) of level \(D=z^{s_k}\) for \(z=N^\eta\), where \(s_k\) is sufficiently large and \(0<\eta<\rho\) makes \(D\le\min(N^{\delta_0},M^{1/2})\). The upper model sum is \(O((\log z)^{-k})\) by the fundamental lemma. Thus (6) gives (5), since \(\sum_{q\le D}\nu(q)/q\ll_k(1+\log D)^k\) and \(\sum_{q\le D}\nu(q)\ll_k D(1+\log D)^k\). This is the same dimension-\(k\) upper sieve as in [the marked grandparent proof, final section](../explorer_c/BOUNDED_PRIME_GRANDPARENTS_WITHOUT_GRH.md), now applied to these two-sided quadratic progression counts.

At the initial \(s_0=\lfloor L/4\rfloor\) ticks one needs a test on \(P(n)\bmod2^{s_0}\) itself. The fair probability of its pullback under fixed \(P(n)=An^2+Bn+C\), \(A>0\), is at most \(C_P\sqrt b\). To see this write \(4AP(n)+(B^2-4AC)=(2An+B)^2\). The linear form on moduli \(2^\ell\) has multiplicity at most \(2^{v_2(2A)}\) per value for each full period. On the full square modulus \(2^{s_0+v_2(4A)}\), the image target consists of \(b2^{s_0}\) classes. For uniform \(u\) the part with \(v_2(u)\ge j\) has probability \(2^{-j}\); on the rest the number of square roots of one value is at most \(4\cdot 2^j\) if \(2j\le s_0+v_2(4A)\). Choose \(2^j\asymp b^{-1/2}\) with rounding down, using \(b\ge 2^{-s_0}\) when nonzero. Multiplicities for the linear form change the bound by a fixed constant only. This proves the asserted pullback bound. On odd residue classes modulo \(q\), CRT gives the pullback's *exact* fair rate plus relative error \(O(q2^{s_0}/M)\), a negative power of \(N\). Using this actual rate in the same signed sieve proves (5) with \(b\) replaced by \(C_P\sqrt b\) for the initial test. This handles even factor prefixes and possible critical points without excluding any prime tuple class.

## One joint true-clock certificate

In every \(I_v\), outside at most \(c_* M/(2L^k)\) rough parameters, simultaneously for all the fixed products \(P\) one has
\[
 \max_{j\le t_P}|Q_j(P(n))-j/2|\le(R/2)\sqrt L,\qquad
                          E_{t_P}(P(n))\le\exp(C\sqrt L).             \tag{7}
\]
Here \(T^j x=3^{Q_j(x)}2^{-j}x+E_j(x)\). For precision, apply the deterministic group cover of [the square proof, §§3–4](PRIME_SQUARE_FIXED_TARGETS.md) separately to each of these finitely many polynomials at its own clock \(t_P\). At the initial block the maximal Hoeffding rate and the intercept first-moment rate pass through the square-root version of (5). Enlarge the initial thresholds to make the grade loss below any prescribed fixed multiple of \(M/L^k\) and the intercept loss \(o(M/L^k)\). Subsequent blocks have \(h=\lfloor c\min(L,t_P-s)\rfloor\) while \(t_P-s>\sqrt L\). For a base grade \(h_b\) and width \(\lceil\sqrt h\rceil\), all candidate states lie in \(3^e\lfloor3^{h_b}2^{-s}P(n)\rfloor+d'\), \(0\le e\le\lceil\sqrt h\rceil,\ 0\le d'\le e^{3\sqrt h}\), as long as the previous intercept is at most the chosen fixed log power. The subgaussian estimate for the entire binary Haar family and the polynomially small intercept reset failures therefore pass through (5), before selection of an actual grade. The sum of tolerated maximal fluctuations is bounded by \(C_\epsilon(1+\sqrt{\log(2+R)})\sqrt L\). The last \(\sqrt L\) ticks cost \(\sqrt L\) in grade and leave the displayed intercept bound. Choose \(B>k+10\) in (5), enlarging it for the chosen polynomial failure budgets if necessary. The additive errors remain negligible after the polynomially many tests. Choose the fixed total tolerance for each product smaller than \(c_*\) divided by four times the number of products, and then fix \(R\) large to close the grade induction. This gives (7) on at least \(c_*M/(2L^k)\) of the Maynard parameters in every fibre. The constants depend on the fixed tuple.

For these good parameters put \(e=Q_{t_P}(P(n))-k_P\). Equations (4) and (7) place the physical state at \(t_P\) in the rectangle \(3^e v+d'\), where \(0\le e\ll\sqrt L\) and \(0\le d'\le2\cdot3^e+\exp(C\sqrt L)\). All earlier physical states exceed \(N^{\beta+o(1)}\) in the sense of the lower bound \(N^\beta\exp(-O(\sqrt L))\), using the positive intercept and the full prefix grade estimate. Since \(\log Y\sim\beta L\), this is a fixed diffusive rectangle, uniformly in the target.

## Actual coalescence and the subsequent first entry

The [moving-target rectangular supply](../explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md) gives at least \(c_A Y/a\) full fibres in the octave for sufficiently small \(\xi_m\). Its proof selects a positive fraction of \(b=\lfloor\eta_0\log_2Y\rfloor\)-bit prefixes certifying **equal physical state and effective grade** on the whole rectangle, and then places a true first entry at \(a\) after that common state. At most two boundary fibres are lost. If the arm index is \(e\), its \(b\) true steps have odd count \(g_v-e\), where \(g_v\) is the base arm's count. The common state \(z\) is at least \(Y/2^b\). Thus \(J=t+b,\ G=k_*+g_v\) give (2) for every product:
\[
 (t-d)+b=J-d,\qquad Q_{t_P}(P)+(g_v-e)=k_*-q_0+g_v=G-q_0 .
\]
Earlier states are above \(a\) by (7) and the bound \(Y/2^b\) during fusion. C's bounded-intercept terminal word and adapter then give the asserted first entry. Summing the Maynard count over these fibres gives \(\gg N/(aL^k)\) qualifying parameters. Choose, for instance, the first \(m\) prime forms in sorted order at each such parameter. These are consecutive ordinary primes by the interloper CRT. A particular cluster can arise from at most \(k\) parameters since its first prime fixes \(n\) once its form index is given. The same bounded-multiplicity argument with unique factorization gives \(\gg X/(a(\log X)^k)\) distinct squarefree semiprimes from adjacent members. This proves (1). Choosing the all-arm supply for a fixed positive-lower-density mark instead gives \(\gg_f X/(\log X)^k\) clusters with that mark on all product states, allowing any binary mark invariant above a fixed boundary.

For \(m=2\), this supplies a fixed \(D\) for which convergence of **every product of two consecutive primes at distance at most \(D\)** is equivalent to full Collatz. Indeed a nonconvergent integer has a positive odd ternary unit \(a\) in its future, and every product hitting it is nonconvergent. Even \(o(X/(\log X)^k)\) nonconvergent such products with both factors in \([X,2X]\) along an unbounded sequence of octaves would suffice. The theorem does not show this rate for the exceptions. The proof is written and source-qualified, without a local Lean verification of its analytic inputs.
