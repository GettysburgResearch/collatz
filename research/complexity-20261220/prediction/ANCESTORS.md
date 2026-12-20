# Average prediction among global least ancestors

**PROPOSED.** The claim here is about the full uniform conditional population. It uses [Fixed reserve](../growth/FIXED_RESERVE.md), [Terminal](TERMINAL.md) and [Spectral paths](PATHS.md), with their stated dependencies. The query and communication arguments use different analytic inputs. In particular a successful test of the numerical identities would not settle the claims below.

Use the shortcut $T(2x)=x$, $T(2x+1)=3x+2$ and ordinary positive $n$-bit launches. For integers $1\le r<n$, set $h=n-r$. Let $\mathcal S$ consist of the launches $X$ satisfying both
$$
\begin{aligned}
  &T^i X>X &&(1\le i\le r),\\
  &T^i X\ne T^j m &&(0<m<X,\ 0\le i\le r,\ j\ge0).
\end{aligned}                                                       \tag{1}
$$
The second condition says precisely that $X$ is the least positive ancestor of $T^r X$ at **any** incoming depth. A meeting at an earlier observed state can always be advanced to this endpoint. We predict the parity of $T^n X$ at any fixed advantage over a fair guess under the **uniform law on $\mathcal S$**.

* For $h\ge c n$, fixed $c>0$, the proposed lower bound is $\Omega_c(n)$ expected input-bit queries, even quantumly. All but the bits at positions $r+i$, $0.80h\le i\le0.95h$, can be given free.
* For the same $h$ and each fixed $0<\delta<1/2$, it is $\Omega_{c,\delta}(n^{1/2-\delta})$ bits of interactive communication across the cut leaving the highest $\lfloor h/3\rfloor$ digits on one side. Fixed-schedule quantum communication with arbitrary finite prior entanglement is included.
* If only $h\to\infty$ is assumed, the proposed lower bound is $\Omega_\delta(h^{1/2-\delta})$ expected input-bit queries charged to the remaining $h-1$ free high digits. Here $h$ can grow arbitrarily slowly.

Constants may also depend on the advantage. The predictor need not recognize the promise. These results concern parity at date $n$. They leave the first descent after $r$ open on this distribution. The [earlier worst-case first-descent theorem](../space/SURVIVORS.md) uses carefully chosen launches in the same population.

## 1. Approximate the actual population by a test on finitely many ternary digits

Write $\lambda=\log_2 3$, $H=h_2(1/\lambda)$, $M_l=2^{Hl}(1+l)^{-3/2}$ with $h_2$ the binary entropy. We use the proposed estimate of [Fixed reserve §5](../growth/FIXED_RESERVE.md),
$$
                 |\mathcal S|\asymp 2^h M_r.                         \tag{2}
$$
We also use its elementary ballot upper bound on the number of positive-score words of length $l$, which is $O(M_l)$, and the same bound with any fixed initial allowance. In particular among $0<m<2^N$, for $l\le N$, at most $O(2^{N-l}M_l)$ have no strict descent through $l$. Indeed starts above $l^C$ with $C$ sufficiently large must have all prefix scores positive by the fixed logarithm bound of [Full clocks §1](../growth/FULL_CLOCKS.md). The smaller polynomial number is absorbed in $M_l$. Each word gives one low residue. The same estimate counts $n$-bit starts staying at least half their launch through $n$, by allowing a fixed initial score as in [Fixed reserve §4](../growth/FIXED_RESERVE.md).

For a departure word $w$ of length $l$ with $q$ ones at $i_1<\cdots<i_q$ starting at zero, write
$$
     S(w)=\lambda q-l,\qquad
     D(w)=\sum_{a=1}^q 2^{i_a}3^{q-a},\qquad
     T^l x=2^{S(w)}(x+3^{-q}D(w)).
$$
Fix a positive integer $K$, eventually large, and consider $h\ge 2K+2$. Form a superset $\mathcal S_K$ by retaining the growth condition but testing only competitors arriving at $T^r X$ with length $l\le r+K$ and count $q'\le Q_r(X)+K$. The latter cutoff is on **the competitor**, not on the test word.

Here and below $n$ is sufficiently large. Growth through $r$ is exactly positivity of every nonempty prefix score, by the same fixed logarithm bound. For a competing word $v$ of length $l$ with count $q'$, eligibility at $y=T^r X$ means $2^l y\equiv D(v)\pmod{3^{q'}}$. This gives the positive integer $(2^ly-D(v))/3^{q'}$ since $D(v)/2^l\le(3/2)^l<X\le y$. It follows the asserted word by the unique parity residue rule. The start is smaller if and only if $S(v)$ exceeds the target score or the scores tie and $D(v)$ is larger. Indeed unequal multipliers differ by more than a fixed inverse polynomial fraction, and both additive terms in the image are at most $(3/2)^n=o(X n^{-B})$ for each fixed $B$. Equal scores imply equal lengths and counts.

Consequently $\mathcal S_K$ depends **only** on the low $r$ digits $x$ and $X\bmod 3^K$. To see this, $2^r y=3^{Q_r}X+D(w)$ determines all required ternary digits of $y$. Equivalently, for $X=x+2^r z$ it is an arbitrary subset of $z\bmod 3^K$ selected by $x$. We have made no independence assumption about this selector. For counting missing arrivals we need endpoint injectivity. The finite count cutoff in $\mathcal S_K$ might hide a launch of larger score at the same clock.

For all words $w$ at length $r$ discard those with $S(w)>\lambda K/2$. This costs at most
$$
          O\big((1+K)2^{-c_1 K} 2^h M_r\big)                       \tag{3}
$$
among the growth starts, for some absolute $c_1>0$. Indeed by [Sharp §2](../logspace_audit/SHARP.md) the Bernoulli-$1/\lambda$ probability of positive words at height $a$ to $a+1$ is $O((1+a)(1+r)^{-3/2})$. Converting to counts multiplies this by at most $2^{Hr} (\lambda-1)^{a/\lambda}$. Denote the truncated test by $\mathcal A_K$. Its terminal map is injective since its words have counts differing by at most $K/2$. If two launches shared the endpoint, the smaller would be detected at the larger.

We prove
$$
    |\mathcal S\mathbin{\triangle}\mathcal A_K|
      \ll\big(e^{-c_2K}+(1+h)2^{-(1-H)h}\big)2^h M_r                \tag{4}
$$
for some absolute $c_2>0$. Only launches passing $\mathcal A_K$ and having a missing smaller ancestor remain to be counted.

**Arrivals by $n$.** Pick a least positive arrival $m$ among all arrivals with clock at most $n$, and one clock $l$ for it. It cannot descend below $m$ through $l$, as the suffix from a smaller launch would be another arrival. The pair $(m,l)$ identifies at most one retained $X$ by injectivity. For $l>r+K$ the cost is at most
$$
       O\left(\sum_{l=r+K+1}^n 2^{n-l} M_l\right)
                         \ll 2^h M_r 2^{-(1-H)K}.
$$
For $l\le r+K$ the odd-count difference $e=Q_l(m)-Q_r(X)$ exceeds $K$. Since $3^{-Q_r}D(w)=\sum_{a}2^{i_a}/3^a\le r/3$ by positivity before each odd departure,
$$
             m\le 2^{l-r}3^{-e}(X+r/3)< 2^{h+l+1-\lambda K}.
$$
Count no-descent launches up to this new upper bound, rounding the exponent up. Since $h\ge2K+2$, the rounded exponent is at least $l$. The cost is
$$
             O\left(2^{h-\lambda K}\sum_{l\le r+K}M_l\right)
                    \ll 2^h M_r 2^{-(\lambda-H)K}.
$$
Here the sum through any length is at most an absolute constant times the final $M_l$ by geometric growth, adjusting for finitely many small lengths.

**Later arrivals.** After these removals, use [the last entrance argument](../growth/FIXED_RESERVE.md). Discard the $O(M_n)$ launches not dropping strictly below half their value by $n$. For any other false positive take the last incoming value $y<X$ before its meeting at $T^r X$. Then $y\ge X/2$ and its arrival date $j$ must exceed $n$. Its path stays at least $X$ from step one to that meeting. In particular $y$ is among $O(M_n)$ possible no-descent starts. After the meeting it drops below $y$ within $h$ steps by the drop of $X$ below $X/2$. Thus its first drop below itself determines $j$ up to $h$ possibilities. Each determines at most one retained $X$. The total is $O((1+h)M_n)$ with $M_n\le2^{-(1-H)h}2^h M_r$. This proves (4) including (3).

## 2. A fixed odd modulus preserves the linear lower bound

Take $h\ge c n$. Write $m=3^K$ with $K$ fixed. For any positive-score low word $x$, the high word $z$ ranges over the ordinary $h$-bit interval. The target sign there is
$$
                    g_x(z)=f_h(3^{Q_r(x)}z+T^r x).
$$
The exponent is at most $h/c$. Let $Y=\{i:0.80h\le i\le0.95h\}$. For an arbitrary real phase list $\theta_i$ form the multiplier
$$
          U(z)=\prod_i e(\theta_i z_i),\qquad e(t)=\exp(2\pi i t),
$$
where $z_i$ is bit $i$. The squared Walsh coefficients of $U g_x$ on the leading-digit slice are concentrated at relative degree $1/2$ on $Y$, uniformly in $x$ **and in all these phases**.

Here is the detail needed beyond [Terminal §§4–6](TERMINAL.md). Its proof of (5) still works for the complex autocorrelation, with the additional factor $U(z)\overline{U(z')}$ when $z'$ toggles two specified bits in $Y$. This factor has modulus one and depends only on those two bits. It is already fixed at the prefix where the final gap test and cancellation are applied. It makes no change to the small-gap bound or the conditional estimate (3) there. Thus the same sum of absolute errors is $o(h^2)$, uniformly. Formula (6) of Terminal follows on the full cube with squared moduli, and the same zero-extension argument transfers both tails to the leading-digit slice.

Take $U(z)=e(a z/m)$, a product of the indicated form. For every polynomial $P$ of degree at most $(1/2-\xi)|Y|$ in $Y$, fixed $\xi>0$, with modulus at most one on the cube, Cauchy–Schwarz gives
$$
           \mathbb E_z\,g_x(z)P(z)e(a z/m)=o(1)
                       \qquad(0\le a<m),                          \tag{5}
$$
uniformly in $x,P,a$. Expand the indicator of the selected residues for $x$ in the $m$ characters. Its coefficients have modulus at most one. Thus (5) remains valid with the character replaced by this indicator for any fixed $K$. The argument does not suppose that testing a ternary congruence is itself a low-degree operation.

**A larger degree threshold.** If we charge all free high digits, define
$$
          W=\min(h,r+(1-\mu)h),\qquad \mu=1-(\log_2 3)/2 .
$$
The conclusion (5) holds for degree at most $W/2-\xi h$ in all free high digits, for any fixed $\xi>0$. Indeed the low word is positive, so $(\log_2 3)Q_r>r$. Along any sequence take a subsequence with $r/h\to t$. The admissible bands of [Terminal §6](TERMINAL.md) therefore include every fixed interval strictly inside $(\max(0,\mu-t),1)$. Its available length tends to $W/h$ as the endpoints are approached. Choose one such band long enough that the proposed degree is below its half-length by a positive multiple of $h$. The same product-phase proof applies. This subsequence argument gives the uniform claim. In particular when $r/h\ge\mu$, the degree threshold reaches $(1/2-o(1))h$ in the sense of excluding every fixed proportional improvement below half.

## 3. A sublinear reserve via the cyclic spectrum

For arbitrary $h\to\infty$ the result analogous to (5) holds at degree $O(h^{1/2-\delta})$ in **all** free high digits. Use [Applications §3](APPLICATIONS.md) with parameter $\delta/2$ and the zero extension to the $2^{h+1}$-element residue system. The character $e(a z/m)$ on $0\le z<2^{h+1}$ has cyclic Fourier one-norm $O(h+1)$ uniformly in $a,m$. This follows by bounding each coefficient by $\min(1,1/(2M\|a/m-k/M\|))$ for $M=2^{h+1}$, taking one at distance zero and summing by distance. Multiplication costs only this factor by convolution. The resulting logarithm of the predictor's Fourier one-norm is $O(h^{1/2-\delta}\log h)$, which the flat remainder absorbs. For the large coefficients use (1) of Applications. This argument works for every affine odd slope. No proportional bound on $Q_r$ is needed.

## 4. Applying the test on the actual distribution

Take a bounded prediction function on all $n$-bit starts, of the indicated degree uniformly in $x$. On all of $\mathcal A_K$ the **sum** of its products with the target sign is $o_K(2^h M_r)$ for fixed $K$, by (5) or §3 since $O(M_r)$ low words qualify even for positivity. By (2) and (4), its correlation on $\mathcal S$ tends to zero, first taking $h\to\infty$ and then $K\to\infty$. Thus the query bounds follow by the bounded polynomial argument of [Terminal §5](TERMINAL.md). A variable-length algorithm can be truncated using its expected cost on $\mathcal S$ alone. As usual the capped algorithm must have bounded outputs on all inputs, which can be arranged even for a promised decision tree by filling in any unspecified branches. For algorithms with free side information and a promised domain the claim uses only the standard query model with input-independent operations between probes at each fixed free word.

## 5. Communication in the presence of an affine prefix

Assume $h\ge c n$ and fix a low word $x$ as above. We show that [the communication proof](APPLICATIONS.md) still applies on $z$ for $g_x(z)=f_h(3^A z+b)$, uniformly in $A\le h/c$, $b\in\mathbb Z$. Fix $d=\lfloor h/3\rfloor$, $p=h-d$, $M=2^{d+1}$, and write $z=v+2^p w$. After $p$ more steps the input for $f_d$ is
$$
         y+3^{A+q}w,\quad y=T^p(3^A v+b),\quad q=Q_p(3^A v+b).
$$
For $v$ uniform in $[0,2^p)$ the first $p$ departures are fair independent bits since $3^A$ is odd. Discard $q<0.45p$ and the event $y-3^q(3^A v+b)/2^p>h^{10}$ at total cost $o(1)$ as in [Applications §2](APPLICATIONS.md). Neither $v$ nor $w$ is conditioned on the ternary mask here.

For each fixed remaining $q$ and target residue $y_0\bmod M$, the candidate $v$ satisfy
$$
              3^{A+q} v /2^{p+d+1}\bmod 1\quad
            \text{in a fixed arc of length } h^{10}/M.              \tag{7}
$$
We show this allows at most $O(h^{12}2^p/M)$ choices. Write $\sigma=3^{A+q}/2^{p+d+1}$. For $1\le l\le M$,
$$
                     \|l\sigma\|\ge 2^{-p+h/40}                     \tag{8}
$$
for all large $h$ depending on $c$. Otherwise let $U=l3^{A+q}$ and $V$ the nearest integer multiple of $2^{p+d+1}$. Then $|U-V|<2^{d+1+h/40}$, while $U\ge3^{.45p}$ is exponentially larger, and $U\ne V$ by the two-order of $l$. Apply the [$p$-adic Subspace Theorem, Theorem 11.1.2](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2) with forms $U,U-V$ at infinity, $U,V$ at two and three as in [Cut](../space/CUT.md). The product is bounded by
$$
                  l |U-V|2^{-p-d-1}\le2^{d+1-p+h/40}.
$$
This is exponentially small in $h$ at height $2^{O_c(h)}$, hence the pairs lie on finitely many rational lines. But $V/U\to1$ with $V\ne U$. This proves (8) ineffectively.

Take $J=\lfloor M/h^{12}\rfloor$. For all nonzero $|l|<J$ the normalized exponential sums over $v$ are at most $1/(2^{p+1}\|l\sigma\|)$. By (8) the positive multiples through $J$ are spaced from one another and from zero by $2^{-p+h/40}$ modulo one. Summing in order of distance to zero thus costs $O(2^{-h/40}\log J)=o(1)$. The Fejér kernel $J^{-1}|\sum_{l=0}^{J-1} e(l t)|^2$ centered on the arc of (7) has mean at most $1+o(1)$ over these $v$ and is at least a constant times $J$ throughout the arc. This proves the row bound.

We can now use [Applications §§1–2](APPLICATIONS.md) on the independent rectangle of $v,w$. For each $q$ the odd multiplier on the high word still permutes frequencies, and the row bound costs only a polynomial factor. For the ternary selector expand into the fixed $m$ characters as in §2. Each $e(a z/m)=e(a v/m)e(a2^p w/m)$ factors across the cut, so it preserves the trace norm bound on the predictor by unitary diagonal multiplication. The heavy-list and discarded-row errors are unchanged. Consequently the signed average on this rectangle including the selector is $o_K(1)$ uniformly in $x$ for communication at most $O(h^{1/2-\delta})$, taking the exponent in Applications with $\delta/2$. Permitting both parties to know $x$ only strengthens the protocol. Applying (2) and (4) as in §4 completes the proof.

**Scope.** The proof uses a growing supply of high digits after time $r$, a uniform distribution conditional on (1), and the specified target at $n$. It does not apply to the parity of a fixed launch given the entire launch, nor to the mean hitting time or ultimate fate. The strongest arithmetic steps awaiting review are the mass estimates in [Fixed reserve](../growth/FIXED_RESERVE.md), shifted tie estimate in [Flips](../landing/FLIPS.md) and the spectral regions in [Phase](PHASE.md).

## 6. Small replay

[check_ancestors.py](check_ancestors.py) follows every launch below the finite cutoffs through its first repeat. It also computes the restricted early clock test by keeping actual arrivals and independently via the ternary endpoint congruences of every eligible parity word. For $n=14$, $r=6$ it finds 1,024 strict growth starts in the exact top octave, of which 449 pass the unrestricted ancestor test and 214 of those have odd endpoint at step 14. The $K=3$ approximation has 427 members with 45 false positives and 67 false negatives. Thus at these small parameters the approximation is imperfect in both directions. The finite test checks residue dependence, injectivity after truncation, and the stated integer counts. It gives no rate for (4) or any asymptotic lower bound.
