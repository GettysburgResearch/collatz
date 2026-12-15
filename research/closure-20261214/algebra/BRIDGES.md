# Inverse bridges with exact totals and prescribed source residues

**Proposed written theorem, with external analytic inputs.** The inverse walk of [LADDER](LADDER.md) admits an approximation of the **entire finite path** while holding the individual target fixed, prescribing the exact odd count and prescribing the source in an odd-modulus progression. This includes a prescribed odd source in a ternary unit class. The strictness condition below is essential to the argument.

Use $T(2x)=x,\ T(2x+1)=3x+2$. Read inverse shortcut bits from a fixed positive integer z prime to three, and write $Q_t$ for the number of inverse odd bits up to t. The surplus path is $R_t=2Q_t-t$. A history is strict if $22t-35Q_t>0$ at every positive prefix. For $N,q$, odd modulus m and $b\bmod m$, let $\mathcal W$ consist of all legal strict histories from z satisfying
$$
       |w|=N,\qquad Q_N=q,\qquad z_w\equiv b\bmod m.
$$
Here $z_w$ is the origin in the usual forward direction. A uniform q-bridge W is the surplus path of a uniformly random binary word with q ones in N positions.

Fix $A,B,\epsilon>0$. There are $\delta,C>0$ so that, uniformly for large N,
$$
            |2q-N|\le A\sqrt{N\log N},\qquad m\le e^{\delta N},
$$
the following statements hold. The positive bounded function $\Lambda$ on units is the same as in LADDER.

1. The number of histories is
$$
          |\mathcal W|=
           \frac{\binom Nq}{3^q m}\left(\Lambda(z)+
                        O(N^{-1/2+\epsilon})\right).                  \tag{1}
$$
2. A uniform history in $\mathcal W$ can be coupled to a uniform q-bridge with
$$
    \Pr\!\left\{\max_{0\le t\le N}|R_t-W_t|>
               C\big(N^\epsilon+\sqrt{(\log m)\log N}\big)\right\}
                          \le N^{-B}.                                \tag{2}
$$
3. With the further condition that $z_w$ be odd, replace the binomial coefficient in (1) by $\binom{N-1}{q-1}$. The same (2) holds. For $m=3^k$, conclusions 1–2 also hold at any trit unit z, using trit inversion and congruence. In the trit version of conclusion 3 require the final inverse bit to be one.

For instance a set of fair bridges of probability at least $N^{-D}$ supplies genuine inverse histories with the specified arithmetic and within the error in (2) of the set, by taking $B>D$. In terms of a growing modulus with $\log m=o(N/\log N)$ the error can be made $o(\sqrt N)$ uniformly at that scale.

The analytic inputs are [LADDER, §§2–4](LADDER.md) with the references there, and [PR 225, local progression laws (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md) for individual progression conditioning. The endpoint estimate relates to [Weaver and Wren, paper 48, §9](https://rstation.ai/problems/collatz/papers/48/v1) on modular routing with a prescribed total. The focus here is retaining the bridge shape as well.

## 1. Coupling after conditioning on the total

It suffices to consider $0<\epsilon<1/4$. Under the strict probability law $P_z^+$ of LADDER, fix $s=\lceil N^{\epsilon/2}\rceil$. For $s\le t\le N$ consider a hybrid law $L_t$ on N bits which has the true strict marginal through t and independent fair bits thereafter. At the first comparison time s the event $E=\{Q_N=q\}$ has probability
$$
      L_s(E)=2^{-N}\binom Nq\big(1+O(N^{-1/2+\epsilon})\big).
$$
Indeed conditional on any first s bits of weight d, the ratio to the fair probability is
$$
          2^s (q)_d (N-q)_{s-d}/(N)_s
$$
with falling factorials. Each of the s factors is $1+O_A(\sqrt{\log N/N}+s/N)$. The fair probability is at least $N^{-C_A}$ by Stirling's formula. The initial hybrid **conditional on E** can be coupled to the fair q-bridge within $4s$ at every date. Choose the prefixes according to their conditioned laws, then use the same random ordering on the remaining positions and assign the requisite numbers of ones to the initial segments of this ordering. The suffix counts differ by at most s on every prefix.

For every $s\le t<N$, apply LADDER (9) with lag s. The joint observations
$$
        (\text{first }t-s\text{ bits},\ Q_t,\,
                        \text{bits }t+1,\ldots,N)
$$
under $L_t,L_{t+1}$ have total variation distance $O_D(N^{-D})$ for every D. This is the conditional-bias argument in LADDER §5, with the independent future appended. These observations determine E. Thus all $L_t(E)$ have the same estimate as $L_s(E)$ by summation. After conditioning on E the distances are still $O_D(N^{-D})$ by taking a larger power first.

Join maximal couplings of these observations, completing unobserved bits by the appropriate conditional laws. Outside a set of probability $O_D(N^{-D})$ all links succeed. At any date j, links with $t\le j$ preserve the total through j. All subsequent links preserve its prefix through $\max(0,j-s)$ and hence change the total through j by at most $2s$ **combined**. This couples $P_z^+$ conditioned on E to the fair bridge within $6s$ outside the same exceptional probability. It also proves
$$
      P_z^+(E)=2^{-N}\binom Nq\big(1+O(N^{-1/2+\epsilon})\big).          \tag{3}
$$

## 2. Conditioning the terminal residue

Let $M_N^z$ be the strict raw measure of LADDER giving a word of weight j the mass $3^j/2^N$. Let $s\le r\le N$ and let g, bounded by one, test only the first $N-r$ bits and the present count $Q_N$. We use g vanishing outside E. For each $D>0$ there is $c_D>0$ such that if $\log m\le c_D r$, then
$$
  \left|\int g(w)m{\bf1}_{z_w\equiv b\bmod m}\,dM_N^z
                    -\Lambda(z)\mathbb E_z^+g\right|
                                  \ll_D N^{-D}.                       \tag{4}
$$
Constants may depend on $A,\epsilon$ throughout.

First, without the multiplier $m{\bf1}_{z_w\equiv b\bmod m}$, this follows from (6), (7), (10) of LADDER. Indeed replace the terminal density $H_{D_N}$ by the bounded truncation L of its §4, paying (10). Then subtract the Haar mean of L by (7), using its finite-trit approximation as there. The mean is $1+O_J(r^{-J})$ for the chosen truncation, so all errors are sufficiently small on taking J large enough in terms of D and $\epsilon$.

For the multiplier, keep $Q_N=q$ fixed and put $R=2^N/3^q$, which is exponentially large in N. The physical sources x are contained in an interval of length $O(R)$ by the bounded-intercept argument in LADDER. For small z intersect the enclosing interval with the positive half-line. Its position is irrelevant. Each history has weight $1/R$ and each positive x gives at most one history. With $F_l(x)$ the forward odd count, the required indicator of strict membership and g are determined by
$$
                         (F_l(x),T^l x),\qquad l=\lfloor r/100\rfloor .
$$
Indeed $D_N=22N-35q>3N$ for large N, so no prefix of the first l forward bits can have score $D_N$ or larger. All remaining forward bits are determined, and $l\le r$.

Partition the enclosing interval into pieces of length $2^l$ plus a shorter end piece. On each full piece use PR 225 (1) at modulus m. Its lower time cutoff is $\lfloor l/4\rfloor$, and $\log m\le c_D r$ meets the small-power modulus condition by reducing $c_D$. It compares the average of the test over the prescribed class to the unrestricted average up to $O_J(l^{-J})$. The normalization of the class differs from the weight m by a relative $O(m2^{-l})$. On the last piece bound the weighted and unweighted sums directly by $O(2^l+m)$. Since $2^l/R$ is exponentially small and $r\ge s$, division by R proves (4) after choosing J sufficiently large. This argument handles the *individual* class normalization, which could be exponentially large.

Choose D sufficiently large compared with $B+C_A$, and put
$$
                       r=\max(s,\lceil c_D^{-1}\log m\rceil).
$$
Take $\delta$ small enough that $r\le N/10$ and $m2^r\le R$ for all large N. Applying (4) to the indicator of E and using (3) proves (1), since each word of the cell has the same mass $1/R$. By the same comparison for arbitrary g on E, the prefixes through $N-r$ under the uniform law of $\mathcal W$ and the strict probability law conditional on E can be coupled to agree except with probability $o(N^{-B})$.

## 3. Restoring the last r bits

Control of the terminal part uses the original parity dictionary. For each r-bit pattern of forward parities there is a single residue modulo $2^r$. Since m is odd the prescribed class and this pattern select at most $O(R/(m2^r)+1)$ starts in the enclosing interval. Thus, for any event on the first r **forward** parities, its fraction under the uniform law of $\mathcal W$ is at most
$$
                  O\!\left(N^{C_A}\right)
                      \times\Pr\{\text{event under fair bits}\}.
$$
Indeed use the just-proved (1), $m2^r\le R$ and $2^{-N}\binom Nq\ge N^{-C_A}$. The fair bridge also obeys this comparison by conditioning. The maximal absolute displacement measured backwards from date N through the last r signs is at most $C'\sqrt{r\log N}$ under both laws except on sets of probability $o(N^{-B})$. This follows by a binomial tail bound and a union bound over the r partial sums, choosing $C'$ large.

Glue the prefix coupling of §2 to the conditioned coupling of §1. Through $N-r$ the discrepancy is at most $6s$ except on the stated small sets. Both endpoints have total $2q-N$, so throughout the remaining segment the discrepancy is at most $2C'\sqrt{r\log N}$ except on the two terminal tail events. This proves (2) after enlarging C.

For an odd source, prescribe the last inverse bit to be one. If its output is to be $b\bmod m$, the preceding inverse state must satisfy the single class
$$
                           2x\equiv 3b+1\pmod{3m}.
$$
This ensures legality and is equivalent to the desired constraint. The last score is strictly positive by the given q range. Apply (1) and (2) at $(N-1,q-1,3m)$ with this class, increasing A and reducing $\delta$ if necessary. The last bit appended to a fair bridge on the shorter interval gives a fair bridge conditioned to end with one. A uniform rearrangement of that last bit by swapping it with a uniformly chosen position gives an ordinary q-bridge, with path error at most two. Finally for $m=3^k$ all conditions use at most $N+k$ trits. Take an ordinary positive representative of any trit unit z and use the rapid cylinder oscillation bound on $\Lambda$ in LADDER. This proves all assertions.

## Limitations

The clock range is central and the inverse score is strict. A cheap inverse history connecting minima from [BUFFER](BUFFER.md) can be far from both hypotheses. The estimate does not give a forward bridge law conditioned on one prescribed ordinary source.

## Replay

[bridges.py](bridges.py) checks finite strict origins, the odd-source condition, the bridge swap and the joint source-class and parity identity through eleven bits. The analytic estimates are separate.
