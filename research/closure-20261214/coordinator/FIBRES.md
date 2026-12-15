# How much of an infinite word stays independent at an exact real endpoint?

**Proposed written theorem with research inputs.** At **each specified positive integer**, one can couple an infinite conditioned affine word with a fair word so that specified block observations agree from some date on, with every moment of the last discrepancy finite. The exact entropy threshold is $\frac12\log_2 3$ bits per input bit. Above it the observation laws are mutually singular even after removing any finite prefix. As one consequence, any periodic selection of less than this fraction of the bits can be observed forever on the independent tail. The result concerns conditioning on the real coordinate only. A simultaneous ternary condition can impose the actual ordinary trajectory.

**Scope relative to [PR 238, REMOTE_CLOCKS](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/REMOTE_CLOCKS.md).** That note already gives both thresholds, including the equality case, and the eventual coupling for marks which determine the count and have a same-mark pair with adjacent numerators. It also covers the natural precursor law. The extension here removes **both restrictions on the mark**. For example the subset of positions to observe can be periodic with no two adjacent positions hidden. The real-side version also treats shrinking intervals uniformly. The restricted-mark proof and the threshold phenomenon should be credited to that earlier note.

We use the real stationary density of [PR 229, DENSITY][d], and the random-clock pressure estimate from [PR 232, REAL_PRESSURE][p] with its inputs. The comparison on shrinking intervals develops the count argument in [PR 238, REAL_COUNTS §§1–3][c]. The single-count estimate there is extended to a general class of marks in REMOTE_CLOCKS. Here the test can see an arbitrary function of each block in the entire infinite tail, including the positions of individual bits. A residue refinement removes a restriction on which observations are allowed. The endpoint laws are those of [PR 229, Symbolic63Singular §1][s].

[d]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[p]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/recovered/REAL_PRESSURE.md
[t]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/recovered/REAL_TILT.md
[c]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/REAL_COUNTS.md
[s]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Singular.md

## 1. The threshold

Use independent fair letters $e_i\in\{0,1\}$ from the outside in. Each map is $F_e(z)=(3^e z+e)/2$. Write
$$
 F_{e_1}\cdots F_{e_n}(z)=(C_w+3^{q(w)}z)/2^n,\qquad
 C_w=\sum_{j=1}^{q(w)}3^{j-1}2^{n-s_j},
$$
where $s_j$ are the one positions and the leftmost map acts last. Let R be the limiting real series from zero, f its left-continuous stationary density, extended by zero on the nonpositive axis. We use $f(z)\asymp(1+z)^{-2}$ on $z>0$ and continuity at all positive integers and all nondyadic arguments. For an integer $x\ge1$ put
$$
 \mathbb P_x(w)=
        \frac{3^{-q(w)}}{f(x)}
            f\big((2^n x-C_w)/3^{q(w)}\big).                       \tag{1}
$$
This defines a probability on infinite words by the density equation. It is the limit on cylinders conditional on $x<R<x+h$ as $h\downarrow0$. The arguments in (1) have odd denominator and are never zero, since $C_w=0$ or $v_2(C_w)<n$. In particular a pointwise version has been specified.

Use binary logs throughout and $\gamma=\log_2 3$. Fix any length L and any function $\psi$ from L-bit strings to a finite set. Record its value on successive disjoint blocks. Write $a$ for the law of one observation under fair bits and $H(a)$ for its entropy. Use $\mathcal O_{\ge n}$ for the list of observations on all blocks starting strictly after bit n. Then:

* If $H(a)<L\gamma/2$, for every fixed $B>0$,
$$
 \sup_{x\in\mathbb Z_{>0}}\,
 f(x)\left\|{\cal L}_{\mathbb P_x}(\mathcal O_{\ge n})
               -a^{\otimes\mathbb N}\right\|_{\rm TV}
                           \ll_{\psi,B}(1+n)^{-B}.                 \tag{2}
$$
  In fact the same bound holds replacing $\mathbb P_x$ by the conditional law on $x<R<x+h$ and $f(x)$ by the probability of this interval divided by h, uniformly in $0<h\le1$.
* If $H(a)>L\gamma/2$, the two laws in (2) are mutually singular for every x and n. For deterministic functions of a fair finite block equality is impossible. Indeed, denoting nonempty cell sizes by $m_i$, equality would give
$$
             2^{L2^L}=3^{L2^{L-1}}\prod_i m_i^{m_i}.
$$

The statement uses no condition that the observation reveal the count. At any fixed x below the threshold, there is **one coupling** with an independent-block reference tape of law $a^{\otimes\mathbb N}$ such that the last mismatch has finite moments of all orders. Here independent refers to the blocks of the reference tape among themselves. The two tapes are coupled, of course. Both can be lifted to whole bit sequences with the stated marginal laws by conditional sampling.

For instance one may retain *any* prescribed 79 out of every 100 bits. One can also retain the total count on each consecutive pair of bits, since $3/2<\gamma$. Thus there is a coupling to fair bits in which
$$
            \sup_{n\ge0}|Q_n-Q_n^{\rm fair}|
$$
has finite moments of all orders, where $Q_n=\sum_{i=1}^n e_i$. This gives the full invariance principle and the iterated logarithm law at every x by those results for fair bits. It does not produce the same coupling simultaneously for all possible observations.

## 2. A refinement allowing arbitrary block observations

Assume the strict lower entropy case. We first establish a translation estimate on the entire observation sequence. Write $g_\omega$ for the real density conditional on the observations $\omega$ under the original fair law. We will show existence almost surely and
$$
     \sup_{|v|\le2^{-m}}\mathbb E_\omega
           \|g_\omega(\cdot+v)-g_\omega\|_1
                          \ll_{\psi,B}(1+m)^{-B}                   \tag{3}
$$
for every B. We give the reduction to the pressure input since the digit lists after observing $\psi$ need not have two adjacent digits.

Take a superblock of $K$ original blocks, length $l=KL$. In addition to the K observations reveal the **total** q on this superblock. Conditional on these data the digit $C_w$ is uniform in a list distinct modulo $2^l$. To see this at fixed q, read the lowest binary position of the sum, which identifies the last one. Remove the corresponding term with its known coefficient and repeat. The average log list size is at least
$$
                     l-KH(a)-\log(l+1).
$$
Choose one fixed $K_0$ for which this bound is positive. Some cell contains two different digits $d,d'$ and we fix $\Delta=|d-d'|>0$. For arbitrarily large $K\ge K_0$ we retain a pair with this **same** difference. Prepend $K-K_0$ zero blocks in the outer positions. Their count is zero, so the digit of the resulting longer word is unchanged.

Refine the superblock data once more by $C_w\bmod\Delta$. For each refined cell of residue r replace every digit d by
$$
                            (d-r)/\Delta .
$$
These new integer lists are still distinct modulo $2^l$, since a coincidence there would imply an old coincidence by multiplication. At least one list contains adjacent digits. The expected log list size exceeds $l(1-\gamma/2)$ for sufficiently large K, as the further cost is at most $\log\Delta$. Fix this K. The iid refined symbols now satisfy the hypotheses of [REAL_PRESSURE][p]:

* $M=2^l$, $Q=3^q$ with $q\in[0,l]$ nonconstant, mean $l/2$ and positive mean log drift $l(1-\gamma/2)$,
* finite integer lists distinct modulo M with mean log size strictly above that drift,
* on the adjacent-digit cell a squared mask of modulus one forces $(N+u)/Q$ to be integral and thus $u=0$ for $|u|\le1/2$.

Conditionally on the entire refined symbol path the old real variable equals $\Delta$ times the new one plus a **known translation**, by expanding the affine series. Both series converge almost surely by the positive drift and bounded digits.

For clarity, the band argument of [REAL_TILT §2][t], specifically (3) there, applies to these lists without change. At real frequency $\xi\in[e^j,e^{j+1}]$ stop on the first passage of the log drift past $\ln \xi$ and reverse the preceding symbol string. The mask product bounds the conditional squared Fourier transform, and its frequency length per rounded word is at most one. With natural logs in this calculation, (2) of [REAL_PRESSURE][p] gives for the resulting conditional measure $\mu$ and some $q_0\ge2$,
$$
        \mathbb E\left(\int_{e^j\le|\xi|<e^{j+1}}
                       |\widehat\mu(\xi)|^2d\xi\right)^{1/q_0}
                                     \ll_B(1+j)^{-B}.
$$
This yields almost sure square-integrable densities. For a smooth Fourier cutoff at $e^j$ equal to one near zero, the difference between consecutive smoothings has bounded $L^1$ norm and $L^2$ norm controlled by these bands. Interpolation at exponent $q_0/(q_0-1)$ and summation give expected $L^{q_0/(q_0-1)}$ smoothing error smaller than every power of $1/j$. On a real interval of radius $j^D$ use Hölder. Outside use the unconditional $O(1/u)$ tail probability past u and rapid decay of the kernel, since the new nonnegative series is at most the old series divided by $\Delta$. Thus the expected $L^1$ error has the same arbitrary power savings, choosing D as needed. Translating the smoothing at $j=\lfloor m(\ln2)/2\rfloor$ costs $O(2^{-m}e^j)$ in $L^1$. Undo the affine change and average over the additional observations by convexity, proving (3).

One can include an observed incomplete initial block of bounded length, even revealing all its bits. Conditional on these bits one only translates and scales by one of finitely many constants before using (3) on the remaining blocks.

## 3. Taking a joint trace at the integer

Put $\mathcal O=\mathcal O_{\ge0}$, and for $0<h\le1$ form the finite measure
$$
                 M_h(E)=h^{-1}\Pr(\mathcal O\in E,\ x<R<x+h).
$$
The claim is that for $2^{-i-1}\le h\le2^{-i}$,
$$
                \|M_h-M_{2^{-i}}\|_{\rm TV}
                      \ll_{\psi,B}(1+i)^{-B}.                     \tag{4}
$$
This is the key point for an infinite list. An estimate separately for each specified word would be inadequate.

Expose the first i bits w, with $q=q(w)$ and $u_w=2^i x-C_w$. The residual real interval for the larger test is
$$
                  I_w=[u_w/3^q,(u_w+1)/3^q].
$$
At fixed q these intervals are disjoint up to endpoints. The other test uses the initial fraction $b=2^i h\in[1/2,1]$ of each. The weight $2^{-i}$ of w cancels the normalization for the larger test. Only $u_w>0$ can contribute. Expose also the residual observation path, including the full suffix of any split initial block. Its law is independent of w. The output path is a deterministic function of this residual observation and w. Taking total variation after this map costs at most the sum over w of the expected absolute discrepancy
$$
            \left|b^{-1}\int_{I_w^{(b)}}g_\omega
                             -\int_{I_w}g_\omega\right|.
$$
Here $I_w^{(b)}$ is the initial fraction, and we use the incomplete-block version of (3). For $q\ge\sqrt i/2$, sum first at fixed q. On an interval I of length $d=3^{-q}$ the discrepancy is at most
$$
                  \frac{2}{d}\int_I\int_I
                              |g_\omega(s)-g_\omega(t)|\,ds\,dt .
$$
By disjointness the sum is bounded in expectation by four times the supremum in (3) for translations through d. Thus these counts together give arbitrary power decay in i.

For smaller q use the binary argument of [REAL_COUNTS §2][c]. The number $C_w$ has at most $q^2$ binary ones, by subadditivity and the powers of three in its sum. If $0<u_w<2^{\lfloor i/2\rfloor}$ then $2^i x-u_w$ has at least $i-\lfloor i/2\rfloor$ ones, impossible. The intervals with positive $u_w$ are therefore beyond $2^{\lfloor i/2\rfloor}3^{-\sqrt i/2}$. The unconditional real tail estimate bounds their total cost exponentially at each q. This proves (4).

Telescoping gives TV convergence to $f(x){\cal L}_{\mathbb P_x}(\mathcal O)$, since the cylinder limit is known from (1). To get (2), for large n replace h by $h'=\max(h,2^{-\lfloor\sqrt n\rfloor})$, including the exact limit at $h=0$. The change is smaller than every inverse power of n by (4). Now replace R by its prefix $R_n$ from zero. The half moment satisfies
$$
 \mathbb E|R-R_n|^{1/2}
       =\left(\frac{1+\sqrt3}{2\sqrt2}\right)^n\mathbb E R^{1/2}.
$$
The indicator changes with exponentially small probability, by Markov at a sufficiently slowly decaying exponential threshold and bounded density near both interval ends. This remains true after division by $h'$. The prefix test is independent of every observed block beginning after bit n. This proves (2).

For the coupling, given two measures on label paths start by matching their common part. On the remainders, successively match the maximum common part after dropping the next coordinate. Each such match can be lifted by conditional sampling of the dropped coordinates on the two sides. At every stage the preceding matches already agree on the current tail, so the remaining mass equals the TV distance of the **original** tail laws (TV convention $\sup_E|P(E)-Q(E)|$ for probabilities). The remainder tends to zero. Summing the matched couplings gives one probability coupling with the asserted moment bounds.

## 4. Why the other side is singular

We record a pathwise information identity at a specified integer. On $\mathbb P_x$-almost every bit path,
$$
    -\log\mathbb P_x(e_1\ldots e_m)=\gamma Q_m+O_x(\log(2+m))
                                     \quad\text{eventually}.        \tag{5}
$$
At fixed q the positive arguments in (1) are distinct points of the $3^{-q}$ mesh. Therefore the probability that the argument exceeds Y is $O_x((m+1)/Y)$ by the quadratic density envelope, summing over all q. Take $Y=m^4$, use Borel–Cantelli and apply both density bounds in (1). The count obeys $Q_m/m\to1/2$ by the already proved pair-count case. Hence the information rate on the entire bit path is $\gamma/2$.

For $H(a)>L\gamma/2$, take $c$ strictly between $\gamma/2$ and $H(a)/L$. At word length $m=jL$ at most $2^{cm}$ words have $\mathbb P_x$-mass at least $2^{-cm}$. Their observations, even with a fixed number of initial blocks deleted, occupy a set of at most that cardinality. The conditioned path eventually belongs to these lists almost surely by (5). Under the product observation law the information per input bit tends almost surely to $H(a)/L$ by the law of large numbers. Restricting to strings with information at least $c'm$ for some $c<c'<H(a)/L$, the list probabilities are summable. This proves mutual singularity.

For retaining individual positions the upper argument allows any deterministic set of sites, including aperiodic sets. For example if the number through m is at least
$$
             (\gamma/2)m-o(\sqrt{m\log\log m})
$$
eventually, the law on those retained bits is singular to fair bits. Indeed (5) and the lower iterated-logarithm excursions of the coupled count force, infinitely often, a saving of at least $m^{1/3}$ bits compared with the number retained. The lists of such words have summable fair probabilities even after deleting any fixed prefix.

This threshold describes a **real conditioning**. On an exact ordinary route one also imposes congruences on the affine numerators. Those can identify the input word despite the independence of large projections here.
