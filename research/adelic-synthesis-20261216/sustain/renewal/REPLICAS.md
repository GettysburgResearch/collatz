# Simultaneous meetings for every prescribed displacement within the binary horizon

**PROPOSED, conditional on the two binary pair bounds in [Two groups §1](../dual/TWOGROUP.md).** The comparison with independent translations in (1) below needs only those bounds. Evaluating its right side uses [Order](ORDER.md), [Additive](ADDITIVE.md) and their stated inputs. We condition on the center of a source window by comparing two independent translations of the whole configuration in that window. The grade processes inside one copy can have long common parity runs. Their contribution to a suitable product of heat averages has one sign.

## 1. Statements

Put $\alpha=\log_2 3$, $d=2-\alpha$, $R\to\infty$, $X=B2^R$, $B\ge1$, and sample real x uniformly in $[c_1 X,c_2 X)$ with $0<c_1<c_2$ fixed. Use a fixed number $k\ge2$ of inputs
$$
        y_i(z)=\lambda_i(x+z)+D_i,\qquad
        \lambda_i=3^{M_i}2^{-\nu_i},\qquad
        s_{i,R}=(2M_i-\nu_i)/\sqrt R\to s_i .
$$
Here $M_i,\nu_i$ are integers, $|\log_2\lambda_i|=O(1)$, and the displacements $D_i$ can be real. Take a positive width J such that
$$
       (\log_2 J)/R\to 1-a,\qquad 0<a<1,\qquad
       \max_i\log_2(2+|D_i|)\le\log_2 J+o(R).
$$
The binary horizon condition is
$$
                   2\log_2 J/d\le\log_2 X+o(R).                     \tag{H}
$$
A label on the positive integers may vary with all these parameters. Require only that its value at m and $Tm$ agree for every integer $m>B$. At real arguments use the floor.

For each x use the **same** label in all coordinates. If $P$ denotes either the product of k label values in $[0,1]$, or the indicator that all k symbols of an arbitrary labelling agree, then
$$
 \boxed{\quad
   \mathbb E_x P(y_1(0),\ldots,y_k(0))
     \ \ge\ \mathbb E_{x,z_1,\ldots,z_k} P(y_1(z_1),\ldots,y_k(z_k))-o(1),
       \quad}                                                        \tag{1}
$$
where the $z_i$ are independent uniform on $[0,J]$. For $k=2$ one may also use a product of the same real label with values in $[-1,1]$. In the strict interior of (H), the proof bounds the **integral of the negative part** of the difference of the two conditional expectations at x, taking in the first expectation a common uniform z in $[0,J]$.

For $B\to\infty$ use the shortcut lists before first reaching a state at most B. If $Z_1,\ldots,Z_k$ are independent standard normals and $w_i=s_i+\sqrt{2(1-a)/d}\,Z_i$, we obtain
$$
 \boxed{\quad
  \liminf \Pr_x(\text{all k lists have a common integer})
       \ \ge\ \mathbb E\operatorname{erfc}\!
          \left(\sqrt{d/(8a)}\,[\max_i w_i-\min_i w_i]\right).
       \quad}                                                        \tag{2}
$$
This also holds for equality of all first states at most B, requiring all to exist. It holds for uniform **integer** x as well. For each choice of height ratios and widths the bound is sharp over displacements, by averaging the individual shifts. At $k=2$ the answer on the right is $\Psi_a(s_2-s_1)$ of Additive, in particular $(2/\pi)\arcsin\sqrt a$ for equal ratios. The strict interior of (H) includes $J=X^\beta$ at every fixed $0<\beta<d/2$, provided a stays positive. For $B$ sufficiently large relative to R, (H) permits the entire range $0<a<1$.

For a fixed real invariant $|f|\le1$ with mean p and second moment $p_2$ under the density inputs of [Arcsine](ARCSINE.md), use $B=1$, $k=2$. We get
$$
        \liminf \mathbb E_x f(\lfloor y_1(0)\rfloor) f(\lfloor y_2(0)\rfloor)
                     \ge p^2+(p_2-p^2)\Psi_a(s_2-s_1).              \tag{3}
$$
Here too integer x is allowed. Nothing in the result requires arithmetic nonresonance of any of the displacements.

## 2. Two copies in the same window

First assume $\log_2 X-2\log_2 J/d\ge cR$ for fixed $c>0$. Put
$$
          n=\lfloor(\log_2 J)/d\rfloor,\qquad
          t_0=\max_i\nu_i,\quad T=2n-t_0,\qquad t_R=T/R\to t=2(1-a)/d .
$$
Take independent uniform $z,z'$ in $[0,J]$, independent of x. The first copy has the k starts at $y_i(z)$, the second at $y_i(z')$. In both copies arm i enters at calendar date $\nu_i$ with grade $M_i$. At date $v\ge\nu_i$ its grade and position are
$$
       G_i(v)=M_i+p_i(v-\nu_i),\qquad
       U_i(v)=(2G_i(v)-v)/\sqrt R,
$$
where $p_i(u)$ is the odd count through u steps. Use primes for the other copy. We describe the experiment on common dates $v=t_0,\ldots,2n$.

Fix $z,z'$, put $M_*=\min_i M_i$, $\nu_*=\min_i\nu_i$ and use $y=3^{M_*}2^{-\nu_*}x$. Its interval has length comparable to X, since each $|\nu_i-\alpha M_i|=O(1)$ and the minima differ from satisfying the same relation by $O(1)$. Reveal the fractional part of y, then the first $v-\nu_*$ low binary digits of its integer part. The endpoints at date v have slopes $3^{G_i(v)-M_*}$ in the unused quotient. This follows from the floor at entry and the shortcut recursion. In particular after $t_0$ each position increment is $\pm1/\sqrt R$, given by a predictable permutation of one fresh fair bit on a complete binary period. For an individual arm all its parities from entry are fair independent bits. Here $|M_i|+|\nu_i|=O(\sqrt R)$. These facts give
$$
               U_i(t_0)=s_{i,R}+o_{L^2}(1).
$$
Through date $2n+o(R)$ and even for $\lfloor c'R\rfloor$ further steps with any fixed sufficiently small $c'>0$, the true prefix law differs from the complete period by exponentially small total variation. Indeed the period in y is $2^{2n+o(R)+\lfloor c'R\rfloor-\nu_*}=o(X)$ with an exponential margin. This assertion concerns prefix observables only. We will retain labels on the actual ordinary arguments.

For an arm in either copy, at date v its value has form
$$
       3^{G_i(v)}2^{-v}(x+z)
           +3^{p_i(v-\nu_i)}2^{-(v-\nu_i)}D_i+B_i(v),             \tag{4}
$$
using $z'$ when appropriate. The correction includes the initial floor error and the intrinsic additive terms. On the complete period its mean absolute value is $O(1+v-\nu_i)$, since the next gain has conditional mean one and the additive term is bounded by one. Thus all $|B_i|\le R^5$ through the indicated dates outside an event of probability $o(1)$. Likewise $|U_i(v)|\le\log R$ throughout with probability $1-o(1)$ by binomial tails. Both estimates hold uniformly at fixed $z,z'$.

## 3. Covariations

For any two arms i,j, in one or two copies, write $C_{ij}(v)=1$ if the two next parities are shared and $-1$ if they are mixed. This is predictable after both arms are active, and is R times the conditional cross product of the position increments. Put $b=\lceil R^{1/10}\rceil$. On $[t_0,2n)$ let $L_{ij}(v)$ indicate that v belongs to a run of at least b consecutive shared steps at equal grade. End runs are clipped to this interval. We claim
$$
     \frac1R\sum_{v=t_0}^{2n-1}
        A(v)\big(C_{ij}(v)-L_{ij}(v)\big)=o_{L^1}(1)                \tag{5}
$$
for every uniformly bounded A changing by $O(1/\sqrt R)$ per step. No predictability is necessary for A. For arms in **different** copies,
$$
                 \Pr\big(\textstyle\sum_v L_{ij}(v)>R^{4/5}\big)=o(1).
                                                                         \tag{6}
$$

For (5) use the block argument of [Levels §3](../dual/LEVELS.md), allowing the initial grade gap $O(\sqrt R)$ here. In mixed time the signed grade gap performs the simple symmetric walk. The expected number of visits to $\{-1,0,1\}$ through $O(R)$ moves is $O(\sqrt R)$ uniformly at entry, by the maximum binomial mass. At a positive absolute gap g a shared run of length l costs at most $2^{2+\log_2 g-l}$, by the parity bijection and the order of $3^g-1$ at two as in [Two groups §3](../dual/TWOGROUP.md). All gaps are $O(R)$, so outside an event of probability $o(1)$ every such run has length $O(\log R)$. Divide into blocks of $\lfloor R^{1/5}\rfloor$ steps. In the blocks touching those three levels, the total time outside the indicated long runs is $o_{\Pr}(R)$, by charging at most b steps and two boundary blocks per visit, with the same allowance for an incomplete final visit. On long runs $C_{ij}=L_{ij}=1$. On each other block the mean absolute sum of C multiplied by avoidance of those levels is little-oh of the block length uniformly in the starting history. In detail, [Two groups (3)](../dual/TWOGROUP.md) at multiples of the block length over $\log^2 R$, rounded down, controls the completion dates of all those mixed indices reached by the first hit of absolute gap one, with arbitrarily small fixed relative error except with probability $o(1)$. The union over $O(\log^2 R)$ indices costs $o(1)$ since the length is a fixed power of R and $\log g=O(\log R)$ at positive gaps. The last incomplete interval costs at most the mesh size times $O(\log R)$ outside the long-run exception. This gives the stated block bound by boundedness. Freeze A at the block start, costing $o(1)$ after normalization, and sum. This proves (5).

For (6) use (4) and the correction and count bounds there. At an equal grade G, the coefficients of x are identical. If b shared steps follow, the parity bijection forces the two endpoint integers to agree modulo $2^b$. Hence for some $C'$ depending only on the arm indices, v, G and the fixed displacements,
$$
          \operatorname{dist}\big(3^G2^{-v}(z-z')+C',\ 2^b\mathbb Z\big)
                            \le 2R^5 .                                      \tag{7}
$$
For $v\le 2n-R^{3/4}$ the interval swept out as z varies has length
$$
       J3^G2^{-v}\ge 2^{(d/2)R^{3/4}-O(\sqrt R\log R)}
$$
on the count bound, since $|2G-v|\le\sqrt R\log R$. At fixed $z'$ the fraction satisfying (7) is $O(R^5 2^{-b})$ for large R. We can take a union over the $O(R^2)$ possibilities for v and G **without conditioning on how the grades were obtained**. Thus with probability $1-o(1)$ no such run starts up to that date. The remaining time is less than $R^{4/5}$, proving (6).

## 4. A conditional comparison

Let $P_u f(w)=\mathbb E f(w+\sqrt u\,Z)$ denote the heat semigroup for a standard normal Z. For fixed smooth real functions $f_i$ bounded with bounded derivatives through order four, put
$$
  F(v,\mathbf w)=\prod_i P_{(2n-v)/R} f_i(w_i),\qquad
  D(v)=\sum_{i<j} L_{ij}(v)\,\partial_{ij}F(v,\mathbf U(v)).
$$
All coordinates here are from one copy. Then
$$
 \mathbb E_z\left[\prod_i f_i(U_i(2n))-R^{-1}\sum_{v=t_0}^{2n-1}D(v)\right]
       =\prod_i P_t f_i(s_i)+o_{L^1(dx/|I|)}(1),\qquad I=[c_1X,c_2X).
                                                                         \tag{8}
$$
This is a comparison **conditional on x** using the actual real shell.

To prove it, on the full binary period expand the one-step difference of F in time and positions. The heat equation cancels the diagonal quadratic terms exactly to first order, since $(\Delta U_i)^2=1/R$. The linear terms sum to
$$
          N=\sum_{v=t_0}^{2n-1}\sum_i
                     \partial_i F(v,\mathbf U(v))\,\Delta U_i(v).
$$
For the off-diagonal terms $\Delta U_i\Delta U_j=C_{ij}/R$. Taylor remainders sum to $O(R^{-1/2})$, using bounded derivatives and fixed k. Equation (5) replaces C by L to within $o_{L^1}(1)$, since these derivatives change by $O(1/\sqrt R)$ per step. The initial F can be replaced by $\prod_i P_t f_i(s_i)$ by §2. These conclusions transfer to the real shell by the prefix comparison.

It remains to bound $\mathbb E_z N$ in the center variable x. Its squared $L^2$ norm is $\mathbb E_{x,z,z'}NN'$ with the two copies of §2. The cost of replacing this last expectation by the full-period calculation is negligible, since $|N|,|N'|=O(\sqrt R)$. Orthogonality of the distinct martingale dates on that period leaves only
$$
         \frac1R\sum_{i,j}\mathbb E\sum_{v=t_0}^{2n-1}
             \partial_i F(v,\mathbf U(v))\,
             \partial_j F(v,\mathbf U'(v))\,C_{i,j'}(v).
$$
It tends to zero by (5) and (6). This proves (8), with errors uniform over any fixed finite collection of tests.

In particular, if all $f_i$ are the same nonnegative smooth f, the term of D for each active pair is a **square** times nonnegative factors. Indeed $U_i(v)=U_j(v)$ there, and the two derivatives are those of the same heat average at this point. For $k=2$ the remaining product is one, so f can also be signed. Thus the conditional joint test dominates the independent normal test up to an error with negative part $o(1)$ in integrated norm. The same holds for a bounded common step function with a fixed finite set of discontinuities, by smooth approximation preserving the sign constraint. Each marginal $U_i(2n)$ tends in law to $s_i+\sqrt t\,Z_i$ by the ordinary binomial limit. Hence the integrated cost near the discontinuities tends to zero with their neighborhood sizes. The estimate still holds if for each x we choose any one test from a **fixed finite family**, since the integrated errors may be summed over that family. With one nonconstant factor, (8) gives the corresponding conditional marginal equality, including for these step functions.

## 5. Identifying the terminal test on ordinary integers

Choose $K>1$ large and $0<\delta<1$ small and fixed. Partition $[-K,K]$ into finitely many intervals of lengths at most $\delta$. In each choose a representative $w$ and put $l=\lfloor w\sqrt R\rfloor$. Add a lower arm at
$$
         2^{-dn+[l]_d}x,
           \qquad m_l=\lfloor l/d\rfloor,
           \qquad [l]_d=l-dm_l,
$$
with grade $n+m_l$ and date $2n+2m_l-l$. Its multiplier on x is exactly three to the initial grade divided by two to the initial date. Use one such arm for each interval. The same calendar and complete-period law of §2 apply. These arms enter later than all the original ones and have initial grade greater than $M_*$.

For a common z, select for each arm i the interval of $U_i(2n)$, charging its failure to lie in the grid by the marginal tails. We claim that the label at $y_i(z)$ agrees with the label at its selected lower start except with integrated cost
$$
                 O(\delta)+o(1)+\Pr(|U_i(2n)|>K) .                     \tag{9}
$$
The constant in $O(\delta)$ is independent of the mesh and K. This is a **selected** pair bound, with no multiplicative loss for the number of intervals.

Use date $v_*=2n+\lceil R^{3/4}\rceil$. Each lower arm's position then differs from $l/\sqrt R$ by $o_{\Pr}(1)$, by the binomial variance over the elapsed $O_K(R^{3/4})$ dates. Likewise the positions of the original arms differ from their values at $2n$ by $o_{\Pr}(1)$. For the fixed grid these errors are simultaneously $o(1)$ outside an event of probability $o(1)$, e.g. by allowing $R^{-1/16}$ for each. Thus the grade gap in the selected pair is at most $(\delta+o(1))\sqrt R$ there.

At $v_*$ write each endpoint as $3^G2^{-v_*}x$ plus a correction. In the original arms the correction now includes the terms in z and $D_i$ of (4). Their magnitudes are at most $2^{o(R)}$ on the count bounds, since both gains have log $-dn+o(R)$ and $|z|+|D_i|\le 2^{dn+o(R)}$. The lower arms have only the intrinsic and floor corrections, also bounded by $R^5$ outside the already allowed $o(1)$ probability. At gap g, the higher endpoint is $3^g$ times the lower plus an integer intercept whose absolute value divided by $3^g$ is bounded by the sum of the two absolute corrections. This intercept is known by $v_*$ since the coefficients of x cancel.

Use the pair bound [Two groups (2)](../dual/TWOGROUP.md) conditionally at $v_*$ through $\lfloor c'R\rfloor$ further steps, taking $c'<\min(c/2,a/4)$. On the retained histories the probability of no merger in value and grade is $O(\delta)+o(1)$. The test, unlike the label itself, is read within the binary horizon. All actual arms stay above B through $v_*$ on the count bounds. Indeed the log of the multiplicative contribution to each positive starting integer is at least $\log_2 B+aR+o(R)$ at every such date, by the binomial bounds from entry and the starting heights. The intrinsic additive terms are nonnegative. The additional $\lfloor c'R\rfloor$ steps still leave them above B since a step at most halves the height in the decreasing direction. The lower labels and original labels must therefore agree on a merger. This proves (9).

On each grid interval define the profile at center x to be the label of that lower start. For a scalar product put the profile zero off the grid. For an equality test use the partition of the grid into sets with the same symbol, declaring that any argument outside the grid fails the test. By (9), the conditional joint test differs in integrated absolute value from the one using these profiles on the positions $U_i(2n)$ by at most the sum of the errors in (9). This also applies to the independent translations by the same marginal argument.

The scalar profiles may be rounded to a fixed finite mesh in $[0,1]$ (or $[-1,1]$ at $k=2$), costing at most k times the mesh in the products. For symbol profiles there are only finitely many partitions of this grid. The all-equal test is a sum over its classes of products of one nonnegative indicator in every coordinate. Apply the last paragraph of §4 to each class, or to the scalar profile. The result dominates the test of the same profile at independent $s_i+\sqrt t Z_i$, up to integrated negative part $o(1)$. By the single-factor version there, this independent normal test agrees up to $o(1)$ in integrated norm with the profile test for **independent translations** $z_i\in[0,J]$. These assertions permit the choice of profile to depend on x, since all tests are taken from finite families at fixed grid and rounding mesh. First let R tend to infinity, then let the scalar rounding mesh and $\delta$ decrease and K increase. This proves the conditional comparison claimed in §1. The mean over x with common z differs from that with zero translation by at most $O(J/X)$ at the source ends, proving (1) in the strict interior.

## 6. Up to the binary horizon

Assume (H) and take a fixed sufficiently small $\epsilon>0$. Put $j=\lfloor\epsilon R\rfloor$, $\theta=(3/4)^j=2^{-dj}$. Replace $x,z_i,D_i,X,J$ by their multiples by $\theta$. Each physical input changes from y to $\theta y$. Its label changes with probability $O(\sqrt\epsilon)+o(1)$ uniformly in the translations. Indeed run the larger input for $2j$ initial steps and compare to the smaller one through a further $\lfloor R/4\rfloor$ steps, as in [Arcsine (4)](ARCSINE.md). The registered grades are a binomial count of mean j and the fixed j, and the log of the normalized intercept is $O(1+j)$. The pair bound and Cauchy–Schwarz give the stated cost. For small fixed $\epsilon$ the entire period fits with exponential margin in each comparable shell, and the two trajectories stay above B through these steps. This proof of the estimate permits $j/R\to\epsilon$ here.

The new rank is $R'=R-dj$, the log width changes by $-dj$ and the margin in (H) increases by $(2-d)j$. The new hypotheses have fixed limiting parameters in the same open ranges at each sufficiently small $\epsilon$. Thus (1) applies to the scaled configuration. Its error on returning to the original one tends to zero as $\epsilon\downarrow0$. The same scaling compares the two expressions in integrated absolute error also for a common translation and conditional x, by changing variables in the integral over centers.

## 7. Evaluation and sharpness

For (2) first use the symbols of first arrival at most B, including a nonarrival symbol. In the strict interior §§4–5 evaluate the independent test directly. At fixed mesh the selected labels come from
$$
              y=2^{-dn}x,\qquad  2^{[l]_d}y,
$$
with $l$ chosen by the independent $w_i$. The remaining rank is $r=R-dn\sim aR$. For each combination of indices, [Order (1)–(2)](ORDER.md) gives equality of all symbols with probability
$$
                 \operatorname{erfc}\!\left(
                       \sqrt{d/(8r)}(\max_i l_i-\min_i l_i)
                                             \right)+o(1).
$$
Average over the normals and remove the truncation and mesh to get the right side of (2). In (3), use [Arcsine (1), (5)](ARCSINE.md) on the same remaining rank with the fixed-density transfer there. The two probabilities become the corresponding products with constant term $p^2$ and covariance factor $p_2-p^2$. The signed comparison of §4 applies. On the boundary of (H) the scaling in §6 gives the same answers by continuity, since $s_i$ becomes $s_i/\sqrt{1-d\epsilon}$ and a becomes $a/(1-d\epsilon)$ in the limit at fixed $\epsilon$.

Nonarrival in any marginal for (2) costs $o(1)$ by [Additive §2](ADDITIVE.md). Equal first states at most $2B$ imply a common state strictly above B because the preceding shortcut cannot decrease height by more than a factor two. Conversely a common state above B implies equality of the first-arrival symbols at B. The change from B to $2B$ preserves every limiting parameter. This yields (2) for the lists and the same limiting **equality** for independent translations. Replacing real x by its floor changes each launch by one of a bounded number of integer offsets, which costs $O(R^{-1/2})$ by the bounded-shift pair bound on the corresponding shell, together with negligible end-cell errors. The same proof permits rounding any real displacements to integers.

Finally take all $D_i=0$ and choose independent $z_i$ on $[0,J]$. The averaged result just evaluated is a mixture over prescribed displacements $\lambda_i z_i$ in the allowed range, with optional rounding. Hence at each scale some displacements achieve at most this average, up to vanishing rounding costs. This proves sharpness. Neither the one-sided inequality nor the sharp average gives an exact meeting law for a prescribed exceptional shift. Beyond (H) the complete-period argument of §2 requires additional work.
