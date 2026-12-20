# A lower bound from the parity sequence alone

**PROPOSED.** For an isolated layer this removes the storage and intermediate correctness assumptions in [FRONTIER](FRONTIER.md). It gives an explicit exponential bound, allowing arbitrary hidden representations and data-dependent odd counts. The hypothesis concerns **when raw inputs affect the observed trajectory**. Compilers with interleaved influences can evade it.

## 1. A delayed nonlinear observation

Let $T(2z)=z,\ T(2z+1)=3z+2$ and $e_t(X)=T^t(X)\bmod 2$. Supply a single positive integer $X$ as a function of $w$ disjoint pairs of freely variable bits $(x_i,y_i)$. Assume the seed modulo $2^K$ is affine in these $2w$ coordinates. Observe $K$ departures indexed from zero. Fix a time $0<B<K$.

* During $[0,B)$ each pair can influence the parities only within its own interval $I_i=[a_i,b_i)$. The intervals are disjoint, in chronological order. No restrictions are imposed on the computation inside each interval.
* For each pair there exists a fixing of the other pairs such that **the first departure at or after $B$ varying on this two-bit face has odd Hamming weight** on the four inputs. This means it is one on one or three of them. The fixing and the date may be different for every pair. No conditions are imposed after that departure for this face.

The second condition is automatic if the suffix reads out the vector of ANDs injectively using only those ANDs. It even holds for a single next bit giving the XOR of all the ANDs. There is no requirement that any physical state decode the vector of ANDs, that later gates have bounded fan-out, or that legal intermediate configurations contain a cube.

**Theorem.** Write $\beta=\log_2(3/2)$ and $\rho=1+1/\beta>2.70$. For $w\ge4$,
$$
                        B\ge 1+7\rho^{w-4}.                       \tag{1}
$$
Thus the $2^{O(w)}$ implementation in FRONTIER §5 attains exponential order. Its first suffix dependence on each pair is through the corresponding AND. Conversely an inner-product computation can accumulate a parity as it goes, as in [PR 248, IP §2](https://github.com/GettysburgResearch/collatz/blob/6f2276043280d001087592199764d5c88476a0fc/research/complexity-20261220/space/IP.md). The words executed on a later pair can then depend on earlier pairs. This is exactly where the disjoint-interval hypothesis matters.

## 2. If the count stays fixed, delayed dependence is expensive

The first $s$ departures are equivalent to a residue modulo $2^s$. Indeed for starts differing by $2^s d$ the first $s$ steps preserve the parities and leave a difference $3^{Q_s}d$, where $Q_s$ counts odd departures. In particular an odd $d$ flips the next parity. This proves both directions.

Trim each interval to its first and last sensitive departure. No pair can have empty support before $B$. Otherwise on the chosen face the trajectory is identical in its parities until the specified first varying bit. At that date the state modulo two is affine on the face by the fixed word formula and affineness of the seed. It cannot have odd Hamming weight.

Fix pair $i$, write $k_i=b_i-a_i$, and use the witnessing face from §1. Write $\Delta f=f_{11}-f_{10}-f_{01}+f_{00}$. If the four words inside $I_i$ have the same count $q$, then
$$
                   |\Delta T^{b_i}X|\le 2((3/2)^{k_i}-1)          \tag{2}
$$
for appropriate lifts of the four starts. Choose the seed lifts affine over the integers, adding a common multiple of $2^K$ if positivity is desired. Through $a_i$ all words are identical on the face, so the mixed difference vanishes at $a_i$. Inside the interval the linear factor is always $3^q/2^{k_i}$. The only remaining terms are the four intercepts, each between zero and $(3/2)^{k_i}-1$, by replacing even halvings by identity maps in the evolution of the intercept.

Let $t\ge B$ be the specified first varying date. From $b_i$ to $t$ all departures before $t$ agree on the face. The four states at $b_i$ thus have identical low $t-b_i$ bits. Their next higher bit has odd Hamming weight since that bit determines the parity at $t$ up to a common flip. Hence $\Delta T^{b_i}X$ is an odd multiple of $2^{t-b_i}$. In particular
$$
                 2^{B-b_i}<2(3/2)^{k_i}.                        \tag{3}
$$
This argument uses no knowledge of the four exit states other than their future observable behavior.

## 3. If the count varies, the next raw input is a probe

Take $i<w$. Let $E=a_{i+1}$, $L=B-E$. Some individual bit $z$ of pair $i+1$ is sensitive at $E$ and never before, by trimming. The seed coefficient of $z$ is $2^E u$ with $u$ odd by the parity bijection. With fixed other inputs toggle $z$ from zero to one. At time $E$ this changes the actual integer by
$$
                            3^{Q_E}u
$$
using affine lifts. The residue of the change modulo $2^L$ is **independent of pair $i$**. Indeed for each setting of $z$ the parities on $[E,B)$ are independent of pair $i$, hence determine the same residue at $E$ no matter how that earlier pair was set.

The only possible changes of $Q_E$ under pair $i$ come from $I_i$. Its entire word is independent of $z$ since the intervals are disjoint. If two counts there differ by $d>0$, we obtain
$$
                 2^L\mid 3^d-1,\qquad k_i\ge d .
$$
For odd $d$ the valuation is one and for even $d$ it is $2+v_2(d)$, by factoring successive differences of squares. Thus for $L\ge2$ we need $k_i\ge2$, and for $L\ge3$ also $k_i\ge 2^{L-2}$. A variable gain has to hide its effect on the coefficient of a later, independent bit. This is a different obstruction from (3).

## 4. Growth rate

Set $L_i=B-a_i$. We always have $L_i\ge L_{i+1}+k_i$. Write $L=L_{i+1}$. In the common-count case (3) gives $k_i>(L-1)/\beta$. In the variable-count case use §3. Starting at $L_w\ge1$ gives successive lower bounds $2,4,8$ going backwards. For $L\ge8$ we have $2^{L-2}\ge(L-1)/\beta$, so in either case
$$
                       L_i-1\ge \rho(L_{i+1}-1).
$$
This proves (1). If the $w$ raw influence intervals overlap at most $s$-fold, greedily color them with $s$ colors in order of left endpoint. One color contains at least $\lceil w/s\rceil$ disjoint intervals. The proof for that subfamily is unchanged with all other bits treated as external inputs. In particular $w=O(s\log(B+1))$.

**Sharp boundary of the test.** An earlier raw-bit leak after $B$ can make the first varying bit balanced. In that situation the mixed-difference test at a later visible AND need not work. Nonlinear preprocessing of the seed can likewise insert the mixed difference directly. This result excludes neither general P-hardness nor polynomial-time computation of inner product by another layout.

[delay.py](delay.py) exhausts the 16 inputs of each of two small examples with a single shared suffix bit. The first example varies the early odd count. The second keeps it fixed. It also checks the integer recurrence for the first 100 widths.
