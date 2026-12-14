# Polynomial stopping time from a summable local difference

**Proposed elementary theorem.** Let $S(x)$ be the ordinary odd map on positive odd $x$. Require a positive function $H$ on odd $x>1$ to satisfy
$$
            H(Sx)\le\frac{3}{2^a}H(x),\qquad a=v_2(3x+1),             \tag{1}
$$
on all edges with $x,Sx>1$. For any fixed positive integer $m$ put
$$
       g_m(x)=\big(\log H(x)-\log H(x+2m)\big)_+ .
$$
Only the **downward** jumps enter. Here $\ell^p$ means the ordinary sum of $p$th powers is finite, without weights.

The following statements are equivalent for each fixed $m$.

* Every positive orbit reaches 1 and the number of odd steps to 1 is $O(x^\gamma)$ for some fixed $\gamma$.
* There exists an $H$ satisfying (1) with $g_m\in\ell^p$ for some finite $p>1$.

In fact, for each $p>1$ the second condition with that particular $p$ is equivalent to $G\in\ell^p$ for the maximal incoming cost $G$ in [CRITERION](CRITERION.md). Such a $p$ gives stopping time $o(x^p)$. This also controls the number of shortcut steps since the total of the odd valuations up to first arrival is $O(\log x+\text{number of odd steps})$ by the affine equations. At $p=1$ the local summability condition is impossible, even if (1) is imposed only at valuations 1 and 2.

This differs from the pointwise condition in CRITERION, which detects a polynomial bound on peak height. Summability allows the jump sizes to decay arbitrarily slowly along sparse subsequences. We also give a weaker sufficient condition below. The argument provides no unconditional construction of $H$ with the required properties.

## Why averaging is useful

As in [HEIGHT](HEIGHT.md), put
$$
 F(u)=\log H(2u-1),\qquad D(u)=F(u)-\log u,\qquad
 A=3/2,\quad B=4/3 .
$$
Use $\mathcal A(u)=Au$ for even $u$ and $\mathcal B(u)=1+B^{-1}(u-1)$ for $u\equiv1\bmod4$. In addition to these ordinary moves we allow artificial subtractions of $m$. Each such subtraction costs at most $g(z)=g_m(2z-1)$ in the upper bound on the change of $F$, where $z$ is the resulting integer.

We will spread these charges over many places by taking independent random choices in two increasing sequences. Every sample path in the construction is checked by ordinary arithmetic. No randomness hypothesis about Collatz trajectories is involved.

Write $m=2^e3^f q$ with $(q,6)=1$. For now the initial points satisfy
$$
                  w\equiv0\bmod 2^e,\qquad v\equiv1\bmod3^f.         \tag{2}
$$
Numbers here and below are sufficiently large in terms of $m$. Start $P_0=w$, $Q_0=v$ and define
$$
 \begin{split}
   P_{i+1}&=A(P_i-r_i m-8m\eta_i),\\
   Q_{i+1}&=1+B(Q_i+s_i m+12m\zeta_i-1).
 \end{split}                                                        \tag{3}
$$
Here $r_i\in\{0,1\}$ makes $P_i-r_i m$ divisible by $2^{e+1}$. Similarly $s_i\in\{0,1,2\}$ makes $Q_i+s_i m$ one modulo $3^{f+1}$. The sequences stay in their respective classes in (2). The variables $\eta_i,\zeta_i$ are independent fair bits at dates $i=0,6,12,\ldots$ and zero elsewhere. Each $P$ step is at most nine subtractions and then $\mathcal A$. Each $Q$ step read **backwards** is $\mathcal B$ and at most fourteen subtractions. Uniformly in length,
$$
           P_i=A^i(w+O_m(1)),\qquad Q_i=B^i(v+O_m(1)).              \tag{4}
$$

### Concentration and column sums

Denote either sequence by $Z_i$, its initial integer by $t$, and the corresponding multiplier by $c=A$ or $B$. For every interval $I$ of length $S\ge1$,
$$
          \Pr_t(Z_i\in I)\ll_m (S/c^i)^{\delta_c},
            \qquad \delta_c=\frac{\log2}{6\log c}.                  \tag{5}
$$
Indeed if two choices first differ at date $j<i$, the immediate distance is $12m$ or $16m$. Divide all later distances by the intervening nominal growth. For the first sequence the total possible cancellation from the $r$ terms is at most $3m$ and from later bits at most $12m/(A^6-1)$. For the second, the corresponding bounds are $8m$ and $16m/(B^6-1)$. In both cases a gap of at least $4m$ remains. Thus the final distance is at least $4m c^{i-j-1}$. Membership in $I$ forces agreement of every bit at dates with this lower bound exceeding $S$, proving (5).

In particular $\Pr_t(Z_i=y)\ll_m2^{-i/6}$. Given $y$, (4) restricts $t$ to $O_m(1)$ integers. Thus the matrix $K_i(t,y)=\Pr_t(Z_i=y)$ has row sums one and column sums $O_m(2^{-i/6})$. For $1\le p<\infty$, Jensen's inequality and summation give
$$
         \left\|t\mapsto\mathbb E_t h(Z_i)\right\|_p
                 \ll_m 2^{-i/(6p)}\|h\|_p .                         \tag{6}
$$

For a sufficiently large fixed $C_m$, let $h(y)=\sum_{|r|\le C_m}g(y+r)$, extending by zero at indices below two. We may increase $C_m$ by any fixed amount in what follows. When $g\in\ell^p$, (6) proves that
$$
      a(w)=\sum_{i\ge0}\mathbb E_w h(P_i),\qquad
      b(v)=\sum_{i\ge0}\mathbb E_v h(Q_i)                             \tag{7}
$$
are in $\ell^p$ on their respective classes in (2).

## Comparing endpoints

We first show
$$
          D(v)-D(w)\le o_m(1)\quad\text{if }1/2\le v/w\le2           \tag{8}
$$
as $w,v\to\infty$ in (2). We give the details for arbitrary $m$ to avoid any implicit change of the progression on which the difference is controlled.

Modulo $q$, the two affine maps are permutations. Their positive words act transitively. In fact $\mathcal A\mathcal B$ and $\mathcal B\mathcal A$ have the same slope and their constants differ by $1/8$, a unit. Composing with an inverse gives a translation by this unit, and inverses are positive powers on a finite set. Choose a bounded word $U$ taking $w$ to $v$ modulo $q$ (empty for $q=1$), with nominal multiplier $\kappa$. Choose $L$ so that both maps raised to $L$ act trivially modulo $q$.

Use $n$ moves $\mathcal A$, then $U$, then $l$ moves $\mathcal B$, with $n,l$ large multiples of $L$. Make the first $n-e$ moves by the random rule for $P$ in (3). For the remaining moves prescribe residues modulo $2^e$ backwards from $v$ using $2y/3$ and $(4y-1)/3$, exactly as in HEIGHT. The first prescribed residue at $P_{n-e}$ is zero because $e$ ascent moves remain. Before each remaining move subtract the least nonnegative multiple of $m$ giving the required next residue, which takes at most three subtractions. Indeed one needs the inverse residue at precision $2^{e+1}$ for $\mathcal A$ or $2^{e+2}$ for $\mathcal B$, and $m/2^e$ is odd. The endpoint $v'$ agrees with $v$ modulo $2^e$, also modulo $3^f$ by the final $l$ moves and modulo $q$ by the choice of $U$.

At date $j$ in the final descent the value $Y_j$ satisfies
$$
              Y_j=B^{-j}\kappa A^e P_{n-e}+O_m(1).                 \tag{9}
$$
The error is bounded because $U$ and $e$ are bounded and descent contracts. Thus $v'=R(w+O_m(1))+O_m(1)$ with $R=\kappa A^n B^{-l}$. Choose
$$
                 \frac{v+C}{w}<R<\frac{v+C+1}{w}
$$
for a sufficiently large fixed $C$ depending on $m$. This is possible with arbitrarily large $n,l$ by irrationality of $\log A/\log B$. The ratio is bounded, so the errors are absorbed and $v\le v'\le v+O_m(1)$. All intermediate values are at least $c_m w$ for some $c_m>0$, by (4), (9) and the bounded middle word. Complete the path by subtractions of $m$ to $v$. The nominal allowances add up to $\log R=\log(v/w)+O_m(1/w)$.

The expected cost of the artificial moves in the first part is at most $a(w)=o(1)$. The bounded number of steps in the middle and at the end cost $o(1)$ because $g(y)\to0$. During descent, by (9) a prescribed $Y_j$ forces $P_{n-e}$ into an interval of length $O_m(B^j)$. Hence by (5)
$$
          \sup_y\Pr(Y_j=y)\ll_m B^{-\delta_A(l-j)} .
$$
By Hölder, $\mathbb E h(Y_j)$ is at most the $\ell^p$ norm of $h$ above $c_m w$ times the $1/p$ power of the largest atom. This holds for $p=1$ as well. Summing the geometric bounds gives $o(1)$ uniformly in the lengths. Taking expectation in the comparison of $F(v)$ with $F(w)$ proves (8).

**Unrestricted ratio.** From fixed high $w,v$ take the $P$ and $Q$ sequences to dates $i,j\to\infty$ with $1\le A^iw/(B^jv)<B$, for instance by selecting $j$ for each sufficiently large $i$. By (4) all the resulting endpoint pairs have ratios between $1/2$ and 2. Apply (8) uniformly to them. The expected artificial costs along the two sequences are bounded by (7). The nominal corrections to $D$ are $O_m(1/w+1/v)$ by (4). Letting the dates go to infinity gives
$$
           D(v)-D(w)\le a(w)+b(v)+O_m(1/w+1/v)                      \tag{10}
$$
for all large $w,v$ in (2).

## Consequences

**The endpoint $p=1$ is impossible.** If $g\in\ell^1$, choose fixed large $k,l$ and use all positive integers $u$ with $2^{k+e}\mid u$ and $u\equiv1\bmod 3^{l+f}$. With
$$
                    v=1+B^l(u-1),\qquad w=A^ku
$$
the actual path from $v$ to $w$ in HEIGHT gives $D(v)-D(w)\ge1/(2u)$. Take $k,l$ large enough that the error term in (10) costs at most $1/(4u)$. Then $a(w)+b(v)\ge1/(4u)$ on a full arithmetic progression in $u$. This contradicts (7) since each endpoint map is injective and the harmonic sum diverges.

**From $p>1$ to a common limit.** On the intersection of the two classes (2), compare in both directions in (10). There is a finite common limit $d$ there since $a,b$ tend to zero. Sending either endpoint along that intersection to infinity gives
$$
     D(w)\ge d-a(w)-O_m(1/w),\qquad
     D(v)\le d+b(v)+O_m(1/v).
$$
For $m=1$ this already proves $D-d\in\ell^p$. For general $m$ we now use the other ordinary moves in (1).

* The lower bound transfers to every large input $u$ with an $\ell^p$ error. It suffices to reach a multiple of $2^e$ after boundedly many subtractions of $m$ and a bounded ordinary word. For $e=0$ there is nothing to do. For each class of $u\bmod 2^e$, take a fixed positive odd representative $x_0$ of $2u-1\bmod2^{e+1}$. Follow its odd trajectory until the total valuation $t$ is at least $e$. Replacing $x_0$ by $x_0+2^{t+1}k$ preserves these valuations and shifts the final odd value by $2\cdot3^s k$, where $s$ is the number of moves. Thus some choice of $k\bmod 2^e$ makes the final odd value $-1\bmod 2^{e+1}$. This prescribes a starting class in $u$ coordinates modulo $2^{t+e}$ refining the original one. Boundedly many subtractions of $m$ reach that class. The final point is comparable to $u$, and each final point arises from boundedly many $u$ since there are only finitely many affine maps of positive slope involved. The change in $D$ from the ordinary part is bounded above by $O_m(1/u)$ by (1), and the subtractions cost a sum of finitely many translates of $g$. Pulling back $a$ by these maps therefore gives the claimed $\ell^p$ lower error.
* The upper bound transfers to all inputs $u$ with $x=2u-1$ prime to three. Choose $a\ge1$ bounded in terms of $m$ with $2^a x\equiv4\bmod3^{f+1}$. Such a choice exists since two generates the unit group. Indeed its order is two modulo three and triples at each lift by $v_3(4^{3^j}-1)=j+1$, obtained by cubing. Then $(2^a x-1)/3$ is an odd predecessor whose $u$ coordinate is one modulo $3^f$. Apply the upper bound there and use (1). Again the maps have bounded multiplicity.

Since $\log(2u-1)-\log u=\log 2+O(1/u)$, after scaling $H$ by a constant we have proved
$$
         \log(H(x)/x)\in\ell^p\qquad (x>1,\ (x,6)=1).              \tag{11}
$$
No upper bound on values at multiples of three is needed.

**The incoming cost.** Recall that $G(y)$ is the supremum of $\sum_{i<n}\log(1+1/(3x_i))$ over all finite odd paths $x_0,\ldots,x_n=y$ avoiding 1. The argument of (2) in CRITERION applies unchanged to (11). Each unit $x$ has arbitrarily high odd predecessors prime to three by choosing $2^a x\equiv4\bmod9$. Thus $\log(H(x)/x)\le0$ on the units, by (1) and the limit in (11). The first image of any odd starting point is a unit. Charging the first term of the sum to the second when there are two or more terms gives
$$
            G(y)\le3|\log(H(y)/y)|+2/(3y)
$$
on units. On odd multiples of three $G=0$. This proves $G\in\ell^p$.

Conversely if $G\in\ell^p$, take $H(x)=x\exp(-G(x))$. Appending one move gives (1), and $g_m(x)\le G(x+2m)$ for every $m$. This proves the fixed-exponent equivalence.

**Stopping time.** Finite $G$ rules out cycles disjoint from 1, and $G\to0$ rules out escape as in CRITERION. Before first arrival, every subsequent odd state $y$ on the orbit from $x$ has $G(y)\ge\log(1+1/(3x))\gg1/x$. The number of such $y$ is $o(x^p)$ by $\ell^p$ summability, seen by removing a fixed finite set and using the tail norm. All these states are distinct.

Conversely assume convergence with odd stopping time $O(x^\gamma)$. At most $O(U^{\gamma+1})$ distinct odd endpoints can then arise before 1 from starts at most $U$. For all other endpoints $y$, every incoming path avoids all states at most $U$ and therefore $G(y)\ll U^{-\rho}$ for the absolute $\rho>0$ in the reciprocal estimate in CRITERION. Taking $U$ through powers of two proves $G\in\ell^p$ whenever $p>(\gamma+1)/\rho$. This completes the equivalence.
## A weaker sufficient condition

Assume $g_m$ tends to zero, and list its values in nonincreasing order $g_m^*(j)$, padding finite lists with zeroes. The condition
$$
                        \sum_{j\ge1} \frac{g_m^*(j)}j<\infty        \tag{12}
$$
still suffices for ordinary convergence. Indeed any probability law with largest atom $O(c^{-i})$ for a fixed $c>1$ gives expected cost, for any one translate of $g$, at most
$$
         O(c^{-i/2})g_m^*(1)+g_m^*(\lfloor c^{i/2}\rfloor).
$$
Separate the largest $\lfloor c^{i/2}\rfloor$ values from the rest. These bounds sum over $i$ by grouping (12) into geometric ranges. Thus the expected charges along each of the two sequences tend to zero as the initial points grow, by summable domination and pointwise convergence. The same argument applies to the final descent in (9) with index $l-j$. This proves (8) and (10) with $a,b$ tending to zero. The rest of the proof gives (11) with convergence to zero in place of summability. Consequently every orbit reaches 1.

For instance, if convergence holds with stopping time at most $\exp(O(x^\nu))$ for some $0<\nu<\rho$, the last counting argument instead gives $G^*(j)\ll(\log j)^{-\rho/\nu}$ for $j\ge2$, which supplies (12). This does not assume that such a bound is known.
## Replay

Run [summable.py](summable.py) in this directory with ordinary Python. The script checks the separation bound in (5) on 373,888 pairs of bit choices over 23 moduli. It checks every ordinary valuation and the terminal congruence on 1,168 returns, choosing nominal endpoints within a fixed multiple of $m$ of the desired endpoint. It also checks both residue transfers. These are exact finite checks, independent of the asymptotic claims.
