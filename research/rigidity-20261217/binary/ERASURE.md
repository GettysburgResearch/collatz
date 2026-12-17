# Deleting an interval of ordinary binary digits

**Proposed theorem, elementary.** This concerns the binary digits of the *integer height itself*. There is a quantitative estimate on every fixed or subpower spread, and a structural alternative on a growing spread. The finite argument uses neither the Subspace Theorem nor a Fourier estimate.

Fix any nonzero odd integer $c$ and use shortcut steps
$$
             x_{i+1}=(3^{e_i}x_i+ce_i)/2,\qquad e_i=x_i\bmod2.
$$
Take a sequence of positive paths of $p$ distinct states, or primitive cycles with $p$ shortcut states, such that
$$
 s\le x_i\le Ds,\qquad H=\log_2 s\to\infty,\qquad
 \log_2 D=o(H),\qquad p/H^2\to\infty .
$$
Sample $X=x_I$ from a uniform date. For integers $r\ge0$, $m\ge1$ put
$$
 E(r,m)=\mathsf H\big(X\mid X\bmod2^r,\ \lfloor X/2^{r+m}\rfloor\big).
$$
All information is in bits. Thus $E(r,m)$ is the residual uncertainty after revealing **all digits except those in positions $r,\ldots,r+m-1$**, counted from the low end. For an interval $J$ of $R$ successive nonnegative positions let
$$
                    E_J(m)=\frac1R\sum_{r\in J} E(r,m).
$$

### Quantitative bound

Put $b_D=1+\log_2 D$. For some absolute $0<\delta<1$, eventually for *every* $J$ and $1\le m\le R$,
$$
             \boxed{\quad E_J(m)\ll_c b_D+m(m/R)^{\delta/b_D}.\quad}   \tag{1}
$$
For instance in a fixed spread put $\delta_D=\delta/b_D$. Taking all $H+O_D(1)$ bit positions as $J$, the average conditional entropy stays bounded for every deletion of length at most $H^{\delta_D/(1+\delta_D)}$. Equivalently, given the retained digits and the location, the expected logarithm of the number of admissible completions in the sampled list is bounded. This last interpretation uses distinctness. More generally $E_J(m)=o(m)$ whenever $b_D=o(m)$ and $b_D=o(\log(R/m))$.

### An alternative without a logarithmic separation

Take a subsequential limit $\mu$ of all fixed finite parity windows at a uniform date. It is shift invariant. Suppose along the same sequence that
$$
       \log(2D)=o(m),\qquad m=o(R),\qquad
       \limsup E_J(m)/m=\lambda>0 .
$$
Then, with $\nu$ the fair product measure on the binary shift,
$$
                          \boxed{\quad\mu\ge\lambda\nu.\quad}             \tag{2}
$$
In particular if $\mu$ is ergodic, or misses a single fixed word, these relative erasure entropies must tend to zero. Indeed the limiting mean of the parity is $1/\gamma$, where $\gamma=\log_2 3$. This differs from $1/2$, so an ergodic $\mu$ cannot satisfy (2).

The assertions do not prove that a cycle of unbounded length is impossible. A sparse set of integers can have good reconstruction from the complement of each short digit interval.

## 1. Moving the observation time

For clarity we first take all positions and lengths under discussion to be at most $10H$. Results below are uniform in these parameters. We can trim $O(H)$ dates on each end of a path whenever windows at nearby times are needed. An entropy of an observable with at most $2^{O(H)}$ values changes by $o(1)$ under any such trimming or shift of the sampling interval. Indeed the affected proportion is $O(H/p)$ and one may reveal its indicator. For cycles shift invariance is exact.

A $k$-bit parity word $w$ and the starting state modulo $2^k$ determine each other by the formula
$$
  2^k x_{i+k}=3^q x_i+cD_w,\qquad
  D_w=\sum_{0\le t<k} e_{i+t}2^t3^{\sum_{t<j<k}e_{i+j}},\qquad
  q=\sum_{j=0}^{k-1}e_{i+j}.
$$
Indeed each step uses only the low bit and loses one bit of precision, and $3^q$ is odd. Multiplying height ratios gives
$$
  |\gamma q-k|\le \log_2 D+O_c(k/s),\quad 0\le D_w\ll kD2^k.       \tag{3}
$$
For the second estimate use the first on each suffix. These bounds hold on any of our $O(H)$ windows, and imply the claimed mean parity on averaging a window of length $\lfloor H\rfloor$. The error notation below absorbs eventual $o(1)$ terms.

For $k=m$, let $L=\lfloor X/2^{r+2m}\rfloor$, and $L_-$ the same observation made $m$ dates earlier. Then
$$
                      \mathsf H(L\mid L_-)+\mathsf H(L_-\mid L)\ll_c b_D.
$$
Indeed, reveal the grade, with $O(b_D)$ bits by (3). The scale multiplier and its reciprocal are $O(D)$ and the additive error in either direction is $O_c(mD^2)$. Consequently there are $O_c(1+D^2)$ target bins per source bin once the grade is known, since $m/2^{2m}$ is bounded. The implied constant in this estimate and later error terms may depend on the fixed $c$.

## 2. A sum with two independent sources when the entropy defect is small

For a fixed $r,m$, abbreviate
$$
 E=E(r,2m),\qquad E_0=E(r,m),\qquad E_1=E(r+m,m).
$$
Let $B$ be the $m$ parities just before the sampled state and let $Q=3^{\sum B}$, $P=2^m$. Give the side information
$$
      \mathcal C=(L,\ X\bmod2^r,\ \sum B).
$$
The cost of the grade is $O(b_D)$. The unknown integer
$$
         z=\lfloor X/2^r\rfloor\bmod P^2
$$
now has entropy $E+O_c(b_D)$ conditional on $\mathcal C$. Write uniquely
$$
              z=Qa+P b,\qquad 0\le a<P.
$$
Define variables in $\mathbb Z/P$ by
$$
       U=a,\qquad V=\lfloor Pb/Q\rfloor\bmod P,\qquad
       W=U+V=\lfloor z/Q\rfloor\bmod P .
$$
The key estimates, with all entropies conditional on $\mathcal C$, are
$$
 \begin{split}
  \mathsf H(U,V)&=E+O_c(b_D),\\
  \mathsf H(U)&=E-E_1+O_c(b_D),\qquad
  \mathsf H(V)\le E-E_1+O_c(b_D),\\
  \mathsf H(W)&\le E-E_0+O_c(b_D).                                \tag{4}
 \end{split}
$$

* The first estimate follows because $-Q<b<P$ and $Q/P$ and its reciprocal are $O(D)$. Thus the rounding and modular reduction in $V$ together cost only $O(b_D)$ bits.
* $U$ fixes precisely the bottom $m$ bits of $z$ by an odd multiplication, proving the equality on the second line.
* Given $B$, the state $X$ is fixed modulo $Q$ since $P X\equiv cD_B\pmod Q$. This and $\mathcal C$ fix $z$ and hence $b$ modulo $Q$. The additional lift costs $O(b_D)$ bits. It remains to bound the entropy of $B$. Given $L$ and the low $r$ bits, the cost equals the entropy of the concatenation of $B$ and the next $r$ parities given $L$, less the entropy of those $r$ parities given $L$. In the first term replace $L$ by $L_-$ at cost $O_c(b_D)$ by §1. Move the sampling point back by $m$ and use the word-residue correspondence. The resulting difference is exactly $E-E_1$ up to the endpoint cost.
* The most significant half $\lfloor z/P\rfloor$ determines $\lfloor z/Q\rfloor$ up to $O(1+D)$ possibilities. Revealing that half leaves uncertainty $E_0$ up to the grade cost. This proves the last line.

Each pair of $U,V,W$ determines the third. Therefore the sum $\Delta$ of the three conditional pairwise mutual informations satisfies
$$
 0\le\Delta
  =2\big(\mathsf H(U)+\mathsf H(V)+\mathsf H(W)\big)-3\mathsf H(U,V)
  \le 3E-4E_1-2E_0+O_c(b_D).                                     \tag{5}
$$
The sum is exact even when $b$ is negative due to the use of floors.

## 3. A finite entropy estimate for a forbidden word

Let $A,B'$ take values in $\mathbb Z/2^K$, $C'=A+B'$, with $K\ge1$. Suppose the support of $A$ occupies at most half the group. Write $D_*$ for the sum of the three pairwise mutual informations. With an **absolute** constant $C_*$,
$$
                   \mathsf H(A\bmod2)\le C_*D_*.                   \tag{6}
$$

At $D_*=0$ the summands are independent and the sum is independent of each. Their laws are uniform on cosets of the same subgroup because the law of either summand is invariant under the differences in the support of the other. This characterization does not require a support bound. The support hypothesis forces a proper subgroup so that all three parities are fixed.

Here are details for a uniform bound in (6). Use the sum norm on real measures. Let $\alpha,\beta,\zeta$ be the three laws. By Pinsker's inequality the joint law of the summands is within $O(\sqrt{D_*})$ of $\alpha\otimes\beta$, and the analogous bounds hold with either summand replaced by the sum. Comparing the induced laws of each summand paired with the sum shows
$$
 \mathbb E_{a\sim\alpha}\|\tau_a\beta-\zeta\|_1+
 \mathbb E_{b\sim\beta}\|\tau_b\alpha-\zeta\|_1\ll\sqrt{D_*},
$$
where $\tau$ denotes translation. Choose $a,b$ attaining at most the respective averages. Then $\mu=\tau_{-a}\alpha$, $\tau_{-b}\beta$ and $\tau_{-a-b}\zeta$ are within $O(\sqrt{D_*})$ of one another. Since $\|\alpha*\beta-\zeta\|_1\ll\sqrt{D_*}$, also $\|\mu*\mu-\mu\|_1\ll\sqrt{D_*}$.

For small enough $D_*$, $\mu$ is within $O(\sqrt{D_*})$ of a uniform subgroup law. To see this in the convolution algebra with unit $1=\delta_0$, put $A_0=2\mu-1$ and $E_*=A_0^2-1$. The binomial series for $B_0=(1+E_*)^{-1/2}$ converges in sum norm, with $\|B_0-1\|_1\ll\sqrt{D_*}$. Then $P_*=(1+A_0 B_0)/2$ is an idempotent close to $\mu$ in that norm. Its Fourier coefficients are zero or one. Those equal to one form a subgroup. Indeed for two such characters $f,g$, the expectations of $|f-1|^2$ and $|g-1|^2$ under $\mu$ are $O(\sqrt{D_*})$, and so is that of $|f\bar g-1|^2$. The coefficient of the quotient cannot be zero. The trivial character has coefficient one, so Fourier inversion gives a uniform subgroup law. This subgroup is proper since the support of $\mu$ occupies at most half the group.

The three parities are therefore concentrated on one triple with probability $1-\xi$, where $\xi\ll\sqrt{D_*}$. On any other outcome at least two parities change. For $\xi\le1/2$ the sum of the three binary entropies is at least $2\xi\log_2(1/\xi)$, whereas the joint entropy is at most $\xi\log_2(1/\xi)+O(\xi)$. The sum of their three pairwise mutual informations is twice the first sum minus three times the joint entropy by the binary addition identity. Thus it is at least $\frac12\xi\log_2(1/\xi)$ for sufficiently small $\xi>0$. It is at most $D_*$ by data processing. Since the left side of (6) is at most the binary entropy of $\xi$, this proves (6) for all sufficiently small $D_*$. For larger $D_*$ use the trivial bound of one bit.

Apply this estimate to the $K$ consecutive bits of $U,V,W$ starting at $j$, from least significant upward, conditional on $\mathcal C$ and the preceding bits of $U,V$. Subtract the known carry from the third block. Conditioning on any pair of the three low prefixes is equivalent. For each residue class of $j$ modulo $K$, the sums of the three local mutual informations are bounded in total by $\Delta$ by the chain rule on disjoint blocks. For example the summands $I(U_{[j,j+K)};V_{[j,j+K)}\mid \mathcal C,U_{<j},V_{<j})$ sum to at most $I(U;V\mid\mathcal C)$ for disjoint blocks, by applying the chain rule to successive joint prefixes.

Choose $K=\lceil100 b_D\rceil$. By (3) the odd fraction in every such block is at least $0.6$ eventually, so the number of its possible parity words is at most $2^{K H_2(0.6)}\le 2^{K-1}$ by the binomial bound, with $H_2$ the binary entropy function. Given the earlier bits and the side information, the next $K$ bits of $U$ map bijectively to the $K$ parities at dates $I+r+j$ through $I+r+j+K-1$. This follows because $X\equiv 2^r Q U+(X\bmod 2^r)\pmod {2^{r+m}}$ and the word coding preserves every low prefix. In particular at least half the values are missing. Hence (6) bounds the entropy of each next low bit. Summing over the $K$ residue classes, dropping the final incomplete bits, and using
$$
 \sum_{j<m} I(U_j;V_{<j}\mid\mathcal C,U_{<j})\le I(U;V\mid\mathcal C)
$$
for individual bits gives
$$
                      \mathsf H(U\mid\mathcal C)\le (1+K C_*)\Delta+K. \tag{7}
$$

## 4. Iterating over digit scales

Average (4)–(7) over $r\in J$. The averages of $E_0$ and $E_1$ differ by at most $2m^2/R$ since $E(r,m)\le m$. Also $E-E_1\ge E_0$ by conditioning on the upper half of the missing block. With $C=1+K C_*$ we obtain
$$
 E_J(m)\le 3C(E_J(2m)-2E_J(m))+O_c(C b_D+C m^2/R).
$$
With $a(m)=E_J(m)/m$ this gives
$$
 a(m)\le\rho a(2m)+O_c(b_D/m+m/R),\qquad
                      \rho=6C/(1+6C)<1 .
$$
Iterate until the length first exceeds $R$, using $a\le1$. Taking $C_*\ge1$, we have $2\rho\ge 3/2$ and $-\log_2\rho\ge\delta/b_D$ for some absolute $0<\delta<1$. The geometric sums therefore cost $O_c(b_D/m+(m/R)^{\delta/b_D})$ including the last term. This proves (1) when $R\le 2H$, since positions past $2H$ may simply be omitted as zero contributions. For $R>2H$, sum over at most the first $\lceil2H\rceil$ available positions, using (1) there if $m\le\lceil2H\rceil$, and the trivial bound $E(r,m)\le 2H$ otherwise. Division by $R$ proves (1) in this case too.

## 5. When the spread grows

Pass to a further subsequence attaining the limsup. We can take $R=O(H)$ since only $O(H)$ positions contribute. Positions beyond $2H$ have zero conditional entropy and may be treated as zero terms in the averaging. If $J$ spills past that range, truncate it and replace $R$ by the new length. This can only increase the average and the remaining interval still has length $\gg R$ when the average relative entropy stays positive. By taking dyadic multiples $m'=2^j m$ with $m'\ll\sqrt{mR}$, the telescoping identity for $a(2m')-a(m')$ and superadditivity up to $O(m'/R)$ from the two end intervals show that some such scale satisfies
$$
       a(m')\ge\lambda-o(1),\qquad a(2m')-a(m')=o(1).
$$
Indeed there are unboundedly many choices of $j$, the sum of the possible negative parts is $O(\sqrt{m/R})$, and the total signed sum is bounded. At this scale sample $r$ uniformly from the interval and include it in the side information. Equations (4)–(5) yield
$$
                  \mathsf H(U\mid\mathcal C)\ge(\lambda-o(1))m',
             \qquad \Delta=o(m').
$$

For any fixed $K$, apply the local block argument in §3 now without assuming a forbidden word. Split into disjoint $K$-bit blocks. The sums of the conditional pairwise mutual informations are $o(m')$. Consequently the law of the $U$ block conditional on both lower prefixes and $\mathcal C$ is, on average, $o(1)$ in total variation from a uniform coset law. This follows by the common zero characterization in (6) and compactness of the fixed probability simplex, with the known carry included. The mean entropy cost of conditioning on the extra low prefix of $V$ is $o(1)$ per block, by the same chain rule as in §3. Thus on average the approximating cosets have at least $(\lambda-o(1))K$ free high digits.

Such a coset gives a fixed initial parity string and independent fair remaining bits, by the prefix-preserving bijection of §3. Counting occurrences of any word of length $l\le K$ lying entirely within the free suffix, and using stationarity up to endpoint costs, gives limiting frequency at least
$$
                        2^{-l}(\lambda-(l-1)/K).
$$
Letting $K$ grow proves (2) on cylinders and hence on all measurable sets.
