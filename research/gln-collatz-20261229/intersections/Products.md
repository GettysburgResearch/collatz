# Many-fold products keep low bits after conditioning on real size and date sums

**Proposed entropy theorem with an elementary proof.** The two types of measurement here are a real logarithm to the precision of the entire state and a 2-adic unit. They have to be tested *jointly*. A very small set of real log sums need not force the same collapse in the low bits. No cycle exclusion is claimed.

Use $T(x)=(3^ex+e)/2$, $e=x\bmod2$, $\gamma=\log_2 3$, $\theta=H_2(1/\gamma)$. Logs and Shannon entropies are binary. Let $x_i=T^i(x_0)$, $0\le i<K$, be distinct positive integers, and suppose
$$
             1\le x_i\le 2^{N+o(N)},\qquad
                 \log K=(\delta+o(1))N,\qquad \delta>0.          \tag{1}
$$
There is no lower bound on the minimum in the first statement.

Fix $0<\alpha<\min(1,\delta/\theta)$, set $n=\lfloor\alpha N\rfloor$ and $F_i=2x_i+1$. Let $L_i$ be labels in any abelian group with the range of each fixed signed sum of labels of size $2^{O_s(N)}$, $s$ the number of summands. In fact this last property follows immediately from (1). We require
$$
       H(L_{I+1}-L_I)=o(N),\qquad
       H\left(\sum_{j=1}^{s}\pm L_{I_j}\right)
                   \le C N+o_s(N)                                \tag{2}
$$
for a **common** constant $C$ for all fixed $s$ and signs. Here all $I_j$ are independent uniform dates and $I+1$ uses a cyclic endpoint. Only the first, one-step difference in (2) uses coupled dates.

**Theorem.** For every $\epsilon>0$ there is a fixed $s_0$ such that for $s\ge s_0$ fixed, and any choices of signs $\sigma_j\in\{-1,1\}$,
$$
 H\left(\prod_{j=1}^s F_{I_j}^{\sigma_j}\bmod 2^n\ \middle|\
                      \sum_{j=1}^s\sigma_j L_{I_j}\right)
                           \ \ge\ (1-\epsilon)n-o_s(N).          \tag{3}
$$
Inverses are taken in the odd residue group. Also valid are

* $F_i=2u x_i+v$ for any **fixed** odd integers $u,v$.
* The additive version with $\sum_j\sigma_j x_{I_j}\bmod 2^n$ in place of the product.

For instance take $L_i=(i,J_i)$ with $J_i$ the number of odd departures before $i$. These determine the corrected heights $x_0\,3^{J_i}/2^i$ and their signed products from the initial state and the signs. In the strip
$$
                    x_i\in[2^{N-o(N)},2^{N+o(N)}]                 \tag{4}
$$
one can **also** append $\lfloor 2^N\log x_i\rfloor$ to $L_i$. Indeed
$$
   \log x_{i+1}-\log x_i=e_i\gamma-1+
                          e_i\log(1+1/(3x_i)).
$$
After scaling, rounding costs $O(1)$, the correction has range of size $2^{o(N)}$ up to rounding and the cyclic exception has negligible entropy. Fixed sums of these labels lie in a box of side lengths $O_s(K),O_s(K),O_s(2^NN)$. The conditional bound still holds with the exact bin $\lfloor 2^N\log|\prod F_{I_j}^{\sigma_j}|\rfloor$ added to the conditioning, since this differs from the corresponding sum of floors for $x_i$ plus a known shift by $2^{o(N)}$ in absolute value. This uses $\log|F_i|=\log x_i+\log|2u|+O_{u,v}(1/x_i)$.

The same proof allows the exceptional states outside (4) to be a vanishing proportion, provided (1) is retained. All entropies here average over dates. No uniform assertion on rare fibres follows from (3).

## 1. Conditional bit supply

We record the proof of the relevant estimate from [PR 264, Columns](https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/orbit-sums/Columns.md). Let $W_i=x_i\bmod2$. The average of $W_i$ is $1/\gamma+o(1)$, by summing the real log increments above. The correction sum is $O(\log(K+1))$ since the states are distinct positive integers. Let $H_l$ be the entropy of $l$ consecutive parity letters starting at a uniform cyclic date. Its successive differences are nonincreasing by stationarity and conditioning, and $H_l\le (\theta+o(1))l$. Let $R=N+o(N)$ be an integer with all $x_i<2^R$. Then $H_R\ge\log K-o(1)$, since the word determines the residue modulo $2^R$ and at most $R$ wraparound dates require separate transmission. For $l\le n+O(1)$ this gives
$$
     H_{l+1}-H_l \ge (H_R-H_l)/(R-l) \ge c
$$
for some fixed $c>0$ and all sufficiently large $N$. Actual low-bit entropies $H(x_I\bmod 2^l)$ differ from $H_l$ by $o(1)$ uniformly in this range, by the same exceptional-date estimate. The parity/residue bijection follows by changing the input by $2^j$, which preserves the first $j$ parities and changes the state after $j$ steps by an odd integer. Consequently each next binary digit of $x_I$, given **all** lower bits, has entropy bounded below by some fixed $c_0>0$ in the indicated range.

## 2. The increments have almost full entropy after convolution

Use additive notation for an abelian group of readings. Let $Y_i$ be the residue of $F_i$ in the **multiplicative** odd unit group, or the residue of $x_i$ in the additive version. Put $D=Y_{I+1}-Y_I$ in that group. We claim that independent copies satisfy
$$
          H(D_1+\cdots+D_r)\ge (1-\eta)n-O(1)-o(1)               \tag{5}
$$
for every fixed $\eta>0$ and all sufficiently large fixed $r$. We can replace the cyclic successor by the true next Collatz state at negligible cost. For each of $r$ fixed samples this changes the variable on probability $1/K$, which costs $o(1)$ bits using an exception flag and the whole reading there.

For the multiplicative assertion the increment is
$$
             d(x)=\frac{(1+2e)u x+ue+v}{2u x+v}\pmod{2^n}.
$$
At fixed parity $e$, the determinant $u((2e-1)v-2ue)$ is odd, and denominators are units. Thus $v_2(d(x)-d(y))=v_2(x-y)$ at fixed parity, with the residue interpretation up to precision $n$. Given $e$ and $d(x)\bmod2^l$, the next bit of $d(x)$ has the same conditional entropy as the next bit of $x$ given its lower $l$ bits for $l\ge1$. Here and below the conditional entropies average over the given data. In the additive version the increment is $-x/2$ for even $x$, $(x+1)/2$ for odd $x$. Given the parity, the low $l$ bits determine and are determined by $x\bmod 2^{l+1}$. The next bit again has entropy at least $c_0$.

Condition separately on each parity and lower $l$-bit increment residue. Let $t$ be the conditional expectation of $(-1)^{\text{next bit}}$ for one increment. Then $\mathbb E |t|\le 1-c_1$ for some $c_1>0$ depending only on $c_0$, by concavity of binary entropy in the absolute bias. The next bit of the sum or product of increments is the XOR of their next bits up to a known bit, for $l\ge1$. In the product case all coefficients of the individual new bits are odd. Independence gives an expected absolute conditional bias at most $(1-c_1)^r$. Since binary entropy is at least one minus the absolute bias, the entropy of this bit given the lower bits of the resulting reading is at least $1-(1-c_1)^r$. Summing over $1\le l<n$ proves (5).

## 3. Transport by two independent noises

This step converts **coupled** one-step increments into a statement on many **independent** samples with arbitrary signs. Put $A=(L_I,Y_I)$ in the product group. For $m\ge1$ let $U_m$ be the sum of $m$ independent copies of $A$. Write $h_m=H(U_m)$, so $0\le h_m\le(C+1)N+o_m(N)$ by (2). Fresh noises and summands below are independent unless coupled explicitly.

The gain $g_m^+=H(U_m+A)-h_m$ is nonnegative and at most $h_{2m}-h_m$. For the opposite sign,
$$
        g_m^-=H(U_m-A)-h_m\le g_m^+ +h_{2m}-h_m.                \tag{6}
$$
Indeed for independent $X,Y,Z$, one has
$H(X-Z)\le H(X-Y)+H(Y-Z)-H(Y)$.
The pair of differences determines $X-Z$, and given that difference its remaining entropy is at least $H(Y)$ by conditioning further on $X,Z$. Use $X=U_m$, $Y$ an independent negative copy of $U_m$, and $Z=A$. This proves (6).

Fix $r$ from (5), and consider a coupled pair $(A,A')$ on the two consecutive cyclic dates $(I,I+1)$. The marginals agree. For $r$ independent copies of this pair form $V=\sum_{j\le r}(A_j'-A_j)$, and let $U$ be an independent sum of $2rm$ copies of $A$. Then
$$
           H(U+V)-H(U)\le r(g_m^++g_m^-)\le 3r(h_{2m}-h_m).      \tag{7}
$$
In detail, split the noise into $2r$ independent $m$-summand pieces. Observe the $2r$ separate outputs, each noise piece plus one of $A_j'$ or $-A_j$. Their mutual information with the list of coupled pairs is at most $r(g_m^++g_m^-)$ by entropy subadditivity and conditional independence of the noises. Their sum $U+V$ has no greater mutual information, and given the pairs has entropy $H(U)$.

For the label and reading projections $P,Q$ we have
$$
          H(U+V)\ge H(PU)+H(QV\mid PV)
                      \ge H(PU)+H(QV)-o_r(N).                 \tag{8}
$$
For the first term use independence. For the conditional reading entropy given $P(U+V)$, condition further on $U$. The second inequality uses the small increment entropy in (2). By (5), $H(QV)\ge(1-\eta)n-O(1)-o(1)$. Combine (7)–(8) to lower-bound $H(QU\mid PU)$.

Choose a large fixed $J$. Among $m=1,2,4,\ldots,2^{J-1}$, at least one has $h_{2m}-h_m\le ((C+1)N+o_J(N))/J$ by telescoping. Use $\eta<\epsilon/2$ and take $J$ large enough in terms of $r,C,\epsilon,\alpha$. The resulting conditional entropy bound holds for a positive sum with $2rm\le 2r2^{J-1}$ summands. The choice of $m$ can vary with $N$ because adding any independent summand never decreases conditional reading entropy, by conditioning further on that summand. A negative sum has the same conditional entropy as its negative. For any list of at least $2r2^J$ signs, one sign occurs sufficiently often. Adding the rest proves (3).

## 4. Scale check

In the strip the real logarithms of these products are measured at resolution $2^{-N}$ in a range of length $O_s(N)$. The unit group has $n-1$ binary digits. It is tempting to sum the two independent costs and compare with the height of a *single* state. But $s$ positive factors have height up to $2^{sN+o_s(N)}$. Even the height of the numerator and denominator in a signed ratio grows with the number of factors. The two measurements are fully compatible with this capacity. Conversely, (3) shows that small entropy of the real product after conditioning on date sums cannot alone yield small doubling of the low units at high order.

The theorem is strongest on long orbit segments with a positive exponent in (1). It makes no assertion about a rapidly escaping trajectory whose number of dates at any one height is subpower. A new ingredient would have to supply a low-degree height bound on the **same** high-order product information or another independent restriction.
