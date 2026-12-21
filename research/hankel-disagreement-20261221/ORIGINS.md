# A sparse trit row with an absolute upper bound

**PROPOSED.** This is a second attack on the excess in [TRACE](TRACE.md). We isolate a positive row whose complete-period mean is exponentially small. Its *harmonic* sum on the same period converges to a finite number $S$. We prove a power upper bound for the entire contribution of large ordinary starts and an explicit $S<0.196$ using a finite clearance. The statement still needed is $S=0$. A lower bound of $1/b$ from one least failure $b$ is compatible with the upper bound.

The row and these bounds are elementary. The comparison to the actual Hankel coefficient in §4 uses additional manuscript inputs. We use the record splitting idea of [Principia's record-cap analysis][RC] and [PR 248, Renewal §7][R]. See also [the heavy row argument][HR]. The counts in this note do not use a mixed Fourier estimate. They do not improve the strongest conditional large-origin exponent there.

## 1. A positive periodic row

Let $T$ be the shortcut, $Q_j$ the number of odd departures through $j$ steps and
$$
 \theta=6309/10000,\qquad D_j=6309j-10000Q_j,\qquad
 K_t=\{x>0:D_j(x)\le0\ (1\le j\le t)\},\qquad K=\bigcap_t K_t .
$$
We call members of $K$ origins. The cutoff $H=65536$ obeys
$$
        (3+1/(H+1))^\theta<2,\qquad a=1+1/(3(H+1)).
$$
All positive starts through $H$ reach the pair $\{1,2\}$ by a direct finite check. If a least failure $b$ exists, $T^j b\ge b$ for all $j$. The product bound $T^j b/b\le2^{-j}(3+1/(H+1))^{Q_j(b)}$ shows $b\in K$. Conversely no start reaching the pair can belong to $K$ since its odd fraction tends to $1/2$. Thus $K$ detects both types of failure, including a cycle above the cutoff.

Use (1) of [TRACE](TRACE.md) with two changes.

1. Replace $c_i(x)$ by $c_i^*(x)=1+\mathbf1_{r_i(x)>H}/(3r_i(x))$, where $r_i$ takes values in $[1,3^i]$.
2. Keep separate rows by grade, initially row 1 of grade zero. At time $i$ apply the even branch to grade $q$ and the odd branch to grade $q+1$ from each old grade $q$. At time $i+1$ erase grades below $\theta(i+1)$. Write $V_t$ for the sum of retained rows.

This is a computation on residues modulo $3^t$. Its mean satisfies
$$
  3^{-t}\sum_{y=1}^{3^t}V_t(y)
    \le a^t p_t\le 2^{-\beta t},\qquad
 p_t=2^{-t}\#\{\text{binary words passing every grade test through }t\},
 \qquad\beta=0.05001.                                              \tag{1}
$$
Each uncorrected branch halves the mean and $c_i^*\le a$. The fair binomial bound gives $p_t\le 2^{-t(1-H_2(\theta))}$, where $H_2$ is binary entropy and $1-H_2(\theta)-\log_2 a>0.05001$. The last inequality can be checked by raising to the 100000th power, with integer operands as in [origins.py](origins.py).

## 2. The harmonic sum. A uniform large-start estimate

Put
$$
 S_t=\sum_{y=1}^{3^t} V_t(y)/y,\qquad
 A_t^*(x)=\prod_{\substack{i<t\\T^ix\ {\rm odd}}}
       \frac{c_i^*(T^i x)}{1+1/(3T^i x)} .
$$
Ordinary positive inversion gives
$$
 S_t=\sum_{\substack{x\in K_t\\T^t x\le3^t}}A_t^*(x)/x.               \tag{2}
$$
There are no signed parents. On octave $2^k\le x<2^{k+1}$ every $i>k$ has $T^ix<3^i$, so $A_t^*(x)\le a^{\min(k+1,t)}$. For $x\in K$ the factors are all at least one since $T^i x>H$. They equal one for $i>k$, so $A_\infty^*(x)$ exists there. For every fixed $x\notin K$ the summand in (2) eventually vanishes.

For $0\le h\le t$ the entire part of (2) from $x\ge2^h$ is at most
$$
 \boxed{\quad
  \sum_{k=h}^{t-1} a^{k+1}p_k+
  (1+\lfloor t\log_2 3\rfloor)a^t p_t
  \le \frac{a\,2^{-\beta h}}{1-2^{-\beta}}+
             (1+t\log_2 3)2^{-\beta t}.\quad}                       \tag{3}
$$
Indeed the first $\min(k,t)$ binary parities on that octave are exactly uniform, so keep just their prefix tests. Also $x\le 2^t T^t x\le 6^t$. This bounds the number of octaves at and above $t$. Conversely if $x<2^t$ the output cutoff always passes. In particular,
$$
 S_t\longrightarrow S=\sum_{x\in K} A_\infty^*(x)/x,\qquad
 S=0\quad\Longleftrightarrow\quad \text{every positive integer reaches 1}.       \tag{4}
$$
To justify the limit first fix $h$, use finite convergence below $2^h$, then apply (3) and let $h$ grow. For a failure $b$ which is least, $V_t(T^t b)/(T^t b)\ge1/b$ for $2^t>b$. In the other direction (4) implies that if Collatz holds even the maximum of $V_t(y)/y$ on this period tends to zero.

At $h=30$ the run in [PRESSURE §4](PRESSURE.md) has zero remaining inputs through $2^{30}$ by time 615. Thus (3) in the limit and the exact binary recursion in [origins.py](origins.py) give
$$
             S\le\sum_{k\ge30}a^{k+1}p_k<0.196.                    \tag{5}
$$
This is a bound for *this normalization of this trace*, not a percentage bound on failure density. Nothing here gives a rate for the finitely many terms below $2^h$ to attain their eventual values.

## 3. The remaining part can be localized to short initial intervals of the trit row

Write $\omega=\log_2(3/2)$. For any $0<\epsilon\le1$, uniformly outside the initial interval $y\le2^{(\omega+\epsilon)t}$, the total harmonic contribution is
$$
        O(2^{-\beta\epsilon t}+(1+t)2^{-\beta t}).
$$
Indeed $y\le(3/2)^t(x+1)-1$ forces $x+1>2^{\epsilon t}$ there. Apply (3) with $h=\max(0,\lfloor\epsilon t\rfloor-1)$. This estimate is for the harmful weight $1/y$, not merely the complete-period mean. It leaves a genuine first-interval question. For example it suffices, and is necessary, to have
$$
      \liminf_{t\to\infty}\max_{1\le y\le\lfloor 2^{0.59t}\rfloor}
                              V_t(y)/y=0.                            \tag{6}
$$
A single least failure would defeat this bound at every sufficiently late date. Bounds for a fixed column at a time could miss a moving output.
## 4. How much of the Hankel coefficient is carried by these origins?

Here we use **only** the natural mean of the true bit and the translated character estimate [PR 248, Renewal (14)][R] for the following comparison. Set $r=1-p$ and
$$
         U=\sum_{z\in K}1/z,\qquad U_*=\sum_{\substack{z\in K\\3\nmid z}}1/z.
$$
Then
$$
                    r\asymp U_*\asymp U,\qquad
              U\le S,\qquad S\ll U^{0.9998}.                       \tag{7}
$$
The constants in (7) are absolute but are not made explicit. Consequently, with the additional assumptions of [COPY](COPY.md), the normalized squared Hankel coefficient is bounded above by a constant times $S$, and below by a positive constant times $p S^{1/0.9998}$. The final exponent here is just the price of the conservative clipping estimate. We give the argument since upper bounds for a moving cap or individual positive targets alone do not give this comparison.

### Strict records into a fixed endpoint

Call an inverse word of length $t$ into $z$ a record if $D_t>D_i$ for every $0\le i<t$. Include the empty word. Every nonempty suffix has odd fraction below $\theta$. Let
$$
    F_t(z)=\sum_{\mathrm{records\ into}\ z} 3^{Q_t}2^{-t}.
$$
We detail the change of slope from [Renewal §7][R]. For a record of grade $q$ put $R=2^t/3^q$, $\lambda=2/3^\theta>1$ and $C_0=1/(2(1-3^\theta/2))<H/2$. Then $R\ge\lambda^t$ and
$$
                 R(z-C_0)\le x\le Rz.                              \tag{8}
$$
This follows by summing the additive $1/2$'s against the suffix bounds. Uniformly in positive $z$ we claim $F_t(z)$ has a bounded limit $F(z)$ with $\inf_{3\nmid z}F(z)>0$.

For the proof, prefixing an even edge always contributes $1/2$ times the weight, and an odd edge contributes $3/2$ times the weight if the former start $x\equiv2\bmod3$ and $D_t>3691$. Let $b>0$ be fixed with $2^b<\lambda$, and choose $\xi>0$ small enough that $D_{\lfloor bt\rfloor}<\xi t$ forces more than $0.60\lfloor bt\rfloor$ odd departures for large $t$. The total contribution from $0<D_t\le\xi t$ is exponentially small. Indeed at fixed $q$ count starts in (8) with this initial odd excess by complete binary periods and one remainder. After weighting by $1/R$ the cost is $O(e^{-ct}+2^{bt}/R)$. There are only $O(t)$ grades.

For $D_t>\xi t$, the difference of the two successive record rows on these starts is the weighted sum of $(3\mathbf1_{x\equiv2\bmod3}-1)/2$, up to the preceding discarded part. Choose $l=\lfloor b't\rfloor$ with $0<b'<b$ and $6309b'<\xi$. At fixed $q,t,z$ the record test in (8) is a bounded function of $(Q_l,T^l x)$, since earlier scores are automatically below $D_t$. Partition the positive part of (8) into blocks of length $2^l$ and a remainder. Apply (14) of [Renewal][R] on each block with clock $l$ and trivially bound the remainder. This costs $O_B(t^{-B}+2^l/R)$ per grade for every fixed $B$. Thus the differences are uniformly summable, proving the uniform limit.

Each $F_t$ is periodic modulo $3^t$. Its mean is the probability that the reverse score walk stays strictly positive through time $t$. Each word of grade $q$ enforces exactly one residue modulo $3^q$ by successive integral odd divisions. The mean is bounded below uniformly since the fair increments $6309,-3691$ have positive mean. Prescribe a fixed long initial run of positive increments, then sum the exponential Markov bounds for a fall back to zero, using $\mathbb E e^{-s\Delta D}<1$ for small $s>0$. Uniform convergence now gives a fixed residue class modulo $3^j$, $j\ge1$, where $F$ is bounded below. This class consists of units, since at multiples of three only all-even inverse words are available. For any unit $z$ there is a uniformly bounded $e\ge2$ with $(2^e z-1)/3$ in that class. This uses the generation of the units modulo $3^{j+1}$ by 2, from $v_3(4^{3^u}-1)=u+1$. Following that endpoint by one odd and $e-1$ even steps is a record suffix. Concatenation and the limit give the claimed uniform positive lower bound.

### Summing over origins without double counting

For a failure $x$, $D_j(x)\to-\infty$. Indeed every state exceeds $H$ and $H<T^j x\le x(3+1/(H+1))^{Q_j}/2^j$, with $\log_{3+1/(H+1)}2>\theta$. Split at the **first** maximum of $D_j$ over $j\ge0$. The prefix is a strict record, and the endpoint $z$ lies in $K$. Conversely any strict record into a member of $K$ has its first maximum just there. Thus these cones are disjoint and exhaust the failures.

Since $z>H>2C_0$, (8) gives
$$
 \frac{F_t(z)}z\le
     \sum_{\mathrm{records\ into}\ z\ \mathrm{at}\ t}\frac1x
                       \le\frac{2F_t(z)}z.
$$
Among $x\le X$, only $O(1+\log X)$ dates are possible by (8). Conversely for fixed $z$ all dates $0\le t\le\log_2(X/z)$ are fully included. Sum the upper bound over all $z$ and the lower over any fixed finite family of unit origins, divide by $\log X$ and pass to the limit. The natural mean gives the logarithmic mean by partial summation. This proves $U_*\ll r\ll U$.

Every $x\in K$ starts odd. Its image $Tx$ is a failing unit, so its own split ends at a unit $z\in K$ since $T$ preserves being prime to three. The intervening record of length $t$ from $Tx$ to $z$ has score $0\le D_t(Tx)\le3691$, since $x\in K$ and its first score is $-3691$. These low-score records have exponentially small total weight at each large $t$, uniformly in $z$, by the small-score estimate above. Each $Tx$ has at most one odd parent and $1/x\le2/(Tx)$. Summing first over these records and then over $z$ proves $U\ll U_*$. This is why removing the multiples of three does not lose the comparison.

Finally $A_\infty^*\ge1$ on $K$. For $h\ge0$, $S\le a^h U+O(2^{-\beta h})$ by (3). Balance the terms with $h$ the integer part of $\log_2(1/U)/(\beta+\log_2 a)$ when $0<U<1$. The exponent $\beta/(\beta+\log_2 a)$ exceeds $0.9998$. The zero and larger cases are immediate from (3) and (4). This completes (7).

[R]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md
[RC]: https://github.com/antoshashakov/collatz-atg/blob/8754722b83eb2c9cbaa24c2035f3af4174859690/research/record-cap.md
[HR]: https://github.com/antoshashakov/collatz-atg/blob/8754722b83eb2c9cbaa24c2035f3af4174859690/inverse/record-upper.md
## 5. Checked conditional reduction and remaining trit test

[Origins.lean](Origins.lean) checks the implication from exclusion of every origin at or above 6657 to full convergence. At this smaller threshold the integer inequality $(3\cdot6657+1)^{6309}\le 2^{10000}6657^{6309}$ already holds. A bounded descent certificate covers 2 through 6657 in the Lean kernel. The proof multiplies the step inequalities along a putative never-decreasing-below-start trajectory and uses strong induction. There is **no** proof of the exclusion hypothesis. The conservative clipping level in the real estimates above remains 65536.

[LADDER](LADDER.md) gives a necessary concentration inequality on $K$ which does not involve the analytic assumptions of §4.
