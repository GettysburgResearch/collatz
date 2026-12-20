# A single fixed bit and one count at one date

**PROPOSED, source-qualified. Collatz remains open.** Compare the **same two ordinary inputs** at one deterministic date. A quartic polynomial in their two shortfalls gives a sharp upper bound. Its limiting deficit measures the density of exceptions with relative error below $1/1600$. An eighth-degree version reduces that error to below one part in four billion. The estimates concern limiting coefficients, with no effective convergence rate in the octave size.

The [conditional law](KERNEL.md) extends [PR 250's fixed-bit theorem][ord] and [PR 251's angular-column method][col] to the absolute positions of the two counts. Its [quantitative transfer](TRANSFER.md) controls moments under a conditioning event of order $1/\sqrt n$. We use the additional two-color estimate in Kernel for the main polynomial test. A [second comparison](#4-a-bound-without-pair-color-mixing) needs only the single-color conclusions. The dependencies, including the proposed ordinary angular path and renewal estimates, need review.

[Moving bits](MOVING.md) extends the polynomial test to **every** bit sequence $a=o(n/\log n)$, to low XOR masks and small translations, and to independent redraws of any sublinear number of low bits. This second proof uses a [moment bound for each prescribed low word](ROWS.md) and a smooth-progression comparison.

[Redraw](REDRAW.md) finds the first nonzero error from hiding $b\to\infty$, $b=o(n)$ low bits, including the distribution of uncertain prefixes. [Masks](MASKS.md) proves a sharp lower bound over all b hidden positions among the lowest $Cb$ bits. Reducing the leading squared error by a fixed fraction on the contiguous block costs order $b\sqrt{b/n}$ expected bit queries with unrestricted computation.

## 1. An integer inequality

Use $T(2v)=v,\ T(2v+1)=3v+2$ and let $Q_k$ count the odd departures in k steps. For each integer $x\in[2^n,2^{n+1})$, toggle one **fixed** bit a from the low end to get $x'$. One may just take bit zero. Put
$$
 \mu=1-(\log_2 3)/2,\qquad k=\lfloor n/\mu\rfloor,\qquad
 d=(k-2Q_k(x))_+,\quad e=(k-2Q_k(x'))_+ .
$$
In every sum below keep precisely the pairs with $Q_k(x)\ne Q_k(x')$. Either orientation convention works. Put
$$
       L_n=4\sum de\,[2(d^2+e^2)+5de],\qquad
       B_n=5k\sum(d^2+e^2).
$$
The denominator is eventually positive. If p is the density reaching 1 then
$$
 \boxed{\displaystyle p\ \le\ \lim_n\frac{L_n}{B_n}\
                  \le\ p+\frac{1-p}{1600}\ \le\ 1 .}             \tag{1}
$$
By [Spectrum §§1–2](../response/SPECTRUM.md), $p>0$ and every individual counterexample would give $p<1$. Thus **a subsequential lower bound $L_n\ge (1-o(1))B_n$ would settle convergence** under these inputs. We prove the upper bound. The lower bound at 1 remains open. The filter on different counts is essential to this derivation. Counting all pairs would include a much larger population of equal records.

The integer test can go either way on small octaves. With bit zero it has $L_n>B_n$ at $n=14$ and $L_n<B_n$ at $n=15$. A single finite sign in either direction therefore has no such implication.

## 2. Why the count filter works

Let $X$ be uniform in the octave. Write $j=k-\lfloor n^{2/3}\rfloor$ and $\sigma$ for the first date of equality of state **and** odd count. On $\{\sigma\le j\}$ the two k-counts are identical. By [Kernel (1)–(3)](KERNEL.md), $\Pr(\sigma>j)\sim \lambda A_a/\sqrt n$ with $0<\lambda A_a<\infty$. Conditional on $\sigma>j$, the two normalized shortfalls $(d,e)/\sqrt k$, in order of increasing signed earlier count, tend to
$$
          (H_0 w_0,H_1 w_1),\quad w_0=(-u)_+,\quad w_1=(-v)_+,
 \qquad d\nu(u,v)=\sqrt\pi\,(v-u)\phi(u)\phi(v)\,du\,dv,\quad u<v .
$$
Here $\phi$ is the standard normal density. The $H_i$ are independent copies of H independent of the positions, using the two-color input. H is 1 on success, 0 on escape and $(1-(\log_2 3)q/P)/\mu$ on a nontrivial cycle basin of period P and q odd departures per period. Thus $H\in\{1\}\cup[0,\delta]$ with $\delta=1/1600$. Write $M_r=\mathbb E H^r$ for $r>0$.

All fixed polynomial moments on this conditional population converge. In any positive homogeneous polynomial of the nonnegative normalized shortfalls, one may additionally require **different k-counts** without changing the limiting conditional moment. Indeed equal counts force equal shortfalls. Equality at a positive value in the limit requires $h_0u=h_1v$ for positive weights in a countable set. These lines have zero measure under $\nu$. Equality at zero contributes zero. This justifies removing the ties by bounded truncation, then uniform integrability. The argument requires only the one-color marginal inputs. The product formulas below additionally use independence.

## 3. A family with rational coefficients

For even $r\ge2$ let
$$
 C_r=\int(w_0^r+w_1^r)\,d\nu,\qquad
 K_r=\int(w_0w_1)^r\,d\nu,\qquad J_r=(2r-1)!!/2^{r+1}.
$$
Define $K_0$ by the probability both w's are positive. For $r=2l$,
$$
  C_{2l}=\sum_{s=0}^l {2l\choose 2s}s!\,
           \frac{(2l-2s-1)!!}{2^{l-s}},
 \qquad K_0=\frac{1-1/\sqrt2}{2},\qquad
 K_r=J_r-r K_{r-1}\quad(r\ge1).                                 \tag{2}
$$
Use $(-1)!!=1$. For C the midpoint is $N(0,1/2)$ independent of the half-gap with density $2x e^{-x^2}$ on $x>0$. Reflection of both coordinates shows that the sum of the two even negative-part moments is the even moment of one signed coordinate. For $K_0$ the probability of opposite signs is $1/\sqrt2$ by direct integration. To get the recurrence put $s=(w_0+w_1)/\sqrt2$ and $z=(w_0-w_1)/\sqrt2$ on the positive quadrant. Then
$$
 K_r=\frac{2^{-r}}{\sqrt{2\pi}}
       \int_0^\infty e^{-s^2/2}\int_0^s
            (s^2-z^2)^r z e^{-z^2/2}\,dz\,ds .
$$
Integrate by parts in z. The lower boundary contributes $J_r$ and the derivative term gives $-rK_{r-1}$. Also
$$
 \int(w_0w_1)^{r-1}(w_0^2+w_1^2)\,d\nu=(2r+1)K_{r-1},
                        \qquad r\ge2,                            \tag{3}
$$
by radial integration, since the density in polar coordinates includes radius squared times its Gaussian factor.

Now form
$$
 R_{n,r}=
 \frac{C_r}{J_r}\,
 \frac{\sum (de)^{r-1}\left(de+\frac{r}{2r+1}(d^2+e^2)\right)}
      {k^{r/2}\sum(d^r+e^r)} .
$$
All coefficients are rational and $R_{n,2}=L_n/B_n$. After dividing out the respective powers of $\sqrt k$, the conditional denominator tends to $C_r M_r>0$. The numerator uses (2)–(3), so
$$
  \lim_n R_{n,r}
   =\frac{K_r}{J_r} M_r+
      \frac{rK_{r-1}}{J_r}\frac{M_{r-1}M_{r+1}}{M_r}.              \tag{4}
$$
This is a convex combination. Cauchy–Schwarz and $H\le 1$ give
$$
    p\le M_r\le M_{r-1}M_{r+1}/M_r
                    \le M_{r-1}\le p+\delta^{r-1}(1-p).
$$
This proves (1) and the stated precision for $r=4$ since $1600^3=4\,096\,000\,000$. In particular
$\lim_{r\to\infty,\ r\ {\rm even}}\lim_n R_{n,r}=p$.
We claim no interchange or growing-degree uniformity.

## 4. A bound without pair color mixing

The same integer data give a coarser comparison without the joint color spectrum input. With the same filter and $\sum1$ the number of retained pairs, put
$$
                 S_n=\frac{2\sum(d^2+e^2)}{3k\sum1}.
$$
Then
$$
 \boxed{\displaystyle
 p\le\liminf_n S_n\le\limsup_n S_n
          \le 1-\frac{1+1/\sqrt2}{2}(1-p).}                      \tag{5}
$$
Here the single-color part of Kernel still uses the joint path estimates. We do not assume that escape frequencies converge.

Indeed condition on $\sigma>j$ as before. The numerator normalized by $3k/2$ and the number of all conditioned pairs tends to $M_2$, using $C_2=3/2$ and the marginal assertion of §2. Pass to the subsequential signed graphs $f_C$ of [Kernel (6)](KERNEL.md). Equality of the signed readings has limiting probability in limsup at most that of equality on these graphs, by the closed-set bound.

* If $v>0$ the second reading is v. Equality with $f_C(u)$ is a countable union of graphs of two-dimensional Lebesgue measure zero.
* For $u<v<0$ the cyclic readings are strictly negative, proportional to the corresponding position with positive coefficient. Two cyclic readings coincide only on the null lines of §2. An escaping reading is nonnegative. Thus equality requires **both** components to escape.

The conditional limiting probability of two negative positions and escape on the first arm alone is $K_0 p_{\rm esc}$ by the single-label law. The retained fraction is therefore at least $1-K_0 p_{\rm esc}$ in liminf. Use
$$
   p\le M_2\le 1-p_{\rm esc}-(1-\delta^2)(1-p-p_{\rm esc})
$$
to obtain (5). This proof also explains why the denominator in (5) is left as an inequality. On a possible pair of escapes neither trajectory is required to have a limiting odd frequency.

## 5. The normalized flip comparison

With $W=(j-2Q_j)_+/\sqrt k$ and $Y=(k-2Q_k)_+/\sqrt k$ write $I_n(F)=\mathbb E[(F(X)-F(X'))^2]/(2\mathbb E F(X)^2)$ as in [Spectrum §5](../response/SPECTRUM.md). For this fixed toggle the unscaled effects go to zero. Their leading constants, using both colors, are
$$
 \begin{aligned}
   \lim_n\sqrt n\,I_n(W)&=\lambda A_a(2-1/\sqrt2),\\
   \lim_n\sqrt n\,[I_n(Y)-I_n(W)]
       &=\lambda A_a\,\frac{\sqrt2-1}{2}\,
                          \frac{M_2-M_1^2}{M_2}.
 \end{aligned}                                                    \tag{6}
$$
Indeed the unconditioned denominators tend to 1 and $M_2$ by Spectrum. The conditioned squared changes tend to $C_2-2K_1$ and $C_2 M_2-2K_1 M_1^2$ respectively. Use (2) and the probability in §2. Thus a nonincrease at this order, even along a subsequence, would suffice as well. Formula (1) eliminates the earlier count and avoids a comparison of two small differences.

[Finite checks](check_micro.py) exercise the integer filters, the Gaussian constants, the polynomial inequalities on artificial component distributions and the bracketing argument's finite identities. They do not certify the analytic inputs or a sign at large n.

[ord]: https://github.com/GettysburgResearch/collatz/blob/0975ce790877a59bfa4fed416fb190f0e9d79e0c/research/tate-20261220/adjacent/ORDINARY.md
[col]: https://github.com/GettysburgResearch/collatz/blob/738ed839c92ed142c20a1fc18f43d1f605326298/research/inverse-circuits-20261220/OCTAVE.md
