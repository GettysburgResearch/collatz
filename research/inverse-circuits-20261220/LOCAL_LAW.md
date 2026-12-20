# The leading constant for fixed bits and ordinary meetings

**PROPOSED, SOURCE-QUALIFIED.** This strengthens [Octave](OCTAVE.md), including the fixed-bit conclusion. The additional inputs are a one-block trit estimate and the diffusive angular correlation law. The proof adapts the signed comparison method of [PR 250, Current][C] and [Local][L] to ordinary integers. The cancellation step in §3 uses the high part of the **binary input** as a common reference. We never identify a rational landing distribution with the ordinary distribution.

## 1. Results

Use $T(2u)=u$, $T(2u+1)=3u+2$, $\gamma=\log_2 3$, $\mu=1-\gamma/2$ and
$$
                         K=2\sqrt{\mu/\pi}.
$$
Let $X$ be uniform on the ordinary integers $[2^n,2^{n+1})$. For a Boolean f invariant under T above a fixed cutoff with natural mean p, put $V=p(1-p)$. For a fixed target b take f to be its eventual visit indicator and $g_n$ its visit by date $d_n$, with $(d_n-n/\mu)/\sqrt n\to+\infty$. This includes $5n$.

On a fair binary tape U write $Q_m$ for the count of odd departures in m steps. Define the constants
$$
 \begin{aligned}
 H_D&=\lim_m\mathbb E|Q_m(U+D)-Q_m(U)|,\\
 J_a&=\lim_m\mathbb E|Q_m(U\mathbin{\mathrm{xor}}2^a)-Q_m(U)|.
 \end{aligned}
$$
These need only a uniform binary period for each finite m. For fixed nonzero integer D and fixed integer $a\ge0$, both constants are finite and at least one. Our proposed limits are
$$
 \boxed{\begin{aligned}
 \sqrt n\,\Pr[f(X)\ne f(X+D)]&\longrightarrow 2KVH_D,\\
 \sqrt n\,\Pr[f(X)\ne f(X\mathbin{\mathrm{xor}}2^a)]&\longrightarrow 2KVJ_a.
 \end{aligned}}                                                       \tag{1}
$$
For visits, **both formulas hold also with $g_n$** in place of f. The uniform octave may be replaced for true labels by any fixed scaled interval of positive length bounded away from zero and infinity.

For the free-clock event $M_n$ of [Octave §1](OCTAVE.md), write $w_C$ for the natural density of the ordinary component C under eventual intersection, allowing distinct dates. Then
$$
 \boxed{\displaystyle
      \sqrt n\,M_n\longrightarrow K H_1\left(1-\sum_C w_C^2\right).}     \tag{2}
$$
In particular **a subsequence suffices even for a fixed bit**, including bit zero. Proving one of the scaled probabilities in (1) for target 1 has liminf zero would prove Collatz, using the positivity hypothesis in Octave. This rate for ordinary visits to 1 is open. A nontrivial component would be entirely consistent with (1) and (2).

### Exact inputs

* Use [Ties §§1–4][T] for binary fusion, including its sharp constant $\kappa=2/\sqrt\pi$, moving-gap survival and small probability of three classes. Use the aligned tape of [Octave §§3–5](OCTAVE.md). The latter sections use no angular estimate.
* Use [PR 248, Renewal §2][R] only on a **complete** $2^l$ block for the trit comparison in §3. For applications requiring mean existence use Renewal (2). For the finite deadline use Renewal (1), and for the meeting formula its bounded-floor assertion in §3. These are separate applications.
* For identifying the scalar in §5 use [PR 230, Arcsine (2)][A] for the true Boolean f on ordinary octaves, with its written inputs. The proof up to §5 does not assume an angular formula.
* The rational proofs [Current][C] and [Local][L] motivate the signed test and the orientation argument. Their real signed estimate, rational landing laws and conclusions are not inputs here.

## 2. Signed comparisons

Throughout the subsequence argument scale by $\sqrt n$ and observe grades at $N=\lfloor n/2\rfloor$. Start several arms $3^{k_i}x+b_i$ at grades $k_i\ge0$ with fixed integer offsets. The integer x is uniform in $2^n I$ for a fixed bounded interval $I\subset(0,\infty)$ with positive lower endpoint and positive length. For an arm i let $q_i$ be its grade at N, including its initial grade, and let $f_i$ be the true label of its start. Define
$$
                \Phi(i,j)=\operatorname{sgn}(q_j-q_i)\,1_{f_i\ne f_j}.
$$
All arms stay above the cutoff through $\lfloor3n/4\rfloor$ for large n. Up to that cut the low bits of x differ in total variation from the tape by $O_I(2^{-n/4})$. Thus fusion forces equal labels. Write $h=k_j-k_i\ge0$ and $V_0=|b_j-3^h b_i|/3^h$ after ordering by initial grade. By Ties (1),
$$
    \limsup_n\sqrt n\,\mathbb E|\Phi(i,j)|
               \le C(1+h+\sqrt{\log(2+V_0)}).                       \tag{3}
$$
This bound also applies to the unsigned disagreement. The constant is independent of I and the initial common grade.

Three facts will be used repeatedly.

* Scaled expectations of $\Phi(i,j)+\Phi(j,k)-\Phi(i,k)$ tend to zero. With at most two classes at N the equality holds pointwise. Apply Ties §4 for the exceptional triple.
* Shifting the grade observation by any fixed number of dates costs $o(1)$ on this scale. A sign change requires a bounded gap and nonfusion at the earlier observation, and the labels can differ only with nonfusion up through the later cut $\lfloor3n/4\rfloor$. At the earlier observation the nonfusion probability is $O(n^{-1/2})$. Restart there, using the uniform bound through the later cut. The logarithmic displacement cost has bounded second moment by the residual argument of Octave §3, now starting with fixed residuals $b_i$. Cauchy–Schwarz gives the claim. Thus one may restart after a fixed prefix and reset the sign date to N.
* Along any subsequence one may extract limits of the scaled signed expectations on **all** fixed charts and intervals. First use integer parameters and rational endpoints. Multiplying by interval length gives additive interval functions with a Lipschitz primitive by (3). Approximation gives the limits on all intervals, represented by locally measurable densities bounded in absolute value by (3). The same procedure covers averaging with a continuous density on a compact subinterval, by uniform approximation and the bound on absolute comparisons. Endpoints or any bounded number of omitted integers have negligible scaled mass.

## 3. Cancellation at equal grade on the ordinary grid

We claim that the limiting signed comparison between $3^k x+b$ and $3^k x+b'$ is zero on every interval. The initial slopes are identical, but x need not sample all residues of either arm modulo $3^k$.

Fix a large l, held constant as n grows. Except for $O(2^l)$ integers at the interval ends, write $x=2^l z+u$ with $0\le u<2^l$ uniform and independent of z on complete blocks. Add the reference arm $2^l z$ at grade zero. It runs to z in l steps. For either offset b, at date l the corresponding first arm has grade $k+q$ and state
$$
                3^{k+q}z+c,\qquad
      (q,c)=\big(Q_l(3^k u+b),\,T^l(3^k u+b)\big).                   \tag{4}
$$
For negative offsets the finite intercept calculation may use the same integer formulas on signed arguments. Actual starts for large n are positive. Given u the remaining charts have the single fresh source z on $2^n(2^{-l} I)$ up to bounded endpoint changes. For fixed l there are finitely many tuples, so the triple identity in §2 applies **after** this prefix. The desired signed average is the difference of two signed comparisons against the common reference. Each comparison now depends on u only through $(q,c)$. Its scaled limsup in magnitude is $O_{k,b,b'}(1+l)$ by (3), since $|c|\le\exp(O_{k,b,b'}(1+l))$.

For $0\le b<3^k$, [Renewal §2][R] gives the law of (4) to total variation $O_B(l^{-B})$ for any fixed B by a sampler **independent of b**. Indeed take $V=2^l$, initial exponent k fixed, and retained exponent $\lfloor l^{1/10}\rfloor$. The sampled count, retained trits and remaining uniform integer do not involve b. For general fixed b reduce it modulo $3^k$ by translating u, at cost $O_{k,b}(2^{-l})$ in total variation. Thus in limsup the difference is bounded by
$$
             O_{k,b,b',B}((1+l)(l^{-B}+2^{-l})).
$$
Take l to infinity. This proves the claim. The factor $1+l$ arises **after** taking the n limit on each fixed restart chart. An unscaled total variation error multiplied by $\sqrt n$ would not give the result.

## 4. One coefficient for every slope

The triple identity and §3 make each signed limiting density independent of both integer offsets. For successive grades $k,k+1$ it is therefore $b(3^k v)$ at $v=x/2^n$, where b is the density for $x,3x$. Indeed average the pairs
$$
               3^k x+r,\quad 3(3^k x+r),\qquad 0\le r<3^k .
$$
The resulting first coordinate fills the whole interval $2^n 3^k I$ up to bounded endpoint error. Subtracting k from both initial grades changes no sign. Here b denotes a function, unrelated to a target in §1.

Run the pair $x,3x$ for one step. On $x=2u$ it becomes $u,3u$. On $x=2u+1$ it becomes $3u+2,9u+5$ with grades $1,2$. By the restart rule and offset independence this gives, almost everywhere,
$$
             b(v)=\tfrac12 b(v/2)+\tfrac12 b(3v/2).
$$
For $B(y)=b(2^y)$, iteration gives $B(y)=\mathbb E B(y-m+\gamma Z_m)$ with $Z_m\sim\operatorname{Bin}(m,1/2)$. The total variation distance of $Z_m$ from $1+Z_m$ tends to zero by unimodality. Since B is bounded, compare the formulas at y and $y+\gamma$ to get $\gamma$-periodicity almost everywhere. The original equation gives period one as well. Irrationality of $\gamma$ forces a constant, for example by Fourier uniqueness on the circle. All translations used here are countably many and preserve null sets. By the triple identity the signed density for any ordered pair is now
$$
                          c(k_j-k_i)                               \tag{5}
$$
for a single subsequential constant c.

### Removing orientation

On the tape write $d_m$ for the signed grade difference at date m, and $\sigma$ for fusion time. The difference is a martingale with steps at most one in magnitude. Its absolute first moment increases by the probability of a tie with odd displacement at each date, as in [Local §2][L]. The expected number of such ties is finite by Ties §2. Write $H=\lim_m\mathbb E|d_m|$.

For fixed m condition on the first m source bits. Put the smaller grade at m first, breaking ties arbitrarily. If the two true labels differ, replacing their unsigned disagreement by the signed test in this order costs at most twice the indicator of a grade tie between m and N followed by no fusion by $\lfloor3n/4\rfloor$. Include the initial date m. Restarting at that first tie and using the tie displacement moment and uniform fusion bound in Ties gives scaled limsup cost
$$
          C\mathbb E[1_{\sigma>m}(1+\sqrt{\log(2+V_m)})]=o_m(1).
$$
This follows by Cauchy–Schwarz as in §2, with the tape residual bound uniform in m for the fixed starting charts. No conditional independence of the labels is used. After the m-bit prefix the new base is the high part of x in a fixed scaled interval, with fixed integer offsets. Hence (5) gives $c\mathbb E|d_m|$ for the limiting scaled signed comparison in this order. Letting m grow proves that the scaled **unsigned** disagreement tends to $cH$ on the extracted subsequence.

The same argument works with a fixed finite prefix condition, averaging H on that condition. In particular for bit a, partition by the first $a+1$ bits and restart after them. Through date a the two parities agree at every earlier date and differ at date a. Thus $|d_{a+1}|=1$, proving $J_a\ge1$. For displacement D the same argument works at date $v_2(|D|)$, giving $H_D\ge1$. Finite expectations and existence follow from the finite restart charts.

## 5. Calibration on ordinary rotations

For uniform $v\in[0,1)$ let $U=2^{n+v}$ and use the aligned columns of [Octave §3](OCTAVE.md),
$$
        p_i=\lfloor v+\gamma i\rfloor,\qquad X_i=\lfloor3^i U/2^{p_i}\rfloor.
$$
Only row zero is needed. Write $P_n(r)=\Pr(f(X_0)\ne f(X_r))$. On the extracted subsequence, for each fixed r,
$$
                 \lim_n\sqrt n\,P_n(r)=c H(r),\quad
                         H(r)=\mu r+O(1).                          \tag{6}
$$
Here $H(r)$ denotes the mean of the tape absolute-gap limits at activation of the later column, distinct from the fixed translation constant $H_D$. To justify the chart limit, split by $p_r$, the first $p_r$ digits of $\lfloor U\rfloor$ and the fractional part of U at the finitely many breakpoints determining the second intercept. At common $p_r$ the fresh variable is $\lfloor U/2^{p_r}\rfloor$, and the grades are $Q_{p_r},r$. This variable ranges over a fixed scaled interval with log density up to vanishing endpoint and discretization errors of order $O_r(2^{-n})$. Indeed integrate $1/(U\log2)$ over the fractional pieces in each block, replacing U in the denominator by the block's left endpoint. The sign observation in §4 may shift by $p_r$ since r is fixed. Thus the unsigned result there applies. The finitely many pieces have exactly the limiting tape weights of Octave §3.

The mean signed gap at activation is $r-\mathbb E p_r/2=\mu r+O(1)$. Its negative part has bounded expectation uniformly in r by binomial tails. The increase in expected absolute gap after activation is bounded uniformly as well. The expected number of subsequent effective ties is $O(1+\sqrt{V_0})$ conditionally by the tie moment and absorption estimates in Ties §2, where $V_0$ is the normalized displacement at activation. Its square-root moment is uniformly bounded by Octave §3. This proves (6).

Fix $s>0$ and r. Set $m=\lfloor s\sqrt n/r\rfloor$, $R=mr$. Count the m links between row-zero columns $0,r,\ldots,R$ that have not fused at common $N=\lfloor n/2\rfloor$, giving F. Let I indicate nonfusion of the extremes at N. If there is only one unfused link, its label disagreement equals that of the extremes. If there are more, bound the excess by $F\le2(F-I)$. By stationarity,
$$
         0\le mP_n(r)-P_n(R)\le2\mathbb E(F-I).
$$
For each link rebase at its left column and reduce the observation to $N-\lceil\gamma R\rceil-1\sim n/2$. The sharp limsup of Ties (1) at fixed r applies to the charts at activation as above. The mean absolute gap is $\mu r+O(1)$ and the displacement cost has bounded expectation. For the extremes, at $p_R$ the gap divided by $\sqrt{N-p_R}$ tends in probability to $\sqrt2\mu s$ by the marginal binomial law. The moving-gap estimate of Ties applies to the remaining tape uniformly in the intercepts. Therefore
$$
      \limsup_n\mathbb E F\le\sqrt2\kappa\mu s+O(s/r),\qquad
      \liminf_n\mathbb E I\ge\operatorname{erf}(\sqrt2\mu s).
$$
These constants refer to **early nonfusion**. For the actual labels [Arcsine (2)][A] gives
$$
               P_n(R)\longrightarrow 2V\operatorname{erf}(\mu^{3/2}s).
$$
This uses ordinary labels on the circle, with $R/\sqrt n\to s$. Taking n through the subsequence and then $r\to\infty$ yields
$$
  0\le c\mu s-2V\operatorname{erf}(\mu^{3/2}s)
       \le 2(\sqrt2\kappa\mu s-\operatorname{erf}(\sqrt2\mu s)).
$$
Divide by s and take $s\downarrow0$. We obtain $c=2\kappa V\sqrt\mu=2KV$. Every extracted subsequence gives this coefficient. This proves (1) for true labels.

## 6. Keeping deadlines, arbitrary fixed displacements and meeting clocks

The deadline transfer of [Octave §5](OCTAVE.md) extends to any fixed displacement D by using rows $0,D$ there. We give the details of what changes. Activation residuals have magnitude at most $1+|D|$ and hence uniformly bounded square-root moments for fixed D. The first-k-bits independence in Octave §4 is unchanged since both pairs are translates of the same two-row pattern, and their survival probabilities are $O_D(1/\sqrt k)$. At common $2k$ and L the binomial tails and the powers in the residual exceptions are unchanged up to constants. The summable bound for the two-column comparison follows with a D-dependent constant. The spanning tree uses the within-column link of separation D, so the error in (2) of that section is $o_D(r)$ with the same leading term. All deadlines and extreme estimates in §5 of that note are unchanged, including the row-zero extremes. This proves an $o_D(1/\sqrt n)$ probability of changing the disagreement indicator, even if the two labels can both change more frequently. A toggle is one of the two displacements $\pm 2^a$, so a union bound suffices.

For (2), let $\mathcal C$ be the countable set of components of positive integers. Each component label is T-invariant and has a natural mean by [Renewal (2)][R]. Denote by $\mathcal C_B$ the finite set of components containing an integer through B. By [Renewal §3][R],
$$
 \lim_{B\to\infty}\limsup_n
   \Pr[\text{no visit to }[1,B]\text{ by }d_n-O(\sqrt n)-L_B]=0            \tag{7}
$$
for any fixed finite $L_B$ at each B and any fixed constant in the $O(\sqrt n)$ allowance. In particular $\sum_C w_C=1$ by considering the mass of $\mathcal C_B$.

For each B use as exceptional condition in Octave §5 the absence of such a visit by $d_n-L_B$. If a row agrees at the common cut with an extreme, absence transfers with the same $p_R$ allowance there, since no start has visited $[1,B]$ by N for n sufficiently large at fixed B. The constants in the prefix estimates are independent of B. The only extra term in the bound for the number of occupied blocks is the probability of an exceptional extreme. It vanishes by (7) on taking B to infinity **after n, before the block length and the diffusive spacing limits**. Thus
$$
 \lim_{B\to\infty}\limsup_n\sqrt n\,\Pr[
      \text{unfused by N and at least one arm exceptional}]=0 .
$$
Here and in (7) a vanishing upper limit in B suffices, without any monotonicity in $L_B$.

Choose $L_B$ as the largest required free-clock meeting budget among pairs in $[1,B]$ belonging to the same component. This is finite without any effective estimate. When neither arm is exceptional, nonmeeting through $d_n$ is exactly disagreement of component labels, each then in $\mathcal C_B$. Coarsen the labels to the components in $\mathcal C_B$ and one remaining class. Any discrepancy between this finite-label test and the finite nonmeeting test requires nonfusion by N and an exceptional arm. For the finite partition apply (1) to each class indicator and sum, dividing by two. The result is $KH_1$ times one minus the sum of the squared class masses. Let B grow to prove (2).

## 7. Scope and a size check

The transferable information in (1) is the **factorization** of the leading coefficient into an ordinary label variance and a binary comparison constant. The latter is positive and does not know the target. A bound solely on the prefix merger process cannot give a zero leading constant for 1 and a positive one for 5. A possible use of the law is to test a proposed upper estimate on the fixed-bit comparison for 1 against the independent target 5 control. Establishing this upper estimate for 1 remains the missing step.

[constants.py](constants.py) computes **finite** tape constants and verifies the grade-tie increment identity and the arithmetic behind the reference restart. It does not certify any of the analytic inputs.

### Rate for the binary constants

For each fixed chart the finite expectations increase to H with error $O(m^{-1/2})$ under Ties. To see this put $a=\lfloor m/2\rfloor$ and let $R_s$ be the sum of the square roots of the absolute residuals at date s. The normalized displacement satisfies $\sqrt{V_s}\le R_s$. Conditional contraction with $\chi=(1+\sqrt3)/(2\sqrt2)<1$ gives
$$
         \mathbb E[R_m\mid\mathcal F_a]\le\chi^{m-a}R_a+C.
$$
The remaining increase of the absolute first moment counts expected future effective ties. Conditional on the prefix through m it is at most $C1_{\sigma>m}(1+R_m)$ by the first-tie moment and absorption bounds of Ties §2. Enlarge this survival event to $\sigma>a$ **before** conditioning at a. Its expectation is then bounded by
$$
          C\Pr(\sigma>a)+C\chi^{m-a}\mathbb E R_a=O(m^{-1/2}).
$$
Fixed bit conditions cost a finite restart as in §4. This is an order estimate on the binary calculation only. It gives neither an explicit error constant at the depths below nor a rate for the ordinary integer limit.

| m | Translation 1 | Translation 3 | Toggle 0 | Toggle 1 | Toggle 4 |
|---:|---:|---:|---:|---:|---:|
| 8 | 1.4140625 | 1.6328125 | 1.0625000 | 1.3281250 | 1.2031250 |
| 12 | 1.5649414 | 1.8974609 | 1.1611328 | 1.5039062 | 1.5927734 |
| 17 | 1.7262268 | 2.1567535 | 1.2782898 | 1.6886902 | 1.9679871 |

Entries are the finite absolute moments rounded to seven decimals. In particular the adjacent and low-bit tests are distinct comparisons, even though both already have a positive constant after their first bit.

[C]: https://github.com/GettysburgResearch/collatz/blob/76b7c082ebbdb03791693a75e74c770e410cee03/research/tate-20261220/adjacent/CURRENT.md
[L]: https://github.com/GettysburgResearch/collatz/blob/76b7c082ebbdb03791693a75e74c770e410cee03/research/tate-20261220/adjacent/LOCAL.md
[T]: https://github.com/GettysburgResearch/collatz/blob/1a502e7693f7783b56fdfd5b3653688060bfedb8/research/tate-20261220/adjacent/TIES.md
[R]: https://github.com/GettysburgResearch/collatz/blob/53e2364c888d9e88967a981e0a744b37adb21180/research/complexity-20261220/flip_audit/RENEWAL.md
[A]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ARCSINE.md
