# The joint law of labels on one moving window, at every power width

**PROPOSED, conditional on [Replica law](../bridge/REPLICA_LAW.md) and the binary pair estimates of [Two groups §1](../dual/TWOGROUP.md).** We use Replica law (1) only when the calendar fits inside the initial binary digits with a fixed proportional margin. Later windows are handled by successive substitutions on the actual labels. The observable can be the entire joint distribution of finitely many labels, with no bound on the size of their alphabets. Section 6 uses [Order](ORDER.md) and its stated inputs to evaluate meeting probabilities. The sharp lower comparison in [Replicas](REPLICAS.md) then extends to all power widths.

## 1. Transfer in total variation

Let $R\to\infty$, $B\ge1$, $X=B2^R$, $d=2-\log_2 3$, $N=2R/d$. Use real x uniform in $I=[c_1X,c_2X)$ for fixed $0<c_1<c_2$. As in Replica law take k fixed and
$$
       a_i=3^{M_i}2^{-\nu_i},\qquad |\log_2 a_i|=O(1),\qquad
       |M_i|=O(\sqrt N),\qquad y_i(x)=a_i(x+D_i).
$$
The $M_i,\nu_i$ are integers, the $D_i$ are real and $y_i(x)$ must lie between fixed positive multiples of X throughout I. The displacement here is **inside** the multiplier. Let $f_i$ be any labels on positive integers satisfying $f_i(m)=f_i(Tm)$ for every $m>B$. Use the floor at real arguments. All inputs and labels may vary.

Let $J>0$, $\log_2 J/R\to 1-a$ with $0<a<1$, and put $q=\lfloor(\log_2 J)/d\rfloor$. For a center x let $\mu_x$ be the law of
$$
                  \big(f_i(y_i(x+z))\big)_{i=1}^k,
                   \qquad z\text{ uniform on }[0,J] .                  \tag{1}
$$
There is **one common** translation z.

Independently of the center, make a full binary-period draw with the original offsets. Explicitly put $M_*=\min_i M_i$, $\nu_*=\min_i\nu_i$ and take $3^{M_*}2^{-\nu_*}u$ uniform real over any full period of length $2^{2q-\nu_*}$. For each start $\lfloor y_i(u)\rfloor$, write $p_i(t)$ for its count of odd departures in t steps and set
$$
        l_i=2(M_i+p_i(2q-\nu_i))-2q,\qquad
        b_l=2^{[l]_d},\qquad
        [l]_d=l-d\lfloor l/d\rfloor .
$$
These counts are defined by low digits, even if the period exceeds the ordinary shell. One may choose a period far enough to the right to have positive inputs. Let $\pi_x$ be the distribution, over this **joint** draw of $\mathbf l$, of
$$
                 \big(f_i(2^{-dq} b_{l_i}(x+D_i))\big)_{i=1}^k.             \tag{2}
$$
Then
$$
            \boxed{\qquad \mathbb E_x\|\mu_x-\pi_x\|_{\rm TV}=o(1).
                         \qquad}                                             \tag{3}
$$
In particular the law at a uniform ordinary start x with **zero** translation differs by $o(1)$ in total variation from $\mathbb E_x\pi_x$. Here and below the alphabets can be taken countable since they are images of integers. The uniform-start conclusion also holds for integer x. There is no averaging over the prescribed parameters $D_i$, and (3) makes no comparison between $\log_2 X$ and $2q$.

## 2. Position stability of a lower launch

Write $\rho=d/2$. We first record a uniform comparison used repeatedly. At available rank $r\ge cR$ with fixed $c>0$, let y vary uniformly over any fixed-factor shell about $B2^r$. For integers $|l|,|l'|\le K\sqrt N$ with K fixed and $|l-l'|\le\delta\sqrt N+2$, the labels of $b_l y$ and $b_{l'} y$ agree except on proportion
$$
                         O_c(\delta)+o_K(1).                              \tag{4}
$$
The constant in the first term is independent of K for large enough R at fixed K. Indeed write $m_l=\lfloor l/d\rfloor$, $h_l=2m_l-l$, so $b_l=3^{m_l}2^{-h_l}$. Use initial dates $h_l,h_{l'}$ and grades $m_l,m_{l'}$ as in [Order §2](ORDER.md). At the later date the positions $2P-v$ differ by $l-l'$ plus a centered walk over $O_K(\sqrt N)$ steps with mean absolute value $O_K(N^{1/4})$. Using the common lower grade and date for registration, both endpoints are odd slopes in the unread quotient. Relative to $3^P2^{-v}y$ the absolute corrections are at most $2^{O_K(\sqrt N)}$ even by the deterministic recursion. At grade gap g the absolute intercept divided by $3^g$ is at most the sum of the corrections. Apply [Two groups (2)](../dual/TWOGROUP.md) for a further $\lfloor cR/4\rfloor$ dates. The periods fit with exponential margin, and both arms stay above B through this time. This proves (4).

The estimate applies on changing y to any affine variable whose interval length and values are comparable to $B2^r$, including translated shells. A separate consequence of the same pair bound at gap zero is that a fixed additive change of size $2^{o(R)}$ at that height costs $o(1)$ in integrated label disagreement. For a real additive change there are at most two integer displacements after flooring.

## 3. One short substitution

Consider a function $H(x,\mathbf j)$ of a center and a tuple of label symbols, of absolute value at most one, satisfying
$$
       |H(x,\mathbf j)-H(x',\mathbf j)|\le 2|x-x'|/J
                    \quad\text{for every }\mathbf j.                     \tag{5}
$$
We will prove
$$
 \mathbb E_x H(x,(f_i(y_i(x)))_i)
     = \mathbb E_{x,\mathbf l} H(x,(f_i(2^{-dq} b_{l_i}(x+D_i)))_i)+o(1).
                                                                            \tag{6}
$$
The vector $\mathbf l$ on the right is independent of x. First use any shorter integer $1\le q_1\le q$ with $q_1/R$ tending to a positive constant and $2q_1\le R/3$. Write $v_1=2q_1$, $\theta=2^{-dq_1}$. We claim (6) with $q_1$ in place of q, keeping the original J in (5).

Take a fixed mesh of intervals of length at most $\delta$ in $[-K,K]$ and let $l$ denote the rounded representative index of a cell, its representative times $\sqrt N$ rounded to an integer. At date $v_1$ in the original calendar, the positions of the ordinary arms are $W_i=(2P_i-v_1)/\sqrt N$ as in Replica law, with $P_i=M_i+p_i(v_1-\nu_i)$. For each coordinate i and each mesh index l include a lower arm with start
$$
                 \theta b_l(x+D_i),
                \qquad \text{grade }q_1+m_l,\qquad
                  \text{date }2q_1+h_l .
$$
With the common real binary variable $3^{M_*}2^{-\nu_*}x$, the same complete-period estimates apply to this finite family. Each arm has a fixed displacement before scaling. In a pair consisting of original arm i and any of its lower arms the common real variable in the endpoint formula is **$x+D_i$**. There is no upper bound needed on $|D_i|$ beyond the shell comparison.

Select for each i the lower index of the cell containing $W_i$. As in [Replicas §5](REPLICAS.md), at calendar date $v_1+\lceil N^{3/4}\rceil$ the grades differ by at most $(\delta+o(1))\sqrt N$ except on a set of probability $o(1)$ and the tails $|W_i|>K$. Indeed the positions at that later date differ from $W_i$ and $l/\sqrt N$ by $o_{\Pr}(1)$ by binomial variance. The absolute corrections about the common variable $x+D_i$ are polynomially bounded outside probability $o(1)$ by the mean estimate in Replica law (2). Since the slopes cancel in taking the grade-adjusted intercept, its normalized absolute value is likewise polynomially bounded and is known then. The pair bound applied **conditionally to the selected arm** with $\lfloor R/8\rfloor$ further steps costs $O(\delta)+o(1)$. All prefixes used fit inside the available binary periods and the paths stay above B, using even the deterministic lower bound $Tm\ge m/2$ and $2q_1\le R/3$. Thus all original and selected labels agree except with probability $O_k(\delta)+o(1)$ and the position tails.

For each tuple of cells the selected label test is a function of the floors of the corresponding lower starts, and of x through H. In H replace x by $J\lfloor Nx/J\rfloor/N$. This costs $O(1/N)$ by (5), and the additional floor has slope $N/J\le 2^{-\rho v_1+o(N)}$. The lower starts have slopes of magnitude $O(2^{-\rho v_1})$. Thus [Replica law (1)](../bridge/REPLICA_LAW.md) applies to this test, with the indicator of the chosen tuple of position cells approximated by bounded Lipschitz functions. The approximation costs arbitrarily little because each limiting marginal of $W_i$ is normal with positive variance, passing to subsequences of the bounded initial scaled positions if necessary. Equivalently one may use the maximum binomial masses at this short horizon. Sum over the fixed mesh. The cell choices may now be made by a full binary-period draw through $v_1$ **independent of the center**.

On that draw replace each mesh representative by the actual integer $2P_i-v_1$ in the lower tests. Equation (4) gives integrated cost $O_k(\delta)+o(1)$ on the retained set, by independence of x. The tails tend uniformly to zero as K grows by the marginal binomial bounds. Sending R to infinity first, then $\delta$ to zero and K to infinity, gives the claim for $q_1$. The argument is uniform over H satisfying (5) and the label choices, since Replica law permits arbitrary bounded tests of the finite list of floors.

## 4. Joining the binary draws

We show directly that the law obtained by the following two draws differs by $o(1)$ in total variation from the full binary-period law of $\mathbf l$ at $2q$. Assume $q_1/R$ and $(q-q_1)/R$ have positive limits.

* First draw through $v_1=2q_1$ and put $j_i=2P_i(v_1)-v_1$.
* Conditional on these indices take a new full-period draw from the starts $\theta b_{j_i}(x+D_i)$ through date $2q$, with entering grades $q_1+m_{j_i}$ and dates $2q_1+h_{j_i}$. Return the terminal indices $2P'_i(2q)-2q$.

The second experiment is exactly the smaller-rank experiment on $x'=\theta x$, $D_i'=\theta D_i$, with dates shifted by $2q_1$ and grades by $q_1$. If any entering date exceeds the terminal one, define arbitrary output there. This has vanishing probability by the first-draw binomial tails.

For a coupling, after the first draw, generate prefixes in both experiments through $v_*=v_1+\lceil N^{3/4}\rceil$. Until $v_*$ use a fresh independent prefix for the second experiment. The initial indices $|j_i|\le\sqrt N\log N$ and all new arms have entered by $v_*$ outside probability $o(1)$. The grades $G_i,G_i'$ there satisfy
$$
           \max_i |G_i-G_i'|=o_{\Pr}(\sqrt N),\qquad
           \max_i (|2G_i-v_*|+|2G_i'-v_*|)=O_{\Pr}(\sqrt N)
$$
by the marginal binomial laws. In fact $j_i$ is exactly the entering unnormalized position on its new arm. All the real corrections in the two experiments, measured from $3^{G_i}2^{-v_*}(x+D_i)$ or its primed analogue, are bounded by $N^5$ outside probability $o(1)$.

Write $P_*$ for the minimum of the $2k$ current grades. In each experiment separately the base variable, with its own low part $x_0$, has the expression $x_0+2^{v_*}3^{-M_*}U$ with U an unread binary Haar quotient and $M_*$ that experiment's minimum **entering** grade. As in [Replica law §2](../bridge/REPLICA_LAW.md), couple the unread parts by using the same Haar value V in both equations
$$
             V=3^{P_*-M_*}U+\operatorname{nint}(3^{P_*}2^{-v_*}x_0).
$$
This preserves the conditional Haar marginal of each quotient, since any integer power of three is a unit at two. The endpoint on a current grade G of arm i has the form
$$
      3^{G-P_*}V+3^G2^{-v_*}D_i+C_i,\qquad
                 |C_i|\le N^5+3^{G-P_*}
$$
on the correction bound. Only the combined constant term is an integer, and the real formula for it follows by substitution. At gap g between the corresponding arms, the absolute intercept divided by $3^g$ is at most the sum of their two correction bounds here. The possibly large terms with $D_i$ cancel exactly. Thus the log-intercepts are $o_{\Pr}(N)$ and the squared gaps are $o_{\Pr}(N)$. By the conditional pair estimate through the remaining $2q-v_*\asymp N$ dates, all corresponding arms merge in value and grade with probability $1-o(1)$. This proves the claim on the **integer indices**. Using independent draws without this comparison would leave a dependence issue at the change of scale.

Divide $2q$ into a fixed number of even pieces with positive limiting lengths in units of R, small enough that each length is at most one third of the remaining log height at its start. This is possible since $R-dq\sim aR>0$. To prove (6) use induction on this number. Section 3 gives the first cut. For each retained tuple $|j_i|\le K\sqrt N$, apply the induction hypothesis at $X'=\theta X$, $R'=R-dq_1$, $J'=\theta J$, $D_i'=\theta D_i$, with new multipliers $b_{j_i}$ and $H'(x',\mathbf j)=H(x'/\theta,\mathbf j)$. The floor defining q at the new width gives exactly $q-q_1$ and (5) holds at $J'$. All hypotheses are uniform over the retained tuples by subsequences, since the new coefficients are bounded and the new entering grades are $O_K(\sqrt N)$. The remaining lower test is the one on the right of (6), with the indices drawn in the two stages above. Their law can be replaced in total variation by the single full-period law. The tails of the first tuple cost arbitrarily little as K increases. This proves (6).

## 5. From integrated tests to the conditional law

Let $A(x,\mathbf j)$ be any jointly measurable test of absolute value at most one, extended by zero off I in the first variable. Write
$$
             H(u,\mathbf j)=J^{-1}\int_0^J A(u-z,\mathbf j)\,dz .
$$
Then (5) holds. Changing variables to $u=x+z$ gives
$$
       \mathbb E_x\int A(x,\mathbf j)\,d\mu_x(\mathbf j)
            =\mathbb E_u H(u,(f_i(y_i(u)))_i)+O(J/X)
$$
where u on the right is uniform on I. Apply (6) and undo the substitution. The result up to $o(1)$ is
$$
         \mathbb E_{x,z,\mathbf l}
               A\big(x,(f_i(2^{-dq}b_{l_i}(x+z+D_i)))_i\big).
$$
For fixed $\mathbf l,z$ the physical changes from omitting z here are $O(1)$, since $2^{-dq}J<2^d$. The rank is $R-dq+O(1)$ uniformly and the shell comparisons are fixed. Hence (4)'s bounded-shift consequence removes z with $o(1)$ cost. This is $\mathbb E_x\int A(x,\mathbf j)\,d\pi_x(\mathbf j)+o(1)$. All errors are uniform in A. Take the indicator of positive pointwise mass difference on the countable alphabet to obtain (3).

The zero-translation conclusion follows by moving the source ends at cost $O(J/X)$. For integer x the change of each launch under rounding is among boundedly many integer displacements on a comparable shell, hence negligible. This also permits bounded rounding on the individual output displacements. The conditional statement itself holds with integer centers as well: rounding the center changes the true translated law by $O(1/J)$ in total variation by moving its window. On the right (2) the integrated label cost is $o(1)$ by bounded shifts at the remaining rank.

## 6. A binary formula for ordinary joint meetings

Suppose now
$$
                    \max_i\log_2(2+|D_i|)\le\log_2 J+o(R).
$$
By a change of center the same analysis works with all $D_i$ measured from one common displacement, provided that translated shell is still between fixed positive multiples of X. In (2) each $D_i$ can now be omitted with integrated total variation cost $o(1)$ by §2, because $2^{-dq}D_i=2^{o(R)}$ in upper bound. Put $r=R-dq$. For $B\to\infty$ use first-arrival symbols at B with one extra symbol for failure. For uniform ordinary starts as in §1, write $\mathcal I_B$ for the event that all k shortcut lists contain a common integer before any list first enters $[1,B]$. Then
$$
     \boxed{\quad
       \Pr(\mathcal I_B)
            =\mathbb E_{\mathbf l}
                  \operatorname{erfc}\!\left(
                 \sqrt{d/(8r)}\,(\max_i l_i-\min_i l_i)\right)+o(1).
       \quad}                                                              \tag{7}
$$
The same expression holds for equality of the k first arrivals, requiring all to exist. Indeed in the mixture over $\mathbf l$ all remaining starts have the **same** base $2^{-dq}x$ with multipliers $b_{l_i}$. Truncate $|l_i|$ at $K\sqrt N$ by the marginal binomial bounds. For fixed k and K, [Order (1)–(2)](ORDER.md) says the equality probability for the two extreme indices gives that for all of them up to $o(1)$, and evaluates it as in (7). The discarded tails vanish as K increases. Nonarrival costs $o(1)$ in every marginal by [Additive §2](ADDITIVE.md). A common integer above B implies equal first-arrival symbols at B. Conversely equal first states at most $2B$ give a common state above B because a shortcut from a larger state cannot lose more than a factor two. Use (7) for symbols at $2B$ with the same J and q. The rank r decreases by one, changing the right side by $o(1)$ with **no change in the indices**.

For $B=1$ and two fixed bounded real invariant labels with means $p_1,p_2$ and product mean $p_{12}$ under the inputs of [Arcsine](ARCSINE.md), we similarly obtain
$$
 \mathbb E_x f_1(y_1(x))f_2(y_2(x))=
     p_1p_2+(p_{12}-p_1p_2)\mathbb E_{\mathbf l}
             \operatorname{erfc}\!\left(\sqrt{d/(8r)}\,|l_1-l_2|\right)+o(1).
                                                                         \tag{8}
$$
Use Arcsine (1), (5) with the fixed-density comparison there instead of Order. The formulas do not replace the binary indices of different arms by independent binomial counts.

## 7. Sharp one-sided bounds, without a horizon restriction

Under the offset size assumption of §6 let $P$ denote either a product of k values of a common nonnegative label in $[0,1]$, or all-symbol equality for a common labelling. For $k=2$ also allow a product of the same signed real label in $[-1,1]$. Use those labels in (1) and write $\mu_{x,i}$ for its marginals. Then
$$
         \boxed{\qquad
          \mathbb E_x\left(\int P\,d\bigotimes_i\mu_{x,i}
                         -\int P\,d\mu_x\right)_+=o(1).
                    \qquad}                                                \tag{9}
$$
Here P is regarded as a test of the symbols. In particular [Replicas (1)–(3)](REPLICAS.md) hold at **every** $0<a<1$ without (H).

To prove (9), (3) permits replacing the joint law and product of its marginals by those for (2), omitting the offsets in (2) as above. Truncate the normalized indices $l_i/\sqrt N$ to a fixed $[-K,K]$ and replace them by mesh representatives as in §3. This costs $O_k(\delta)+o(1)$ in the integrated tests plus the marginal tails, by (4). The joint law is a full binary-period draw. On that period the proof of [Replicas §§3–4](REPLICAS.md) for a **single** copy gives, for any common nonnegative step function f on the fixed mesh,
$$
             \mathbb E_{\mathbf l}\prod_i f(l_i/\sqrt N)
                    \ge \prod_i\mathbb E_{l_i} f(l_i/\sqrt N)-o(1).           \tag{10}
$$
It also holds for a signed f for two indices. For clarity, set the time unit to N and use heat duration $(2q-v)/N$ at calendar date v. The centered initial positions at the latest entry differ from $(2M_i-\nu_i)/\sqrt N$ by $o_{L^2}(1)$. On a full period the linear martingale terms have zero mean directly. The block bound [Replicas (5)](REPLICAS.md) leaves only mixed partial derivatives on equal-grade shared runs. Each is a square times nonnegative factors for identical nonnegative tests, and a square for the signed two-index case. Smooth approximation gives (10) by the marginal normal limits, passing to subsequences for the initial positions. There is no comparison of the full period to an ordinary shell in this step.

For each center x the rounded lower labels define a common profile on this mesh. For scalar labels round the values to a finite mesh as well, and for equality use the finitely many classes of the induced partition of the mesh, as in Replicas §5. Inequality (10) applies to each of these finitely many possible tests, with uniform vanishing errors. Sum over classes and remove the roundings and truncations to get (9).

In particular suppose $s_i=\lim (2M_i-\nu_i)/\sqrt R$ exist. For independent standard normals $Z_i$ set $w_i=s_i+\sqrt{2(1-a)/d}\,Z_i$. The marginal indices of (2) divided by $\sqrt R$ converge separately to these normal laws. Applying Order to the product of the marginals and averaging over x gives, for $B\to\infty$,
$$
 \boxed{\quad
  \liminf\Pr(\mathcal I_B)\ \ge         \mathbb E\operatorname{erfc}\!\left(
          \sqrt{d/(8a)}\,[\max_i w_i-\min_i w_i]\right).
            \quad}                                                        \tag{11}
$$
As in §6 this includes integer starts and equal first arrivals. The same calculation for independent translations gives equality in the limit. Taking $D_i=0$ before those independent translations shows that the lower bound over all prescribed displacements in the stated range is sharp. For equal ratios and $k=2$ the lower bound is $(2/\pi)\arcsin\sqrt a$. At $B=1$ use (8) or the product of the marginal mixtures with [Arcsine](ARCSINE.md) for the signed comparison of Replicas (3).

These statements concern averages over centers, including the total variation in (3). They do not give the law inside the window at one prescribed center. The full binary draw still retains the arithmetic effects of individual displacements.
