# The exact pair for consecutive numerators on a power-of-three grid

**Proposed written theorem.** This is the rational counterpart of [PR 230, PAIR][P]. In that result arbitrary integer translations of smooth progressions are forgotten once real contraction has erased the spacing. Here the denominator itself is large. We instead have to erase the *ternary* separation of the fractional parts. The resulting thresholds are complementary. See [REAL_BLOCK](REAL_BLOCK.md) for the consequence at a prescribed real endpoint.

Dependencies are [PR 230, FLOW §§1,3,4][F] including its merger inputs, the rational $S$-adic Subspace Theorem in the form of FLOW §2, and [PR 222, mixed affine families][M]. For related grid methods compare [HEIGHTS][H] on growing integral powers and [SPARSE][S] for denominators prime to six. We supply the change to FLOW's arithmetic argument and the pair comparison. All logarithms are binary unless marked otherwise.

[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md
[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[M]: https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md#sparse-family-estimate
[H]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/HEIGHTS.md
[S]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/grid/SPARSE.md

## 1. Result

On rationals with odd denominator the shortcut is $T(x)=(3^b x+b)/2$ with $b=x\bmod2$. Write $Q_j$ for the sum of the first j parities and
$C_j=(Q_j,T^j)$ for the entire pair, keeping the exact rational endpoint.

Let $q\to\infty$, $V\ge 2^{\epsilon q}$ for fixed $\epsilon>0$, and B be any integer. Let z be uniform on $[B,B+V)$ and $z_*$ uniform on $[B,B+3^q)$, both on integers. Suppose $V\le 3^q 2^{o(q)}$. Then for every fixed $\delta>0$,
$$
 d_{\rm TV}\big(\mathcal L(C_j(z/3^q)),\mathcal L(C_j(z_*/3^q))\big)
  \longrightarrow
  \begin{cases}
   0& j\ge 2(q-\log_3 V)+\delta q,\\
   1& 0\le j\le 2(q-\log_3 V)-\delta q .
  \end{cases}                                                       \tag{1}
$$
Either interval can also be translated independently by up to $3^q 2^{o(q)}$ numerator units. In particular if $0< z/3^q\le 2^{o(q)}$, one can compare with the fixed reference $1\le z_*\le3^q$. There is no restriction on j above the threshold, including after the trajectory could have reached an ordinary integer. No rate at the threshold is asserted.

## 2. The normal law on each short row

First let $x=v/3^q+c$, v uniform on V consecutive integers with $V\ge 2^{\epsilon q}$, and c an arbitrary rational of odd denominator. For every fixed $t_*<2$, the finite-dimensional laws of
$$
     (Q_{\lfloor tq\rfloor}(x)-\lfloor tq\rfloor/2)/\sqrt q,\qquad
                            0\le t\le t_*,
$$
converge to Brownian motion of variance rate $1/4$. With probability tending to one
$$
       0\le T^i x-3^{Q_i(x)}2^{-i}x\le q^D\qquad(0\le i\le t_* q)         \tag{2}
$$
for a fixed D. These facts hold for arbitrary translations and moving cuts with fixed distinct limiting times.

Lift x modulo $2^{3q}$ to a positive integer progression $x'=Lv+c'$ with L the positive residue of $3^{-q}$ and $c'$ sufficiently large congruent to c. All relevant grades and affine intercepts agree exactly, since the intercept depends only on the parities. We run FLOW with scale q in place of its log length. What is needed in place of FLOW (3) is the following. Fix finitely many strictly separated intervals
$$
        0<s_1<t_1<\dots<s_m<t_m\le t_*,
       \qquad\sum(t_i-s_i)\le\lambda
$$
where $\gamma=\log 3$ and $0<100\lambda<\min(\epsilon,1-t_*/2)$. Set
$a_i=\lfloor s_i q\rfloor,\ h_i=\lfloor t_i q\rfloor-a_i$,
$g_i=a_i/2+O(\sqrt q)$ integral and $D_i=O(\sqrt q)$ nonnegative integral. Then for $X_i=3^{g_i}2^{-a_i}x'$ the entire array
$$
              \left(\lfloor X_i\rfloor\bmod2^{h_i},
                       \lfloor3^{D_i}\{X_i\}\rfloor\right)_i            \tag{3}
$$
is within $o(1)$ in TV of product uniform.

Choose $\xi>0$ with $m\xi<\lambda$ and twice $\xi$ smaller than the initial time and each positive gap. For every nonzero integer vector with $|b_i|\le 2^{h_i+\xi q}$ we claim
$$
             \Big\|\sum b_i L3^{g_i}2^{-a_i-h_i}\Big\|_{\mathbb R/\mathbb Z}
                            \ge 2^{-\epsilon q/2}.                    \tag{4}
$$
Keep only nonzero terms, pass to fixed support, put $N=\max(a_i+h_i)$ on it and let U be the centered residue of $L\sum Y_i\bmod2^N$, where
$$
                  Y_i=2^{N-a_i-h_i}3^{g_i} b_i.
$$
The valuations at two of the $Y_i$ are separated by linear gaps, lying in $[N-a_i-h_i,N-a_i+\xi q]$, with the least below N. Thus $U\ne0$ and $3^q U\equiv\sum Y_i\bmod 2^N$.

For a violation of (4) apply the Subspace Theorem to $(3^q U,(Y_i)_i)$. Use coordinate forms at infinity and three, and at two replace the first form by the first coordinate minus the sum of the others. The product of all local absolute values is at most
$$
          |U|\,2^{-N}\prod |b_i|
                 \le 2^{(-\epsilon/2+2\lambda+o(1))q}.
$$
The heights are at most exponential in q. Passage to primitive vectors cannot increase this product by the product formula. Hence along infinitely many violations there would be a fixed nonzero integral linear relation. Bounded primitive heights are included by adding finitely many lines.

No relation among just the $Y_i$ is possible by separation at two. If the first coordinate occurs, some nonempty subsum $W=\sum d_iY_i$ with fixed nonzero coefficients is divisible by $3^q$. **Apply the theorem again**, on just these coordinates, with the coordinate forms at infinity and two and replacing one coordinate at three by W. The product is bounded by
$$
             3^{-q+g_i}\prod |b_\ell|\le
             2^{[-\gamma(1-t_*/2)+2\lambda+o(1)]q},
$$
where i is the replaced coordinate. In the one-dimensional case the product is at least one. Otherwise this forces a fixed relation among the $Y_\ell$, already excluded. This second application avoids assuming that the valuations at three are separated when the short intervals are almost touching.

For (3), convolve the torus law of $(X_i/2^{h_i})_i$ with product Fejér kernels of orders $\lfloor2^{h_i+\xi q}\rfloor$. The geometric sum and (4) bound each nonconstant Fourier coefficient by $O(2^{-\epsilon q/2})$ and there are at most $2^{(2\lambda+o(1))q}$ terms. The smoothed density tends uniformly to one. Each displacement exceeds $2^{-h_i-\xi q/2}$ with probability $O(2^{-\xi q/2})$. The probability of lying that near a cell boundary under the smoothed law is $O(3^{D_i}2^{-\xi q/2})$. This proves (3).

For clarity, FLOW uses this input as follows. The time-zero tape on a short initial interval is uniform up to $O(2^{\lambda q}/V)$ by odd spacing. On each later short interval (3) supplies exactly the common binary base and fractional cut for all prospective initial grades within $O(\sqrt q)$ and all polynomial offsets. Thus the residual and order comparisons of FLOW §3 apply on the lifted progression with q as scale, including the one-arm time-zero bound. They only inspect these finite cells. The inward deletions and composition in FLOW §4 give independent limiting maps on disjoint pieces of total length at most $\lambda$. The low-degree argument of FLOW §1 then gives independence across a fixed partition with no total-length restriction. Tracking the genuine grade and propagating the polynomial residual over that fixed partition proves the asserted normal law and (2). Neither the map comparisons nor the low-degree step uses a bound on the lifted starting size. This is where the cited proof, beyond its one-dimensional normal marginals, enters.

## 3. The common base on the smaller ternary grid

Pass to a subsequence with $\log_3 V/q\to v\in(0,1]$. For the late comparison choose $0<\beta<\min(v/2,\delta/8)$, $s=2(1-v+\beta)$, $n=\lfloor sq\rfloor$. Both populations have a common normal limit for $Z=(Q_n-n/2)/\sqrt q$ by §2, and $j-n$ is bounded below by a positive multiple of q.

Fix a bounded grade bin $I=[u,u+\eta)$ with $0<\eta<1$. Put
$$
       k=\lceil n/2+u\sqrt q\rceil,\quad
       D=3^{q-k},\qquad b(z)=[2^{-n} z]_D / D,
$$
where the bracket is the least nonnegative residue. Each population induces the same uniform base law on $\{0,1/D,\dots,(D-1)/D\}$ up to $o(1)$ in TV since $D=3^{(v-\beta+o(1))q}$.

For every moving bounded test $|H|\le1$, in each population
$$
       \mathbb E[H(b(z))\mathbf1_{Z\in I}]
        =p_I\mathbb E_{\rm grid} H(b)+o(1),\qquad
        p_I=\Pr(N(0,s/4)\in I).                                     \tag{5}
$$
Indeed, conditional on the base the start is $v'/3^k+c$ with $v'$ uniform over at least $3^{(\beta+o(1))q}$ consecutive integers and c of odd denominator. Back off to $\lfloor(s-\sigma)q\rfloor$ for fixed $0<\sigma<s$. This date divided by k has limit strictly below two. Section 2 thus proves the conditional normal law at the shorter date uniformly in b, with variance $(s-\sigma)/4$ in the original normalization. Without conditioning, the centered grade change over the deleted interval has normal limit with variance $\sigma/4$. Remove an arbitrarily small neighborhood of each bin boundary and let $\sigma\downarrow0$ to get (5).

On the bin and (2), putting $e=Q_n-k$, we have
$$
       C_n(z/3^q)=(k+e,\,3^e b(z)+c'),\qquad
            0\le e\le\eta\sqrt q+1,\quad c'\in\mathbb Z .
$$
In fact $2^n(T^n(z/3^q)-3^e b(z))$ is an integer by the choice of b. The difference has odd denominator, so is already integral. For the common real center $a=3^k 2^{-n}B/3^q$, all allowed offsets obey
$$
                    |c'-3^e a|\le q^{D_1}+2\cdot3^e
$$
for a fixed $D_1$. The variation of $z/3^q$ from $B/3^q$ is $2^{o(q)}$ and the real slope $3^k 2^{-n}=2^{-(1-\gamma/2)n+O(\sqrt q)}$ is exponentially small. This estimate accommodates both translated intervals.

Choose $h=\lfloor c_0q\rfloor$ with $0<c_0<\min(\delta/4,\gamma(v-\beta)/2)$. By [the mixed-family estimate][M] with center a, for all but $O(\eta)+o(1)$ of the uniform bases **all** arms displayed above, including $(k,b+\lfloor a\rfloor)$, agree in endpoint and effective grade after h further steps. Indeed the logarithm of the number of arms and the logarithm of the largest centered offset are $O(1+\log q+\eta\sqrt q)$, and the full fusion event uses only h binary digits. The uniform grid is within $O(2^h/D)$ of binary uniform on those digits by invertibility of D modulo $2^h$. The estimate applies also to signed arms.

By (5) bad bases in the bin cost $O(\eta)p_I+o(1)$. On good bases every bounded pair test at date j is computed by continuing just the reference arm, a function of the base alone. Apply (5) again. Summing over finitely many bins in a bounded range, then sending $\eta$ to zero and the range to infinity proves the first part of (1).

## 4. Early separation

In the early range the full reference population satisfies $Q_j=j/2+o_{\Pr}(q)$ by §2, or trivially if $j=o(q)$. For given pair $(g,y)$ with $g\le j/2+\delta q/4$ every contributing z has the same residue modulo $3^{q-g}$ by $2^j y=3^g z/3^q+\text{integer}$. There are at most V possible pairs for the short population. Their combined reference probability is at most
$$
                 o(1)+V 3^{-q+j/2+\delta q/4}=o(1).
$$
This proves the second part and completes (1). The argument does not require the starts to have exact denominator $3^q$.

The arithmetic identities used here and the application to real fibres are tested in [rational_pair_check.py](rational_pair_check.py).

