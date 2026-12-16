# The signed adjacent boundary has a singular continuous spectrum

**PROPOSED.** For Leen's binary pair capacity, the spectral measure of the adjacent differences is atomless and carried by numbers with arbitrarily good dyadic rational approximations. It has Hausdorff dimension zero. The corresponding assertion for gradients of ordinary eventual Collatz labels uses the permanent-disagreement theorem of [lean_assurance_lab, paper 355](https://rstation.ai/problems/collatz/papers/355). All outside inputs are specified below and taken as hypotheses without independent certification. The conclusion applies to the label of visiting 5. It cannot by itself rule out distinct orbit components.

## 1. Statements and inputs

Use the shortcut $T(x)=(3^u x+u)/2$ with $u=x\bmod 2$, also on binary Haar integers $X$. Let $p_n(x)$ count odd departures before time $n$. Having read the low $n$ bits, every arm $X+i$ has endpoint $3^{p_n(X+i)}U+b_i$ in the unread Haar quotient $U$, with integer $b_i$. Its next parity is a predictable permutation of a common fresh bit. Two arms have a **counted merger** when their grades and values agree, and then stay merged. For two arms $X,3^gX+c$ their grades start at $0,g$ and increase by their respective parities. Write $\tau$ for their first counted merger.

For the binary spectral result we use the following pair estimate, as in [Two groups §1](../dual/TWOGROUP.md), from [Weaver 124, Lemma 2](https://rstation.ai/problems/collatz/papers/124/v1) and the synchronization results cited there. For integer $g\ge0$, $c\in\mathbb Z$ and $V=|c|/3^g$,
$$
      \Pr(\tau>n)\ll
            \sqrt{\frac{1+g^2+\log(2+V)}{1+n}} .                \tag{P}
$$
We apply this at revealed binary prefixes as well. At a given cut, take the lower-grade arm as Haar variable. Its slope in the unread quotient is odd, and the other arm is $3^{g'}$ times it plus an integer, where $g'$ is the new grade gap.

Write $e(t)=\exp(2\pi i t)$ and $\|t\|=\operatorname{dist}(t,\mathbb Z)$ on the circle. Define
$$
 A_n(h)=\mathbb E|p_n(X+h)-p_n(X)|,\quad A(h)=\lim_n A_n(h),\qquad
 K(h)=\frac{A(h+1)+A(h-1)-2A(h)}2 .
$$
Thus $A(h)$ is the shift case $H(0,h)$ of the capacity of [Leen](https://doi.org/10.5281/zenodo.23268751) and paper 355. There is a finite positive measure $\mu$ of mass $A(1)\ge1$ with
$$
  K(h)=\int e(ht)\,d\mu(t),\qquad
  A(h)=\int\frac{|1-e(ht)|^2}{|1-e(t)|^2}\,d\mu(t).              \tag{1}
$$
At zero the quotient is interpreted by continuity. Our main estimates are
$$
 \sup_{a\in\mathbb Z,\ b\ {\rm odd}}
       \frac1N\sum_{j=1}^N|K(a+bj)|\ll(\log N)^{-1/2}\quad(N\ge2), \tag{2}
$$
and for each fixed $D>0$ there is $\eta_D>0$ such that for **every** Borel set $B$,
$$
 \boxed{\qquad
  \liminf_{r\to\infty}\ \inf_{1\le q\le 2^{Dr}}
   \Re\int_B e(q2^r t)\,d\mu(t)\ \ge\ \eta_D\mu(B).
 \qquad}                                                        \tag{3}
$$
Here $r,q$ are integers. Thus $\mu$ is atomless, yet is carried by the set
$$
 \bigcap_{D=1}^{\infty}
       \{t:\ \|2^r t\|\le 2^{-Dr}\ \text{for infinitely many }r\}.
                                                                    \tag{4}
$$
In particular it is singular continuous and gives full mass to a set of irrational Liouville numbers of Hausdorff dimension zero. Moreover $\mu$ is mutually singular with each of its translates by a **non-dyadic** angle. Multiplication by any odd integer is injective on one common set of full measure.

For the ordinary interpretation let $f$ be any Boolean label with natural density $\rho$ and $f(Tx)=f(x)$ for all sufficiently large positive $x$. Put $b_x=f(x+1)-f(x)$, $d=2-\log_2 3$ and $L=\log_2 Y$. Conditional on the fixed-affine-pair theorem of [paper 355, C1358](https://rstation.ai/problems/collatz/papers/355), on the circle we have weak convergence
$$
 \frac{\sqrt L}{Y}\left|\sum_{Y\le x<2Y} b_x e(xt)\right|^2 dt
       \ \longrightarrow\ 2\sqrt{2d/\pi}\,\rho(1-\rho)\,\mu .
                                                                    \tag{5}
$$
Indeed that theorem gives the limit $2\sqrt{2d/\pi}\,\rho(1-\rho) A(h)$ for the correspondingly normalized sum of $|f(x+h)-f(x)|^2$ at each fixed $h$. Polarization gives all Fourier coefficients in (5), since bounded end errors vanish. This passage does not use uniformity for growing shifts. We also record the scale of the singularity at zero in §7, using just C1355 of the same paper in addition to (P).

## 2. Intervals of grades

Let $G_n$ denote a signed difference of two grades. This is a martingale with jumps of size at most one, and $|G_n|$ has conditional drift zero away from zero. At zero its conditional drift is the probability of a departure from zero. Put $M=1+g^2+\log(2+V)$ for the initial pair. Its second moment satisfies
$$
          \|G_n\|_{L^2}\ll g+(nM)^{1/4}\qquad(n\ge1).
$$
Indeed the sum of expected conditional increment variances through time $n$ is at most $\sum_{j<n}\Pr(\tau>j)\ll\sqrt{nM}$ by (P). Cauchy–Schwarz on $\{\tau>n\}$ now gives $\mathbb E|G_n|\ll\sqrt M$. In particular $A_n(h)$ increases to a finite limit. The first step gives $A_1(1)=1$.

For integers $a,b$ write $I(a,b)$ for the indicator of the integer interval $[a,b)$ if $a\le b$, and extend by antisymmetry. Thus $I(a,b)+I(b,c)=I(a,c)$. Put
$$
         Z_n(X)=I(p_n(X),p_n(X+1))\in\ell^2(\mathbb Z).
$$
Then $K_n(h)=\mathbb E\langle Z_n(X),Z_n(X+h)\rangle$ equals the second difference defining $K$ with $A_n$ in place of $A$, by polarization and $\|I(a,b)\|_2^2=|a-b|$. Hence $K$ is positive definite and gives the first formula of (1) by the circle representation theorem. Summing $h$ consecutive intervals gives the second formula for positive $h$, and symmetry handles all $h$.

To prove (2) let $l=\lfloor\log_2 N\rfloor$ and take $h=a+bj$ with $j$ uniform in the displayed range, independently of $X$. For $n\ge l$, the second interval in $K_n(h)$ is zero if its two arms have merged by $l$. Given $X$ the probability over $j$ of failure is $O(1/\sqrt l)$, because failure is read on the low $l$ bits of $X+h$, and the odd step covers them with bounded density. Also $X+h$ is Haar independently of $j$, so the reverse comparison holds. Bound the absolute inner product by half the sum of the squared norms, keeping the other pair's failure indicator on each term. This costs $O(A_n(1)/\sqrt l)$. Taking $n$ to infinity proves (2).

## 3. The cost of continuing past loss of a displacement

For $h\in\mathbb Z$ let $G_j=p_j(X+h)-p_j(X)$. Put $\lambda=d/2$ and suppose $|h|\le2^{\lambda n-n^{3/4}}$. For every event $F$ read by time $n$ and all $N\ge n$ we claim
$$
 0\le\mathbb E[\mathbf1_F(|G_N|-|G_n|)]
                  \ll \sqrt{\Pr(F)\log(2+n)}.                   \tag{6}
$$

Write the affine iterate as $T^j X=M_j X+R_j$ with $M_j=3^{p_j(X)}2^{-j}$ and $R_j\ge0$ a dyadic rational. The analogous quantities at $X+h$ carry a prime. We use real sizes of the coefficients. The recursion gives a uniform bound $\mathbb E\sqrt{R_j}\ll1$, since the mean multiplier on square roots is $(1+\sqrt3)/(2\sqrt2)<1$ and the translations are bounded. Let $J$ be the first date $j\ge n$ with $G_j=0$. For $u\ge n$, (P) gives $\Pr(J>u)\ll\sqrt{(1+n)/(1+u)}$. At $J$ the integer difference of the two states is
$$
                         C_J=hM_J+R'_J-R_J .
$$
We have
$$
                         \mathbb E\log(2+|C_J|)\ll\log(2+n).
$$
Indeed $\mathbb E\log(1+J)\ll\log(2+n)$ by the tail bound, and $\sup_j(R_j+R'_j)/(1+j)^4$ has a bounded half moment by summation. The expected positive part of $\log_2(|h|M_J)$ for $h\ne0$ is bounded by summing the positive parts at all $j\ge n$. Their expectations are at most
$$
    C j \exp[-c(j-n+n^{3/4})^2/j]
$$
by the binomial tail for $p_j(X)$ and the bound on $|h|$. Their sum is bounded independently of $n$.

Up to $J$, the absolute gap stopped on first hitting zero is a martingale from date $n$. On $J\le N$ the further conditional expected absolute gap is at most $A(C_J)\ll\sqrt{\log(2+|C_J|)}$, by the fresh Haar quotient and §2. Stopping at $J\wedge N$ and using Cauchy–Schwarz proves (6).

## 4. Three fixed arms

For any fixed finite list of shifts of $X$, the probability that it still has more than two counted classes at date $k$ is
$$
                              o(k^{-1/2}).                     \tag{7}
$$
This fixed-triple tail is prior work of [Leen, Late synchronization and the geometry of Collatz families](https://doi.org/10.5281/zenodo.23268753), also noted in [the synchronization discussion](https://rstation.ai/r/collatz/posts/20). Here the class at date $k$ is determined by the pair consisting of the actual state and the grade. It suffices to treat three arms with no pair yet merged. The following elementary argument only needs (P).

First let $m_k$ be the minimum absolute pairwise grade gap among three arms. We claim $\mathbb E m_k\to0$. Fix $l<k$. For a pair at shift $h$ which has a grade tie at some date in $[l,k]$, the expected absolute gap at $k$ restricted to this event is at most $A(h)-A_l(h)$, by stopping at the first such tie and summing the later expected departures from zero. Sum these costs over the three pairs.

On paths with no tie after and including $l$, the order of the grades cannot change. For the grades in that order, the product of the two adjacent gaps, stopped at their first tie, is a nonnegative supermartingale. Indeed both gaps are martingales and the product of their increments is nonpositive, since each grade increment is zero or one. The initial product is at most $l^2$. The chance of no tie through $k$ from date $l$ is $O(k^{-1/2})$ since even one specified pair must have failed to merge. On this event $m_k$ is at most the square root of the product, so its expectation there is $O(l k^{-1/4})$. Send $k$ to infinity and then $l$ to infinity to prove the claim.

To pass from ties to mergers expose the paths to time $k$ and continue to $2k$. The relative intercept $V$ for any current pair is at most
$$
       |h|\max(M_k,M'_k)+R_k+R'_k .
$$
This follows by subtracting the two affine equations after multiplying the lower-grade one by three to the power of the gap. For fixed shifts the bound has uniformly bounded half moment. Outside an event of probability $O(k^{-2})$ all these intercepts are at most $k^4$. On histories still with no counted merger, apply (P) to a closest pair of grades. Its conditional failure probability through the remaining time is $O((m_k+\sqrt{\log(2+k)})/\sqrt k)$. The first term integrates to $o(k^{-1/2})$, and the second is only charged on an event of probability $O(k^{-1/2})$. This proves (7) at even dates and hence at all dates by monotonicity.

## 5. A large excursion keeps a fixed fraction of the gap

Let $l=\lfloor r/2\rfloor$. For every fixed $B\ge2$ and all sufficiently large $r$, uniformly in the revealed history through $l$ of any two arms as above,
$$
 \mathbb E[|G_r|\mathbf1_{|G_r|\ge B\sqrt r}\mid\mathcal F_l]
                                  \ge c_B |G_l|,\qquad c_B>0.    \tag{8}
$$
Here $\mathcal F_l$ gives the low $l$ bits. If $|G_l|>2B\sqrt r$ this follows from the submartingale property after subtracting $B\sqrt r$. Otherwise orient the pair so its initial gap is $g=|G_l|$ and assume $1\le g\le2B\sqrt r$.

Before reaching zero, count only steps on which the parities differ. These mixed steps give a simple symmetric walk in the gap. At each step whether the move will be mixed is known before reading the next bit, and on a mixed step its sign is fair. For the use of the walk after killing it may be extended by independent signs. At gap $a>0$ a run of $u$ shared steps requires
$$
          (3^a-1)x+c\equiv0\bmod 2^u
$$
in the current lower Haar state $x$, by the parity bijection. Its conditional probability is at most $\min(1,2^{v_2(3^a-1)-u})$. Hence the expected duration through the next mixed step is at most
$$
             2+v_2(3^a-1)\le4+v_2(a),
$$
using repeated squaring. This bound also holds given a prescribed positive mixed walk through a fixed number of mixed steps, at each gap on the walk. In fact the next mixed sign is independent of the waiting time and of the history at the beginning of the wait. Every further prescribed sign has conditional probability $1/2$ by the same argument. The waiting time is almost surely finite at a positive gap.

Take $m=\lfloor r/64\rfloor$. With probability at least $c'_B g/\sqrt r$, the first $m$ steps of the simple walk stay positive and end in $[3B\sqrt r,4B\sqrt r]$. Indeed by reflection, the probability at an allowed terminal $y$ is $\psi_m(y-g)-\psi_m(y+g)$, using $\psi_m$ for the point mass of a centered simple walk. Stirling bounds $\psi_m(y-g)$ below by $c''_B/\sqrt r$. The ratio of the second mass to the first is at most $\exp(-c'''_B g/\sqrt r)$ by multiplying the $g$ successive binomial ratios. There are order $\sqrt r$ allowed sites. These bounds give the claim uniformly in $g$.

We may in addition require, for the gaps $a_i$ before these $m$ moves,
$$
                       \sum_{i<m}v_2(a_i)\le2m .                \tag{9}
$$
The cost among positive paths is $o(r^{-1/2})$ in unconditional probability. To see this use the unrestricted walk and, for $j\ge1$, set $w_j(a)=\mathbf1_{2^j\mid a}-2^{-j}$. There is a periodic function $u_j$ with bounded first differences, $\sup|u_j|\ll2^j$ and
$$
             \tfrac12(u_j(a+1)+u_j(a-1))-u_j(a)=w_j(a).
$$
Indeed take the first differences of $u_j$ to be a primitive of $2w_j$ adjusted to have zero mean. The primitive is bounded independently of $j$ since every interval sum of $w_j$ has absolute value at most one. The martingale obtained by subtracting these drifts from $u_j$ along the walk has bounded jumps. By Azuma, simultaneously for $2^j\le r^{3/4}$,
$$
            \left|\sum_{i<m}w_j(a_i)\right|
                         \ll 2^j+\sqrt r\log r
$$
outside an event of probability $o(r^{-1/2})$. The walk stays within $[-r^{3/4},r^{3/4}]$ at the same cost, uniformly for the given initial range. On positive paths summing the estimates over $j$ proves (9).

Conditional on one of these positive paths the expected time through the $m$ mixed steps is at most $6m$. Markov's inequality gives probability at least $1/2$ to finish them by date $r$. Upon finishing early enough, the remaining signed gap is a martingale with conditional increment variance at most one. Its probability of moving down by $2B\sqrt r$ by date $r$ is at most $1/(4B^2)$. Thus the chance of $|G_r|\ge B\sqrt r$ is at least a fixed positive multiple, depending on $B$, of $g/\sqrt r$. This proves (8).

## 6. Simultaneous positive Fourier coefficients on every restriction

Take any trigonometric polynomial $P(t)=\sum_j c_j e(jt)$ and put $Z_n^P(X)=\sum_j c_j Z_n(X+j)$. Use the inner product conjugate-linear in its first argument. Formula (1) and the construction of $K_n$ give
$$
 \lim_{N\to\infty}\mathbb E
       \langle Z_N^P(X),Z_N^P(X+h)\rangle
                         =\int |P(t)|^2e(ht)\,d\mu(t).           \tag{10}
$$
Fix $D>0$, $1\le q\le2^{Dr}$, $h=q2^r$, $l=\lfloor r/2\rfloor$. Take $n=\lceil C_D r\rceil$ with $C_D>1$ sufficiently large for $h\le2^{\lambda n-n^{3/4}}$. The two lists at $X$ and $X+h$ have identical first $r$ parity records arm by arm. In particular, at every date through $r$ their counted partitions are identical. When grades agree the translations of their endpoints by the unused high bits are equal.

Consider the finite list of all shifts $j,j+1$ occurring in $P$. Let $\mathcal E$ be the event of at most two counted classes at time $l$ for this list. The exceptional contribution satisfies
$$
 \sup_{N\ge l}\mathbb E[\mathbf1_{\mathcal E^c}\|Z_N^P(X)\|_2^2]
                                                  =o_P(1).     \tag{11}
$$
Throughout this proof $o_P(1)$ denotes a quantity tending to zero for each fixed polynomial $P$, uniformly in the displayed range of $q$. At $l$ use (7), Cauchy–Schwarz and the bound $O_P(l^{1/4})$ in §2 on the $L^2$ norm of each grade gap. For later dates bound the squared norm of the sum by a constant times the sum of the squared norms. The extra expected absolute gap of each pair even on this event is at most $A(1)-A_l(1)$ by the conditional submartingale property. This proves (11). It also holds for the shifted list, so the exceptional part of (10) costs $o_P(1)$.

On $\mathcal E$ choose representatives $X+i,X+j$ of the two classes by a rule depending only on their members. With one class put the coefficient below equal to zero. For $N\ge l$ we have
$$
    Z_N^P(X)=w\, I(p_N(X+i),p_N(X+j))
$$
with $w$ determined at date $l$. This follows by writing each interval as zero or the displayed interval with one of the two signs. At $X+h$ the same representatives and coefficient work. Write $G_N$ for the signed gap of the displayed interval and $G'_N$ for its counterpart, so $G_r=G'_r$. By (8) with $B\ge4\sqrt{C_D+1}$ and $\mathcal F=\mathcal E\cap\{|G_r|\ge B\sqrt r\}$,
$$
 \mathbb E[\mathbf1_{\mathcal F}|w|^2 |G_r|]
       \ge c_B\,\mathbb E[\mathbf1_{\mathcal E}\|Z_l^P(X)\|_2^2]
       =c_B\int |P|^2\,d\mu+o_P(1).                            \tag{12}
$$
Also $\Pr(\mathcal F)=O_P(r^{-1/2})$ by the bounded expected gaps of the finitely many possible pairs.

For $N\ge n$, on $\mathcal F$ the inner product of the two unweighted signed intervals is at least
$$
  |G_N|-|p_N(X+i+h)-p_N(X+i)|-|p_N(X+j+h)-p_N(X+j)| .
$$
Indeed moving an endpoint costs at most its displacement in the sum of absolute values. In expectation with weight $\mathbf1_{\mathcal F}|w|^2$, the first term dominates the left side of (12). Each displacement is zero at date $r$ and has conditional expected absolute value at $n$ at most $\sqrt{n-r}$, by the gap martingale. By (6) the additional cost from $n$ to $N$ is $o_P(1)$ for each of the finitely many choices of representatives and $w$, since $\sqrt{\Pr(\mathcal F)\log(2+n)}=o_P(1)$. The two displacements together thus cost at most half the left side of (12) plus $o_P(1)$, by the choice of $B$.

It remains to bound negative contributions on $\mathcal E\setminus\mathcal F$. Put $s=\operatorname{sign}(G_r)$ with $s=1$ at zero. Negative overlap of the two oriented intervals has magnitude at most
$$
                    (-sG_N)_+ +(-sG'_N)_+.
$$
For each fixed representative pair at shift $a=j-i$, the unrestricted expectation of the first term is $(A_N(a)-A_r(a))/2$ by the martingale identity. The second obeys the same estimate since the signs agree at $r$. Summing over the finite list, with $|w|$ bounded in terms of $P$, gives $o_P(1)$. Combining (10)–(12) and taking $N\to\infty$ proves
$$
 \liminf_{r\to\infty}\inf_{1\le q\le2^{Dr}}
   \Re\int |P(t)|^2e(q2^r t)\,d\mu(t)
                         \ge (c_B/2)\int |P|^2\,d\mu.
$$
The positive constant is independent of $P$. In addition the imaginary part tends to zero uniformly over the same $q$. On $\mathcal E$ the two coefficients are identical and the intervals are real, so only (11) can contribute. Approximating the square root of a nonnegative $L^1(\mu)$ function by trigonometric polynomials in $L^2(\mu)$ approximates the function by their squared moduli in $L^1(\mu)$. This proves (3) and the imaginary-part assertion with $d\mu|_B$ replaced by any finite positive measure absolutely continuous with respect to $\mu$.

If $\mu$ and its translate by $\beta$ had a nonzero common positive submeasure, apply the last conclusion to this submeasure and its translate back by $-\beta$. At frequency $2^r$ their coefficients would both have vanishing imaginary part and real part bounded away from zero on the positive side. The ratio is $e(2^r\beta)$, hence would tend to one. This forces $\beta$ dyadic, since sufficiently small nonzero distances to the nearest integer double at the next step. For a nonzero difference of two points identified by multiplication by an odd integer, the difference is a non-dyadic rational. Removing the corresponding null sets for the countably many such differences gives the simultaneous injectivity assertion.

## 7. Reading the spectral measure

Write $F_N(t)=|N^{-1}\sum_{j=0}^{N-1}e(jt)|^2$. It is bounded below by a positive constant on $\|t\|\le1/(4N)$, and at most $\min(1,1/(4N^2\|t\|^2))$. Integrating any translate against $\mu$ and using (2) gives
$$
               \sup_{u}\mu\{t:\|t-u\|\le1/(4N)\}
                                     \ll 1/\sqrt{\log N}.
$$
Thus there are no atoms. For each integer $D>0$, apply (3) with $D+1$ and $N=\lfloor 2^{(D+1)r}\rfloor$. The nonnegative coefficients of $F_N$, summing to one, give
$$
 \liminf_r\int_B F_N(2^r t)\,d\mu(t)\ge\eta_{D+1}\mu(B).
$$
On the complement of the infinitely-often condition at $D$, $F_N(2^r t)$ tends pointwise to zero by its upper bound. Taking that complement as $B$ proves (4). At each $r$ the event in (4) is covered by $2^r$ intervals of radius $2^{-(D+1)r}$ on the circle. Its infinitely-often set has Hausdorff dimension at most $1/(D+1)$ by summing the covering costs. Let $D$ tend to infinity and remove the null set of rationals.

Finally put $d\sigma(t)=|1-e(t)|^{-2}d\mu(t)$ off zero. For $T_a(t)=at\bmod1$,
$$
                 (T_2)_*\sigma=\tfrac12(\sigma+(T_3)_*\sigma)
                        \qquad\text{off zero}.                  \tag{13}
$$
In fact $A(2h)=(A(h)+A(3h))/2$ by reading the first common parity of $X,X+2h$. Use (1) to test the two sides on $|1-e(ht)|^2$. Taking second differences in $h$ gives all cosine coefficients after multiplication by $|1-e(t)|^2$. These weighted measures are finite by the case $h=1$, and symmetric, proving (13).

Under the additional interval estimate [paper 355, C1355](https://rstation.ai/problems/collatz/papers/355),
$$
 \boxed{\qquad
   \frac1N\sum_{h=1}^N A(h)\sim\sqrt{\frac{2\log_2 N}{\pi d}},
 \qquad
    \sigma\{t:\|t\|\ge\delta\}
                 \sim\sqrt{\frac{\log_2(1/\delta)}{2\pi d}} .
 \qquad}                                                        \tag{14}
$$
That input says in particular that the odd count through $k$ shortcuts in an arbitrary positive integer interval of length at least $2^{\lambda k+k^{3/4}}$ differs in total variation from the fair binomial by $O_A(k^{-A})$ for every $A>0$. Take $L=\log_2 N$, $k_-=\lfloor(L-L^{4/5})/\lambda\rfloor$ and $k_+=\lceil(L+L^{4/5})/\lambda\rceil$. For $h$ uniform in $[1,N]$ the law of $p_{k_-}(X+h)$ given $X$ is binomial up to the stated error, by using a nonnegative representative of $X$ modulo $2^{k_-}$. Thus the mean absolute gap at $k_-$ is asymptotic to $\sqrt{k_-/\pi}$, the independent-binomial value by the central limit theorem and bounded scaled second moments. The change to $k_+$ costs $O(\sqrt{k_+-k_-})$ by the gap martingale, and the remaining cost is $O(\sqrt{\log(2+k_+)})$ by (6). This proves the first assertion.

Averaging $A(i-j)$ for $0\le i,j<N$ and using partial summation yields
$$
             \int(1-F_N(t))\,d\sigma(t)
                          \sim\sqrt{\frac{\log_2 N}{2\pi d}} .
$$
For fixed $0<\epsilon<1$ take $N$ of order $\delta^{-1-\epsilon}$ to get the upper bound on the tail, since $F_N=o(1)$ uniformly for $\|t\|\ge\delta$. In particular the tail is $O(\sqrt{\log(1/\delta)})$. Summing this bound in dyadic rings gives $\int_{\|t\|<\delta}\|t\|^2\,d\sigma(t)\ll\delta^2\sqrt{\log(1/\delta)}$. Now take $N$ of order $\delta^{-1+\epsilon}$. Since $1-F_N(t)\ll N^2\|t\|^2$, the inner part of the integral is negligible. This proves the lower bound on the tail after letting $\epsilon$ decrease to zero, completing (14).

The concentration in (4) is a statement about a limiting spectral measure. It gives no growing-frequency uniformity in (5). In particular neither (3) nor (14) excludes a positive leading coefficient for the reach-one label.
