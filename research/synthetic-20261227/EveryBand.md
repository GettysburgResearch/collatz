# Every binary window on the same odd dates

**Proposed improvement to [PR 259, MOVING §2][moving].** For a band one sixth of the bit length, the proposed lower bound rises from about **7.73% to 69.24%** of odd departures. It stays above $1/\log_2 3\approx63.09\%$ for every fixed positive band fraction. The proof combines the moving-correction rank bound with the prior sparse-word implication [LOW §3][low]. The latter is a proposed result in the project, used here as an input. The arithmetic count itself does not depend on that sparse-word input.

There is also a version with a growing occurrence count that bypasses the proposed triangle argument in [ROWS §§4–7][rows]. The second proof below gives the same percentages with at least $\lfloor\sqrt{\log\log h_t}\rfloor$ copies at high dates. It uses the stationary circle lemma of [WORDS §§1–2][words] and the classical quantitative $S$-unit equation theorem.

[SparseRows](SparseRows.md) strengthens the alternative proof to $\lfloor h_t^{1/10}\rfloor$ copies by an elementary argument that also bypasses the S-unit estimate.

## Statement

Use the shortcut map $T(x)=(3^e x+e)/2$ with $e=x\bmod2$. Take the first $N$ odd departures on any fixed escaping trajectory, or one lap with $N$ odd departures of a primitive positive cycle along a sequence with $N\to\infty$. Write $h_t=\log_2 x_t$ in shortcut time, $\gamma=\log_2 3$ and $d=1-1/\gamma$. Fix a finite list of nonempty binary words, $\epsilon>0$ and $0<r<1$.

On at least
$$
              \boxed{\displaystyle
                 \big(1-d(1-r)-o(1)\big)N}                       \tag{1}
$$
of these odd dates $t$, **every** interval of bit positions of length $r h_t$ within $[0,h_t]$ contains at least $h_t^{1-\epsilon}$ occurrences of **each** listed word. Positions are numbered from the right starting at zero. Read words in the ordinary order, counting overlaps and requiring each occurrence to be contained in the selected interval. The choice of interval can depend on the entire state and trajectory. Rounding either boundary by a bounded number of bits has no effect.

On the very same dates one may keep **both** nearby parity tests of [MOVING §1][moving]. For any prescribed nonnegative integral $R(h)=o(h)$, take all valid shortcut dates $j$ with $|j-t|\le R(h_t)$, allowing cyclic shifts on cycles. Their length-$\lceil r h_t\rceil$ strings of departure parities are pairwise distinct. None equals the parity prefix of a rational $c/D$ with $D>0$ odd and $\log_2\max(D,1+|c|)\le R(h_t)$, using its ordinary odd-denominator residue at 2.

| Fraction $r$ | PR 259 simultaneous lower bound | Proposed simultaneous lower bound |
| --- | ---: | ---: |
| $1/2$ | 81.55% | 81.55% |
| $1/3$ | 63.09% | 75.40% |
| $1/4$ | 44.64% | 72.32% |
| $1/5$ | 26.19% | 70.47% |
| $1/6$ | 7.73% | 69.24% |
| $1/10$ | 0% | 66.78% |

Entries are asymptotic lower bounds rounded for display. The earlier guarantee is $\max(0,1-d\sum_{j\ge1}(1-jr)_+)$. Equation (1) equals the fixed-band guarantee of PR 259 at upper endpoint $r$, now simultaneously for all positions of that width. It improves the displayed simultaneous estimate precisely for $0<r<1/2$. It gives no density conclusion about a distribution of random starting values.

## Proof

Fix $0<\eta<r/4$ and set $s=r-3\eta$. Use the following exceptional set $\mathcal E_s$ of odd dates. A date belongs to it if some integers $A\ge1,c$ give
$$
\begin{gathered}
     Z=A x_t-c\ne0,\qquad
     \log_2 A\le C(1+R(h_t))+\log_2(1+h_t),\\
     F=v_2(Z)\ge s h_t,\qquad
     \log_2(1+|c|)\le F-s h_t .
\end{gathered}                                                       \tag{2}
$$
Here $C$ is a sufficiently large fixed absolute constant for the parity tests below. The bound on $\log_2 A$ is $o(h_t)$ and accommodates every fixed positive integer at high dates.

By [Moving residues §6, (10)–(13)](moving_residues.md), with one track, $\alpha=s$, $\beta=a=0$ and at most one selected order per date,
$$
                         |\mathcal E_s|\le d(1-s)N+o(N).           \tag{3}
$$
The dependence of the correction allowance on the **actual** order $F$ is essential. Each possible sparse window will give a witness in this one set even when the positions differ from date to date.

Suppose a positive proportion of dates outside $\mathcal E_s$ fail the word condition along some subsequence. Use a finite grid of mesh less than $\eta/4$ on $[0,1]$. Inside every interval of relative width $r$ one can place a closed subinterval $[a_0,b_0]$ with endpoints strictly interior grid points, $0<a_0<b_0<1$, and $b_0-a_0>r-\eta$. One can keep a fixed positive margin to absorb rounding. By finiteness some one band and one word witness the failure on a positive proportion outside $\mathcal E_s$. Fix
$$
             a_0<\sigma<\theta<b_0,\qquad
                          \theta-\sigma>r-2\eta .
$$
Apply [LOW §3, equation (3)][low] to **this selected subset**. That input states that on a further positive proportion of the selected dates, a single fixed positive integer $D$ gives integers $c_t$ with
$$
             2^{\lfloor\theta h_t\rfloor}\mid D x_t-c_t,\qquad
                              |c_t|\le2^{\sigma h_t}.
$$
The difference is nonzero at high dates since $\sigma<1$. Taking $A=D$ yields
$$
       F-\log_2(1+|c_t|)
            \ge(\theta-\sigma)h_t-2\ge s h_t
$$
at all sufficiently high dates. This is (2), a contradiction. Thus the number of word failures outside $\mathcal E_s$ is $o(N)$. This use of the selected-subset implication avoids a union bound over grid bands. The proof uses the sparse-word implication, including its underlying change-count and circle arguments. It does not claim to reprove those arguments here.

For completeness consider the parity tests. Equal length-$L$ parity prefixes of odd-denominator rationals are equivalent to congruence modulo $2^L$, by the shortcut recurrence. If two dates $j<k$ in the radius have equal prefixes of length $L=\lceil r h_t\rceil$, write $\ell=k-j$ and $2^\ell x_k=3^q x_j+C_\ell$ for the affine branch. Then
$$
           2^{L+\ell}\mid (2^\ell-3^q)x_j-C_\ell .
$$
The coefficient is nonzero and both integers defining the linear form have log size $O(1+R(h_t))$. A matching short rational likewise gives a test of order at least $L$ at $j$. Transport either form to $t$ by the affine branch between $j$ and $t$. If $j\ge t$ multiply by $2^{j-t}$ and substitute for $2^{j-t}x_j$. If $j<t$ multiply by the appropriate power of 3 and substitute for $3^q x_j$. The resulting form still has order at least $L$, both coefficient and correction have log size $O(1+R(h_t))$, and the coefficient can be made positive. Its value cannot vanish at a high date because $x_t=2^{h_t}$. Thus it satisfies (2) there, since $r-s>0$. All these arguments also hold on a repeated cyclic lift of the path.

Every fixed low range contributes only $o(N)$ dates in the stated samples. Equation (3) bounds the union of all failures up to $o(N)$. Letting $\eta\downarrow0$ proves (1).

## A second proof with a slower growing count

Replace $h_t^{1-\epsilon}$ by $L(h_t)=\lfloor\sqrt{\log\log h_t}\rfloor$ at sufficiently high dates, taking natural logs here. We prove the required sparse-window implication directly, using the stationary part of PR 259 and no triangle estimates. Suppose a positive proportion of odd dates outside (2) have fewer than $L(h_t)$ copies of a fixed word $W$ in the same interior band $[a_0 h_t,b_0 h_t]$. Take $\sigma,\theta$ as in the proof above. Use indices $i$ on the odd clock, with states $X_i$ and heights $h_i$ in this proof.

**Obtaining few bit changes.** Apply the stationary closed-set lemma and cylinder selection in [WORDS §§1–2][words] to the indicator of these marks. Those two sections need just a positive density of marked rows. They give a fixed $D\ge1$ and a finite list $\Lambda$ of nonnegative pairs $(u,j)$ such that on a positive proportion of designated dates $i$, both $i$ and all $i+j$ used are marked. Also, for every $z\in\mathbb R/\mathbb Z$ with $\|Dz\|\ge1/4$, some $2^u3^jz$ for a listed pair is in the open interval of binary prefix $1W$ with a fixed positive margin from the boundary. Here $\|\cdot\|$ is distance to the nearest integer. This is the only project input about word sparsity used in this second proof.

We may restrict to designated dates for which every listed shift takes at most a fixed number of shortcut steps. The sum of these durations over the designated dates is $O_\Lambda(N)$ since the whole duration is $O(N)$ and the odd shifts are bounded. Choose the fixed cutoff large enough to retain positive density. Delete the last boundedly many odd dates if necessary.

Fix $a_0<a_1<\sigma<\theta<b_1<b_0$. A change of consecutive bits of $D X_i$ at positions $k-1,k$ with $a_1h_i\le k\le b_1h_i$ gives $\|D X_i/2^{k+1}\|\ge1/4$. Apply the circle test at $z=X_i/2^{k+1}$. If the selected $j$ takes $\ell$ shortcut steps, then $2^\ell X_{i+j}=3^j X_i+C$ with $C=O(1)$. Hence $X_{i+j}/2^{k+1-u-\ell}$ has prefix $1W$ after the radix point for large $h_i$, by the fixed margin. This occurrence lies inside the target band since $h_{i+j}=h_i+O(1)$. Distinct changes using the same pair give distinct occurrences. There are therefore $O_\Lambda(L(h_i)+1)$ changes in the enlarged interior band.

There must also be a change in the smaller band $[\sigma h_i,\theta h_i]$ up to bounded endpoint rounding. Otherwise all those bits of $D X_i$ agree. Rounding down for zeros or up for ones gives a nonzero multiple of $2^{\theta h_i+O(1)}$ within $2^{\sigma h_i+O(1)}$ of $D X_i$. This gives (2), contrary to designation.

**Extracting a short dense piece.** There is a shortcut interval of length at most $\sqrt H$ with $\gg\sqrt H$ designated odd dates, heights $H+O(\sqrt H)$ and $H\to\infty$. Indeed discard a fixed low prefix on an escape, then split consecutively into pieces of length $\lfloor\sqrt H\rfloor$ using each starting height $H$. The last partial piece has length $o(N)$ on an escape since heights are $O(N)$ there. For cycles repeat sufficiently many laps first, repeating the designation and using the actual cyclic orbit. The final partial piece is then negligible. Since the total duration is $O(N)$ per sample, some full piece has positive density. Taking the discarded prefix arbitrarily long ensures the claimed divergent scales on an escape, and cycle minima tend to infinity. Log height changes by at most one per shortcut step.

**Isolating powers of two.** For any two designated dates $i<i'$ in this piece, with odd gap $q=i'-i$ and shortcut gap $\ell$, write
$$
                 2^\ell D X_{i'}-3^q D X_i=D C_\ell ,
                 \qquad \log_2(1+C_\ell)=O(\sqrt H).
$$
Choose fixed $a_1<a_2<\sigma<\theta<b_2<b_1$. In binary, each $D X_i$ is a sum of at most $M=O_\Lambda(\sqrt{\log\log H}+1)$ signed powers $2^k$ of distinct exponents in $[a_2H,b_2H]$, plus a lower integer of magnitude $O(2^{a_2H})$ and a multiple of $2^{\lfloor b_2H\rfloor}$. Indeed the coefficient at $2^k$ can be taken as bit $k-1$ minus bit $k$ by telescoping. There is at least one such signed power with exponent between $\sigma H-O(\sqrt H)$ and $\theta H+O(\sqrt H)$.

Among the exponents from both rows choose a lower cut strictly between $a_2H$ and $\sigma H$ and an upper one strictly between $\theta H$ and $b_2H$, each at distance $\gg H/(M+1)$ from all exponents and endpoints. One can take midpoints of the largest gaps in fixed inner subintervals of the two margins. Use the original exponents before multiplication. The terms below the lower cut, including the branch constant, sum to zero in the displayed equation. In fact their sum is divisible by $2^{\lfloor\text{lower cut}\rfloor}$ thanks to the remaining terms, yet smaller in magnitude than this power. The gap dominates $O(\sqrt H+\log(M+1))$ from the multipliers and the number of terms. The same argument applies to all terms below the upper cut. Subtracting leaves an exact vanishing sum of at most $2M$ signed terms of the two types
$$
                         2^{k+\ell},\qquad 3^q 2^{k'} .
$$
Each side is nonempty by the inner changes. No nonempty subsum within either type vanishes because its exponents are distinct.

**Bounding the odd gaps.** Take a minimal vanishing subsum. Divide by the negative of one term. This gives a nondegenerate equation with $n\le2M-1$ variables summing to one in the group of signed $\{2,3\}$-units, of rank $2n$ in the product. Some variable has absolute $3$-adic order $q$ since both types occur. By [Evertse, Schlickewei and Schmidt, Theorem 1.1][ess], the number of possible ordered solutions is at most $\exp((6n)^{3n}(2n+1))$. The one-variable case is immediate. Thus the number of possible positive gaps $q$, even allowing all sizes $n$, is at most
$$
                \exp\!\big(\exp(O(M\log(2+M)))\big)=H^{o(1)} .
$$
Holding the earliest designated date fixed gives $\gg\sqrt H$ distinct gaps, a contradiction. This proves the second version of (1) with the same parity tests. It does not give the power-sized occurrence count of the first version.

## A consequence for the largest sparse interval

Let $G_t$ be the supremal relative length in $[0,1]$ of a band failing the word requirement, taking zero if none exists. The result implies a bound on the mean over the $N$ odd dates,
$$
      \limsup_{N\to\infty}\frac1N\sum_t G_t
            \le \int_0^1 d(1-r)\,dr
            =\frac{1-1/\gamma}{2}\approx 0.1845 .
$$
Indeed $G_t>r$ implies failure at width $r$ by taking a subinterval. Integrate the bounded tail fractions and use reverse Fatou. No rate uniform as $r$ decreases with $N$ is claimed. The estimates constrain a possible escape or large cycle and do not imply descent.

[moving]: https://github.com/GettysburgResearch/collatz/blob/3612ba2169901399f4942ca62806fb7be74e12f9/research/transfer-20261222/constraints/MOVING.md
[low]: https://github.com/GettysburgResearch/collatz/blob/3612ba2169901399f4942ca62806fb7be74e12f9/research/transfer-20261222/constraints/LOW.md
[words]: https://github.com/GettysburgResearch/collatz/blob/3612ba2169901399f4942ca62806fb7be74e12f9/research/transfer-20261222/constraints/WORDS.md
[rows]: https://github.com/GettysburgResearch/collatz/blob/3612ba2169901399f4942ca62806fb7be74e12f9/research/transfer-20261222/ROWS.md
[ess]: https://arxiv.org/pdf/math/0409604
