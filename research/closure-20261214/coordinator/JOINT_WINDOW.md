# A sharp joint budget at arbitrary moving strict trit addresses

**Proposed theorem with research inputs.** The restriction to one fixed positive integer in [CONTIGUOUS](CONTIGUOUS.md) can be removed for the **strict** law. Moreover the same budget buys any mixture of a whole consecutive binary block and trits at its far end. The entire early prefix and the exact count up to the block can be retained. The comparison is in total variation. It also gives the fixed-target assertion for the unrestricted law on every ternary address of finite positive density.

The proof replaces the averaging of dates in CONTIGUOUS. Use a short initial section of the forward orbit to count on each long progression. For each possible grade interval, include **all** the states still possible after a short additional run. Their mean number is close to one by common-input merging. The resulting upper bound has almost exactly total mass one. This avoids requiring a relative version of a qualitative normal approximation on a rare final hit.

We use the following research inputs with their dependencies.

* [TRIT_FIBRES](TRIT_FIBRES.md) for the strict law and uniform count coupling, [WINDOWS](WINDOWS.md) for prefix information, and [DYADIC §1](../trits/DYADIC.md) for the continuation with credit.
* [BLOCKLAW §§1–2](../trits/BLOCKLAW.md), especially the strict count bound (3) from [PR 231, TERNARY_TRACE][T] and the short progression comparison [PR 225, LP (1)][L]. BLOCKLAW gives quantitative results at small linear fractions of the dates. We seek the sharp range here.
* [PR 230, FLOW][F] for the precritical normal law in a smooth progression with arbitrary translation. This input uses the rational Subspace Theorem. The comparison with a common binary base follows the method of [PAIR][P].
* [PR 222, mixed families][M] including its proof by simultaneous compression and scalar merger.

[T]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md
[L]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md
[M]: https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md#sparse-family-estimate

## 1. Result

Let $\gamma=\log_2 3$, $\mu=1-\gamma/2$. At any unit $y\in\mathbb Z_3^\times$ use the strict inverse law $P_y^+$ with barrier $22i-35Q_i>0$ for all $i>0$. Let $E_i$ be the successive inverse letters, $I_a$ the first a letters, $Q_i$ the number of ones in the first i, and $X_0=y,\ X_i=(2X_{i-1}-E_i)/3^{E_i}$. For $0\le a\le n=t-m$ and $l\ge0$ put
$$
          A=(I_a,Q_n),\qquad U=(E_{n+1},\dots,E_t),\qquad
                         Z=X_t\bmod3^l .
$$
Write $U_m$ for the uniform m-bit law and $\pi_l$ for the first l trits of the **unconditioned stationary ternary series**, the projection of $H\,d\lambda$ for full Haar probability $\lambda$. Let
$$
    D=d_{\rm TV}\big(\mathcal L(A,U,Z),
                         \mathcal L(A)\otimes U_m\otimes\pi_l\big).
$$
Then uniformly in y and all these parameters, for each fixed $\epsilon>0$,
$$
 \boxed{\displaystyle
   D\longrightarrow
        \begin{cases}
            0 & m+\gamma l\le\mu(t-a)-\epsilon t,\\
            1 & m+\gamma l\ge\mu(t-a)+\epsilon t .
        \end{cases}}                                                   \tag{1}
$$
The same assertions hold after dropping $Q_n$. If $t-a\gg t$ and
$m+\gamma l=\mu(t-a)+z\sqrt{t-a}+o(\sqrt t)$ the lower limit is at least $\Phi(2z/\gamma)$ with or without $Q_n$.

For the unrestricted harmonic law $P_y^Z$ these conclusions hold at each **fixed** y with $0<H(y)<\infty$. More generally in the lower range, for moving y take $L_0$ to be the length of the initial weak minimum word in the last-minimum decomposition of TRIT_FIBRES. Then
$$
       D\le \Pr_y(L_0>\epsilon t/(2\mu))+o_\epsilon(1).             \tag{2}
$$
If $L_0$ falls inside the revealed prefix no new budget is needed for that part. In (2) one may thus increase the cutoff to $a+\epsilon t/(2\mu)$. This term matters in an attempt to treat exceptional positive integers.

## 2. Trimming the actual observation

For a word v of length n and grade q write
$R=2^n3^{-q}$, so a legal inverse source x after v has $x=R(y-B_v)$ in the affine notation. For finite calculations take one arbitrarily large positive integer lift of y with sufficiently many trits. Thus x is a positive integer, $T^n x=y$ for the lift and the forward word from x is v reversed. At each fixed grade the integer x determines v. No uniform bound on the lift will enter.

For any $\tau>0$ there is a bounded nonnegative function F of a fixed number J of trits such that
$$
            \int |F-H|\,d\lambda\le\tau,\qquad
                         \bar F=\int F\,d\lambda\le1+\tau.           \tag{3}
$$
Except for discarded probability at most $\tau$, every strict legal word vu through t has its retained probability bounded above by
$$
                  \frac{1}{R\Lambda(y)}\,3^r 2^{-m}F(X_t),
                          \qquad r=q(u).                            \tag{4}
$$
Indeed cut the suffix after t at its last relative score minimum. Its length is uniformly tight by [WINDOWS §3](WINDOWS.md), using the uniform count coupling. For length at most K its total continuation mass, even ignoring the old strict constraint, is at most $H_K$, the continuous finite last-minimum sum of BLOCKLAW (6). This follows by the continuation with credit of DYADIC §1, or by summing its specified minimum and the strict tail. Take K large enough for the probability loss and the integral of $H-H_K$, then approximate $H_K$ from above by a nonnegative function of J trits, as accurately as needed in (3).

Set
$$
    c_{u,z}(x)=3^r\,\mathbf1_{\{u\text{ legal at }x\}}
                  F(x_u)\mathbf1_{\{x_u\equiv z\bmod3^l\}} .
$$
This is periodic of period $M=3^{r+\max(l,J)}$ with mean
$$
                   f_z=\int_{w\equiv z\bmod3^l}F(w)\,d\lambda(w).
$$
Indeed u imposes one class modulo $3^r$ and maps its lifts bijectively to the remaining trits. Thus at a given u and z the upper weight in (4) is $2^{-m}c_{u,z}(x)/(R\Lambda(y))$.

From now on take the lower range of (1). We can pass to subsequences with $m/t,l/t,a/t$ convergent. Discard an arbitrarily small probability by requiring
$$
       |r-m/2|,\quad |q-n/2|\le C\sqrt t
$$
for C large. All count trimmings below refer to the **actual** strict law. Uniformly in y we can couple the whole partial count process to a fair one with supremum error tight, by TRIT_FIBRES applied to the count on sufficiently long fixed blocks. Thus forward subsegments of the reversed v have centered counts with the usual fair diffusive bounds too.

Choose a date j such that for some fixed $c>0$ and all retained u,
$$
          \mu j\ge\log_2 M+c t,\qquad j\le n-a-c t .
$$
This is possible since $\mu(n-a)-\log_2 M=\mu(t-a)-m-\gamma l+O_{C,J}(\sqrt t)$. Choose j independent of u with $j/t\to s>0$. Put $h=\lfloor c_1t\rfloor$ with $0<c_1<c/4$ sufficiently small, $d=n-j-h$. Then $d-a\gg t$. Require that the forward count through j from x differs from $j/2$ by at most $C\sqrt t$, and the remaining count through the final d steps differs from $d/2$ by at most $C\sqrt t$, increasing C as needed. Also require
$$
       0\le T^j x-3^{Q_j^{\rm f}(x)}2^{-j}x\le 2^{t^{1/3}},          \tag{5}
$$
where the superscript f denotes a forward count. The loss is $o(1)$. In fact the logarithms of every suffix slope at j differ from those for corresponding fair segments by a tight uniform amount under the coupling. The fair negative drift bounds the probability of a log slope above $t^{1/3}/2$ on any such segment by $O(t e^{-c't^{1/3}})$. The intercept is bounded by half the sum of these slopes.

## 3. A bin at an earlier date, on every individual progression

Partition the centered count at j in units $\sqrt t$ on $[-C,C]$ into finitely many half-open bins $[b,b+\eta)$ of fixed width $\eta\in(0,1)$, enlarging the last bin as necessary to cover the endpoint by a full bin. At a bin use
$$
          k=\lceil j/2+b\sqrt t\rceil,\qquad
          L=2^j3^{-k},\qquad B=\lfloor x/L\rfloor .
$$
We require the centered forward count at $j'=j-\lfloor\sigma t\rfloor$ in the same units to lie in $[b-\rho,b+\eta+\rho]$ whenever the j count lies in this bin. Here $0<\rho\ll\eta$ and then $0<\sigma\ll\rho^2$ are fixed. A further loss bounded in the limit by $O(\sigma/\rho^2)$ suffices by the count coupling, with no union over bins required.

For each B the population of **all** integers x of a particular class modulo M in $[LB,L(B+1))$ has size $(1+o(1))L/M$, exponentially large. By [FLOW][F] its probability of the enlarged bin at $j'$ is
$$
        p_b+o(1),\qquad
        p_b=\Pr\{N(0,(s-\sigma)/4)\in[b-\rho,b+\eta+\rho]\}.
$$
Indeed the ordinary width has log $\mu j+O_C(\sqrt t)$, so the backed-off date is strictly precritical for this progression. The cofactor log is bounded below by a positive multiple of t and all spacings are powers of three. The statement is uniform in the class, translation and retained parameters by the sequence form of FLOW. Lifts of y may be taken so large that all used cells have positive left endpoints.

Consequently in this cell the total $c_{u,z}$ weight with the backed-off bin is at most
$$
                            L f_z(p_b+o(1)).                       \tag{6}
$$
This is relative to $f_z$, however small. We need no normal approximation at the critical date j on a cell. In taking this bound we keep the requirement that the cell allow the desired later trajectory, as follows.

## 4. Count the survivors, keeping their grades

On the actual bin and (5), $T^j x$ belongs to the finite family
$$
             3^e B+c',\qquad
     0\le e\le \eta\sqrt t+1,\qquad
     0\le c'\le 3^{\eta\sqrt t+1}+2^{t^{1/3}}+1                    \tag{7}
$$
with integral parameters and initial grade $k+e$. Write $B=2^h w+b_0$, $0\le b_0<2^h$. After h steps the possible pairs are of the form
$$
                      (k+G,\ 3^G w+b'),                             \tag{8}
$$
where $(G,b')$ ranges over a finite set $\mathcal A(b_0)$, with repetitions removed. These labels are independent of w. Crucially
$$
     2^{-h}\sum_{b_0}|\mathcal A(b_0)|
                    \le 1+O_{c_1}(\eta)+o(1).                      \tag{9}
$$
Indeed [MIXED_AFFINE_FAMILIES][M] has grade spread $O(1+\eta\sqrt t)$ and log weight $O(1+\eta\sqrt t+t^{1/3})$ with center zero. In its proof, after the short burn the expected sum of the costs of adjacent pairs is bounded by a constant times this last quantity. The number of labels at date h is at most one plus the number of these adjacent pairs still separate. The scalar bound there gives their expected number by dividing the cost bound by $\sqrt h$, proving (9). The burn is $o(h)$. This argument controls the **expected number** left over even on unsuccessful fusion.

For a retained output let $q'=q-k-G$ and $R'=2^d3^{-q'}$. At (8) we need a strict d-word of grade $q'$ into y, with specified outer a-word I. Write $U_y(d,q',I)$ for its total raw weight, each path having weight $1/R'$. We keep $|q'-d/2|\le C\sqrt t$. As w varies we count candidate sources in one class $b'\bmod3^G$. In sum norm over I their counts are
$$
             \frac{R'}{3^G}\left(U_y(d,q',I)+e_I\right),\qquad
                        \sum_I |e_I|\ll t^{-6}.                     \tag{10}
$$
To check uniformity, the full set of possible sources lies in a positive interval of length $O(R')$ by the absolute bound on strict intercepts. Here $\log_2 R'=\mu d+O_C(\sqrt t)$. Choose a sufficiently small fixed $\beta>0$ depending on the margins for $d-a$ and d, and partition this interval, enlarged if needed, into intervals of length between $2^{\beta t}$ and $2^{\beta t+1}$. For LP at power 8 with modulus exponent $c_8$, choose $c_1$ so that $\gamma c_1<\beta c_8/2$. This order of choice is possible since $d-a\ge3ct/4$. Then $G\le h+\eta\sqrt t+1$ and $3^G$ is within the [LP][L] range on each interval at power 8. At LP's comparison date $j_0$ (one quarter of its log width, rounded down) we have $j_0\le d-a$ and $22j_0<22d-35q'$. The exact hit, grade, I and strict test are therefore determined by the pair at $j_0$. Indeed the initial forward score cannot reach the final score through that date and all the remaining checks use only the future and the accumulated count. The classes of outcomes indexed by I are disjoint. Apply LP, allowing the exponentially small relative rounding in class sizes, and sum over the partition to get (10).

## 5. Total mass of the upper bound

Multiply (6) and (10), with $1/R$ from (4). Exactly
$$
                   \frac{L R'}{R\,3^G}=2^{-h}.                     \tag{11}
$$
For clarity, each candidate w in (10) specifies just one B and thus one cell for (6) at this bin and $b_0$. In using (10) we may count w even if the cell would be empty. The upper bound need only cover the surviving true possibilities. Summing gives a domination of the retained law on $(I,q,u,z)$ by
$$
 \frac{2^{-m} f_z}{\Lambda(y)}
   \sum_{\text{bins }b} (p_b+o(1))
     \,2^{-h}\sum_{b_0}\sum_{(G,b')\in\mathcal A(b_0)}
                        U_y(d,q-k-G,I)                              \tag{12}
$$
plus nonnegative errors of total mass $o(1)$. Indeed one may take the uniform nonnegative o term in (6), sum the absolute errors in (10) over only $O(t)$ retained q, and use (9). In the main term drop all central restrictions, treating nonexistent grades as zero. The base family (7) is the same for every u. The bin cutoffs, j and h do not depend on u either. Thus (12) factors exactly into a measure on $(I,q)$ and the common output weights $2^{-m} f_z$, extending also to u that were trimmed.

Summing in q and I removes the grade shift in (12), leaving $\sum_{q',I}U_y(d,q',I)=\Lambda(y)+o(1)$ uniformly by BLOCKLAW (3). Here the lower bound on $\Lambda(y)$ is uniform on units. By (9) the total mass is at most
$$
                 (1+\tau)(1+O_{c_1}(\eta))(1+O_{C,s}(\rho/\eta))+o(1).
$$
This is as close to one as desired. First specify the trimming loss and C, then small $\eta$, then $\rho$, then $\sigma$, and finally take t large. A subprobability of mass at least $1-\epsilon'$ dominated by a product of mass at most $1+\epsilon'$ up to errors of mass $\epsilon'$ differs from that product by at most $3\epsilon'$ in sum norm. Restore the discarded mass, normalize the product, use the true marginal on A by projection, and replace the normalized $f_z$ by $\pi_l$ using (3). This proves the lower range of (1).

## 6. Separation and the unrestricted mixture

At the sampled strict path the conditional information of $(U,Z)$ given $I_a$ is at most that of the whole word after a through t, since Z too is determined by this word and $I_a$. By [WINDOWS §3](WINDOWS.md) this upper bound is
$$
                  (t-a)-\gamma(Q_t-Q_a)+O_{\Pr}(1)
$$
uniformly. In detail the strict-prefix probability is bounded below by a constant times $2^{-s+\gamma Q_s}$, and the expected log excess is bounded by the minimum and entropy estimates there. On the product side, a set of at most $2^{m+\gamma l-t^{1/4}}$ readings per prefix has probability $o(1)$ uniformly in l. Indeed truncate H at any fixed large level, pay the integral of the excess, and use the uniform bit and Haar masses on the bounded part. Apply this to cells of low conditional information as in CONTIGUOUS §5. The count coupling gives the upper range and transition lower bound. Adding $Q_n$ only increases the distance by projection.

For the unrestricted law condition on the weak-minimum prefix. At length $L_0$ the suffix is strict at its own address. If $L_0\le a+\epsilon t/(2\mu)$ in the lower range then $L_0<n$ and the remaining parameters obey the strict lower range with at least half the original linear margin, using prefix length $(a-L_0)_+$. The observable count needs only the known count offset. The independent factors are unchanged by the prefix, proving (2) by mixing. For fixed y the length is almost surely finite. Also the unrestricted prefix information at s is $s-\gamma Q_s+O_{\Pr,y}(1)$, by the same finite minimum truncation as in CONTIGUOUS §5. It uses only finiteness and positivity of H at y and the fact that the suffix at any attained state has its unrestricted law there. These facts and the count coupling prove separation and the transition lower bound for fixed y.

The argument tolerates arbitrary lifts and moving addresses **within the strict part**. It does not show that a moving ordinary address has negligible $L_0$ on these scales. Equation (2) isolates the missing estimate. [joint_window_check.py](joint_window_check.py) checks the finite class means, affine labels, score tests and normalization in (11).

