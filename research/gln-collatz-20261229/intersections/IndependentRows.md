# Independent polynomial and multiplicative readings in a fixed ratio strip

**Proposed rank theorem.** This extends [Products](Products.md) and [TritSupply](TritSupply.md). Its significance is simultaneous local rank on one ordinary trajectory even after giving exact moments. It does not rely on the claims of the GL repository.

Let $y_i$ for $0\le i<K$ be consecutive distinct odd states, $2^{g_i} y_{i+1}=3y_i+1$, lying in $[2^N,B2^N]$ with $B$ fixed, $\log K=(\delta+o(1))N$, $\delta>0$. Drop a possible first state divisible by three. All logs and entropies are binary. Fix $0\le d\le D$ integers and a finite list $\mathcal F$ of distinct functions chosen from $x$ and $1+6vx$ with positive integers $v$. Set $q=D-d+|\mathcal F|$. Take $M=2^a3^b$ with $\log M\le\alpha N$, $\alpha<\min(1,\delta/H_2(1/\log 3))$.

Sample $s$ independent uniform dates $I_j$ with any fixed signs $\sigma_j=\pm1$. Give the exact labels
$$
 \mathcal L=\left(\sum_j\sigma_j L_{I_j},
                    (\sum_j\sigma_j y_{I_j}^k)_{1\le k\le d}\right),
$$
where $L_i$ satisfies [Products (2)](Products.md), for example date, cumulative gap count and real log bin at resolution $2^{-N}$. Read the following rows modulo $M$:
$$
  \mathcal R=\left((\sum_j\sigma_j y_{I_j}^k)_{d<k\le D},
                (\prod_j f(y_{I_j})^{\sigma_j})_{f\in\mathcal F}\right).
$$
Products use the group of units. For every $\epsilon>0$, all sufficiently large fixed $s$ and all sufficiently large $N$ we have
$$
                         H(\mathcal R\mid\mathcal L)\ge q\log M-\epsilon N.    \tag{1}
$$

## 1. Nonconcentration and a bounded relation on dates

Write $\gamma=\log 3$. Every internal gap sum over $j=O(N)$ dates differs from $\gamma j$ by a fixed constant at most, by telescoping logs. Gaps are bounded. For $p=2,3$ a uniform date $I$ satisfies
$$
 \lim_{l\to\infty}\limsup_{N\to\infty}
        \max_{r\bmod p^l}\Pr(y_I\equiv r\bmod p^l)=0.             \tag{2}
$$
Indeed in an interval of $A$ dates a pair agreeing modulo $p^l$ has common residue equal to that of the rational fixed point of the intervening word. Its denominator divides $2^{G_h}-3^h$ for $h$ odd steps and total gap $G_h$, a unit at both primes. For fixed $A$ only finitely many fixed points occur, all distinguished for large $l$. Thus every pair of occurrences of one residue in the interval gives the same rational. If some separation is at most $H$, the path from its first to last occurrence follows a rational periodic word of period at most $H$. In fact back propagation from the odd fixed rational by $x\mapsto(2^g x-1)/3$ gives odd rationals at every date and hence the forward gap is uniquely $v_2(3x+1)$. This works also at negative fixed points. Its rational mean gap stays a positive distance from $\gamma$ for fixed $H$, so bounded discrepancy bounds its length in terms of $H,B$. Otherwise there are at most $1+A/H$ occurrences. Partition into intervals of length $A$, taking $A$ large after $H$ and $l$ large after $A$. This proves (2).

On an initial word put $y_{I+j}=A_j y_I+C_j$, so
$$
       A_j=3^j2^{-G_j},\qquad C_j/A_j=\sum_{r<j} 2^{G_r}3^{-1-r}.
$$
There are fixed $t$ and a bounded nonzero integer vector $c=(c_j)_{0\le j<t}$ chosen from the initial $t-1$ gaps such that
$$
 \sum c_j=0,\qquad \sum c_j(A_j X+C_j)^k\text{ is constant for }1\le k\le d,
 \qquad \sum c_j A_j^k\ne0\quad (d<k\le D).                     \tag{3}
$$
To prove this use the finitely branching tree with the same gap and discrepancy bounds on every subword. On every infinite path, distinct monomials in $A_j,C_j$ are linearly independent as sequences. Indeed $A_j$ stays bounded above and away from zero, has infinitely many limit points by density of $j\gamma$ modulo one, and $C_j$ is comparable to $j$. Divide a polynomial relation by its highest power of $C_j$ and pass to subsequences. The coefficient polynomial in $A_j$ vanishes on all its limit points, hence identically. Descend in degree. For any fixed list this gives full column rank on every sufficiently long admissible word, since otherwise the rank-deficient prefixes have an infinite path. Apply to the constant, $A^u C^{k-u}$ for $1\le u\le k\le d$, and $A^k$ for $d<k\le D$. Take more rows than columns and solve the required rational pairings, prescribing 1 for the further columns before clearing denominators. This proves (3).

## 2. Simultaneous differential rank

Let $Y_i$ be a single sample of all readings, writing both group laws additively. Use $V=\sum_{j<t} c_j Y_{I+j}$. Set the coefficients to zero if the word crosses the end, an event of probability $O(t/K)$. The matching label combination has entropy $o(N)$ by (3), the finite word choices and the small one-step entropy of $L_i$.

On each word, $V$ consists of polynomials $P_k(X)=\sum c_j(A_jX+C_j)^k$ and products $R_f(X)=\prod f(A_jX+C_j)^{c_j}$. The derivative vector
$$
                       W(X)=((P'_k(X))_k,(R'_f(X)/R_f(X))_f)
$$
has entries linearly independent as rational functions over either $\mathbb Q_2$ or $\mathbb Q_3$. The polynomial degrees are distinct by (3). Each logarithmic derivative has a simple pole of nonzero residue $c_j$ at a contributing affine root. All these roots are distinct across the pairs $(j,f)$. Otherwise a later root forces a nonempty positive-length word to carry $0$ or $-1/(6v)$ to another nonpositive root, whereas even its first step has positive image.

Consequently, uniformly over primitive $u\in\mathbb Z_p^q$ (some unit coordinate), for every $\eta>0$ there is $E$ such that
$$
                  \Pr(v_p(u\cdot W(y_I))>E)\le\eta             \tag{4}
$$
for all large $N$. If not, take a single word with positive offending mass along a sequence and pass to a convergent subsequence of primitive vectors. Clear fixed polynomial denominators. The resulting limiting polynomial is nonzero and is arbitrarily small on the offending inputs by uniform convergence on $\mathbb Z_p$. By compactness such inputs eventually lie in any given neighborhood of the finitely many integral roots. This contradicts (2).

## 3. Local smoothing

Fix $p=2$ or 3. There is a fixed integer $D_0$ such that for close inputs on this word, agreement modulo $p^{l+D_0}$ implies agreement of all outputs modulo $p^l$. The additive difference or the multiplicative quotient minus one equals $(x-x')W(x)$ entrywise up to error of valuation at least $2v_p(x-x')-2D_0$. Expand the finitely many polynomials and ratios of affine factors with fixed powers. Evaluated affine factors in the products are units, so taking $D_0$ large to cover the fixed slopes suffices.

Use high blocks of $L$ digits starting at position $l\ge L+O(1)$. Condition separately per sample on $y_I\bmod p^{l+D_0}$. At two this fixes the initial word for large enough $l$. At three condition further on $F_T(I)$, the forward gap word of length $T=\lceil a/\gamma\rceil+O(1)$ with the fixed overhead large enough to determine all binary readings in $V$ modulo $2^a$ by bounded discrepancy. Flag the negligible endpoint exceptions. The next $w$ digits of the input under this conditioning have entropy bounded below by $c w$ for sufficiently large fixed $w$ and $c>0$ on the following ranges.

* At two take $l\le a$ and sum bounded-length supplies from [OddProducts (6)](OddProducts.md).
* At three take $l\le b$ with $o(N)$ exceptions by [TritSupply (2)](TritSupply.md), summed over the $w$ indices. A slightly increased $\alpha$ allows the fixed overheads.

Thus two independent samples $x,x'$ in the same cell differ modulo $p^{l+D_0+w}$ with probability at least $\kappa>0$ averaged over cells, by guessing the second from the first and encoding errors. Fix $E$ in (4) with $\eta<\kappa/2$ and set $R=D_0+w+E$ before choosing large $L$.

Identify the lifts of the outputs from $p^l$ to $p^{l+L}$ with a vector $Z\in(\mathbb Z/p^L)^q$ by subtracting the known low representative for additive rows or dividing by it and subtracting one for units, then dividing by $p^l$. Since $2l\ge l+L$, high coordinates add under the group law up to a known carry and
$$
                  Z-Z'\equiv p^{-l}(x-x')W(x)\pmod {p^L}.
$$
Any character of order bigger than $p^R$ has frequency a power of $p$ times a primitive vector. On an event of probability at least $\kappa/2$ it is nontrivial on $Z-Z'$ by (4) and the preceding display. Its expected squared conditional Fourier coefficient is at most $1-c_L$ with $c_L=(\kappa/2)(1-\cos(2\pi/p^L))$. For $r$ independent samples of $V$ with the separate data given, the corresponding bound is raised to the $r$th power by independence. At most $p^{qR}$ low order characters are left. Orthogonality bounds the expected conditional collision probability by $p^{qR-qL}+(1-c_L)^r$, giving entropy at least $q(L-R)\log p-1$ for large fixed $r$ by Jensen.

Conditioning only on the preceding digits of the resulting sum preserves the lower bound. At three keep its binary readings also, since the separate data determine them. Sum over disjoint blocks at two then three, paying $o(N)$ for the endpoints and exceptional positions. Choosing $L$ large compared to $R$ and the desired accuracy before choosing $r$ proves
$$
             H(V_1+\cdots+V_r)\ge q\log M-\eta' N-o(N)
$$
for any fixed $\eta'>0$, uniformly in the split.

## 4. Transport

Apply [Products §3](Products.md) to the joint single-date variable $A$ of all labels and readings. Every fixed signed sum has entropy at most $C N+o_s(N)$ with common $C$, since the $k$th power contributes at most $kN+O_s(1)$ bits. For an independent sum $U_m$ of $m$ copies write $h_m=H(U_m)$. The gains $H(U_m\pm A)-h_m$ are at most $2(h_{2m}-h_m)$.

Each coupled combination expands into a bounded number $B_0$ of signed terms, each equal to a cyclic shift of $A$ on an event and zero otherwise. A masked term costs at most one extra bit, since
$$
 H(U_m\pm1_E A)\le 1+\Pr(E)H(U_m\pm A\mid E)+\Pr(E^c)H(U_m)
                   \le 1+H(U_m\pm A)
$$
by the independent-noise bound on $E^c$. Split a sum of $B_0rm$ noises into independent $m$-blocks. The mutual information estimate [Products (7)](Products.md) bounds the gain from adding $r$ coupled combinations by $B_0r(1+2(h_{2m}-h_m))$. Their label part has entropy $o_r(N)$ and their reading part has the preceding lower bound. Apply [Products (8)](Products.md) and choose $m$ among finitely many dyadic values by telescoping. Monotonicity under further independent summands and choosing the more frequent sign prove (1).

**Limit.** The differential rank is genuine, but the required order $s$ depends on $q$ and the error tolerance. The input entropy is $s\log K$. There is no estimate here letting $q\alpha>s\delta$ at sufficiently small error. Interchanging those quantifiers would create a spurious contradiction.
