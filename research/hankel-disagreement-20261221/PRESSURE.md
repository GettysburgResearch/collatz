# A one-trit test aimed at the upper bound

**PROPOSED.** Here is an attack using the small states. We give an elementary sufficient condition with a fixed numerical margin, a finite check and an estimate on which inputs can obstruct it. The unbounded-time upper bound in (2) is open. No mixing or predecessor theorem is used to derive this test.

## 1. Keep the actual cycle when pulling a column back

For the positive shortcut map $T$ let
$$
 u_t(n)=\mathbf1_{\{T^t n>2\}},\qquad
 Z_t=\sum_{n\ge1}\frac{u_t(n)}{n^{3/2}},\qquad
 B_t=\sum_{\substack{n\ge1\\n=2\bmod3}}\frac{u_t(n)}{n^{3/2}} .
$$

The first two states form a forward-invariant cycle and each reaches 1. Thus $u_t$ decreases pointwise to the true failure bit $u=1-f$. This is where the control "visits 5" breaks. Erasing an early visit to 5 after a later departure would not give its failure bit. The losses $Z_t-Z_{t+1}$ are nonnegative with finite sum. Every finite $Z_t>0$, by testing a sufficiently large power of two.

Every $y$ has parent $2y$, and precisely the $y\equiv2\bmod 3$ have another parent $(2y-1)/3$. This gives
$$
 Z_{t+1}= 2^{-3/2} Z_t+
 \sum_{y\equiv2\bmod3} (3/(2y-1))^{3/2}u_t(y).                    \tag{1}
$$
For all sufficiently large $t$, $u_t(y)=0$ on $y\le256$ (finite verification below). On the remaining inputs the two coefficients relative to $y^{-3/2}$ are bounded above by $354/1000$ and $1843/1000$. Square both and compare with $1/8$ and $(768/511)^3$ respectively.

**One-sided test.** It would suffice to prove
$$
                  \boxed{\liminf_{t\to\infty} B_t/Z_t\le 7/20.}       \tag{2}
$$
Indeed if the limit of $Z_t$ is positive, $Z_{t+1}/Z_t\to1$ and (1) gives $\liminf B_t/Z_t\ge646/1843>7/20$. On every date with ratio at most $7/20$ after clearing the initial interval, the next mass is at most $19981 Z_t/20000$. If the limit is zero, a fixed survivor $b$ is impossible because it contributes at least $b^{-3/2}$ at every date. The proof with a positive limit is needed to include equality in (2).

A useful finite version uses the unnormalized signed excess $20B_t-7Z_t$. Even $\liminf_t(20B_t-7Z_t)\le0$ suffices. This version is **equivalent** to Collatz by dominated convergence and the same contradiction. Here one can truncate both sums at *any* moving $R_t\to\infty$ since the absolute discrepancy is $O(R_t^{-1/2})$. A relative test and this signed test should not be interchanged in the converse. A zero mass limit by itself gives no rate for its ratio.

## 2. Link to the Hankel error

On the copied matrix for **failure** instead of success the errors differ only by a sign. Write $W_D=\sum_x u(x)x^{-3/2}$ and put $L=\lim_t(20B_t-7Z_t)$, which exists by domination. The preceding proof gives
$$
              19 W_D/1843\ \le\ L\ \le\ 13 W_D.                    \tag{3}
$$
Indeed $20\cdot646-7\cdot1843=19$. Let $m$ be the least failure, if present. Then $W_D\ge m^{-3/2}$. Combined with the exact local Hankel obstruction in [Principia][H], a positive $L$ implies full column rank of the reaches-1 matrix over every field at every sufficiently late scale. Conversely one rank defect at arbitrarily large scales makes $L=0$. Under the additional [fixed-shift inputs](COPY.md), $L=0$ if and only if the normalized leading copy error vanishes. Equation (3) compares a summable weight on individual inputs with a signed trit statistic. It does not identify either with the natural variance.

There is a direct elementary inequality for a finite comparison too. Put $Z_{t,R}=\sum_{n\le R}u_t(n)n^{-3/2}$ and similarly $B_{t,R}$. For any $R$ and any $t$ after clearing the initial interval, (1) gives
$$
  19 Z_{t,R}\le 1843(20B_{t,R}-7Z_{t,R})+
               20000(Z_t-Z_{t+1})+O(R^{-1/2}).
$$
The second term before the error is a single cohort arriving at 4 at date $t$, since 4 is the only state outside the cycle entering it in one step. In particular a uniformly small **signed** upper at even a sparse set of sufficiently late dates controls every fixed input. This estimate does not give a rate on the last arrival.

## 3. What is already controlled

On **all** inputs $x>2^{t+1}$ the bit is 1, so their trit ratio tends to $1/3$ there by the integral comparison. Much closer to the relevant scale, there is an exponentially small absolute trit discrepancy on all inputs $x>2^{\epsilon t}$ for every fixed $\epsilon>0$, simply by summing the weights. Even the following relative assertion is elementary. For $M\ge 2^t$, a start $x>M$ reaching $\{1,2\}$ by $t$ must have zero odd departures, since $T^t x\ge 3^{Q_t}x/2^t$. Thus $u_t$ excludes at most one positive multiple of $2^t$ there, and
$$
 \frac{\sum_{x>M,\ x\equiv2\bmod3} u_t(x)x^{-3/2}}
      {\sum_{x>M}u_t(x)x^{-3/2}}
                    =1/3+O(1/M).
$$
The unestimated part includes starts that can be small compared with every growing cutoff. That part cannot be removed by applying an additive discrepancy result on large ordinary intervals. See the numerical enclosure and pressure calculation below.

[H]: https://github.com/antoshashakov/collatz-atg/blob/8754722b83eb2c9cbaa24c2035f3af4174859690/rigidity/hankel-windows.md
### A relative tail bound from the Hankel comparisons

Under [the exact disagreement inputs](COPY.md), if a failure exists, let $r>0$ be the natural mean of $u$. Even as the deadline runs far past the bit length,
$$
 \frac{\sum_{x>M,\ x\equiv2\bmod3}u(x)x^{-3/2}}{\sum_{x>M}u(x)x^{-3/2}}
                  =\tfrac13+O\big((1-r)/\sqrt{\log M}\big). \tag{4}
$$
To prove it, on each dyadic interval $[2^j,2^{j+1})$ the partial sums of the trit character $3\mathbf 1_{2\bmod3}-1$ have magnitude at most two on any subinterval. Summation by parts on an arbitrary subinterval bounds its correlation with $u(x)x^{-3/2}$ by $O(2^{-3j/2}(1+\#\text{ adjacent changes}))$. The adjacent formula bounds the count by $O(r(1-r)2^j/\sqrt j)$ eventually. Sum the geometric tail and divide by $(2r+o(1))/\sqrt M$ from partial summation of the natural mean. The threshold for (4) can depend on the hypothetical component density. For the finite $u_t$ the same proof applies to $t=5\lfloor\log_2 M\rfloor$ up to negligible distant tails using the finite version of the comparison on each nearby octave. Take $j$ through $\lfloor\log_2 M\rfloor+\lceil 4\log_2\log_2 M\rceil$. The Local Law bound is uniform here by the sequential criterion, since any choice has $(t-j/\mu)/\sqrt j\to+\infty$ with $\mu=1-(\log_2 3)/2$. The remaining weight is $O(M^{-1/2}(\log M)^{-2})$. In that calculation the denominator has the true-bit lower bound since $u_t\ge u$.

Thus under failure the upper test would be passed with room to spare on the tail above every sufficiently large cutoff. The excess in (3) must be supplied by the small starts. Discarding them would lose the conclusion. In particular the limiting **relative** statistic on the full set and the limiting relative statistic after deleting successively larger fixed prefixes are on opposite sides of $7/20$.

## 4. A finite computation with an infinite tail bound

[pressure.cpp](pressure.cpp) computes the first entry to $\{1,2\}$ up to a supplied horizon, using a previously evaluated smaller start only with its entire recorded delay. The weight at $n$ is rounded down in units $2^{-60}$ by comparing integer squares with $\lfloor 2^{120}/n^3\rfloor$. The floating estimate only starts the search. All times use the shortcut map. For $M=2^k$ the full omitted weight is at most $2/\sqrt M$ and the omitted class-2 weight at most $M^{-3/2}+2/(3\sqrt M)$ by the integral comparison with step three. The sum variables fit in 64 bits since the total weight is at most 3 before scaling. The 128-bit trajectory update checks for overflow before tripling. The code does not infer convergence on any censored start.

With GCC, arguments 30 and 1024, the upper bound for $B_t/Z_t$ is below $7/20$ at **all dates 0 through 136**, including all starts beyond $2^{30}$. The largest of those upper bounds is
$$
 \frac{393558169327257}{1128641968536771}<0.348701
$$
at 136. At 137 the enclosure straddles the threshold. It gives no sign there. The largest first entry date for $1\le n\le256$ is 80. The finite test ranges cannot be extrapolated.

Run the commands in the guide. The pressure calculation and the analytic joint law in COPY use different inputs. No analytic estimate is needed to certify these finite-date inequalities.
## 5. What is checked in Lean

[Pressure.lean](Pressure.lean) is a standalone Lean 4.24.0 proof with the standard library. It uses the actual map, both positive branches, the absorbing pair and integer weights. For each positive queried input $b$ choose a finite interval $[1,R]$ containing it and weights $w$ supported there. Put
$$
 C(y)=\sum_{1\le x\le R,\ Tx=y} w(x),\qquad
 e(y)=(1000C(y)-354w(y)-1843\mathbf1_{y\equiv2\bmod3}w(y))_+.
$$
Use $Z,B$ with these weights and $E_t=\sum_{y\le 2R}e(y)u_t(y)$. The checked inequality is
$$
 1000 Z_{t+1}\le354Z_t+1843B_t+E_t.
$$
If $b$ survives, each occurrence of
$$
          1843(20B_t-7Z_t)_+ +20 E_t < 19w(b)                       \tag{5}
$$
strictly decreases the nonnegative integer $Z_t$. For each $b$, arbitrarily late occurrences with its **fixed** weights suffice for convergence. This is the hypothesis of the checked theorem, not a verified estimate on trajectories.

To relate the infinite statistic to this finite one on paper, take $w(x)=\lfloor A/x^{3/2}\rfloor$ for $1\le x\le R$, zero elsewhere. At any $256<y\le R$, (1) bounds the excess by 2197 in integer units, since rounding the parent weights down cannot increase the excess. For $y>R$, every contributing parent is above $(2R-1)/3$. Therefore after date 80,
$$
             E_t/A=O(R/A+R^{-1/2}).
$$
The two masses divided by $A$ approximate their infinite counterparts with the same absolute error, uniformly in $t$. For fixed $b$ first take $R$ large then $A$ large with these errors sufficiently small compared to $b^{-3/2}$. A nonpositive liminf of the infinite signed excess now supplies (5) at arbitrarily late dates. The approximation argument and the specific $3/2$ choice are outside Lean. The finite proof allows any nonnegative integer weights.
