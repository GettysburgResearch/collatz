# A finite rate for adaptive Collatz labels

**PROPOSED written theorem.** For $T(2v)=v$, $T(2v+1)=3v+2$, let $Q_t(y)$ count the odd inputs during $t$ steps from $y$. All logarithms and entropies below are in bits. Write $\log^* n$ for the number of iterated binary logarithms needed to obtain a value at most one.

The theorem bounds the number of possible finite words obtained by reading colors along binary refinements. It applies already to a list of finite arithmetic tests, with no assumption of infinite continuation or even an ordinary starting integer. In particular, let $M_n$ count the length-$n$ words passing the following test. For $0\le k\le i<n$, let $P_{k,i}$ be the ordinary integer represented by the bits $w_k\ldots w_{i-1}$, most significant first, with empty value zero. At every fixed $k$ and every $i,j$ from $k$ to $n-1$, require
$$
 \left(Q_{i-k}(3P_{k,i}+2),T^{i-k}(3P_{k,i}+2)\right)
 =
 \left(Q_{j-k}(3P_{k,j}+2),T^{j-k}(3P_{k,j}+2)\right)
 \quad\Longrightarrow\quad w_i=w_j.                              \tag{1}
$$

Set $h_n=n^{-1}\log M_n$ and $m=\lfloor\sqrt{\log n}\rfloor$. For all sufficiently large $n$,
$$
 \boxed{\quad h_n\le\max\left\{(\log n)^{-1/4},\,
                 \frac{h_m}{1+\epsilon}\right\},\qquad
 \epsilon=(4096\cdot10^6)^{-2}.\quad}                             \tag{2}
$$
In particular $\log M_n\ll n(1+\epsilon)^{-\log^*n/2}$. The explicit contraction is small. The proof gives a scale dependence, with no practical claim about the first $n$ where it applies.

For an application take an invariant binary mark $f$ on the positive integers and an adjacent pair of opposite marks. Complement the mark to orient the pair from one to zero. Set $w_i=f(3x_i+2)$ and $x_{i+1}=2x_i+w_i$, starting at the lower endpoint. The midpoint $2x_i+1$ has mark $w_i$, so every refined pair retains the same orientation. For a fixed earlier cut $k$ the affine identity
$$
 T^t(2^t u+y)=3^{Q_t(y)}u+T^t y                                 \tag{3}
$$
shows that (1) holds. Thus (2) applies simultaneously to all such boundary addresses and to all their contiguous factors.

## Scope and sources

[PR 232, finite boundary test](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/boundary/BOUNDARY_ENTROPY.md) already proposed zero entropy for (1), by a common cut, a table of grades and an entropy limit. [Adaptive reads](https://github.com/GettysburgResearch/collatz/blob/0d1e6079cc6b1f26e60fcf65512e3a5a75982846/research/orbit-arithmetic-20261212/adaptive/CAUSAL.md) extended that argument to adaptive choices with a finite list of probes. The arithmetic behind the two-copy argument comes from [PR 230, normality in the other code](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan2/NORMAL.md).

Here we work at finite length. A prescribed fraction of the entropy is lost between two explicit scales. In particular the proof allows entropy rates tending to zero. It uses a row chosen in proportion to its information, a finite comparison of two decodings of the same exponent, and exact Fourier cancellation on short binary blocks. It needs neither the positive-entropy normality theorem nor Host's theorem.

The one quantitative dynamical input is **source-qualified**. For fixed integers $c$ and $s\in\{0,1\}$, start $z,3^s z+c$ with initial odd counts $0,s$. For uniform $z\bmod 2^L$, the probability that either the states or the total counts still differ at time $L$ is $O_{c,s}(L^{-1/2})$. Here signed offsets are allowed. The test is independent of the lift by (3). See the [full scalar proof, including arbitrary signed offsets in the final estimate](https://github.com/GettysburgResearch/collatz/blob/f431078244e868dc699fad011044f0d5e7f76437/research/upper-bit-mergers/THREE_RAY_UPPER.md), after [Leen](https://doi.org/10.5281/zenodo.23268755), or [Weaver 124/v1, equation (3)](https://rstation.ai/problems/collatz/papers/124/v1). We only need a finite union of these estimates for each fixed list. No other asymptotic result about Collatz is used.

## 1. The general finite test

Fix $p\ge1$ probes $(a,b)$ with $a\ge1$, $b\ge0$ integers, a finite nonempty label alphabet, a finite nonempty state space, and a fixed nonempty set of allowed deterministic gates. Fix one schedule of $n$ gates from this set. At date $i$ the gate uses the current state and the $p$ answers to emit $w_i$ and update the state. An initial state and the array of answers are allowed to vary. For each probe separately require that at each cut $k$ equal keys
$$
 q_{k,i}=Q_{i-k}(aP_{k,i}+b),\qquad
 b_{k,i}=T^{i-k}(aP_{k,i}+b),\qquad i\ge k                         \tag{4}
$$
imply equal answers. The key is the pair $(q_{k,i},b_{k,i})$. No restriction links different probes. Maximize the number $M_n$ of distinct **emitted words** over the choice of schedule, still using a single schedule for all words being counted.

We prove (2) for this general test with
$$
 d=4096p,\qquad \alpha=(10^6 p d)^{-1},\qquad \epsilon=\alpha^2.     \tag{5}
$$
One query $(3,2)$ with the only allowed gate copying its binary answer gives exactly (1). Actual answers of the form $f(ax_i+b)$ for $x_{i+1}=2x_i+w_i$ pass (4) by (3). It suffices that $f(Tu)=f(u)$ for $u\ge N_0$ and $x_0\ge N_0\ge1$, since all steps through the cut stay at least $ax_k\ge N_0$. In particular $N_0$, the source and the coloring can vary with the word.

**Rational probes.** The same conclusion holds for fixed probes $\lfloor(ax+b)/D\rfloor$ with a common positive integer $D$ and start $x_0\ge D N_0$. One can also define the relaxed test directly. Allow an initial remainder $r_0<D$, $r_0\ge0$, and use
$$
 2r_i+w_i=Dv_i+r_{i+1},\qquad v_i\in\{0,1\},\quad 0\le r_{i+1}<D.
$$
In (4) write $P_{k,i}$ from the **digits $v$**. Use the expanded list of integer probes $(a,\lfloor(ar+b)/D\rfloor)$ for all $0\le r<D$, counting that list in $p$. The gate can select answers using $r_i$. For actual starts these are the probes at $\lfloor x_i/D\rfloor$. At $D=1$ simply set $v=w$. On every interval the two digit strings determine one another up to at most $D^2$ choices, since their integer values satisfy
$$
 D[v_k\ldots v_{i-1}]_2+r_i=2^{i-k}r_k+[w_k\ldots w_{i-1}]_2.
$$

Every fixed subinterval of length $m$ of a successful word has at most $M_m$ choices for its $w$-digits by using the corresponding subschedule and state. Longer intervals of length $l$ can be covered by $\lceil l/m\rceil$ such blocks, with overlap if needed. Thus both digit strings have log support on a fixed such interval at most
$$
                      (l+m)h_m+2\log D.                            \tag{6}
$$

## 2. Choosing an informative query

Suppose (2) fails along a sequence tending to infinity. Put $h=h_n$. We have
$$
 h>(\log n)^{-1/4},\qquad h_m<(1+\epsilon)h.                       \tag{7}
$$
Choose a maximizing schedule, draw its emitted word $W$ uniformly and fix **one** admissible witness per word, including the remainder and all answers. Let $V=(v_0,\ldots,v_{n-1})$. Write $n_0=\lfloor n/4\rfloor$. Make a transcript $S_i$ containing $w_i$ at every date, the initial remainder at date zero, and all probe answers at every date from $n_0$ onward. Its total entropy is $nh$ because it contains $W$ and the witness is a function of $W$.

Let $b_i^*(W)$ be the entropy of the conditional distribution of $S_i$ at the realized past $S_{<i}$. Thus $0\le b_i^*\le C$ for a fixed alphabet constant and $\sum_i\mathbb E b_i^*=nh$. For estimates on the row of a query use a new probability
$$
                 \Pr_*(I=i,W=w)=\Pr(W=w)\,b_i^*(w)/(nh).            \tag{8}
$$
This will charge a poorly approximated query only for the information it can still carry, even at small $h$. Under this probability
$$
 H_*(V\mid I)\ge nh-\log(C/h)-2\log D.                            \tag{9}
$$
Indeed the likelihood ratio of $(I,W)$ against independent uniform $I,W$ is at most $C/h$. Bounding relative entropy and using $H_*(I)\le\log n$ gives the claim for $W$, then the remainder formula gives (9).

We will prove the following two estimates. All constants of the form $O_{a,b}(1)$ or depending on $d$ are independent of $n$.

* Under (8) and for an independent uniform cut $J\in\{0,\ldots,n-1\}$, each probe has bounded real affine error through the cut, apart from probability with limsup less than $1/(100p)$ on $J\le I$. This is §3.
* Under the original uniform law, a random cut in the first quarter has few failed grade connections on an event of probability at least $1-12\epsilon-o(1)$. The expected fraction of failures counted on this event is $O((\log n)^{-1/3})$. This is §4.

## 3. Reading a row in reverse

Fix one probe $(a,b)$. Use (8) throughout this section, suppressing stars. Read $V$ from right to left. For $j<I$ set $e_j$ to the input parity at time $I-1-j$ from $aP_{0,I}+b$. For $j\ge I$ set it to zero. Pad both strings by zeros off the word. Put
$$
 U_j=(v_j,e_j),\qquad q_j=\sum_{s>j}e_s,\qquad
 U_{j,l}=(U_j,U_{j-1},\ldots,U_{j-l+1}).
$$
Use $V_{j,l},E_{j,l}$ for the corresponding single strings. At $0\le j<I$, the current state has form
$$
            a3^{q_j}P_{0,j+1}+C_j,
 \qquad C_j=T^{I-j-1}(aP_{j+1,I}+b).                              \tag{10}
$$
This follows from (3). Both $q_j$ and $C_j$ are known given $I,j$ and $v_{>j}$.

### A block seeing little of the exponent

There is a length $l$ with $m=o(l)$, $l\le (\log n)/2$, such that
$$
            I(q_J\bmod2^l\,;\,U_{J,l})=o(l),                      \tag{11}
$$
where $I(\cdot\,;\,\cdot)$ denotes mutual information. To see this put $A_s=H(U_{J,s})/s\in[0,2]$. For an integer $K$ the first exponent modulo $2^l$ and the preceding blocks determine the exponent modulo $2^l$ at every subsequent block. Hence
$$
 \frac{I(q_J\bmod2^l\,;\,U_{J,l})}{l}
       \le A_l-A_{Kl}+1/K+O(1/l+Kl/n).
$$
Indeed encode the initial exponent with $l$ bits and then use each block's conditional entropy given its own exponent. Replacing $J-ul$ by $J$ for $0\le u<K$ changes the law by total variation at most $Kl/n$. A coupling bounds the difference in either joint or marginal entropy by $1+3l\,Kl/n$, charging the disagreement flag and the full alphabet on disagreement. Take $K\to\infty$ sufficiently slowly that the list of lengths $mK,mK^2,\ldots$ through $(\log n)/2$ has size tending to infinity. Telescoping proves (11).

### Two views recover the exponent

Let $F$ be the event that $l-1\le J<I$ and $E_{J,l}$ contains a one, and put $u=\Pr(F)$. Conditional statements on a null event below are omitted. For fixed $I,V$, a value of $q_J$ occurs at most $l$ times on $F$ because the next one is at distance below $l$. Consequently
$$
 H(q_J\bmod2^l\mid F=1)\ge l-\log(2l/u).
$$
Here the mass in each residue before conditioning is at most $l\lceil n/2^l\rceil/n$. Revealing the event costs at most one bit in the mutual information bound (11). In particular, writing $Q=q_J\bmod2^l$,
$$
                  uH(Q\mid U_{J,l},F=1)\ge ul-o(l).              \tag{12}
$$

Let $r=\lceil\alpha l\rceil$. Resample the **first $r$ digits in reading order** conditionally independently given
$$
         I,J,v_{>J},F,\quad V_{J-r,l-r}.
$$
This gives another block $V'_{J,l}$. On $F$ use (10) to compute $E'_{J,l}$ from the new block with the same $q_J,C_J$. The new pair of blocks has the same conditional law as the old pair on $F$.

The probability, before conditioning on $F=1$, of resampling an identical prefix has limsup at most $\alpha$. Here are the entropy details. By the reverse chain rule each digit occurs in $l$ sampled blocks except for a total loss at most $l^2$ at the end. Thus
$$
 H(V_{J,l}\mid I,J,v_{>J})\ge (l/n) H(V\mid I)-l^2/n .
$$
Revealing $F$ and the common suffix costs at most $1+(l-r+m)h_m+2\log D+O(l^2/n)$ by (6), allowing the full length on blocks meeting the padding. By (9) the remaining conditional entropy of the prefix is at least
$$
                 (r-\epsilon(l-r))h-o(lh).                        \tag{13}
$$
On unpadded blocks its log support is at most $(1+\epsilon)rh+o(lh)$ by (6), since $m=o(l)$. For any law on $B$ points with largest atom $v$, its entropy is at most $1+(1-v)\log B$ by first testing that atom. Its collision probability is at most $v$. Average this bound, again paying $O(l^2/n)$ for possible padding. By (13) the limsup of the collision probability is at most $\epsilon/((1+\epsilon)\alpha)\le\alpha$.

If the prefixes differ on $F$, the two paired blocks determine $Q$ up to $r+O_a(1)$ bits. In detail the two input blocks give integers $X,X'$ modulo $2^l$, with first read digit the low bit. The two parity blocks determine $Y,Y'$ modulo $2^l$ by the parity bijection. This bijection follows inductively from (3) since the slope on the next free binary digit is odd. Equation (10) gives
$$
                     Y'-Y\equiv a3^{q_J}(X'-X)\pmod {2^l}.
$$
Here $v_2(X'-X)<r$. Divide out the twos. The order of $3$ modulo $2^s$ is $2^{s-2}$ for $s\ge3$ by successive squaring. This proves the stated loss. In (12) the second input block costs only $r$ bits given the first. The second parity block has entropy at most $H(E_{J,l}\mid F=1)$. On prefix collision allow all $l$ bits of $Q$. We obtain
$$
              u\big(l-H(E_{J,l}\mid F=1)\big)
                             \le(3\alpha+o(1))l.                  \tag{14}
$$

### Subcritical windows and real errors

Call a $d$-window bad if it has more than $3d/5$ ones. Under the fair law its probability is at most $2^{-d/50}$ by the binomial tail estimate. For any law $\nu$ on these windows,
$$
 d-H(\nu)\ \ge\ (d/100)\nu(\text{bad})-2\cdot 2^{-d/100}.
$$
This follows by comparing to the fair law tilted by the factor $2^{d/100}$ on the bad event, using nonnegativity of relative entropy.

Sum these deficits over the $l-d+1$ windows inside the parity block conditional on $F=1$. Partition by starting offset modulo $d$. In each class the blocks are disjoint, so their total entropy deficit is at most the deficit for the full $l$ bits by subadditivity. By (14), after weighting by $u$, the mean bad probability is at most
$$
                 300\alpha+(200/d)2^{-d/100}+o(1).                 \tag{15}
$$
Off $F$ the block is all zeros except for possible boundary positions within $l$ of $I$ or zero, of probability $O(l/n)$. Averaging the internal offsets changes the unconditional probability of a bad window starting at $J$ by at most $l/n$. Thus (15) holds for this last probability too.

For the actual parities $p_t$ of $aP_{0,I}+b$ define the nonnegative bounds
$$
       D_0=a+b+1,\qquad D_{t+1}=(3^{p_t}D_t+p_t)/2 .
$$
For $k\le I$ set $\theta_k=0.v_kv_{k+1}\ldots v_{n-1}$ in binary. From the affine recurrence, with $t=I-k$,
$$
 |b_{k,I}-a3^{q_{k,I}}\theta_k|\le D_t,\qquad
            a3^{q_{k,I}}/2^t\le D_t.                              \tag{16}
$$
Indeed the starting error against $a2^t\theta_k$ is bounded by $a+b$ and the homogeneous multiplier is $3^{q_{k,I}}/2^t$.

Take $M=4(3/2)^d$ and $R_t=(\log(D_t/M))_+$. Every $d$ ticks the additive term is at most $(3/2)^d$. A good window has multiplier at most $(3^{3/5}/2)^d\le1/4$. Therefore
$$
  1_{D_t>2M}\le R_t-R_{t+d}+(2d+1)1_{\text{bad window at }t}.
$$
For a good window, $R_{t+d}\le(R_t-1)_+$, and on any window $R_{t+d}\le R_t+2d$. Sum over the row, paying $O_{a,b,d}(1)$ for the ends. Now (15) and (5) give
$$
 \limsup\Pr_*\{J\le I,\ D_{I-J}>2M\}
 \le 900d\alpha+600\cdot 2^{-d/100}<1/(100p).                      \tag{17}
$$
This estimate is for the weighted query and an independent uniform cut. It makes no pointwise assumption on the true digits.

## 4. A short binary block gives uniform grades

Return to the original law of $W$. Put
$$
 B=\lfloor(\log n)/2\rfloor,\qquad L=\lfloor B^{2/3}\rfloor.
$$
Draw $t$ uniformly from $B$ through $n_0$, independently of $W$, and set
$$
  k=t-B+L,\quad X=P_{t-B,t},\quad \theta=0.v_0\ldots v_{n-1}.
$$
Thus $L\le k\le n_0$. Write $\mathcal T=(t,v_t,\ldots,v_{n-1})$ and let $G$ be the event that the conditional mass of the realized $X$ given $\mathcal T$ is at most $2^{-Bh/2}$. We have
$$
                         \Pr(G^c)\le12\epsilon+o(1).              \tag{18}
$$
In fact $H(V)\ge nh-2\log D$, while the digits from $n_0$ onward cost at most $(n-n_0+m)h_m+2\log D$. By the reverse chain rule,
$$
 H(X\mid\mathcal T)\ge
 \frac{B}{n_0-B+1}H(v_0,\ldots,v_{n_0-1}\mid v_{n_0},\ldots,v_{n-1})
                    -O(B^2/n)\ge(1-3\epsilon-o(1))Bh .
$$
The loss covers the two incomplete ends in the sliding blocks. By (6) the full log support at each $t$ is at most $(1+\epsilon+o(1))Bh$. The part off $G$ has log support at most $Bh/2$ given $\mathcal T$. Paying one bit for membership gives (18).

### Fourier calculation

Let $q$ be independent and uniform in $0,\ldots,n-1$. For each fixed probe multiplier $a$, put
$$
      Z_q=\lfloor a3^q 2^k\theta\rfloor\bmod 2^L .
$$
On $G$ its distribution, as a subprobability, differs in total variation from $\Pr(G)$ times the uniform law by $O_{A,a}((\log n)^{-A})$ for every fixed $A>0$.

To prove this, fix $\mathcal T$. Retain the subprobability $\mu$ of $X$ on $G$, with largest atom at most $2^{-Bh/2}$. The desired residue consists of the **top** $L$ bits modulo $2^B$ of
$$
                  a3^q X+c_q,\qquad c_q=\lfloor a3^q\theta_t\rfloor .
$$
The shift $c_q$ is fixed for each $q$ under this conditioning. Write $e_m(x)=\exp(2\pi i x/m)$. For $0<s<2^B$ and $2^L\nmid s$,
$$
 \mathbb E_q\left|\sum_x \mu(x)e_{2^B}\big(s(a3^q x+c_q)\big)\right|^2
       \le 2^{v_2(a)+L+3-Bh/2}+O(2^B/n).                         \tag{19}
$$
Indeed the shift cancels. Average each pair $x,y$ over a complete exponent period $2^{B-2}$, with error $O(2^B/n)$ after averaging the subprobabilities. A primitive frequency modulo $2^b$ for $b\ge4$ averages to zero on powers of three. These powers run uniformly through the residues $1,3\bmod 8$ by their order, and each of the two progressions sums to zero. Thus the pair contributes only if
$$
                2^{B-3-v_2(s)-v_2(a)}\mid x-y .
$$
At most $2^{3+v_2(s)+v_2(a)}$ points $y$ per $x$ satisfy this. This gives (19).

The normalized discrete Fourier coefficients of an interval of $2^{B-L}$ successive residues vanish at all nonzero multiples of $2^L$. Their absolute sum is $O(B)$, by summing the geometric bound $O(1/\min(s,2^B-s))$ for nonzero frequencies. Fourier inversion and Cauchy–Schwarz now bound the sum of absolute errors over the $2^L$ top-bit cells by
$$
               O_a\left(2^L B\left(2^{L/2-Bh/4}+\sqrt{2^B/n}\right)\right).
$$
This proves the assertion because $Bh\gg B^{3/4}$ by (7). All estimates were uniform in the right tail, including the shift $c_q$.

### Applying the scalar estimate

Fix the same $M$ as in §3 and let $H=\lceil 2M\rceil+1$. For a given probe, form a graph on the grades $0,\ldots,n$. Join $q$ to $q+1$ when all states with their initial counts
$$
   (Z_q+j,0),\qquad (3Z_q+c+j,1),
                 \qquad |j|\le H,\quad c\in\{0,1,2\}
$$
agree in value and count after $L$ ticks. Compare each to $(Z_q,0)$. The scalar estimate at the beginning and (19) give
$$
   n^{-1}\mathbb E\big[1_G\cdot\#\{\text{missing edges}\}\big]
                              =O_{a,b,p}((\log n)^{-1/3}).         \tag{20}
$$
The test uses signed arithmetic when necessary. By (3) it depends only on the residue at precision $L$. We apply it to all grades, independently of which grades end up being queried.

## 5. Compression at the common cut

Here is what the graph certifies. For each probe write
$$
 U_q^*=\lfloor a3^q\theta_k\rfloor,\qquad
 z_q=a3^qP_{k-L,k}+U_q^* .
$$
We have $z_q\equiv Z_q\pmod {2^L}$ and $z_{q+1}-3z_q\in\{0,1,2\}$. Attach to the slot $(q,j)$ with $|j|\le H$ the pair
$$
                  \big(q+Q_L(z_q+j),\ T^L(z_q+j)\big).
$$
On a joined edge all slots of both grades have the same pair. This equality propagates through an entire connected component of size at least two.

At position $i\ge n_0$, declare this probe exceptional when $D_{i-k}>2M$ in its row from §3, with $I=i$. The test depends only on the earlier digits $v_{<i}$ and $k$. Otherwise, by (16), the slot
$$
                       q=q_{k,i},\qquad j=b_{k,i}-U_q^*
$$
is in range. Its pair is exactly the key (4) at cut $k-L$, by first taking $i-k$ steps and then $L$ more. Thus (4) forces one common answer at all nonexceptional visits to a connected component of size at least two. On a singleton grade, every occupied slot has a consistent answer. No actual mark is assigned to a negative integer.

Send a message as follows, with $k$ known to the decoder. First send the flag $G$ and stop the message on $G^c$. On $G$ send the first $n_0$ emitted bits, the initial remainder and the control state at $n_0$. For each probe send its missing-edge mask. For each component with at least two grades send its common answer. For a singleton send all $2H+1$ answers. Use fixed defaults on unused slots. On each singleton also send one bounded nonnegative integer, computed at its first nonexceptional visit $i$,
$$
                  U_q^*-\lfloor a3^q P_{k,i}/2^{i-k}\rfloor .
$$
By (16) this difference is at most $H$. It is set to zero if there is no such visit. Given the preceding transcript, the decoder knows when each first visit occurs, computes $U_q^*$ then, and reuses it. Thus, given the message and earlier transcript, $S_i$ is determined whenever $i\ge n_0$ and no probe at $i$ is exceptional. Control states evolve by the prescribed gates from the transmitted state at $n_0$.

By (20) the expected cost in bits for all masks, in the entropy bound, is $O((n\log\log n)/(\log n)^{1/3})=o(nh)$. Indeed use masks of zeros on $G^c$ and apply subadditivity and concavity of binary entropy. There is one more component than missing edges. The expected total remaining table cost is $O_{a,b,p}(1+n/(\log n)^{1/3})=o(nh)$ for the fixed lists. The prefix costs at most $(n_0+m)h_m$ by the covering argument for $W$. With $\mathcal M$ denoting the whole message,
$$
                   H(\mathcal M\mid k)\le (1+\epsilon)nh/4+o(nh).
$$

On $G^c$ the transcript still costs at most $nh$ by the original choice of one witness per word. On $G$ apply the entropy chain rule. For a given $k$ the union $A_i$ of the exceptional events at $i\ge n_0$ is known from $S_{<i}$, which includes the initial remainder for large $n$. Given the past and $k$, averaging over the messages on $G$ with their original weights can only reduce the entropy contribution below $b_i^*$. Indeed add the nonnegative contributions from $G^c$ and use concavity. The independent cut carries no information before the message. Therefore
$$
 H(S\mid k,\mathcal M)
      \le \Pr(G^c)nh+\sum_{i\ge n_0}\mathbb E[1_{A_i}b_i^*].
$$
Dividing the sum by $nh$ gives precisely the probability under (8) of $I\ge n_0$ and a failed probe at $I$, with $k$ independent. The cut is uniform on an interval of length $n/4+o(n)$, so (17) gives limsup at most $4p/(100p)=1/25$ by the union bound. Finally
$$
  1=\frac{H(S\mid k)}{nh}
   \le\frac{H(\mathcal M\mid k)+H(S\mid k,\mathcal M)}{nh}
   \le (1+\epsilon)/4+12\epsilon+1/25+o(1),
$$
a contradiction. This proves (2).

For iteration put $u_n=\max(h_n,(\log n)^{-1/4})$ for $n\ge2$. Then $u_n\le u_m/(1+\epsilon)$ for all sufficiently large $n$, since $(\log m/\log n)^{1/4}\to0$. Each step lowers $\log^* n$ by at most two once $m\ge\log\log n$. Stopping at a fixed threshold gives the claimed bound.

## Lean scope

[Exponent.lean](Exponent.lean) proves the arithmetic used in (14) and (19) using Lean 4.36.0 with Std. In `AdaptiveExponent.recover`, two signed affine inputs with unequal low prefixes give two parity tapes. Any second choice of exponent and common offset giving those same two tapes has the same exponent modulo $2^k$ at precision $r+k+2$ if $2^r\nmid a(X'-X)$. In (14), take the formal $r$ equal to the prefix length plus $v_2(a)$. The theorem allows the two common offsets in the alternative decodings to differ.

`AdaptiveExponent.halfShift` pairs a primitive residue with its antipode at an exponent difference of half a period. `AdaptiveExponent.zeroPeriod` proves exact cancellation over a complete period for every integer-valued test reversing sign under the antipodal shift, including the difference of the two antipodal indicators. This is enough for the primitive character cancellation in (19) by pairing. The probability estimates, the Fourier norm bounds, scalar input, coding argument and final rate are written mathematics.

From this directory run `lean -DwarningAsError=true Exponent.lean`. All three printed axiom lists were `[propext, Classical.choice, Quot.sound]` on the original run.

## What remains open

The finite argument applies even when the coloring is required to be invariant only above a fixed floor. It can concentrate its entropy estimates on the information-bearing positions, but grants an arbitrary source-dependent answer on each occupied grade component. It does not show that a given boundary ever disappears or force the labels on different components to agree. Those conclusions would need a further argument using the actual ordinary dynamics, including low states. No assertion of Collatz convergence or cycle exclusion follows.
