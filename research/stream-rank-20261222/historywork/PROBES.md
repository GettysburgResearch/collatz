# Recovering arbitrary finite odd counts from experiments with two outcomes

**PROPOSED.** Write $T(x)=(3^e x+e)/2$ with $e=x\bmod 2$ and $Q_s(x)=\sum_{j=0}^{s-1}(T^j x\bmod 2)$. Use nonnegative integers here, including the auxiliary state zero. [COMPILER](COMPILER.md) realizes the resulting Boolean formulas on a single positive ordinary integer.

## 1. Statement

For every sufficiently large $n$ and every $1\le s\le n$, there is a polynomial-size list of Boolean functions $B_i$ of $z\in[0,2^s)$ with polynomially bounded signed integer weights $w_i$. Each nonconstant function is implemented as follows.

* Choose a clock $f\le\operatorname{poly}(n)$ and a fixed word $W$ of $f$ bits, with the lowest $s$ positions zero.
* The record $(Q_f(z+W),T^f(z+W))$ is one of two prescribed pairs **for every** $z$. Output its prescribed label. The launch $z+W$ is just concatenation. The two counts can be unequal.
* A lift by $2^f H$ retains the label and count $a$ and adds $3^a H$ to the endpoint. This identity is vital when the two counts differ.

With $m$ the size of the list, uniformly over all $z$,
$$
 \left|Q_s(z)-\frac{1}{m}\sum_i w_i\big(B_i(z)-B_i(0)\big)\right|<1/3. \tag{1}
$$
In particular a bounded-fanin logarithmic-depth Boolean circuit on these labels recovers **all** the bits of $Q_s$. The list depends on $s,n$, with no dependence on the supplied $z$. The assertion is nonuniform. The proof also gives a bound conditional on any fixed good initial prefix, which permits sampling in two stages.

The difficulty is a large range on a rare event. Pairwise merging by a long random suffix is insufficient on its own. The count differences are martingales. Two distinct records can survive with probability of order $1/\sqrt K$ and carry a count contrast of order $\sqrt K$. Discarding those records can lose a constant in expectation. We keep two outcomes and bound the **weighted** cost of discarding the others using a product of two adjacent gaps.

## 2. States with a common random upper word

Agreement of the first $r$ parities is equivalent to congruence modulo $2^r$. Indeed each common branch multiplies a difference by an odd number and divides by two. Its converse follows by the same induction. The formula for lifts in §1 follows at once.

Choose independent fair upper bits from position $s$ upwards, common to all $z$. At date $r\ge s$ let $W_r$ include the bits below $r$, still with $s$ low zeros. For every $z$ write
$$
 a=Q_r(z+W_r),\qquad y=T^r(z+W_r),\qquad d=y-3^a W_r/2^r.
$$
The correction $d$ is a nonnegative rational. A record is the pair $(a,y)$ or equivalently $(a,d)$ at this date. The next bit $u$ gives
$$
 e=(y+3^a u)\bmod 2,\qquad a'=a+e,\qquad
 y'=\frac{3^e(y+3^a u)+e}{2},\qquad d'=\frac{3^e d+e}{2}. \tag{2}
$$
Two equal records remain equal forever. For any fixed record, given all exposed bits, $e$ is fair. Each individual count therefore has independent fair increments. No independence between records is asserted. These formulas work also for any *additional* records with integer $y$, nonnegative integer $a$ and any signed $d=y-3^a W_r/2^r$ at a given date.

### A burn-in bound uniform over all low inputs

We use the contraction argument of [PR 248, RESET §2](https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/programs/RESET.md).

Count each distinct record once. Write $N_r$ for their number and $S_r=\sum\sqrt d$. For fixed $a$ the corrections are spaced at least one apart. Thus for any fixed $\eta>0$
$$
 N_r\le\eta S_r+(2+\eta^{-2})(r+1).
$$
Each term with $d\ge\eta^{-2}$ pays for itself, and there are at most $2+\eta^{-2}$ others per count. Equation (2), dropping repetitions, gives
$$
 \mathbb E[S_{r+1}\mid W_r]\le\chi S_r+N_r,\qquad
 \chi=\frac{1+\sqrt 3}{2\sqrt 2}<1.
$$
Take $\eta=1/100$, so $\chi+\eta<0.977$. At $r=s$, $T^s(z)<3^s$ since $T(x)+1\le(3/2)(x+1)$. Hence $S_s\le 2^s 3^{s/2}$. For
$$ b=256n $$
we get $\mathbb E S_b=O(n)$ by geometric summation. In particular
$$
 \Pr\{\text{some low input has }d>n^{12}\text{ at date }b\}=O(n^{-5}). \tag{3}
$$
Call a prefix outside this event good. For any fixed $W_b$, even if it is bad, the following explicit set has size $O(n^{13})$,
$$
 \mathcal I(W_b)=\big\{(a,y)\in\mathbb Z^2:
 0\le a\le b,\quad 0\le y-3^a W_b/2^b\le n^{12}\big\}. \tag{4}
$$
On a good prefix it contains every true record. In the rest of the analysis we run the **entire** set (4) by (2), even if it contains unattainable records. All subsequent estimates are uniform in this fixed prefix. Time $t=0$ now means date $b$. Symbols $a_i(t),d_i(t),y_i(t)$ follow the record with initial index $i\in\mathcal I(W_b)$.

The argument from here through §5 also works for any subset of the slightly larger list given by $|d|\le n^{12}$ with $0\le a\le b\le256n$. In particular a list formed by adding the integers $0,\ldots,B$ to $\lfloor 3^a W_b/2^b\rfloor$ is valid for $1\le B\le n^{12}$, even when the floor introduces small negative corrections. The scale $n$ can be increased independently of the given $b,B$ for these conditional estimates.

For $\alpha=2/3$ the factor $(1+3^\alpha)/(2\cdot 2^\alpha)$ is strictly below one. Subadditivity in (2) and geometric summation imply, for every $i$ and every deterministic $t\ge0$,
$$
 \mathbb E |d_i(t)|^{2/3}\ll n^8. \tag{5}
$$

## 3. Pairs

This section reconstructs the estimates needed from David Leen, [Exact rates in Collatz synchronization](https://doi.org/10.5281/zenodo.23268751), following [PR 248, PAIR](https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md). We include the details because the expected number of unresolved ties, as well as the hitting-time tail, will matter.

Condition on the revealed bits at any start time. For two records of gap $g\ge0$ in their counts, let $A$ be the time from now to equality of the two records. Count an unresolved tie whenever the counts agree and the records differ. For starting corrections $d_1,d_2$ put $h=\sqrt{|d_1|+|d_2|}$. We claim
$$
 \Pr(A>N)\ll\frac{1+g+h}{\sqrt N},\qquad
 \mathbb E\,\#\{\text{unresolved ties from now on}\}\ll 1+h. \tag{6}
$$

Until the first count tie let $X,Y$ denote the lower- and higher-count states including an unread binary suffix. Such a state at count $a$ is $y+3^a H$ where $H$ consists of the unread bits in low-to-high order. Congruences only require finite prefixes. With current gap $j$, write $Y=3^j X+D$. The integer $D$ is independent of the unread bits and initially $|D|/3^g\le |d_1|+|d_2|$ by cancelling the common term. With parities $u,v$ of $X,Y$,
$$
 j'=j+v-u,\qquad D'=(3^vD+v-3^{j'}u)/2. \tag{7}
$$

At positive gap the event of a change is known before the fresh bit, by $D\bmod2$. Its sign, when it occurs, is fair. Waiting for a change costs at most $2+v_2(3^j-1)$ in conditional expectation. Indeed $l$ consecutive agreements are equivalent to $(3^j-1)X+D=0\bmod 2^l$, of probability at most $2^{-\max(0,l-v_2(3^j-1))}$. The moving walk is a simple symmetric walk to zero. Its expected visits to $j\ge1$ are at most $2\min(g,j)$, since the chance of reaching $j$ from below is $g/j$ and each visit has probability $1/(2j)$ of being the last before zero. These formulas follow by stopping the simple walk on a finite interval. Write $c_j=2+v_2(3^j-1)$. Factoring differences of squares gives the valuation $1$ for odd $j$, $2+v_2(j)$ otherwise, so $\sum_{j<M} c_j\ll M$.

Stop at zero or $M=\lceil\sqrt N\rceil$ when $0<g<M$. The expected time is $O(gM)$ by the visit bound and the chance of reaching $M$ first is $g/M$. Thus the first tie time $\tau$ satisfies $\Pr(\tau>N)\ll g/\sqrt N$ and $\mathbb E(\tau\wedge N)\ll g\sqrt N$ by summation. The tail estimate is trivial for larger $g$, and $\tau=0$ if already tied.

For $z_*=D/3^j$ the update is
$$
 z_*'=3^u z_*/2+v/(2\cdot3^{j'})-u/2 .
$$
Take $\chi<\rho<1$ and $V=\rho^j\sqrt{|z_*|}$. Until $\tau$,
$$
 \mathbb E[V'\mid\text{past}]\le (\chi/\rho)V+\rho^{j-1}.
$$
Sum to $\tau\wedge N$. The total expected additive term is at most $\sum_{j\ge1}2j c_j\rho^{j-1}<\infty$. Fatou's lemma yields
$$
 \mathbb E\sqrt{|D_\tau|}\le\rho^g\sqrt{|D_{\rm initial}|/3^g}+O(1). \tag{8}
$$

At each tie orient to nonnegative displacement $D_0$ and keep zero absorbed. If positive and even, at the next tie it becomes $D_0/2$ or $3D_0/2$ equiprobably. If odd, the gap becomes one with normalized absolute displacement at most $D_0/2+1/6$ after reorientation. Equation (8) gives in either case
$$ \mathbb E[\sqrt{D_1}\mid\text{past}]\le\chi\sqrt{D_0}+C $$
at the next tie. Outside a fixed interval $[0,R_0]$ the expected decrease is at least one, so the expected number of tie transitions to the interval is at most $\sqrt{D_0}$ by stopped summation.

Every integer in the interval has a finite route to zero. At an even displacement take both arms even. At an odd one choose the smaller state even, making gap one with $D=(3D_0+1)/2$. While $D$ is even halve by common evens. When odd choose the lower-count arm odd to return to a tie at $(D-1)/2\le(3D_0-1)/4<D_0$. Iterate. Let $m_0$ bound the required bits from this finite interval. For a trial of $m_0$ tie transitions, the success probability is at least $2^{-m_0}$. The expected square root after those transitions is uniformly bounded by the drift estimate, hence so is the expected cost of a trial including a return to the interval on failure. Summing over the geometric tail in the number of trials proves the second part of (6) using (8).

Each such transition costs one step and at most one positive-gap excursion from gap one. Its conditional expected duration truncated at $N$ is $O(\sqrt N)$. Sum over transitions started before absorption, conditioning at each start. Adding the initial wait gives $\mathbb E(A\wedge N)\ll(1+g+h)\sqrt N$, proving the first part.

For two fixed indices in (4) put $A_{ij}$ equal to their merger time from time zero. Then $\Pr(A_{ij}>t)\ll n^6/\sqrt t$. For $t\ge1$ the expected number of their unresolved ties at or after $t$ is
$$
 \ll\mathbb E\left[\mathbf 1_{\{A_{ij}>t\}}\left(1+\sqrt{|d_i(t)|+|d_j(t)|}\right)\right]
 \ll n^8 t^{-1/8}. \tag{9}
$$
Here Hölder with exponents $4$ and $4/3$, followed by (5), gives $O((n^6/\sqrt t)^{1/4}n^6)$, rounded up in the power of $n$.

## 4. Three records and a product of gaps

Continue to condition on the fixed word through $b$. Fix any triple of indices. Sort their three current counts as $A\le B\le C$ and set
$$ P_t=(B-A)(C-B). $$
Whenever two records have merged, $P_t$ stays zero. If $A<B<C$, one step cannot reverse the order. Denote their three next parities in that order by $u,v,w$. The two gap increments $v-u$ and $w-v$ have conditional mean zero and
$$ (v-u)(w-v)\le0 $$
pointwise, since $v$ is binary. Thus the conditional expected change in $P_t$ is nonpositive. At a count tie with three distinct records we can bound $P_{t+1}$ by $C-A+1$ because one of the new gaps is at most one. It follows that
$$
 \mathbb E P_K\le P_0+\sum_{t<K}\mathbb E[(C-A+1)\mathbf 1_{\{\text{some unresolved tie in this triple at }t\}}]. \tag{10}
$$

For $K\ge2$ put $\lambda=\sqrt{\log(K+n)}$. Except on an event of probability at most $(K+n)^{-8}$, all records at every $1\le t\le K$ satisfy
$$
 |a_i(t)-a_i(0)-t/2|\le C_0\lambda\sqrt t
$$
for a sufficiently large absolute $C_0$. This is Hoeffding's inequality on each marginal and a union bound over $O(n^{13}K)$ choices. Call this good event $\mathcal C_K$. Apply it **after** (10), so no conditioning on future digits enters the drift argument. On its complement use the deterministic bound $C-A\le b+K$ inside (10), for a total $O(1)$ error.

The initial product is $O(n^2)$. Time zero adds $O(n)$. On any dyadic block $u\le t<2u$ up to $K$, $u\ge1$, the good-event contribution is at most
$$ O\big((n+\lambda\sqrt u)n^8 u^{-1/8}\big) $$
by (9) for the three pairs. Summing the geometric sequences proves the uniform estimate
$$ \mathbb E P_K\ll n^9\lambda K^{3/8}. \tag{11} $$

## 5. Keeping two terminal records

Take $K=n^{2048}$ and $L=K^{7/8}$, or keep $K\ge n^2$ and round $L$ up. Write $R_t=\max_i a_i(t)-\min_i a_i(t)$. We show
$$
 \mathbb E\left[R_{K+L}\mathbf 1_{\{\text{more than two distinct records at }K+L\}}\right]
 \ll n^{48}\lambda K^{-1/16}. \tag{12}
$$
This bound is conditional on **any** prefix through $b$, for the whole polynomial list (4) and its extension in §2.

Let $M$ mean at least two distinct records at $K$. By (6) for every initial pair and a union bound,
$$ \Pr(M)\ll n^{32}K^{-1/2}. \tag{13} $$
At $K$ select two indices $i_-,i_+$ of smallest and largest count by a fixed rule. When the counts are all equal a single index may serve both roles. Assign each index $l$ to the closer of these two in count, breaking ties deterministically. Write $r(l)$ for the assigned index and $\delta_l=|a_l(K)-a_{r(l)}(K)|$. Run all records a further $L$ steps with the same fresh bits. Let $D$ mean that some $l$ fails to merge with its assigned index by the end. We have
$$
 \{\text{more than two terminal records}\}\subseteq D\subseteq M.
$$
By (6), conditional on the bits through $K$,
$$
 \Pr(D\mid\text{past at }K)\ll
 L^{-1/2}\sum_l\left(1+\delta_l+\sqrt{|d_l(K)|+|d_{r(l)}(K)|}\right). \tag{14}
$$

Multiply (14) by $R_K$. For each $l$,
$$
 R_K\delta_l\le 2P_K(i_-,l,i_+).
$$
Indeed the larger of the two gaps is at least $R_K/2$. The selected indices can be random. Bounding by a sum over **all** triples, (11) bounds the expected contribution of $\sum_l R_K\delta_l$ before the $L^{-1/2}$ factor by
$$ O(n^{39}n^9\lambda K^{3/8}). $$

For the other terms use the event $\mathcal C_K$, measurable at $K$. There $R_K\ll\lambda\sqrt K\,\mathbf 1_M$. For each fixed index, (5), (13) and Hölder give
$$
 \mathbb E\big[\mathbf 1_M(1+\sqrt{|d_i(K)|})\big]\ll n^6\Pr(M)^{1/4}\ll n^{14}K^{-1/8}.
$$
Use all pairs in place of the random choices $(l,r(l))$, so their total before $L^{-1/2}$ is $O(n^{26}n^{14}\lambda K^{3/8})$. On $\mathcal C_K^c$ bound $R_K\mathbf 1_D$ directly by $b+K$, bypassing the correction terms. Combining these bounds,
$$
 \mathbb E[R_K\mathbf 1_D]\ll n^{48}\lambda K^{3/8}/\sqrt L+(b+K)(K+n)^{-8}.
$$

Finally each count increment over the **last $L$ steps** differs from $L/2$ by at most $C_0\lambda\sqrt L$ simultaneously, again with exceptional probability at most $(K+n)^{-8}$ upon increasing $C_0$. Thus
$$
 \mathbb E[R_{K+L}\mathbf 1_D]\le\mathbb E[R_K\mathbf 1_D]
       +2C_0\lambda\sqrt L\,\Pr(M)+(b+K+L)(K+n)^{-8}.
$$
Using $3/8-7/16=7/16-1/2=-1/16$ proves (12), even with $D$ as the discard event. The two scales allow time for close records to merge without permitting the final typical count fluctuations to erase the gain.

## 6. Sampling a finite formula

Take $f=b+K+L$. For any initial index $i$ at date $b$ and any fixed reference index $*$, the conditional mean of $a_i(K+L)-a_*(K+L)$ is $a_i(0)-a_*(0)$. Define a sample as usable if there are at most two terminal records in the full simulated set. Setting the contrast to zero on unusable samples changes its conditional mean by at most the right side of (12), which tends to zero with our choice of $K$. This observation also applies to artificial indices in the enlarged list of §2. It is the estimate needed for separate sampling conditional on short prefixes.

For the direct nonuniform argument, draw a single full word. If its prefix at $b$ is bad by (3), or its continuation is unusable, set $w=B(z)=0$ for all $z$. If the terminal counts are equal do the same, as the count contrast vanishes. Otherwise $w$ is the positive difference between the two counts and $B(z)$ indicates the larger count. For good prefixes and usable continuations the sample
$$ w(B(z)-B(0)) $$
is exactly the difference of the final counts for $z$ and zero. Its expected value over **all words** differs from $Q_s(z)$ by $o(1)$ uniformly in $z$. To see this, the untruncated expectation equals $Q_s(z)-Q_s(0)=Q_s(z)$ by the fair marginals. Removing bad prefixes costs at most $b\Pr(\text{bad prefix})=O(n^{-4})$ in absolute expectation **of the signed contrast**, by conditioning at $b$ before taking absolute values. Removing unusable continuations after good prefixes costs at most (12). In particular the bias is eventually less than $1/12$.

Every sample is bounded by $f$ in absolute value. Take $m=\lceil C_1 nf^2\rceil$ independent words for a large enough fixed $C_1$. With positive probability all $2^s$ empirical means are within $1/6$ of their expectations by Hoeffding and a union bound. Fix such a list. This proves (1). The test for a bad prefix in this last argument is existential advice and need not be executed by a uniform encoder. The separate sampling argument avoids that test.

For arithmetic, split the weighted sum into its positive and negative parts. Carry-save reduction replaces three binary summands with two at constant Boolean depth, repeatedly, until only two remain. All widths here are $O(\log n)$, so even a ripple adder for the last two suffices. Compare against all $O(n)$ possible rounding thresholds in parallel, or compare twice the numerator with $m(2j+1)$ for $0\le j<n$. This produces all bits of the unique nearest integer in logarithmic depth. A finite set of exceptional small input lengths is harmless for the complexity consequence, using fixed truth tables.

The argument chooses finite suffixes to answer finite-horizon questions. It gives no convergence estimate for orbits with a specified high word. It does not simulate adaptive polynomial-depth reuse of computed answers.
