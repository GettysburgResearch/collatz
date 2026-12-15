# The entire ranked reciprocal row

**Proposed theorem with the inputs of [PR 231, RECORD_CONES][R].** Use the ordinary positive integers, addition and sorting alone. At each date make just one reciprocal row. In summed absolute error $o(t)$ over **all ranks**, its excess above the harmonic sequence consists of repeated copies of the individual failure densities. We also give a uniform summable estimate on the harmonic background. We have no bound ruling out a linear excess.

Write $T(2x)=x,\ T(2x+1)=3x+2$, put $\nu=\ln2-\tfrac12\ln3$, and set
$$
 c_t(y)=\sum_{x\ge1,\ T^t x=y}\frac1x\quad(y\ge3).
$$
Initialize $c_0(y)=1/y$. Iterate $c_{t+1}(y)=c_t(2y)+\mathbf1_{y\equiv2\bmod3}c_t((2y-1)/3)$, omitting the last term when disallowed. For a nonnegative array f tending to zero write $f^*(i)$ for its i-th largest entry with multiplicity, zero if absent, and $S_N(f)=\sum_{i=1}^N f^*(i)$.

## 1. Law and finite consequences

For each component A disjoint from the standard basin let $d_A$ denote its natural density and $w_A=\nu d_A$. Components consist of orbits meeting at possibly different dates. Form a list $M_t$ by including

* t copies of $w_A$ for each escaping component,
* L copies of $tw_A/L$ for each extra cycle and its basin, with L the least period in shortcut steps.

The sum of this possibly infinite list is $t\nu d_{\rm fail}$ by [RECORD_CONES (5)][R]. We obtain
$$
 \boxed{\displaystyle
    \sum_{i=1}^\infty
       \left| c_t^*(i)-\frac1i-M_t^*(i)\right|=o(t),\qquad
    \sup_{t\ge0}\sum_{i=1}^\infty
                  \left(\frac1i-c_t^*(i)\right)_+<\infty .}       \tag{1}
$$
In particular $S_N(c_t)=\ln N+S_N(M_t)+o(t)$ uniformly for all positive integral N, even superexponential in t. There is no growth-rate hypothesis on any escaping orbit. For every fixed integer $k\ge1$ we obtain
$$
 \begin{split}
 \lim_t S_{kt}(c_t)/t
     &=\sum_{\rm cycles} w_A+
                   \sum_{j=1}^k w_j^\downarrow,\\
 \lim_t S_{t^2}(c_t)/t&=\nu d_{\rm fail},\\
 \lim_t S_{\lfloor\sqrt t\rfloor}(c_t)/t
     &=\sum_{\rm cycles} w_A ,
 \end{split}                                                       \tag{2}
$$
where $w_j^\downarrow$ ranks the escaping weights only. All cycle sums exclude the standard pair. In these three limits one can restrict to $3\le y\le(3/2)^t$, making every statistic a finite rational calculation. In particular **the average of the largest t entries** in this finite row has zero lower limit exactly if every positive integer reaches one. The choice of t permits arbitrarily slow escape and needs neither arrival tests nor grades.

Another formulation uses $H_t(a)=\sum_{y\ge3}(c_t(y)-a)_+$ at real thresholds $a>0$. Then
$$
 \boxed{\displaystyle
 H_t(a)=\ln^+(1/a)+t\sum_{\rm escape}(w_A-a)_+
                    +\sum_{\rm cycles}(tw_A-La)_++o(t)}
                                                                    \tag{3}
$$
uniformly in a. Each $H_t(a)$ is finite and for rational a computable with an elementary cutoff, since $c_t(y)\le 2^t(3/2)^t/(y-(3/2)^t)$ for $y>(3/2)^t$ by the affine formula for a word. Hence for $a_t\to0$ with $\ln(1/a_t)=o(t)$ the normalized sum $H_t(a_t)/t$ recovers $\nu d_{\rm fail}$. Capping each positive summand at one instead recovers $\nu d_{\rm escape}$ by subtraction of $H_t(a_t+1)$.

Related tests include the clipped one-grade statistic of [PR 237, ATOMS][A], the moving first-arrival shell of [PR 237, SHELL][S] and the same-grade pairs of [PAIR_SPECTRUM](PAIR_SPECTRUM.md). Here all grades are forgotten before ranking, the entire date row is used without first-arrival conditions and the ranks have an explicit summable background even without any upper cutoff.

## 2. Short and long admissible durations

Let $Q_j$ count odd departures and set $D_j=22j-35Q_j$. A word of length s is strict if $D_s>D_i$ for $0\le i<s$. A word of length j is admissible if $D_i\le0$ for $1\le i\le j$. Both allow length zero. Put
$$
  V_u(s)=\sum_{\substack{x\ge1,\ T^s x=u\\\text{strict}}}\frac{u}{x}.
$$
We use the following estimates from [RECORD_CONES (1), (2), (5), (8)][R], the last applied with the constant test one and summed over grades. For each B,
$$
  V_u(s)\ll1,\qquad |V_u(s)-\lambda_u|\ll_B(1+s)^{-B}
                         \quad(u\ge3),\qquad
  \sum_{u\in E\cap A}\frac{\lambda_u}u=w_A .                       \tag{4}
$$
Indeed (8) there gives summability with all polynomial weights of $|V_u(s)-V_u(s-1)|$ uniformly in u. Here E comprises the $u\ge3$ admitting every duration. These are failures by the cited partition theorem and every failure component has positive density.

Cut a trajectory at the first maximum of D through t to obtain
$$
 c_t(y)=\sum_{u\ge3}\frac1u
      \sum_{\substack{0\le j\le t,\ j\ \text{admissible from }u\\T^j u=y}}
                        V_u(t-j).
                                                                    \tag{5}
$$
The prefix is strict and the remainder admissible, and this prescription works in both directions. At $y\ge3$ the path never touches 1 or 2. Write $h(u)=\tfrac12\log_2 u$. Denote the part of (5) with $j<h(u)$ by $e_t(y)$ and the rest by $l_t(y)$.

For a fair word of length j, the probability $b_j$ of admissibility is $O(e^{-cj})$ by the binomial tail at $22/35>1/2$. This estimate also controls the number of allowed u in $Y\le u<2Y$ for all $j\le\frac12\log_2(2Y)$, giving $O(Y e^{-cj})$ by parity bijection modulo $2^j$. In particular for some $\delta>0$,
$$
        \|l_t^{\,u>U}\|_1\ll(t+1)U^{-\delta},\qquad
                              \sum_{u\in E}1/u<\infty .           \tag{6}
$$
Indeed for $j\ge h(u)$ one first requires admissibility through $\lfloor\frac12\log_2Y\rfloor$, then bounds the number of j by $t+1$ and sums octaves.

## 3. The harmonic background at every date

The key estimate for all $t\ge0$ is
$$
       e_t^*(i)=\frac1i+
           O_B\!\left(\frac1{i(\ln(2+i))^B}\right)
                                    \quad\text{for every }B>0.   \tag{7}
$$
We give the details because sparse estimates confined to large entries need not control the total absolute error in (1).

First $e_t(y)\ll y^{-1/3}$ uniformly. Indeed $T^j u+1\le(3/2)^j(u+1)$, so $u\gg y^{2/3}$ in the short part. In an octave of u a fixed j contributes at most $C2^j/Y$ by inverse branching, hence the octave costs $O(Y^{-1/2})$. This proves the bound, and $u\le 2^j y$ also gives $u\le y^2$.

Take M large and $m=\lfloor(\log_2 M)/100\rfloor$. We will approximate $e_t(y)$ on $M^{1/2}\le y\le M^4$ by $P(y)/y$ where P is nonnegative of period $3^{2m}$. In that range $M^{1/4}\le u\le M^8$ for the short part when M is sufficiently large. Discard $j\ge m$ therein. By the admissibility estimate preceding (6) this costs $O(e^{-cm}\ln M)$ in sum norm over the range of y. For $j<m$ the short condition is automatic because $T^j u=y$ implies $u+1\ge(2/3)^j(y+1)$.

For a binary word w of length n and grade q set $a_w=3^q2^{-n}$ and write its affine map as $u\mapsto a_w u+\beta_w$, with $0\le\beta_w\le(3/2)^n$. Legality of w backwards from an integer target y means integrality of $(y-\beta_w)/a_w$, a single class modulo $3^q$. This enforces the successive inverse steps by coprimality of 2 and 3. For the short lengths here all such inverses on the indicated large targets are positive. Set
$$
       P_s^0(u)=\sum_{w\ \text{strict},\ |w|=s}
                       a_w\mathbf1_{\{w\ \mathrm{legal\ at}\ u\}}.
$$
For $s=\min(m,t-j)$ we can replace $V_u(t-j)$ by $P_s^0(u)$, and $1/u$ by $a_v/y$ for the actual admissible suffix v of length j. Indeed (4) first allows replacement by $V_u(s)$ with error $O_B(m^{-B})$ for any B. Replacing $u/x$ by $a_w$ costs a relative error at most $(3/2)^s/u$ in each summand, and replacing $1/u$ by $a_v/y$ costs at most $(3/2)^j/y$ relatively. The sum of the original $1/u$ factors over these indices is $O((\ln M)^2)$ even without the admissibility cut. Thus for every B
$$
 \begin{split}
 P(y)&=\sum_{0\le j<m,\ j\le t}
        \sum_{v\ \text{admissible},\ |v|=j}
   a_v \mathbf1_{\{v\ \mathrm{legal\ at}\ y\}}\,
            P_{\min(m,t-j)}^0((y-\beta_v)/a_v),\\
 \sum_{M^{1/2}\le y\le M^4}|e_t(y)-P(y)/y|&\ll_B(\ln M)^{-B}.
 \end{split}                                                       \tag{8}
$$
Illegal terms are omitted. In evaluating P periodically we use just integrality at either inverse, including on small arguments.

The mean of $P_s^0$ over its period $3^s$ is the probability $p_s$ of a strict word of length s, since the legality probability cancels $3^q$. Given legality of v, the inverse target ranges uniformly modulo $3^s$ as y ranges over the legal classes modulo $3^{2m}$. Therefore P has the asserted period and mean
$$
          \sum_{0\le j<m,\ j\le t} b_j p_{\min(m,t-j)}
                        =1+O(e^{-cm}).                            \tag{9}
$$
Indeed $\sum_{j=0}^t b_j p_{t-j}=1$ by the same first maximum partition for a fair word. Strictness means strict positivity of the scores on all reversed prefixes, so $|p_s-p_m|\ll e^{-cm}$ for $s\ge m$ by a union of binomial tails. Use also the summable tail on $b_j$.

For $a=1+O((\ln M)^{-B-2})$ the count of positive y with $P(y)/y>a/M$ is $(M/a)\operatorname{mean}(P)+O(3^{2m})$ by counting on each residue class. Since $P\ll3^{2m}$ by positivity and (9), none lie above $M^4$. The lower omitted range costs $O(M^{1/2})$. The same omissions work for $e_t$ by its pointwise bound. In the middle range (8), taken with a sufficiently high power, shows that at most $O_B(M(\ln M)^{-B-2})$ entries have error exceeding $1/(M(\ln M)^{B+2})$. Comparing the two shifted thresholds proves
$$
              \#\{y\ge3:e_t(y)>1/M\}=M+O_B(M(\ln M)^{-B})
$$
uniformly in t. Inverting at $M=i(1\pm C_B(\ln i)^{-B})$ proves (7) for large i and the pointwise bound covers bounded i.


## 4. The long part and the rank comparison

For nonnegative arrays tending to zero, decreasing rearrangement is contractive in sum norm whenever the difference is summable. Indeed integrate the absolute differences of the indicators of exceeding each threshold. The rearranged superlevel sets are initial intervals, so the symmetric differences only decrease. This argument also applies when each array separately has infinite sum.

Fix finitely many $u\le U$ in $l_t$. A root outside E contributes $O_u(1)$ in sum norm since admissible durations are bounded. For one in E we can use every $0\le j<t$ and replace $V_u(t-j)$ by $\lambda_u$ with cost $O_u(1)$ by (4). Within a component the fixed finite list of roots has a common forward tail, so replacing all their t-step visit lists by the list from a single chosen root costs $O_U(1)$ in sum norm. This just drops or adds fixed-length initial and terminal intervals. On escape there are t distinct endpoints, giving t copies of
$$
             w_{A,U}=\sum_{\substack{u\in E\cap A\\u\le U}}\lambda_u/u .
$$
On a cycle use a chosen root on the cycle as reference for the visits, giving L entries $tw_{A,U}/L$ up to bounded error for this fixed truncation. Different components are disjoint. The list with these truncated weights differs from $M_t$ in sum norm at most $t\sum_A(w_A-w_{A,U})$ before sorting. By (6) and contraction,
$$
                      \|l_t^*-M_t^*\|_1=o(t).                     \tag{10}
$$

It remains to check that ranking the sum preserves this approximation. Write $a=e_t$, and let b be the long part from $u\le U$. Since b has finite support and $a$ tends to zero,
$$
       \sum_i\big((a+b)^*(i)-a^*(i)\big)=\sum_i b(i).
$$
Indeed the difference is nonnegative at each rank. Its partial sums never exceed the right side. Conversely include the support of b together with the top ranks of a, losing at most a fixed number of entries tending to zero. Also $(a+b)^*\ge\max(a^*,b^*)$ pointwise. Thus
$$
   \|(a+b)^*-a^*-b^*\|_1\le2\sum_i\min(a^*(i),b^*(i))
                    \ll\ln(2+U(t+1))
$$
by (7) and the support bound for b. Removing U by (6) and then using (7) and (10) proves (1). Its second assertion holds directly since $c_t^*\ge e_t^*$.

## 5. Extracting the limits

For each fixed finite set of components the list gives (2) directly. An extra cycle eventually has all its entries ranked above any bounded escaping weights. Those cycle entries use boundedly many ranks, so their displacements of escaping weights cost $O(1)$ for a fixed finite set. For the omitted components the cost after division by t is at most their total weight. Similarly (2) is unchanged upon the stated cutoff in y. The short contribution is at most $O(\ln(2+t))$ on $O(t^2)$ ranks by (7), and the finite-root truncations of the long part eventually fit entirely. In fact for fixed u, $(T^j u+1)/(3/2)^j\to0$ since the ratio stays constant at each odd departure and falls by a factor at most $4/9$ at each even departure. Even steps occur infinitely often because an odd run consumes powers of two in $u+1$. It follows that $\max_{0\le j\le t}T^j u=o((3/2)^t)$.

For (3), the threshold function is 1-Lipschitz. Apply (1) first with finitely many components, costing their omitted weight times t plus $o(t)$. For nonnegative x and y,
$$
    0\le(x+y-a)_+-(x-a)_+-(y-a)_+\le\min(x,y).
$$
The finite-component list has $O(t+1)$ entries for fixed components, so separating it from the harmonic sequence costs $O(\ln(2+t))$ by the last bound. Sum the two pieces separately and use $\sum_{i\ge1}(1/i-a)_+=\ln^+(1/a)+O(1)$. This error is uniform even when a tends to zero arbitrarily rapidly. Finally increase the finite set to all components. This proves (3).

[Finite checks](ranks.py) verify the split on actual ordinary rows, the strict and admissible mean identities and the periodic calculation of (8)–(9). The asymptotic assertions require the stated analytic inputs.

[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[A]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/local/ATOMS.md
[S]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/SHELL.md

