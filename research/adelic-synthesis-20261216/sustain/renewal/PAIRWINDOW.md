# Two ordinary labels through one interval of the odd clock

**PROPOSED, with external inputs.** This is the main estimate for [Pair rotation](PAIRROTATION.md). We compare two invariant labels along a real line of rational slope. The ratio varies through an interval of rotation indices. One needs to control the **product** of two clock masks, even though both masks use the same real coordinate. This is the point of §§4–5.

Write $\alpha=\log_2 3$, $d=2-\alpha$. For a function $f$ with $|f|\le1$ on the positive integers and $f(Tx)=f(x)$ put $g(y)=f(\lfloor y\rfloor)$ for $y\ge1$ and $F(s)=g(2^s)$. Here $T$ is the shortcut Collatz map. We use two such functions $f_1,f_2$. In integrals let $[t]_d$ stand for the representative of t modulo d in $[0,d)$.

## 1. Result

Take $0<\eta<1/8$, R large, $U\ge R^{3/4+\eta}$ an integer, and u uniform on the integers in $[U,2U)$. Set
$$
 C_u(a,b)=\frac1d\int_0^d F_1(a+t)F_2(b+[t+u]_d)\,dt,\qquad
 n=\left\lfloor c\min\{U,R/\log R\}\right\rfloor
$$
for a sufficiently small absolute $c>0$. Suppose
$$
 |a-R|,|b-R|,|n_1-n|,|n_2-n|\le\sqrt R\log^2 R,\qquad
 b-a=k\alpha+h,\quad k,h\in\mathbb Z,\quad |k|\le U/2 .
$$
The two positive integer lengths $n_1,n_2$ and the two positions $a,b$ must be **independent of the index u**. Use independent sums $V_{n_1},V'_{n_2}$ of positive geometric letters of probabilities $2^{-j}$ for $j\ge1$. In formulas extending below zero set $F_i=0$ there. Then
$$
 \boxed{\quad
 \mathbb E_u\left|C_u(a,b)-
    \mathbb E_{V,V'} C_u(a+n_1\alpha-V_{n_1},b+n_2\alpha-V'_{n_2})
                    \right|\ll_\eta R^{-1/4+\eta/2}.
 \quad}                                                        \tag{1}
$$
We do not assume independence of valuations along a line of integer pairs. The inner average on the right is the conclusion of the estimate. The constants are uniform over the labels.

We use the pair bound of Leen and the joint mixing estimate (J) in [Boundary §2](BOUNDARY.md), with the notation and source links there. We also use a standard real logarithmic-form bound in §4. These literature inputs are taken as stated, without independent verification.

## 2. Replacing one label by its clock and a smoothed test

Use a single coordinate with bit length $M=R+O(\sqrt R\log^2 R)$, $x\in[2^M,2^{M+1}]$ and $q=n+O(\sqrt R\log^2 R)$ odd steps. In all uses of these ranges the absolute constants can be taken to be ten. In particular $q\asymp n\gg_\eta R^{3/4+\eta}$. Put
$$
 E=R^{\eta/30},\quad l=\lfloor E\rfloor,\quad
 P=R^{1/2+\eta/8},\quad H_0=2^{4E},\quad H=2^{20P},\quad
 B=\lfloor R^{1/4}\rfloor,\qquad G_v=3^q 2^{-v}.
$$
Average g over $[y-J,y+J]$ to define $g_J(y)$, extending g by zero at $y<1$. The absolute value and Lipschitz bounds are 1 and $1/J$.

Take $x^*=2\lfloor x/2\rfloor+1$ and let $P_v(x)$ be the indicator that the first q odd steps from $x^*$ have total halving count v. Thus $P_v$ is a periodic mask of period $2^{v+1}$ and mean $\pi_q(v)=\Pr(V_q=v)$, by the parity bijection. Retain only
$$
                 |v-2q|\le\sqrt q\log R                         \tag{2}
$$
and divide this range into consecutive bins I of B integers, shortening the last if needed. Write $v_I=\min I$, $P_I=\sum_{v\in I}P_v$ and $p_I=\sum_{v\in I}\pi_q(v)$. Outside the retained bins the total mass is $O_A(R^{-A})$ for every fixed A, both for the geometric law and for normalized real x in this shell. For the latter use the exact periods for $v\le4q$ and the missing mass, since $2^{4q+1}\ll2^{M/2}$ for large R.

Use $\mathcal E_x$ for normalized Lebesgue integration on this shell. The estimates needed are
$$
 \begin{aligned}
 \mathcal E_x\left|g(x)-\sum_I P_I(x)g_H(G_{v_I}x)\right|
       &\ll_\eta R^{-1/4+\eta/3},\\
 \sum_I\sum_{v\in I}\pi_q(v)\mathcal E_x
                |g(G_v x)-g_H(G_{v_I}x)|
       &\ll_\eta R^{-1/4+\eta/3}.                              \tag{3}
 \end{aligned}
$$

Here are details of the smoothing. At $Y=2^{R+o(R)}$, on any fixed-factor shell about Y, the normalized integral with measure $dy/Y$ of $|g(y)-g_J(y)|$ is
$$
               \ll\sqrt{(1+\log J)/R}\qquad(1\le J\le H).        \tag{4}
$$
The normalized sum at integer y has the same bound. Average the pair estimate of Boundary §2 over the displacements up to $J+2$, using complete dyadic blocks of length comparable to Y to bound each shift. For a fixed fractional displacement the floor difference has at most two possible integer values. Also, for an integer $|r|\le B$ the normalized integral of $|g(y)-g(2^r y)|$ is $O(|r|/\sqrt R)$ by telescoping the unit log shifts, using $f(2x)=f(x)$ as in Boundary §4. Applying (4) on the original and scaled shells proves the second estimate in (3), since
$$
          \sqrt{\log H/R}+B/\sqrt R\ll R^{-1/4+\eta/16}.
$$

For the first estimate in (3) we must keep the actual mask. Replacing $g(x)$ by $f(x^*)$ costs $O(R^{-1/2})$. At the actual count v put $z=S^q x^*$ with S the odd map. We have
$$
                  f(x^*)=f(z),\qquad z=G_v x^*+D,\quad D\ge0 .
$$
Discard $D>R^5$ at cost $O(R^{-3})$. Indeed in the full geometric law the offset read in reverse order has mean $q/3$, and the words of each total in (2) occur with at most a constant times their ideal probabilities on the shell, by periodicity. On the remainder $|z-G_v x|\le 2R^5$. For $Y=2^M G_v$ we have $Y=2^{R+o(R)}$, $Y/2\le z\le 3Y$, and the mass of each pair $(v,z)$ is bounded by
$$
                   C Y^{-1} h_{q,v}(z),\qquad
        h_{q,v}(z)=3^q\Pr(Y_q=z\bmod3^q,V_q=v).                \tag{5}
$$
Here $Y_q$ denotes the trit variable from Boundary §2, distinct from the shell parameter Y. Equation (5) follows from the exact inverse count in Boundary (4). Enlarge from odd z to all integers for nonnegative errors. Replace the density by $h^{[l]}_{q,v}$, its average on residues modulo $3^l$. This costs $O_A(R^{-A})$ after summing the retained v, by (J) with a sufficiently high exponent and $Y\ge3^q$. Also
$$
             h^{[l]}_{q,v}\le C q^{-1/2} h_l,\qquad
                  h_l=\sum_w h_{l,w},                          \tag{6}
$$
because the first l inverse letters fix the first l trits, and the independent remaining clock has maximum mass $O(q^{-1/2})$ by the negative binomial formula.

For $0\le e(z)\le2$, $\rho=Y^{-1}\sum_{Y/2\le z\le3Y} e(z)$, an elementary clipping bound is
$$
       Y^{-1}\sum_{Y/2\le z\le3Y} h_l(z)e(z)
                    \ll l\sqrt\rho+e^{-c_1 l}.                  \tag{7}
$$
Indeed in $h_l$ restrict to total $w\le8l$ and real offset $D\le Z$ for $Z>0$. The discarded mean is $O(e^{-c_1l}+l/Z)$ by the geometric tail and the mean offset. At each w and each trit class, distinct offsets are spaced by at least $3^l2^{-w}$, and each contributes exactly that amount to the density. Distinct words at fixed w give distinct real offsets, since the same offset and total would give the same inverse launch at a common odd endpoint in that class. Also $D\ge3^{l-1}2^{-w}$ from the last term. Thus the contribution for this w is at most $4Z$. Periodicity for the discarded mean and the choice $Z=\rho^{-1/2}$ prove (7), with zero error needed if $\rho=0$.

Apply (7) to $e(z)=|f(z)-g_{H_0}(z)|$. By (4), $\rho\ll R^{-1/2+\eta/60}$. There are $O(\sqrt q\log R)$ totals in (2), so by (6) this replacement costs at most
$$
       O\big((\log R)(l R^{-1/4+\eta/120}+e^{-c_1l})\big).
$$
For the next comparison let $r=v-v_I$. We may replace $g_H(G_{v_I}x)$ by $g_H(2^r z)$ at negligible cost since $2^B R^5/H$ is negligible. The remaining error $|g_{H_0}(z)-g_H(2^r z)|$ has Lipschitz bound $2/H_0$. Its average against $h^{[l]}_{q,v}$, normalized by Y, is bounded by $\pi_q(v)$ times its ordinary normalized integral over the shell plus $O(\pi_q(v)3^l/H_0)$. Partition into blocks of length $3^l$, using positivity for end blocks. Use (4) and the integer log shift bound for the ordinary integral. This proves the first estimate of (3).

## 3. Low frequencies of a single clock mask

Let $J=2^{dn+P}$, with n the common parameter of §1. With $\mathcal K_J$ denoting averaging over $[-J,J]$, each bin mask satisfies
$$
       \|\mathcal K_J P_I-p_I\|_{L^1(\mathrm{period})}
                        \ll_{A,\eta} R^{-A}.                   \tag{8}
$$
Here and below a period has normalized measure. It suffices to work with one v of (2), since losses polynomial in R are harmless. For this v, $G_vJ=2^{P+o(P)}$. In $\mathcal K_J P_v(x)$ replace each contributing unit of length in a cell of center $x^*$ by its mass at $z/G_v$, where $z=S^q x^*$. The new quantity is
$$
                  \frac1{G_vJ}
             \sum_{z\ {\rm odd},\ |z-G_v x|\le G_v J}
                                   h_{q,v}(z)                  \tag{9}
$$
by Boundary (4), since the cells have length two. Evaluate on a period translated sufficiently far to the right, so all cells and endpoints in question are positive. The displacement of each unit of mass is at most $1+D/G_v$. For the normalized interval kernel a displacement h costs at most $|h|/J$ in integral norm. The displacements repeat with the period $2^{v+1}$, which transfers to the period $2\cdot3^q$ at the endpoint. Hence the mean absolute cost is at most
$$
               \frac{\pi_q(v)}J+\frac{q}{3G_vJ},
$$
by the same mean-offset calculation as in §2. This also follows by integrating the translated kernels over the circle of the period.

In (9) replace $h_{q,v}$ by $h_{q,v}^{[l]}$. The integral cost over a period is bounded by (J), using the uniform correspondence of odd residues and classes modulo $3^q$. The remaining moving sum has discrepancy $O(3^l\pi_q(v)/(G_vJ))$ from $\pi_q(v)$ by positivity and periodicity, proving (8). In particular, writing physical frequencies $\xi$ as integer multiples of the reciprocal period,
$$
        \sum_{0<|\xi|\le1/(4J)} |\widehat P_I(\xi)|^2
                         \ll_{A,\eta} R^{-A}.                  \tag{10}
$$
Indeed the interval multiplier has modulus at least $2/\pi$ there, and the square of the $L^2$ error in (8) is at most its $L^1$ error.

## 4. Two arithmetic separations

Split the t interval in (1) at a possible wrap of $[t+u]_d$. In the variable $x=2^{a+t}$ the second physical argument has the form $\lambda_u x$ with either of two choices
$$
  \lambda_u=2^{b-a}2^{u-d(\lfloor u/d\rfloor+e)},\qquad
                       e=0\ \text{or}\ 1 .
$$
For each choice, $|\log_2\lambda_u|=o(P)$ uniformly. We use the following standard special case of Matveev's theorem, for example as stated in [Ddamulira, Theorem 3, citing Bugeaud, Mignotte and Siksek, Theorem 9.4](https://pmc.ncbi.nlm.nih.gov/articles/PMC7900383/pdf/#page=5), from [Matveev](https://doi.org/10.1070/IM2000v064n06ABEH000314). For a positive rational A of height $H(A)$, the larger of the reduced numerator and denominator, and integers i,j of magnitude at most W, $W\ge2$,
$$
    2^i3^j A\ne1
       \quad\Longrightarrow\quad
    |2^i3^j A-1|\ge\exp[-C\log(2W)\log(2H(A))] .                \tag{11}
$$
Use the positive rational bases $2,3,A$ over the rationals, omitting any factor equal to one. We do not certify this imported bound.

Let $p,q'$ range over differences of dyadic rational frequencies of denominators at most $2^{4n}$ and absolute values at most $R^{500}$. Each nonzero difference has magnitude at least $2^{-4n}$. Its height and the height of any quotient of two nonzero differences are at most $2^{12n}$ for large R. We need two facts.

**No exact or very close coincidence outside a small set.** Except for a fraction $O(R^{-90})$ of u, simultaneously for all such differences not both zero,
$$
                        |p+\lambda_u q'|\ge2^{-R/8}.           \tag{12}
$$
For $U\le R^{200}$, the exponent of three in $\lambda_u$ is $k+\lfloor u/d\rfloor+e\ge U$ for large U. Thus equality to $-p/q'$ is impossible for small c, since $n\le cU$. The exponents of two and three in $\lambda_u$ are $O(R^{201})$. By (11), after allowing for a factor $|p|\ge2^{-4n}$, (12) holds whenever $p,q'$ are both nonzero and of opposite signs. Here choose c sufficiently small using $n\le cR/\log R$. The other cases follow immediately.

For $U>R^{200}$ split into consecutive chunks of $\lfloor R^{100}\rfloor$ indices, leaving at most one shorter chunk. If two indices in a chunk violate (12), possibly with different witnesses, the ratio of their $\lambda$'s is within relative error $2^{-R/9}$ of a positive rational of height at most $2^{24n}$. This uses $|p|\ge2^{-4n}$ and $n=o(R)$. In the ratio the common factor $2^{b-a}$ cancels, leaving powers of two and three with exponents $O(R^{100})$. By (11) the ratio must be exactly that rational, for the same sufficiently small choice of c. Its exponent of three is the difference of the two floor indices and hence has magnitude $O(n)$. Thus the bad indices in a chunk have diameter $O(n)$ and give at most the stated fraction, including the short chunk.

**Counting near cancellation in a moving average.** Put $J_1=2^{dn+3P}$ and $U_*=\min(U,R^{100})$. For fixed frequencies with $|\zeta|>1/(4J)$,
$$
                 \Pr_u(|\xi+\lambda_u\zeta|\le 2^P/J_1)
                           \ll U_*^{-1}.                       \tag{13}
$$
When $U\le R^{200}$ use the entire index interval. Otherwise use chunks as above. Within a chunk, two distinct values of $\lambda_u$ have ratio separated from 1 by at least $R^{-C'}$, by (11) with A equal to one. Equality is excluded by unique factorization. Two qualifying indices in a chunk would have ratio differing from 1 by $O(2^{-P+o(P)})$, since $|\lambda_u\zeta|\ge2^{-o(P)}/(4J)$. This proves (13). If $\zeta=0$ and $|\xi|>1/(4J)$ there are no qualifying indices.

## 5. Averaging a product of masks

Write $P_I,Q_K$ for bin masks belonging to the two coordinates, and $p_I,p'_K$ for their means. For each fixed wrap choice we claim
$$
 \mathbb E_u\frac1{2^a}\int_{2^a}^{2^{a+1}}
  \left|\mathcal K_{J_1}\big(P_I(\cdot)Q_K(\lambda_u\cdot)\big)(x)
                                     -p_Ip'_K\right|^2 dx
            \ll \frac{p_Ip'_K}{U_*}+O_\eta(R^{-40}).             \tag{14}
$$
The omitted fraction in (12) costs $O(R^{-90})$. First replace each mask by its Fejér mean truncated at absolute physical frequency $R^{500}$. This preserves the mean and bounds between zero and one. The normalized $L^1$ error over a period of length T is $O(\log(2+TR^{500})/R^{500})$. Indeed the normalized integral of the change under a shift h is $O(\min(1,|h|))$ by the cell boundaries. Integrate this against the Fejér kernel, which in physical coordinates $|h|\le T/2$ is bounded by $C\min(R^{500},1/(h^2 R^{500}))$ with respect to dh. The squared $L^2$ cost of each replacement is bounded by that $L^1$ cost. Both scaled intervals, even enlarged by $J_1$, cover many full periods since $T\le2^{4n}$. This justifies the replacements also in (14), using Jensen for the moving average.

In the resulting finite Fourier expansion the joint frequencies are $\xi+\lambda_u\zeta$. By (12) different pairs are separated by $2^{-R/8}$. Integrating the square on a shell of length $2^a=2^{R+o(R)}$ therefore costs $O(2^{-R/2})$ for all off-diagonal terms together. Indeed every individual normalized integral is $O(2^{R/8-a})$ and there are $2^{O(n)}$ terms with bounded coefficients. The pair $(0,0)$ cancels with the mean.

For the diagonal, a nonzero frequency of either mask of magnitude at most $1/(4J)$ gives negligible total by (10), Parseval and the fact that Fejér weights are at most one. Among the rest, the interval multiplier has modulus $O(2^{-P})$ off the event in (13). On that event use (13) and Parseval again. The full squared-coefficient sums for the two masks are at most $p_I$ and $p'_K$, respectively. This proves (14).

To finish (1), replace each real label by the first approximation in (3) on its own coordinate. This costs $O_\eta(R^{-1/4+\eta/3})$ in the normalized integral since each argument traverses a fixed fraction of a shell, and all approximations have modulus at most one. On each wrap piece the weight multiplying $P_I(x)Q_K(\lambda_u x)$ is
$$
        g_{1,H}(3^{n_1}2^{-v_I}x)\,
        g_{2,H}(3^{n_2}2^{-w_K}\lambda_u x)
$$
with measure $(1/d)\,dx/(x\ln2)$, where $w_K$ is the first total in the second bin. The weight varies by $O(2^{-10P})$ on shifts of size $J_1$, since its arguments have slopes $2^{-dn+o(P)}$ and $H=2^{20P}$. We may replace the product of masks by its $J_1$ moving average at this cost plus $O(J_1/2^a)$ from the endpoints and the density, by translating the integral. The two costs remain negligible summed over all bins.

Apply Cauchy–Schwarz in (14), also valid as an upper bound after restricting the absolute-error integral to a wrap piece. Each coordinate has $O(\sqrt n\log R/B)$ bins, and the means sum to at most one. Thus replacing all averaged products by $p_Ip'_K$ costs
$$
      \ll \frac{\sqrt n\log R}{B\sqrt{U_*}}+O_\eta(R^{-10})
                 \ll R^{-1/4}\log R .
$$
Now use the second estimate of (3) and add back the negligible geometric tails. This gives exactly the independent-clock average of (1) and proves the estimate.

The averaging over u is essential here. A particular pair of starting points and a particular ratio can have correlated histories throughout the clocks examined.

## Finite checks

[check_pairwindow.py](check_pairwindow.py) evaluates 174,498 odd source cells and 15,520 inverse offsets, including the spacing and clipping inequality. It also checks 150 exact product averages on full rational periods, 267 controls where the corresponding unqualified product test fails, and 4,000 cumulative grade identities. The full-period calculation uses a different scale from (14), where the physical interval can be much shorter than a common period. These tests certify none of the limiting estimates.
