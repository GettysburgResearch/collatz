# Signed comparisons at fixed offsets

**PROPOSED, source-qualified.** We prove a linearity statement for rare comparisons. The arithmetic input is the *real signed estimate* [PR 239, Signed §1 (2)][signed], with its pressure assumptions. For the binary tape we use [Ties](TIES.md). Identifying the linear coefficient is a separate step in [Local](LOCAL.md). No conclusion that the integer labels must agree is assumed.

## 1. Charts and observables

Use the rational shortcut T of [Rotation](ROTATION.md). A chart of grade k starts at $x=a/3^{n-k}$, where $3\nmid a$, $a>0$. In this file it is essential that a is **unrestricted at two**. Given $k,h\ge0$, an integer D, and a fixed bounded interval I of positive length, take x uniformly in this grid on I, with both
$$
                  x,\qquad y=3^h x+D
$$
positive there. The second input lies at grade $k+h$. The grade at any subsequent date is the initial grade plus the number of odd departures. For fixed parameters take n large. After the grade reaches n, finish the halving run and stop at the first odd state. Denote this positive odd integer by Y and the elapsed number of shortcuts by L. This agrees with stripping initial factors of two, then taking exactly $n-k$ odd returns in the first arm, and similarly in the second. At a common date $N=\lfloor n/2\rfloor$ let q be the current grade. Record a triple $Z=(q,Y,L)$. The labels of two arms agree if their classes have fused by N.

Take any sequence of **antisymmetric** real functions $\Phi_n(Z_1,Z_2)$ bounded by one. They must be invariant under adding a common integer to both L coordinates, and vanish when $(Y_1,L_1)=(Y_2,L_2)$. They may depend on the grades at N, e.g. the sign of $q_2-q_1$ times a symmetric bounded test of the terminal records, with that test zero on identical records. Call
$$
      J_n(k,h,D;I)=\sqrt n\,\mathbb E_I \Phi_n(Z_1,Z_2).
$$

**Linearity.** From any subsequence extract a further subsequence and a single scalar c such that, for all fixed charts and intervals,
$$
                        J_n(k,h,D;I)\ \longrightarrow\ c h .       \tag{1}
$$
For tests depending on the grades at N we additionally require that the test be unchanged if both records are taken a bounded number of steps earlier, **provided the sign of the grade difference does not change**. Precisely, we allow dependence on $(q_1,q_2)$ only through $\operatorname{sgn}(q_2-q_1)$. No continuity in the physical parameter or in the terminal marks is imposed. In (1) h is the **initial** grade difference, independent of D and I.

### Common cuts and subsequences

For a finite collection $3^{h_i} x+D_i$ of fixed charts based on x at grade k, joint fusion estimates on the first $\lfloor 3n/4\rfloor$ steps agree with the Haar tape to exponentially small total variation error. Count the allowed numerators in each binary residue of x, using the odd denominator and the exclusion modulo three. The accumulated error is $O_I(2^{3n/4}3^{k-n})$. Class equality is determined at equal grades by the exposed bits as the common unread term cancels. At fusion before this cut the remaining clocks to grade n and the landings agree. Consequently
$$
   \limsup |J_n(k,h,D;I)|\le C(1+h+\sqrt{\log(2+|D|)})             \tag{2}
$$
by Ties (1), independent of I and k. This applies also after taking absolute values **inside** the expectation. In general the same bound applies for the sign tests even if the sign date differs by a fixed integer. A change of this date by any fixed number costs $o(1)$ in the scaled comparison. Indeed a sign change requires a bounded grade gap at the earlier date and the arms still distinct. The latter costs $O(1/\sqrt n)$. Restart there, leaving order n further dates before $3n/4$. The conditional scaled cost of no fusion is $O(1+\sqrt{\log(2+V)})$ at bounded gap, with V the normalized displacement. This quantity has bounded second moment by the real shadow argument of Ties §4. Cauchy–Schwarz gives the assertion. In particular a bounded **common** advance of both arms is allowed in a recurrence after specifying the consumed binary prefix.

For three arms, scaled expected comparisons add up to $o(1)$ error along a chain:
$$
              \Phi_n(1,2)=\Phi_n(1,3)-\Phi_n(2,3)                 \tag{3}
$$
unless all three classes are distinct at N. Apply Ties §4. This remains true when the shifts are selected on finitely many real pieces or according to a fixed finite binary prefix. One can subdivide and bound the exceptional event by the finitely many unconditional estimates. For extraction in (1), first take a diagonal subsequence for the countably many parameters and rational intervals. For each chart, multiplying limiting averages by interval length gives a signed interval function dominated by a fixed constant times length, by (2). Its primitive is Lipschitz and hence it has a bounded measurable density $K_{k,h,D}(x)$. Approximating intervals by rational ones using (2) gives the same convergence for every fixed real interval. Grids at endpoints of intervals have exponentially small cost. We identify densities almost everywhere.

## 2. Why two translates have zero signed comparison

We claim
$$
                    K_{k,0,D}(x)=0 .                               \tag{4}
$$
Here x and $x+D$ have the same numerator residue modulo $3^{n-k}$. Choose any fixed $m\ge1$ and introduce a third arm R at grade $k+m$ with the odd representative of that numerator modulo $3^{n-k-m}$ divided by $3^{n-k-m}$. The same R works for both translates. It equals $3^m x+$ an integer on finitely many real pieces split by the parity of the starting numerator. Thus (3) reduces (4) to a difference of comparisons with R from the two physical intervals I and $I+D$. In particular the difference is a signed **one-arm** average. It matters that the new comparison still has a small probability of being nonzero.

Write $d=n-k$ and let the signed starting density be
$H=(\mathbf1_I-\mathbf1_{I+D})/|I|$. Run the input to its first odd state after m odd departures, at time t, with output $v=b/3^{d-m}$. Then
$$
                  a\equiv 2^t b\pmod{3^{d-m}} .
$$
It follows that the reference R is determined by $(t,v)$. The first observation is also determined by these data when $t\le4m<N$. In particular its grade at N is known by continuing from v. There is no averaging the two clocks independently.

The exceptional part $t>4m$ has scaled limsup $O_I((1+m)e^{-c_0m})$ for some $c_0>0$. Indeed on a Haar tape this prefix event costs $O(e^{-c_0m})$ by the binomial tail, counting bits through date $4m$. Conditional on that prefix the chart with R has gap $O(m)$ and logarithm of $2+V$ of order $O_I(1+m)$ deterministically, by the real shadows starting in a fixed bounded interval and $(0,2)$. Apply Ties through $3n/4$ to the remaining dates. Equivalently average over the real pieces fixing R and the finitely many prefixes for fixed m before sending n to infinity. A discrepancy of normalizations for the two input intervals is exponentially small in n for fixed m.

For $t\le4m$ let $H_{m,t}$ be the real density obtained by pushing H along fair shortcut words stopped at this odd state, retaining t. This uses an initial geometric number of zero departures followed by m geometric gaps. The fair bits are independent of the real seed. The power estimate we need is
$$
                   \sum_{t\le4m}\|H_{m,t}\|_1\ll_{A,I} m^{-A}
                            \quad\text{for every fixed } A.        \tag{5}
$$
For an initial run of l zero departures the normalized rescaled starting density is $2^l H(2^l v)$ with mass zero and variation $O_I(2^l)$. Its mixture weight is $2^{-l-1}$. For $l\le C_A\log m$ apply [Signed §1 (2)][signed] with the resulting polynomial bound, and for larger l use sum-norm contraction and the geometric tail. This explains why we need the signed theorem retaining the **exact clock**. The restriction to trit units needs no additional equidistribution theorem.

Here are the details of passage back to the grids. A length-t parity word w with m ones has output $(3^m x+C_w)/2^t$, where $C_w$ is its ordinary affine numerator. Its input for a given v is $(2^t v-C_w)/3^m$. The fair weight through date t, including the requirement that the endpoint be odd, is $2^{-t-1}$ per word. Thus
$$
          H_{m,t}(v)=\frac{1}{2\cdot3^m}
                     \sum_{w} H\left((2^t v-C_w)/3^m\right).
$$
All length-t words with m ones are included. Indeed there are exactly l initial zero departures before the first one and each successive gap is thereby specified, the last ending at date t. At an odd grid endpoint with $3\nmid b$, every positive inverse is legal. Reverse the parity word, using $2z$ or $(2z-1)/3$; each predecessor has the required parity, and the numerator identity $a=2^t b-3^{d-m} C_w$ preserves the unit condition. Equivalently forward positivity follows from positive input. The signed normalized grid push is therefore, up to the input normalization error, the sum over odd unit b with weights $3H_{m,t}(v)/3^{d-m}$. These weights use initial grid density $2\cdot3^d/3$ and terminal grid density $3^{d-m}/3$.

For each fixed m,t this is a finite step density. On each of its real intervals subdivide further so that $R=2^t v+B$ with fixed integer B. This is possible since $t\ge1$ and the canonical odd representative requires odd B. At common time t the reference has read the t fixed bits of B, and its state is $3^q v+c'$ for its count q, with integer $c'$. The arm at v has the same base grade $k+m$ as the initial reference, and the reference has now added q. Consume the fixed odd bit of v as well. Restricted to each fixed interval of v the unread bits are fresh up to the prefix comparison error. Both real shadows are at most $\exp(O_I(1+m))$, giving conditional scaled cost $O_I(1+m)$ for nonfusion by $3n/4$, independently of the lengths of the intervals in the limsup in n. Thus the scaled difference on all $t\le4m$ is bounded in limsup by $O_I(1+m)$ times (5). This uses the small comparison probability **before** applying the signed bound; multiplying an unscaled total variation error by $\sqrt n$ would be invalid. Let m grow. This proves (4).

## 3. A scalar gradient

Apply (3) to $x,3^h x+D,3^h x+D'$ and use (4) on the last two. Indeed $3^h x+D$ takes the uniform unit grid at its indicated grade on the transformed interval: the numerator changes by a multiple of $3^{n-k-h}$. Hence $K_{k,h,D}$ is independent of D on its domain. Comparing $x,x+1,3^h(x+1)$ in the same way shows the resulting density is periodic of period one. Write $b_k(x)=K_{k,1,0}(x)$. Applying (3) successively gives
$$
          K_{k,h,D}(x)=\sum_{i=0}^{h-1} b_{k+i}(3^i x).             \tag{6}
$$
There is an absolute bound on all $b_k$ by (2).

Now run $x,3x$ for one common shortcut. On an even input the pair becomes $x/2,3x/2$. On an odd input it becomes $v=(3x+1)/2,\ 3v-1$. Each first image conditionally fills the transformed interval on the **whole** appropriate unit grid up to endpoints, by the two numerator formulas. Both branches have limiting weight $1/2$ with exponentially small errors. The shift of the grade observation by one date is harmless by §1. Thus
$$
           b_k(x)=\tfrac12 b_k(x/2)+
                        \tfrac12 b_{k+1}((3x+1)/2).
$$
Average this identity at x and $x+1$. With $P b(x)=(b(x/2)+b((x+1)/2))/2$, this says $b_k(x)=(P b_k(x)+P b_{k+1}(3x))/2$. Therefore for integer frequency l,
$$
      \widehat b_k(l)=\tfrac12\widehat b_k(2l)
                 +\tfrac12\mathbf1_{3\mid l}\widehat b_{k+1}(2l/3).
$$
For $3\nmid l$ iteration kills the coefficient. Induction on $v_3(l)$ then kills every nonzero coefficient. At zero the means of successive functions are equal. The functions are bounded so Fourier uniqueness proves $b_k=c$ almost everywhere, giving (1).

The same proof works for a fixed initial real interval split into finitely many pieces and a fixed common binary prefix, by restarting **after** that prefix. In this use the initial gap in (1) is the signed gap at restart, since swapping the two chart positions negates the comparison. The fresh base fills an interval of a full unit grid: after l specified initial bits the numerator of that base has the form $(a+3^{n-k-q}C)/2^l$ at grade $k+q$. There is no remaining parity condition if one has not specified the next bit.

[signed]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/angle/SIGNED.md
