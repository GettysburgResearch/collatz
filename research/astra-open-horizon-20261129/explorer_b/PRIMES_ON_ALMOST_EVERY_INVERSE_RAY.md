# Prime states on almost every ordinary Collatz inverse ray

Let \(T\) be the positive shortcut and \(U\) its restriction from one odd state to the next. Write \(d(v)\) for the ordinary natural density of starts eventually visiting the odd unit \(v\), where unit means prime to three. At a fixed **nonperiodic** positive odd unit \(a\), let \(Q_a\) be the natural inverse-ray law. Its cylinder reaching an ordinary vertex \(v\) has mass \(d(v)/d(a)\). Denote the ray states by \(X_0=a,X_1,\ldots\), with \(U(X_{j+1})=X_j\). Write \(P_{h,a}\) for the canonical inverse law. These are probability measures on genuine paths through positive ordinary integers. [Weaver 12, §§8–10.1](https://rstation.ai/problems/collatz/papers/12) · [Ordinary inverse-shell law, df768cc7](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md)

**Written theorem.** At each fixed nonperiodic positive odd unit \(a\), almost surely under \(Q_a\) and under \(P_{h,a}\),
\[
 \limsup_{N\to\infty}
 \frac{\#\{j\le N:X_j\ \mathrm{prime},\ X_j\equiv b\bmod l\}}{\log N}
 \ \ge\frac{c_0}{\phi(l)}                                                    \tag{1}
\]
simultaneously for all fixed \(l\ge1\) and reduced classes \(b\bmod l\). Here \(c_0>0\) is any absolute constant valid in the uniform floor \(d(v)\ge c_0/v\) on positive odd units. The same conclusion holds for the canonical law from a periodic positive odd unit. In particular an individual sampled path visits infinitely many distinct primes. The normalization in (1) is logarithmic in **path depth**. A limit or a matching upper bound for the unweighted count is not asserted.

For each fixed \(M,K\), the set of positive integers that eventually enter \([1,M]\) but visit fewer than \(K\) distinct primes of the prescribed class before their first entry has natural density zero. In particular the set of all integers whose entire forward trajectory visits at least \(K\) distinct such primes has natural density one. This last statement is for every fixed \(K\) separately. Under full ordinary convergence every individual forward trajectory would have only finitely many distinct prime states.

The prime marginal input for all primes is Paper 233 under ordinary RH. The reduced-class variant uses Dirichlet GRH. Both hypotheses have **external** independent kernel receipts at the shorter formalization commit \(\mathtt{72fead102f663d5c7a407964a13dc0cf9d977207}\), without a local rebuild here. The reciprocal-target density floor, the physical and canonical ray laws, the typical ray growth, and the sparse exceptional-target theorem retain their cited written/source-qualified status. The pair sieve and its average do not require RH. Earlier prime-predecessor and cluster estimates furnish many different high starting points. They do not by themselves give recurrence along a sampled ordinary path. [MIT shorter-proof verification](https://math.mit.edu/~drew/shortgrh/) · [Paper 233, (1)](https://rstation.ai/problems/collatz/papers/233) · [Freelan 209](https://rstation.ai/problems/collatz/papers/209) · [Wren's reciprocal floor](https://rstation.ai/problems/collatz/papers/10/v3)

## Pair primality at a physical shortcut date

Suppose \(Y\le p<2Y\), \(1\le t\le0.51\log_2Y\), and keep only pairs with \(p\) and \(T^t p\) prime and \(T^t p>Y^{1/2}\). Uniformly in this range,
\[
       \#\{p\text{ satisfying these conditions}\}\ \ll\frac{Y}{(\log Y)^2}.       \tag{2}
\]
For an odd residue \(r\bmod2^t\) its first \(t\) parities form a word \(w\) starting with one, with grade \(j\ge1\). Put \(b_w=T^t r\), taking the least nonnegative representative of \(r\). The two original forms in the high integer \(m\) are
\[
 L_1(m)=2^t m+r,\qquad L_2(m)=3^j m+b_w,\qquad
 B_w=2^t b_w-3^j r=\sum_{\epsilon_i=1}2^i3^{\#\{i'>i:\epsilon_{i'}=1\}}.       \tag{3}
\]
They are primitive. In fact \(r\) is odd and after the first odd departure every later state is nonzero modulo 3. Also \(0<B_w<3^t\). At each \(\ell\ge5\) the pair excludes two classes unless \(\ell\mid B_w\), when it excludes just one. At 2 and 3 it excludes one each. The interval in \(m\) has length \(D=Y/2^t\ge Y^{0.49}\).

The elementary upper-bound sieve on this interval is uniform in the coefficients:
\[
 \#\{m:L_1,L_2\text{ both prime and }>Y^{1/2}\}
       \ll\frac{D}{(\log Y)^2}\,\mathfrak S(B_w),\qquad
 \mathfrak S(B)=\prod_{\ell\mid B,\ \ell\ge5}\left(1+\frac1{\ell-2}\right).       \tag{4}
\]
To see the uniformity, at squarefree modulus \(d\) the divisible count is \(D\nu(d)/d+O(\nu(d))\), with \(\nu\) the multiplicative root count and \(\nu(d)\le2^{\omega(d)}\). Use an upper-bound sieve of fixed dimension two, level \(D^{1/2}\) and a sufficiently small fixed power \(z=D^\eta\). Its dimension bound follows from \(\nu(\ell)\le2\) and the two small local factors just given. The total remainder is \(O(D^{1/2}(\log D)^{C})\), by the ordinary divisor sum, absorbing fixed divisor powers in the sieve remainder. The product of the local main factors is \(O(\mathfrak S(B_w)/(\log D)^2)\) by Mertens. Every retained prime exceeds \(z\). This verifies (4) with an absolute constant as \(D\ge Y^{0.49}\). [Ford, *Sieve methods*, proof of Theorem 3.5 and upper-bound sieve](https://ford126.web.illinois.edu/sieve2023.pdf)

To average (4), regard the bits of \(w\) as fair independent bits via the exact parity-residue bijection. For every \(d\) coprime to 6,
\[
                 \Pr(d\mid B_w)\ll d^{-1}+(t+1)^{-1/2}.                        \tag{5}
\]
Pair disjoint consecutive bits of \(w\), leaving at most one bit unpaired. Condition on each pair's number of ones and on the unpaired bit. Given a mixed pair, the independent orientations \(10\) and \(01\) contribute two alternatives to \(B_w\) differing by \(2^i3^s\), where \(i\) is the lower position and \(s\) the number of ones strictly beyond the pair. This is a unit modulo \(d\) and is fixed by the conditioning. Earlier bits' coefficients depend on the **total** grade of the pair and hence stay fixed in the swap. Thus \(B_w\) is conditionally a translate of a sum of independent binary variables with unit coefficients \(c_1,\ldots,c_h\). Fourier inversion and Hölder give, for \(h\ge1\),
\[
 \sup_x\Pr(B_w=x\bmod d\mid\text{pair totals})
 \le \frac1d\sum_{u\bmod d}\prod_i|\cos(\pi c_i u/d)|
 \le \frac1d\sum_{u\bmod d}|\cos(\pi u/d)|^h
 \ll \frac1d+\frac1{\sqrt h}.
\]
The last sum follows by comparison with \(\exp(-c h\|u/d\|^2)\). The number of mixed pairs is binomial with parameters \(\lfloor t/2\rfloor,1/2\). A binomial tail bound outside \(h\ge c t\), with small \(t\) absorbed, gives (5). This calculation uses the full unconditioned word law. Restriction to the first bit one costs a factor of at most two in nonnegative estimates.

Put \(z_0=\max(5,t^2)\). On nonzero \(B_w<3^t\), factors at \(\ell>z_0\) cost a bounded product, since the number of such prime divisors is at most \(t\log3/\log z_0\). Expand the product at \(5\le\ell\le z_0\) into squarefree divisor tests. The \(1/d\) term of (5) costs at most \(\prod_{\ell\ge5}(1+1/(\ell(\ell-2)))<\infty\). The other term costs
\[
 (t+1)^{-1/2}\prod_{5\le\ell\le z_0}(1+1/(\ell-2))
           \ll (t+1)^{-1/2}\log(2z_0).
\]
It follows that \(\mathbb E[1_{\{w_0=1\}}\mathfrak S(B_w)]\ll1\), where only nonzero intercepts are evaluated. Summing (4) over the odd residues yields (2). Counting only the first visit to a target, or restricting either prime to a reduced class, preserves this upper bound.

## A square-integrable count on true inverse paths

Fix \(\delta=1/50000\), \(\gamma=1+\delta\), and \(I_H=[H,H^\gamma)\). In each dyadic octave \([V,2V)\) remove the exceptional targets of FS-016. There are \(O(V^{1-1/20000})\) of these integers, and for every retained \(q\) every positive \(x\le V^{1+1/10000}\) that visits \(q\) does so first by shortcut date \(\lfloor(\log_2 V)/2\rfloor\). The exceptions concern the **target**, simultaneously over all such sources and arbitrary later behavior. Denote the remaining primes of \(I_H\), optionally restricted to the fixed class \(b\bmod l\), by \(\mathcal G_H\). Removing exceptional primes costs \(o(1)\) in reciprocal sum over \(I_H\). [Pinned FS-016 proof, b1515a40](https://github.com/GettysburgResearch/collatz/blob/b1515a40078e41c3be2862eaf53b62f1b42dff2e/research/fixed-floor-shells/QUANTITATIVE_PRESSURE.md)

At a fixed nonperiodic \(a\) set
\[
       Z_H=\sum_{p\in\mathcal G_H}\frac{1_{\{p\text{ occurs on this path}\}}}{p\,d(p)}.
\]
The summands are each at most \(1/c_0\). For a fixed cylinder \(C_u\) ending at \(u\), and \(H\) above the finitely many states from \(u\) to \(a\),
\[
   \mathbb E_{Q_a}[Z_H1_{C_u}]
     =\frac1{d(a)}\sum_{\substack{p\in\mathcal G_H\\p\text{ reaches }u}}\frac1p
     \ \longrightarrow\ \frac{\log\gamma}{\phi(l)}\,Q_a(C_u).                 \tag{6}
\]
Indeed each selected prime is beyond \(u\) on the path when both visits occur, and its full cylinder weighs \(d(p)/d(a)\). For unrestricted primes Paper 233, (1) at multiplier one, gives fixed-target relative prime density \(d(u)\). For a fixed reduced class the relative density among all primes is \(d(u)/\phi(l)\). Here are details of that variant. In the argument of Paper 233 average the weight \(\vartheta(p)1_{p=b\bmod l}\) over shifts \(1\le e\le H_0\), \(H_0=(\log Y)^8\). Brun–Titchmarsh on the exceptional binary classes at raw date \(\lfloor(\log_2Y)/4\rfloor\) bounds the shift replacement by \(o_l(1)\) after normalization, since dropping the class test only increases this error. The mean absolute deviation of the normalized window from \(1/\phi(l)\) is \(o_l(1)\). For instance the smooth log-coordinate explicit-formula estimate for the fixed unit class in [the cluster proof](BOUNDED_PRIME_GRANDPARENTS.md) gives \(O_l(\log^2 Y/\sqrt{H_0})\) for proportional windows of ratio \(\exp(H_0/Y)\). The same shift replacement for those windows uses at most \(4H_0\) shifts and bounded normalized cell kernels, as in that proof. Multiplying by the bounded fixed-cone indicator gives the stated prime octave mean, then prime counts by division by \(\log Y\). The ordinary integer octave mean tends to \(d(u)\). Partial summation of the resulting counting asymptotic gives (6), including on the full growing multiplicative band.

We claim \(\sup_{H\ge H_0}\mathbb E_{Q_a} Z_H^2\ll1/d(a)\), with an absolute implied constant after fixing \(\gamma\). For the diagonal use the reciprocal floor and \(\mathbb E Z_H\ll1/d(a)\) by the ordinary prime reciprocal sum. For a distinct pair on a simple inverse path, orient it so \(p\) reaches \(q\). Its probability is either \(d(p)/d(a)\) or zero, giving the upper contribution
\[
           \frac1{d(a)\,p q d(q)}\le\frac1{c_0 d(a)\,p}.                       \tag{7}
\]
For \(p\in[Y,2Y)\), \(q\in[V,2V)\) in our band, \(Y,V\in[H/2,H^\gamma]\). Eventually \(p\le V^{1+1/10000}\). Since \(q\) is regular, its first hit from \(p\) is at some \(1\le t\le0.51\log_2Y\), and \(q>Y^{1/2}\). Count **all** such \(p,t\) with \(T^t p\) prime by (2), without summing a separate bound over the octave of \(q\). The reciprocal-\(p\) cost per octave of \(p\) is \(O(1/\log Y)\), after summing the \(O(\log Y)\) dates. There are \(O(\log H)\) octaves. This proves the second moment bound using (7).

It follows by density of finite linear combinations of cylinder indicators in \(L^2(Q_a)\) that \(Z_H\) converges **weakly in \(L^2(Q_a)\)** to the constant \(\log\gamma/\phi(l)\). Equivalently (6) holds when \(C_u\) is replaced by any fixed measurable path event. Countably branching cylinders cause no problem since their finite linear spans are dense. This conclusion makes no assumption of independence between successive height bands. It is the second moment, beyond the individual prime marginal, that permits selection by an event on the whole infinite path. A related bounded-observable cylinder extension appears in Weaver 12, Lemma 8.

Take \(H_i=\exp(\gamma^i)\). The disjoint bands are adjacent and the averages \(k^{-1}\sum_{i=1}^k Z_{H_i}\) have the same weak limit and a uniform second moment. Their pointwise limsup is at least \(\log\gamma/\phi(l)\) almost surely. Otherwise test the weak limit on a positive-measure event with a strict fixed deficit. For completeness, cap the averages at \(B\). Their uniform \(L^2\) bound makes the \(L^1\) truncation error \(O_a(B^{-1})\); reverse Fatou for the capped variables then contradicts the deficit as \(B\to\infty\). As \(k\log\gamma\sim\log\log H_{k+1}\), the weighted count through unbounded physical cutoffs has limsup at least \(1/\phi(l)\) after division by \(\log\log H\). Removing the weights gives the factor \(c_0\). All prime states up to \(H\) occur by the last-exit time \(t(H)=\max\{j:X_j\le H\}\), which is asymptotic to \((\log H)/\log(4/3)\) almost surely by the fixed-root inverse-shell law. Hence \(\log t(H)\sim\log\log H\), proving (1). The countable intersection over fixed residue classes is permitted.

The bounded equivalence of \(Q_a\) and \(P_{h,a}\) on a nonperiodic root transfers this almost-sure conclusion. On a periodic canonical root, a lap of cycle-parent choices has probability strictly below one. Almost surely the path leaves the cycle after finitely many steps and thereafter has the law of its nonperiodic unit exit. The countably many exits and a finite initial prefix preserve (1).

## The forward consequence and the prime cut

For a fixed nonperiodic target \(a\) and fixed \(K\), choose a finite union of cylinders ending in ordinary ancestors whose displayed segments to \(a\) already exhibit \(K\) distinct primes of the requested class. By almost-sure recurrence their union can have \(Q_a\)-mass arbitrarily close to one. Refine or discard nested cylinders to make the family disjoint. Their ordinary predecessor densities sum to \(d(a)\) times the union mass. Every source visiting one of those vertices sees the same primes by its first hit at \(a\), since an earlier hit of \(a\) would make \(a\) periodic. Allow \(K+1\) when excluding the endpoint. Consequently the density of the exceptional subset of the \(a\)-cone is zero.

For a periodic target, partition off the nonperiodic unit odd parents entering its finite cycle. Their cones are disjoint. Up to a zero-density set consisting of the cycle's own even towers and the even towers of its direct ternary-nonunit odd parents, they exhaust its basin. Indeed those direct nonunits are geometrically spaced in each parent exponent progression and have no odd predecessors, costing \(O_a((1+\log R)^2)\) integers through \(R\). The disjoint unit-cone densities sum to the full basin density. To justify the infinite union, Weaver 12, Theorem 17, bounds the finite-octave mass of any finite union of unit cones by an absolute constant times its true density, with **no target-height restriction**. On each finite source octave only a finite subcollection is needed to cover all of its sampled tail members. The remaining tail densities tend to zero by disjointness. This gives the assertion for odd inputs and then for all inputs by their initial powers of two. The finite-cone argument now applies at each nonperiodic parent, before entering the cycle.

If a source first enters \([1,M]\) at \(s\), remove its even powers and, if its odd part is divisible by three, follow one more odd transition. It reaches an odd unit \(a\le2M+1\) within a bounded number of additional shortcut steps depending only on \(M\). Its first hit of that \(a\) occurs no later than this. Thus fewer than \(K\) primes before entry implies at most \(K+O_M(1)\) before its first hit of one of finitely many unit targets. The preceding density-zero result proves the fixed-floor conclusion. The natural upper density of never entering \([1,M]\) tends to zero as \(M\to\infty\), by the ordinary almost-boundedness theorem. This proves the all-source statement. [Wren, uniform fixed-barrier natural-density bound](https://rstation.ai/problems/collatz/papers/55)

There is also an exact countable partition at a nonperiodic \(a\). Select the first **strictly outward** prime in the requested reduced class on each path. The vertices that can be selected form an antichain, and its actual densities satisfy
\[
       \sum_{p\ {\rm in\ this\ first\ prime\ cut}}d(p)=d(a).
\]
This is the probability-one hitting assertion and countable additivity of the path law. Applying it successively at the selected prime vertices gives the genuine prime-to-prime passage chain in each fixed unit tree.

The conclusions concern the inverse law from each **fixed ordinary root** and the natural-density forward population. A single continuing forward escape trunk need not have the inverse law of any of its vertices. In particular no prime visit on every possible escaping forward orbit, or descent through 1, follows.

The [Std Lean kernel](PrimeRaySwap.lean) proves grade addition, the exact prefix amplification of an intercept difference, and the \(2^i3^s\) swap identity for every prefix and suffix. The [finite checker](check_prime_ray.py) verifies 8,190 affine forms, 10,923 physical two-bit swaps, 20,475 local prime-root counts and the thinned pair-weight identity on empirical ordinary paths through three fixed targets. The infinite-ray theorem, prime theorem, sieve and limit passages are written mathematics. [Local replay receipt](../../../reports/astra-open-horizon-20261129/explorer_b/prime-ray-replay.txt)
