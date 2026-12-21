# Where the density goes on the last strict record

**PROPOSED, SOURCE-QUALIFIED.** Use the positive shortcut $T(2u)=u,\ T(2u+1)=3u+2$. Let $Q_t$ count odd departures through t steps and $\tau$ be first visit to 1, infinite on misses. All logs with subscript 2 are in bits. Write
$$
 \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad c=\mu\log 2=\log(2/\sqrt 3).
$$
The main input is [PR 248, Renewal (14) and §7][renew] at the frozen head below. We use its translated comparison, and its natural mean theorem only to identify an ordinary density with the logarithmic density. We give the record argument here including the changes for slopes other than $11/20$. We do not assume the convergence conjecture, a stopping-time bound, the local heat theorem or an inverse-count ansatz.

## 1. A countable probability distribution

Start with $a/b=11/20$ and $L=2$. More generally take integers $a,b,L$, with
$$
 1/2<\theta=a/b<1/\gamma,\qquad L\ge 2,\qquad
 \kappa=(3+1/(L+1))^\theta/2<1,\quad\text{and (4) below.}
$$
On each new launch x put
$$
 d_i(x)=ai-bQ_i(x),\qquad
 \sigma(x)=\inf\{i\ge 1:d_i(x)>0\},\qquad S(x)=T^{\sigma(x)}x
$$
with S undefined when $\sigma=\infty$. At a finite crossing reset the score to zero. Successive crossing dates are exactly the strict upper records of d starting with the empty record. The last record **above L** here means the last in this chain before stopping at or below L or before there is no next record. It is an integer x in one of the disjoint sets
$$
 \mathcal U=\{x>L:\sigma(x)=\infty\},\qquad
 \mathcal B=\{x>L:\sigma(x)<\infty,\ S(x)\le L\}.
$$

For $y>L$ define an incoming weight using only finite data at each t,
$$
 H_t(y)=\sum_{\substack{z\ge1,\ T^tz=y\\ d_i(z)<d_t(z)\ (0\le i<t)}}\frac1z,
 \qquad H(y)=\lim_{t\to\infty}H_t(y).
$$
In particular $H_0(y)=1/y$. The conclusions are

1. The limit exists, with $y|H_t(y)-H(y)|\ll_B (1+t)^{-B}$ for every B. We have $H(y)=0$ for $3\mid y$, and $1/y\ll H(y)\ll1/y$ otherwise, uniformly in y. Constants in this note may depend on the fixed parameters.
2. The limiting logarithmic law of the last record above L is **exactly** $H(y)/c$ on $\mathcal U\cup\mathcal B$. This statement holds in total variation. In particular
$$
              \sum_{\mathcal U}H(y)+\sum_{\mathcal B}H(y)=c.       \tag{1}
$$
3. If all integers up to L reach 1, the natural success density p satisfies
$$
 \boxed{\displaystyle c(1-p)=\sum_{y\in\mathcal U}H(y),\qquad
                 cp=\sum_{y\in\mathcal B}H(y).}                  \tag{2}
$$
In the default case the hypothesis is automatic. The second quantity is also the limit of the weighted central congruence sum in [PR 248, Bridge (1)–(2)][bridge] under its inputs. The two sums in (2) include **no repetitions** from running round a cycle. The first sum covers both escaping and other periodic components.
4. For $N\ge2$ and $h=h_2(\theta)$, the **combined** mass in (1) above N is
$$
             \ll N^{h-1}(1+\log N)^{-3/2}.                       \tag{3}
$$
The same bound already holds with $1/y$ in place of H. This controls the contribution from large integers independently of how long their next records take. A finite upper bound on their clocks does not follow.

## 2. Strict contraction, including the cutoff

Suppose a segment ends at $y>L$ at a strict record of its score. Every nonempty suffix has odd fraction less than $\theta$. If a last state at or below L occurs earlier, the step from it to above L has to be odd. For that suffix we can bound every odd factor in $T(v)/v$ by $(3+1/v)/2$. The initial one may have $v\le L$. To dispose of this boundary issue, we use the additional cutoff hypothesis
$$
           (3+1/m_L)^\theta<2,\qquad
           m_L=\min\{v\ge1:v\text{ odd},\ (3v+1)/2>L\}.           \tag{4}
$$
It holds at $L=2$ for $11/20$ since $m_2=3$, and for every sufficiently large L at each fixed allowed slope. Then the last small state and all subsequent states before the end give a product strictly below one, a contradiction. Thus the entire segment stays above L. For a suffix of length s starting at v it follows that
$$
                         v\ge y\kappa^{-s}.                       \tag{5}
$$
In particular, for a launch above L, each S step remaining above L strictly decreases the integer. Once a record lands at or below L, no subsequent record can get back above L. Every launch above L has a unique last record as defined in §1. This argument does not require the last record to be a first arrival at the cycle.

For a strict record path through t steps and grade j write $R=2^t3^{-j}$. The affine identity has the form $z=R(y-Z)$, with $0\le Z\le C_\theta$ by summing $2^{-s}3^{\theta(s-1)}$ over suffix lengths $s\ge1$. Equivalently $Ry/z$ is a product of factors $1+1/(3v)$ over the odd inputs v. By (5)
$$
        1\le Ry/z\le\exp\left(\frac{\kappa}{3(1-\kappa)y}\right).
                                                                    \tag{6}
$$
Both facts matter. The enclosing interval for z has length $O(R)$ even when y is huge, and the weights are $O(1/(Ry))$ even close to the cutoff.

## 3. Uniform control of the incoming weights

Let $A_{t,j}(y)$ weight each such z by $1/R$ instead of $1/z$, and $H_{t,j}$ be the grade contributions to $H_t$. Write A and H with just t for their sums. We claim that for either $W_{t,j}=A_{t,j}$ or $W_{t,j}=yH_{t,j}$, with zero entries off the range,
$$
 \sum_j\left|W_{t+1,j}-\tfrac12(W_{t,j}+W_{t,j-1})\right|
                \ll_B(1+t)^{-B}.                                \tag{7}
$$
This is the translated comparison argument of Renewal §7. Here are details for uniformity and the weight. Prefixing an even predecessor halves either weight. For the odd predecessor of z we need $z=2\bmod3$ and $d_t>b-a$. Its weight multiplier is $3/2$ for A and $3z/(2z-1)$ for H. The latter replacement by $3/2$ costs $O(1/R)$ per grade by (6) and the enclosing interval. Always $R\ge2^{\lambda t}$ with $\lambda=1-\gamma\theta>0$.

For $0<d_t\le\eta t$ choose $r=\lfloor\lambda t/3\rfloor$. Then $Q_r>(ar-\eta t)/b$ by the record test. Choose $\eta>0$ small enough to force $Q_r/r>(\theta+1/2)/2$ for large t. Exactly one of each parity history occurs per full period of $2^r$ consecutive integers, by lifting the next binary digit at each step. A binomial tail bound on complete periods and trivial end pieces give $O(R\exp(-c_1 t)+2^r)$ candidates. This handles all small scores including deletion.

For larger scores take $r'=\lfloor c_2t\rfloor$ with $0<c_2<\min(\lambda/2,\eta/(2a))$. Through $r'$ every comparison is automatic. The remaining record, grade and endpoint test depends only on $(Q_{r'},T^{r'}z)$. Split the enclosing interval into blocks of $2^{r'}$ consecutive integers. On every subinterval of such a block of length at least $2^{r'/2}$ apply [Renewal (14)][renew] with this test to the discrepancy $3\,1_{z=2\bmod3}-1$. Shorter intervals use the trivial bound. Partial summation on each block also gives the needed bound for the decreasing weight $y/z\ll1/R$. The incomplete block costs $O(2^{r'}/R)$. Summing over grades and raising the exponent gives (7).

It follows immediately that the total W has a uniform finite limit with the claimed speed. Also the W mass at $|j-t/2|>\epsilon t$ is $O_{\epsilon,B}((1+t)^{-B})$. Indeed unroll (7) by convolution with a fair binomial. The terms inserted after $\epsilon t/2$ have negligible total norm and earlier terms require a linear binomial deviation. This argument allows signed errors.

By (6) it remains to explain positivity of the A limit on the units. Each legal word is valid on one class of $y\bmod3^j$ by reversing the affine identity. Positivity of every predecessor follows from its integrality and the positive endpoint. Hence $A_t$ extends to a locally constant function of the ternary digits. All residue classes have representatives above L, so convergence there is uniform too. The mean of $A_t$ over residues modulo $3^t$ is the probability that a fair walk of increments $a,a-b$ stays strictly positive through t. It is bounded below independently of t by prescribing enough initial positive steps and using an exponential moment for subsequent ruin. Thus on some entire residue class modulo a fixed $3^K$ the limit is bounded below by a positive constant. On multiples of three there is only the all-even inverse path. For any unit y choose a bounded $e\ge2$, with $1/e<\theta$, for which $v=(2^e y-1)/3$ is in the positive class and above L. This uses that 2 generates the units modulo $3^{K+1}$, by $v_3(4^{3^k}-1)=k+1$. The e-step path from v to y ends at a strict record. Concatenation gives $A_{t+e}(y)\ge3\cdot 2^{-e}A_t(v)$. This finishes the first conclusion.

## 4. Countable normalization and the tail

For $2^n\le y<2^{n+1}$ in either terminal set, $d_i(y)\le0$ for $1\le i\le l=n-\lceil\log_2 L\rceil-1$ if this l is positive. Indeed $T^i y\ge y/2^i>L$ there. For length l, among words of grade j with $e=bj-al\ge0$ the number obeying these partial sums is at most
$$
             \frac{e+b-a}{l+1}\binom{l+1}{j+1}.
$$
Prepend the positive increment $b-a$ for the walk $-d$ to make the inequalities strict. In any word of total positive integer height E the number of cyclic shifts with strictly positive partial sums is at most E. Their starting heights in one period are strictly increasing in time and differ by less than E, by testing up to the later start and back around. Count shifts with multiplicity even on periodic words. This proves the bound. Summing the geometric binomial tail from $\lceil\theta l\rceil$ and using Stirling gives $O(2^{hl}/l^{3/2})$. Complete periods in the octave now give (3). In particular even the weight $y^{-h}$ is summable over both terminal sets.

For fixed terminal y, the paths counted by $H_t(y)$ are disjoint in their launches over all t. They describe exactly the launches whose last record above L is y. In the sum with $z\le 2^n$ we have $t\le n/\log_2(1/\kappa)$ by (5). Moreover
$$
                     \log_2 z=t-\gamma j+\log_2 y+O(1/y).
$$
By (7) and concentration, for each fixed $\epsilon>0$ sufficiently small the sum over $t\le (1/\mu-\epsilon)n$ loses only $o(n)$ to the cutoff, and the part $t>(1/\mu+\epsilon)n$ contributes only $o(n)$. To see this, take the central fraction $|j-t/2|\le\delta t$ with $\delta$ small compared with $\epsilon$, and use (6) for fixed y. The finitely many small t cost $O_y(1)$. Thus the total divided by $n\log 2$ tends to $H(y)/c$ on sending $\epsilon$ to zero. The same normalized sum is bounded by $C/y$ for **every** y by (5) and the uniform bound of §3. The summable majorant just proved permits passage to any union of labels, even in total variation. General real upper cutoffs follow by squeezing between consecutive powers of two. The launches at or below L have zero limiting weight.

Finally every y in $\mathcal U$ fails. After reaching 1 the score would grow without bound by $2a-b>0$ per lap. A terminal in $\mathcal B$ succeeds under the finite cutoff hypothesis. A launch inherits the fate of its terminal. The natural mean of the invariant success mark exists by [Renewal (2)][renew], so is equal to its logarithmic mean. This proves (1)–(3).

## 5. Flow at each integer

A useful stronger identity, with no restriction to terminal y, is
$$
                   H(y)=\sum_{x>L:\ S(x)=y}H(x)\quad(y>L).       \tag{8}
$$
Here a finite next record is required. Cut an incoming strict record at its previous record. This gives the same identity with $H_t(y)$ on the left for $t>0$, and $H_{t-\sigma(x)}(x)$ on the right restricted to $\sigma(x)\le t$. The first crossing property ensures that the score between the two records never exceeds the earlier record up to the last step. For a contributing x we have $x\le 2^{\sigma(x)}y$. Thus in the octave of x the first $\lfloor\log_2 x\rfloor-O_y(1)$ steps have no crossing. The count proof in §4 gives a summable $1/x$ majorant over that preimage set. Dominated convergence proves (8). The cutoff hypothesis about convergence to 1 is unnecessary for this identity.

The positive error in (2) cannot simply be discarded using (8). Conservation at each fixed vertex still permits paths to terminate at undefined S. The open step is excluding this loss. In the default case every individual failure forces a **unit** terminal in $\mathcal U$. Start with a failed unit by passing through the first odd departure if necessary. It remains a unit, since the odd shortcut lands in class 2 modulo three and halving preserves units. The descending record chain must stop above 2. Thus any failure gives a strictly positive term, including when the original failed integer was divisible by three.

[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
[bridge]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/signed/BRIDGE.md
