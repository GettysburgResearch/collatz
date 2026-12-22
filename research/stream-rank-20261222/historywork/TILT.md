# Steering one record with independently sampled parity blocks

**PROPOSED.** Use $T(x)=(3^e x+e)/2$, $e=x\bmod 2$, with $Q_j$ counting odd departures before date $j$. We work in $\mathbb Z[1/3]$ with the finite lift interpretation of [COMPILER §1](COMPILER.md). We use the short spectral window and exponent occupancy ideas of [PR 248, STEERING §§1–2][S]. Here the bias is aimed at just one record. A moving average replaces a Fourier projection in the sampling law. This yields a direct sampler using only fair bits and small integers.

## 1. Statement

Let $w$ be a sufficiently large integer. Fix a large absolute integer $K$ and put
$$
 t=\lceil K\log_2 w\rceil,\qquad N=2^{t+1},\qquad
 \eta=\frac{1}{16\sqrt N}.
$$
Use any polynomially bounded block length $L\ge w^{2K+20}$. At the entrance to a block the records have form
$$ X_i=b_i+3^{a_i}H $$
with a common unread binary variable $H$, $b_i\in\mathbb Z[1/3]$, and integer $|a_i|$ bounded by a fixed power of $w$. While exposing bits, the current exponent is the initial exponent plus the number of odd departures. This is the exponent of three on the still unread digits. For each block write $\Delta_i=Q_L(X_i)-L/2$ for the change in its centered position.

Choose a target $*$ and a direction $\sigma\in\{-1,1\}$. There is a law on the $L$ common digits such that

* the density relative to fair bits is at most two,
* $\eta\le \sigma\mathbb E\Delta_*\le5\eta$,
* every other record with $|a_j-a_*|>L$ has $|\mathbb E\Delta_j|\ll w^{-3}\eta$.

No separation between the other records is needed. The bound holds for each such record with a common constant depending only on the fixed exponent bounds. All assertions hold conditionally at any block boundary with the described data.

For fixed target and direction, **its parity words can be sampled independently block by block**, without knowing the target intercept or exponent. The common digit word is recovered by one arithmetic formula. In particular, for any polynomial number of blocks and a given pair of starts with polynomial-bit logspace access to $b_1,b_2,a_1,a_2$, a deterministic logspace machine with a two-way read-only polynomial random string can do all of the following.

1. Realize those independent parity words on the designated arm by a common lift, with bit access to that lift.
2. Recover both arms' exact parities, counts and values at any requested dates, including a stopping prefix of the sampled sequence.
3. If capped, flag a failure rather than use a large correction. The probability of a failure anywhere through the prescribed horizon is $O(w^{-c})$ for any fixed $c$ by choice of polynomial caps. The probability estimate is uniform over the fixed starts, also conditionally on independent prior stages.

The same applies to a fixed polynomial number of records by a union bound. The estimates on drifts can be used on much larger families without generating all their trajectories.

## 2. The short window

Write
$$
 g(x)=2(T^t(x)\bmod 2)-1,\qquad
 M=2^{\lceil20\log_2 w\rceil},\qquad
 f(x)=\frac1M\sum_{h=0}^{M-1}g(x+h)
$$
on $\mathbb Z/N$. Both functions change sign when $N/2$ is added, since the first $t$ parities are unchanged and the state at $t$ changes by an odd integer. In particular their Fourier supports are odd and $|f|\le1$.

For sufficiently large fixed $K$,
$$ \mathbb E_{x\bmod N} f(x)g(x)\ge0.99. \tag{1} $$
Here is the pair estimate justifying the choice of $K$. Start with a uniform binary variable $x$ and its translate $x+h$, $0\le h<M$. After $l$ fair bits the two counts are marginally binomial, so the expected absolute gap is at most $\sqrt l$. Relative to the common term $3^{Q_l}x/2^l$ in each arm, the corrections start at $0,h$ and update by $d'=(3^e d+e)/2$. Their expected square roots are at most $O(1)+\chi^l\sqrt h$ with $\chi=(1+\sqrt3)/(2\sqrt2)<1$. Take $l=\lceil C\log(2+M)\rceil$ with $C$ large so $\chi^l\sqrt M\le1$, then choose $K$ large enough that $l\le t/2$. The displacement at the current gap is an integer by cancellation of the common unread part. Apply the conditional pair estimate [PROBES §3, (6)](PROBES.md) at $l$ and average. The probability of not having merged by $t$ is $O((1+\sqrt l)/\sqrt t)$, less than $0.005$ upon further increasing $K$. A difference of signs implies nonmerger. Averaging over $h$ proves (1).

For normalized Fourier coefficients let $\mathcal B$ be the odd frequencies of least absolute residue at most $N/w^{16}$. For an odd frequency $k\notin\mathcal B$, the averaging multiplier has modulus at most $N/(2M|k|)\le w^{-4}/2$ by the geometric sum and the sine bound on $[0,\pi/2]$. Hence
$$
 \|\widehat f|_{\mathcal B^c}\|_2\le w^{-4}/2,\qquad
 \|\widehat g\|_2=1 .
$$
Call an integer $d$ bad if
$$
 \sum_{k:\,3^d k\in\mathcal B}|\widehat g(k)|^2>w^{-6}.
$$
The order of three modulo $N$ is $G=2^{t-1}$ by the valuation formula in PROBES §3. For each odd $k$ the $G$ multiples $3^d k$ are all distinct, so the fraction of bad $d$ modulo $G$ is $O(w^{-10})$ by averaging. If $v-u$ is not bad then for arbitrary translates $b,c$
$$
 \left|\mathbb E_{z\bmod N} f(b+3^u z)g(c+3^v z)\right|
       \le w^{-3}+w^{-4}/2. \tag{2}
$$
Indeed restrict the Fourier inner product first to $3^u\mathcal B$, then to its complement. The first part uses the mass test on $g$, the second the tail estimate for $f$. Translation changes only phases.

### Occupation of bad differences

For the next estimate expose a fair word, before biasing. At date $s$ within it let $p_i(s)=a_i+Q_s(X_i)$ and $d_s=p_j(s)-p_*(s)$, with $|d_0|>L$. This is a martingale with increments bounded by one. Set $R_0=4\sqrt{L\log w}$. By maximal Azuma the chance of ever leaving $[d_0-R_0,d_0+R_0]$ in $L$ steps is at most $2w^{-8}$. The interval excludes zero.

Before exit, each visit to a difference $d$ lasts at most $2+v_2(3^{|d|}-1)=O(\log w)$ in conditional expectation. Agreement of the next $m$ parities requires congruence of the two states modulo $2^m$, while their difference as a function of unread digits has slope of this valuation. This argument allows any intercepts in the ring. At each change the sign is fair because agreement is determined before the fresh bit is drawn. Extend the walk at changes by independent fair signs after exit. In at most $L$ moves the expected number of visits to any one value is $O(\sqrt L)$ by summing the maximum binomial point probabilities. Conditioning at each arrival gives $O(\sqrt L\log w)$ expected physical dates per value before exit.

The interval contains $O(R_0 w^{-10}+G)$ bad integers. Thus the expected fraction of bad dates is at most
$$ 2w^{-8}+O\left((R_0 w^{-10}+G)\log w/\sqrt L\right)=o(w^{-3}). \tag{3} $$
The bound is for one ordered pair and requires no union over the other records.

## 3. Exact bias and its parity sampler

Under fair bits put $\xi_{i,r}=2e_{i,r}-1$ for the signed parity at date $r$. For $t\le r<L$ use $s=r-t$ and let $Z_r=f(T^s(X_*))$, with the argument reduced modulo $N$. Given the first $s$ bits, the next $t+1$ bits form a uniform $z\bmod N$. Then
$$
 Z_r=f(b+3^{p_*(s)}z),\qquad
 \xi_{j,r}=g(c+3^{p_j(s)}z)
$$
for the current intercepts $b,c$. Every $Z_r$ and every $\xi_{i,r}$ has mean zero even conditional on all bits before date $r$, by toggling that date's bit. Thus products of terms at different dates have zero expectation. At the same date (1) gives $\mathbb E Z_r\xi_{*,r}\ge0.99$. For any separated record, (2) and (3) imply
$$ \sum_{r=t}^{L-1}\left|\mathbb E Z_r\xi_{j,r}\right|\ll L w^{-3}. $$

Use the following density relative to fair digits,
$$
 1+\frac{\sigma\gamma}{L}\sum_{r=t}^{L-1} Z_r,\qquad
 \gamma=2^{-1-\lceil(t+1)/2\rceil}.
$$
It is between zero and two and integrates to one. Since $\Delta_i=\tfrac12\sum_{r=0}^{L-1}\xi_{i,r}$, only equal-date products contribute to its biased expectation. We have $1/(2\sqrt{2N})\le\gamma\le1/(2\sqrt N)$, so the target and distant drift bounds of §1 follow. In particular the conditional target drift has the same bounds on the first block.

The map from the $L$ common digits to the $L$ target parities is a bijection. For a target parity word $\pi_0,\ldots,\pi_{L-1}$ the residue $x=T^{r-t}(X_*)\bmod N$ is determined by its window $\pi_{r-t},\ldots,\pi_r$ alone. Explicitly, with $m_j=\sum_{h=0}^j\pi_{r-t+h}$,
$$
 x\equiv-\sum_{j=0}^{t}2^j\pi_{r-t+j}3^{-m_j}\pmod N. \tag{4}
$$
This is the affine parity formula solved at the beginning of the window. Equivalently, all parity words occur once because equal parity prefixes are equivalent to congruence of the corresponding length. Hence $Z_r$ as a function of target parities has no dependence on the intercept, slope or earlier blocks.

To sample, start with $L$ fair target parities. Independently choose a date $r$ uniformly in $[0,L)$, a shift $h$ uniformly in $[0,M)$, and a Bernoulli coin of success probability $\gamma$. If it succeeds and $r\ge t$, set just $\pi_r$ to the unique bit giving $g(x+h)=\sigma$ via (4). Toggling $\pi_r$ adds $N/2$ to $x$, proving uniqueness. For fixed $r,h$ this forced word has density $1+\sigma g(x+h)$ on parity words, because each compatible word has two preimages and the others none. Averaging the choices gives exactly the required density. Use independent random strings for all blocks. Each can be queried by bit index in logspace since $t=O(\log w)$, and all short computations use residues of $O(\log w)$ bits. A non-power-of-two $L$ can use ordinary rejection sampling for the date, with $w^2$ trials giving probability at most $2^{-w^2}$ of a flag per block.

## 4. A common lift and logspace simulation

For the concatenated target parities through any length $m$ put $q_j=\sum_{i<j}\pi_i$. Define
$$
 A=-\sum_{j<m}2^j\pi_j3^{-q_{j+1}},\qquad
 H_*=3^{-a_*}(A-b_*).
$$
Then $b_*+3^{a_*}H_*=A$ has those parities and endpoint zero in the ring. To see exactness, the formal specified branches give zero by the affine identity. At a first incorrect parity a factor two would remain in the reduced denominator forever, which is impossible. A desired target endpoint $Y$ instead uses
$$ H=H_*+2^m3^{-a_*-q_m}Y. $$
All the common digits are fixed by $H_*\bmod 2^m$. One may choose an ordinary representative $W$ of this residue or add any $2^m V$ in the ring. A common lift by $2^m V$ adds $3^{a_i+Q_m(X_i)}V$ to arm $i$ at the endpoint. In particular an imposed change of lift can be carried through both arms without predicting one from the other. For prefixes the same formulas use the corresponding shorter parity list. The low digits agree on overlaps.

The formula and its residues have logspace bit access by the uniform arithmetic of [Hesse, Allender and Barrington][H]. All exponents and bit lengths here are polynomial. The $q_j$ are counters computed by rescanning the sampled parities. A common denominator for the sum is $3^{q_m}$. For inverses of odd $D$ modulo $2^m$ one may sum $\sum_{i<m}(1-D)^i\bmod2^m$. The polynomial-bit products and sums have a constant number of stages of bit queries. In particular there is no recursion through the previously chosen blocks to retrieve a digit of $H$.

To track another arm, choose its exact start $X_i=b_i+3^{a_i}H$ for the desired lift and take $\widehat X_i=X_i\bmod2^m$ as an integer in $[0,2^m)$. Simulate its common parities via
$$
 T^u(\widehat X_i)
    =\left\lfloor 3^{Q_u}\widehat X_i/2^u\right\rfloor+h_u
    =3^{Q_u}\widehat X_i/2^u+d_u .
$$
Here $h_u=\lceil d_u\rceil$ is integral and the nonnegative additive term starts at zero and updates by $d'=(3^e d+e)/2$. Keep only $u,Q_u,h_u$. Compute the parity $e$ from the floor plus $h_u$, then get $h_{u+1}$ by applying the branch to this sum and subtracting the new floor. All large arithmetic is read by bit queries. One recovers the true value by adding $3^{Q_u}(X_i-\widehat X_i)/2^u$ to this integer simulation. This last correction is exact even for rational starts or negative exponents. A later choice of high lift does not affect $d_u$ or any earlier branch.

The space cap on $h_u$ is justified under the biased law. Conditional on all earlier **blocks**, the next word in common input coordinates has density at most two relative to fair bits by the bijection and the sampler. Under a fair block every arm's parities are marginally independent fair bits. Therefore at a block start $s$ and for $1\le j\le L$,
$$
 \mathbb E(\sqrt{d_{s+j}}\mid\text{earlier blocks})
      \le 2\chi^j\sqrt{d_s}+O(1).
$$
This uses the density bound once for the block, including observations in its interior. Since $2\chi^L<1/2$ for large $w$, the expected square root is bounded by an absolute constant at all block boundaries and then at every date. Markov and a union bound over polynomially many dates and requested arms give the claimed failure bound with a sufficiently large polynomial cap. The cap is tested by bit arithmetic before the next value is stored.

These arguments work with a stopping prefix by first imagining the full sequence of independent target blocks. At a candidate date test any required stopping criterion on the prefix records. A subsequent shortening of the word or selection of a different high lift preserves all the parities already inspected. If the resulting endpoint is needed under the shorter lift, recompute it by the same formulas. The fixed number of logspace subroutines can be composed by rescanning their inputs, including the random string.

## 5. Stopping estimates for movement

For a succession of biased blocks, stop on any specified boundary condition, for instance loss of a required separation. Up to the stop, each centered position is the sum of its conditional drifts plus a martingale with increments bounded by $L$. Thus over $m$ blocks the chance that the martingale ever exceeds $x$ in absolute value is at most $2\exp(-x^2/(2mL^2))$. Distant cumulative drift is $O(mw^{-3}\eta)$. The difference of two positions has the same tail estimate with $2L$ replacing $L$.

In particular, while a target moves toward a separated neighbor the expected gap decrease is at least $\eta/2$ per block for large $w$. Starting above a threshold $R\ge2L$, stopping at the first boundary with gap at most $R$ leaves gap greater than or equal to $R-L$. Starting at gap at most $D$ and allowing $\lceil4D/\eta\rceil$ blocks makes failure to reach the threshold cost at most $\exp(-\Omega(D\eta/L^2))$. These statements concern the pair and allow additional stops to be counted separately.

For a target moving away, an abort at a lower boundary $R/2$ from initial gap at least $R$, with $R>2L$, requires a deviation of at least $R/2+j\eta/2$ at the abort block $j$. The exponent in the tail bound is then at least a constant times $(R+j\eta)^2/(jL^2)\gg R\eta/L^2$. Sum over the polynomially many possible abort dates. Neither estimate assumes independence across records.

[S]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/STEERING.md
[H]: https://doi.org/10.1016/S0022-0000(02)00025-9

## Finite check

The companion `python3 -B tilt_check.py` exhausts the sampling identity for $(t,L,M)=(3,7,2),(4,8,4)$ in both directions, including the unused dates and coin failures. It also checks the common-lift and floor-correction formulas at every prefix with rational starts and a negative exponent. These toy parameters test the identities only. The drift estimates concern sufficiently large scales.
