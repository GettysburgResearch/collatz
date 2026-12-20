# Exponential separation of tilted Syracuse addresses

**PROPOSED, elementary proof.** The main device is the real offset of a binary parity tape. When two synchronized lifts agree for a long block, that offset is typically determined to high accuracy by the block. Their relative affine rule was already fixed by the past. Except at exact coincidences of maps, predicting the offset this well costs probability. The argument gives exponential bounds with no Diophantine input.

The synchronization and the cost of binary disagreements follow [PR 246, Interaction §§2–4][int]. The use of the real offset **at interior rows of agreement** replaces the signed-list and Subspace Theorem steps there. Section 6 applies the result to that paper's record interaction. Sections 1–5 concern the tilted probability law itself. All logarithms are natural.

## 1. Statement

Fix $\log_3 2<p<1$, especially $p=3/4$. Take independent positive gaps with probability $p(1-p)^{g-1}$ and use
$$
 F_g(z)=(3z+1)/2^g,\quad
 F_w=F_{g_1}\circ\dots\circ F_{g_n},\qquad
 F_w(z)=(3^n z+C_w)/2^u,\quad u=\sum_{j=1}^n g_j .
$$
Put $Z_w=F_w(0)$, $D_w=C_w/3^n$, and let $\sigma$ denote the ternary law of the limiting address, so its depth n trit masses are those of $Z_w\bmod3^n$. Write $P_n$ for the word law.

Let $L(z)=az+b$ with fixed rational $a,b$, $v_3(a)=0$, $v_3(b)\ge0$, allowing $b=0$. Take **any** subprobability $\Gamma$ on pairs of n-gap words $(w,v)$, with both marginal measures dominated by $P_n$. Suppose on its support
$$
 Z_v\equiv L(Z_w)\pmod{3^n},\qquad
 F_{v_{1:k}}\ne L\circ F_{w_{1:k}}\quad(1\le k\le n).          \tag{1}
$$
Then for some $c,C>0$,
$$
                       \boxed{\|\Gamma\|\le C e^{-cn}.}           \tag{2}
$$
For $a=2^d$, $b=j/2^h$, the constants can be taken uniform in integers $d,j$ and $h\ge0$ satisfying $|d|+h+\log(1+|j|)\le\eta_0 n$ for some $\eta_0>0$ depending only on p.

In particular, the overlap of the depth n distributions of $\sigma$ and $L_*\sigma$, meaning the sum of their pointwise minima, decays exponentially unless $F_v=L\circ F_w$ for some words of the same positive length. In that exceptional case the two measures share a positive submeasure by using those prefixes and a common fresh tail. For the upper bound, couple the common mass at each trit cell by sampling the two conditional word laws. This proves a dichotomy for rational affine copies.

**Integer translations.** Uniformly for $0<|j|\le e^{c_0n}$, with $c_0>0$ sufficiently small,
$$
 \sum_{y\bmod3^n}\min\{\sigma_n(y),\sigma_n(y+j)\}\ll e^{-cn},
 \qquad \sigma_n(y)=\sigma(y+3^n\mathbb Z_3).                    \tag{3}
$$
Indeed an exact match forces equal clocks u, then $C_v\equiv C_w\bmod2^u$ and hence equal words by the binary bijection below. This forces $j=0$. By decreasing $c_0$, (3) even holds summed over all these nonzero j with a possibly smaller exponential rate.

**Decoding.** For $L=\mathrm{id}$ the first-gap prediction error from the first n trits is $O(e^{-cn})$. Sample two words conditionally independently given the trit cell. The probability of differing first gaps dominates the minimum possible prediction error since $1-\sum q_i^2\ge 1-\max q_i$ for posterior probabilities $q_i$. On a disagreement, exact matches are impossible. More generally, predicting $n-s$ gaps from n trits has error $O(e^{-cs})$ by predicting one gap at a time, undoing the predicted map and summing the probabilities of first error. At each position the predictor with the true preceding letters sees the original product law with the remaining precision. This quantifies the singularity in [Green §3](GREEN.md).

## 2. Two facts about binary words

The forward shortcut tape of w is
$$
     1\,0^{g_n-1}\ 1\,0^{g_{n-1}-1}\ \cdots\ 1\,0^{g_1-1}.
$$
For any binary tape $e_0,\dots,e_{m-1}$ write $Q_j=\sum_{i<j}e_i$. Applying the specified affine steps $z\mapsto (3^{e_i}z+e_i)/2$ gives
$$
 \frac{3^{Q_m}}{2^m}(z+D),\qquad
 D=\sum_{i=0}^{m-1} e_i 2^i 3^{-Q_{i+1}} .                      \tag{4}
$$
This agrees with $D_w$ for the complete word. There is a unique input class modulo $2^m$ giving the prescribed parities. Indeed at each step the next parity is a permutation of the next unread binary bit. Equivalently, integrality at the end fixes $z\equiv-D\bmod 2^m$, and odd multipliers ensure integrality at each preceding step. These statements hold on $\mathbb Z_2$ as well. Thus the complete clock and $C_w\bmod 2^u$ determine the word at fixed n.

For each fixed clock u the mass $p^n(1-p)^{u-n}$ of each w is exactly the probability of its binary tape in u independent bits of bias p. We may discard tape events by this product law, summing over the relevant clocks. The gap clock satisfies $|u-n/p|\le\eta n$ except for exponentially small mass for each fixed $\eta>0$ by exponential moments.

Fix $\log_3 2<\alpha<p$, put $\gamma=\alpha\log3-\log 2>0$, and take an integer block length B. Call a row of the tape good if **all** intervals starting there and of length $l\ge B$ within the tape contain at least $\alpha l$ ones. At a good row with at least B bits left, the D of its full remaining tape differs from that of its first B bits by at most
$$
                       E_B=e^{-\gamma B}/(1-e^{-\gamma})         \tag{5}
$$
by (4). For any $\delta>0$, and all sufficiently large fixed B, the probability of more than $\delta n$ bad rows in a tape of length at most $K n$ is $O(e^{-c n})$, for fixed K. To see this take the first bad start, choose a witnessing interval, and continue with the first bad start beyond it. The disjoint intervals cover all bad starts and their total length exceeds $\delta n$. The binomial lower-tail estimate costs $e^{-c_\alpha\delta n}$ for any such collection. There are at most $\exp(O_K(n\log B/B))$ choices by counting the weakly ordered endpoints of at most $Kn/B$ intervals. Take B large.

The D of B independent bits becomes uniformly anti-concentrated on intervals shrinking to zero. Indeed (4) converges almost surely to a finite $D_\infty$ by positive drift, and
$$
 D_\infty\ \overset{\rm law}=\ (e+2D_\infty')/3^e
$$
for a fresh copy and an independent bit. Any atom of maximal mass would belong to a finite nonempty set closed under both $x\mapsto x/2$ and $x\mapsto(3x-1)/2$, since both preimages would have to have maximal mass. The first map forces the set to be contained in $\{0\}$ and the second forbids this. Hence for each fixed M,
$$
              q_B=\sup_z\Pr(|D_{\rm block}-z|\le M E_B)
                            \longrightarrow 0 .                 \tag{6}
$$
This follows from tightness and convergence to the nonatomic law, by taking a convergent subsequence of any bounded sequence of centers violating (6).

## 3. Enumerate a short initial relation

Use u for the clock of w and t for that of v. Both are within $\eta n$ of $n/p$ after a marginal exception exponentially small in n. We can also assume $D_w,D_v\le e^{\eta n}$. For instance, for small $\theta>0$,
$$
 \mathbb E(2\,3^{-e})^\theta<1
$$
by negative log mean. Applying subadditivity to (4) with $\theta<1$ gives a bounded $\theta$-moment in the independent bit model, sufficient even after summing over $O(n)$ clocks.

Write $a=2^d a_0$ with $a_0$ a binary unit. By interchanging the two words and inverting L if necessary take
$$
             l=t-u+d\ge0,\qquad
             q=\frac{2^l a_0 C_w+2^t b-C_v}{3^n}.               \tag{7}
$$
Here and below the uniform version allows $|d|+h+\log(1+|j|)\le\eta n$ before inversion. After inversion the parameters are still $O(\eta n)$. For fixed rational maps all their fixed logarithmic sizes can likewise be absorbed for large n.

The congruence in (1) cancels the power of three in the denominator of q. Its reduced denominator divides a fixed odd integer J, since the binary denominators of b are cleared by $2^t$ and those of $a_0$ are odd. We may take $J=1$ in the uniform dyadic case. In the real absolute value
$$
        q=2^l a_0 D_w-D_v+2^t b/3^n,\qquad |q|\le e^{O(\eta n)}
$$
for large n since $p>\log_3 2$. Thus after fixing the clocks there are only $O(e^{C_1\eta n})$ candidates for q. The constant $C_1$ can be taken independent of small $\eta$.

For one candidate generate the t parity bits of Y as independent bits of bias p. After the first l bits, require $Y\equiv q\bmod 2^l$ and set
$$
                       X=(Y-q)/(2^l a_0).                       \tag{8}
$$
This is an equation in $\mathbb Z_2$. For an actual pair, the indicated congruence is necessary and X has the prescribed tape of w for at least the first $\lfloor n/2\rfloor$ steps. In fact
$$
   2^l a_0(3^n X+C_w)=3^n Y+C_v-2^t b,
$$
so the right side is divisible by $2^{t+\min(0,v_2(b))}$ if Y has the tape of v. After division by $2^l a_0$ at least $n/2$ bits of precision remain for small $\eta$. This argument requires no simultaneous lift satisfying both tapes at their very last positions.

Synchronize $X_i=T^iX$ and $Y_i=T^{l+i}Y$, using $T(z)=(3^e z+e)/2$ with $e=z\bmod2$. Write
$$
 X_i=\lambda_i Y_i+c_i,\qquad
 \lambda_i=3^{Q_i(X)-Q_{l+i}(Y)}/a_0.                           \tag{9}
$$
The coefficients are determined by the Y bits strictly before row $l+i$, using (8) and the known prefixes. Indeed the binary unit slope in (9) means the two next parities are predictably either equal or opposite. The constant $c_i$ is binary integral. When $\lambda_i=1$, necessarily $a_0=1$ since $v_3(a_0)=0$, and the two consumed counts are equal. In this case $c_i$ has denominator dividing J. Substitution of the two prefix formulas into (8) gives a denominator dividing $2^{l+i}J$, and binary integrality removes the powers of two.

## 4. Agreement forces a real prediction

For a genuine pair let $D_{X,i},D_{Y,i}$ be the real offsets (4) of the two **remaining prescribed tapes** starting at the synchronized row. Put $k_X=n-Q_i(X)$ and $k_Y=n-Q_{l+i}(Y)$. The identity of affine terminal expressions $F_v(Y)=a F_w(X)+b$ follows from (7)–(8). Factoring each at row i gives
$$
 c_i=\lambda_i D_{Y,i}-D_{X,i}
                    -\frac b a\frac{2^{u-i}}{3^{k_X}}.           \tag{10}
$$
This is a rational coefficient identity, independent of the lift chosen for Y. It uses only the correct initial portion of each prescribed tape. In particular subsequent prescribed bits need not be tested on the binary lifts.

Consider a row $0\le i<n/3$ good for both tapes at which the next B bits agree. Write D for their common block offset. By (5) and goodness over the entire remaining X tape,
$$
 \big|c_i-(\lambda_i-1)D\big|
       \le (|\lambda_i|+1)E_B+|b/a|e^{-\gamma(u-i)}
       \le (|\lambda_i|+2)E_B                                  \tag{11}
$$
for fixed B, small $\eta$ and n large.

* If $\lambda_i=1$, choose B with $3E_B<1/J$. Then $c_i=0$. The two current inputs agree as affine functions of Y. The common block contains a one by goodness. Move to the first such one. The two remaining prescribed tapes now consist of the same positive number k of complete gaps, beginning at the same input. The affine terminal identity gives $F_{v_{1:k}}=L\circ F_{w_{1:k}}$, forbidden by (1).
* Otherwise $(|\lambda_i|+2)/|\lambda_i-1|\le M$ for a fixed M since the possible slopes lie in $\{3^r/a_0:r\in\mathbb Z\}$, also allowing the inverted orientation. In the uniform dyadic case one absolute M works. Hence the already determined number $c_i/(\lambda_i-1)$ must predict D within $M E_B$. Conditional on all previous Y bits, the probability of this prediction test is at most $q_B$ by (6).

The real place matters here. The future block has to approximate a number specified before any of that block was read. A long string of agreements at equal slope is even more restrictive and forces an exact match.

## 5. Finish the exponential bound

Take $\delta=1/100$. Discard word pairs where either tape has more than $\delta n$ bad starts, paying an exponentially small marginal cost by §2. Choose B sufficiently large for that estimate, §4 and $q_B<1/64$. Put $m=\lfloor n/3\rfloor$ and count parity disagreements in the first m synchronized rows.

If there are fewer than $\delta n/B$ disagreements then at least $m-2\delta n-\delta n-B$ starts within these rows are good on both sides and followed by B agreements within the rows. In some residue class modulo B, at least half of its complete disjoint B-blocks therefore pass the prediction test of §4. For the fixed candidate and independent Y bits, the probability is at most
$$
              B\,2^{m/B+1}q_B^{\lfloor m/B\rfloor/2-O(1)}
                                      \ll e^{-c_2 n},
$$
by successive conditioning and a union bound over subsets. The goodness conditions need not be predictable since we only test the necessary prediction.

For many disagreements use the predictable parity comparison from §3. Put $\beta=2\sqrt{p(1-p)}<1$ and $s=\sqrt{p/(1-p)}$. If H is the number of disagreements, then conditional on the initial l bits passing the congruence,
$$
      \mathbb E\left[s^{Q_m(X)-Q_{l+m}(Y)+Q_l(Y)}\beta^{-H}\right]=1.
$$
Indeed a disagreement contributes conditional mean $((1-p)s+p/s)/\beta=1$, and an agreement contributes one. Discard marginally exceptional tapes where any m-bit interval has one count outside $pm\pm\epsilon n$, with exponentially small cost by a binomial bound for any fixed $\epsilon>0$. Then the exponent of s is at least $-2\epsilon n$. For $H\ge\delta n/B$ the probability is at most $s^{2\epsilon n}\beta^{\delta n/B}\le e^{-c_3 n}$ for sufficiently small fixed $\epsilon$.

Choose $\eta$ last, small enough that the $O(n^2 e^{C_1\eta n})$ possible clock and relation choices preserve exponential decay in both cases. The estimates for each candidate bound the mass by the projected Y event, since the marginal of that word is dominated by the independent tape probabilities at its clock. All marginal exceptions were removed once, before enumerating candidates. This proves (2).

## 6. Consequence for fair-law record interactions

In the notation of [Interaction §1][int], its (3) can be strengthened to
$$
       \sum_{g\ne f}\int R_{d,g}^* R_{e,f}^*\,dy
                       \ll e^{-c\max(d,e)}\qquad(d,e>0).         \tag{12}
$$
We include the reduction. Use $p=3/4$ and records whose first i forward gaps have sum at most $(7/4)i$ for all i. Put $N=\max(d,e)$, $A=3^d/2^u$, $A'=3^e/2^t$. The record sums in (12) use weights A and $A'$ on their respective trit cylinders, restricted by the first outer gap. At any fixed d and u the possible D in a cylinder differ by integers and are distinct by §2. Ordering them gives $(\#)^2\le\sum(1+2D)$. Hence the squared Haar $L^2$ norm of any restricted part at that clock is at most $\mathbb E_{P_d}[\mathbf1_{\rm part}(1+2D)]$, since $A^2 3^{-d}=P_d(w)$.

There is a uniform bound $\mathbb E_{P_d}[\mathbf1_{\rm record}D^{1+\xi}]\ll1$ for some $\xi>0$. Indeed $3D=\sum_{i=0}^{d-1}2^{t_i}/3^i$ with $t_i$ the first i forward gap sum. Multiplying the tilted gap weights by $2^{t_i}/3^i$ gives fair-gap weights $2^{-g}$. Thus the restricted $(1+\xi)$-moment of each summand for $i>0$ is bounded by
$$
       (2^{7/4}/3)^{\xi i}\Pr_{\rm fair}(t_i\le (7/4)i),
$$
exponentially small for sufficiently small $\xi$ by the fair lower tail. Apply Minkowski. These are the spacing and moment estimates of [Interaction §2][int].

Consequently Cauchy–Schwarz and Hölder allow us to discard $D,D'>e^{\eta N}$ (either violation) and clocks with $|u-4d/3|>\eta N$ or $|t-4e/3|>\eta N$ at exponentially small cost for every fixed $\eta>0$. The clock tails follow by exponential moments uniformly for $d,e\le N$. Only $O(N^2)$ clock pairs occur. At a retained clock the supremum of its sum is at most $(1+e^{\eta N})A$ and the integral at most $1/A$ by the word weights. Swapping sides if needed, we may discard $|\log(A/A')|>3\eta N$ at exponentially small cost. Since $\log 3-\tfrac43\log2>0$, the remaining clocks have $r=\min(d,e)\ge N/2$ for sufficiently small $\eta$.

The integral weights on intersecting word pairs are $AA'3^{-N}$. Relative to $P_d(w)$ this is $(A'/A)3^{d-N}$ per partner. For fixed w there are at most $3^{e-r}(1+e^{\eta N})$ partners by counting possible depth e cells and using spacing at fixed t. As $d-N+e-r=0$, the projected mass is at most $2e^{4\eta N}P_d(w)$, and symmetrically on the other side. Project both words to their first r gaps and divide by $2e^{4\eta N}$. The resulting subprobability satisfies (1) at depth r with $L=\mathrm{id}$ since first gaps differ. Apply (2) and choose $\eta$ sufficiently small. Summing the polynomially many clock pairs proves (12). This leaves the separate uniform cone estimate in that paper unchanged.

## Scope

[Finite replay](check_lift.py) checks the formulas at 31,148 synchronized rows from 4,089 congruent pairs, including nonintegral endpoints, affine orientation changes and exact suffix matches. The decay bounds are written arguments.

These are exponential bounds for confusion between different incoming descriptions. A single trajectory with unusually large normalized ball mass can travel through the ordinary integer addresses without a second competing description. The argument does not establish vanishing of the diagonal at such addresses or exclude an escaping orbit.

[int]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/coordinator/INTERACTION.md
