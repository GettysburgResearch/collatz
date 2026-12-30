# Smaller visitors at the full bit horizon

**Proposed extension conditional on [PR 255, Early §1][early].** This gives a uniform deadline for *all* least ancestors along a growing orbit and a limiting law for their early tests. It uses the digit estimate stated in that draft. The proof of the floor estimate uses a stopped version of the mismatch argument in [PR 255, Entry §§2–3][entry]. It does not assume its unlimited-ancestor conclusions, or the stronger linear-digit estimate of PR 248. The count at one moving endpoint in [PR 255, Count][count] has a different objective.

## 1. Results

Write $T=T_\sigma$ for the shortcut with odd rule $(3x+\sigma)/2$, $\sigma=+1$ or $-1$. Put $X=2^n$, $p=\log_3 2$, $h=H_2(p)$ in bits and
$$
       G_n=\{1\le x<X:T^i x>x\ (1\le i\le n)\}.
$$
All probabilities of launches below are uniform in $G_n$. The native word of $x$ is its string of departure parities. Let $r_i$ be the number of odds in its first $i$ letters.

At each $0\le i\le n$, record the set $\mathcal I_i(x)$ of **all** incoming parity words from starts $0<s<x$ to $T^i x$. The incoming trajectory need not stay above its own launch. Arbitrarily late and repeated visits are included. An empty set means $x$ is still least.

**Uniform deadline and lower bound.** For every fixed $A>0$ and $L\ge0$ there is a $C$ such that, except with probability $O_{A,L}(n^{-A})$, simultaneously for
$$
 0\le i\le n,\qquad 1\le s\le n^L X,\qquad t\ge0,\qquad T^t s=T^i x,
$$
we have
$$
 s\ge Xn^{-C},\qquad t\le i+C\log_2 n,\qquad
 |r'_t-r_i-p(t-i)|\le C\log_2 n,                                \tag{1}
$$
where $r'_t$ is the odd count along the incoming path. In fact the same lower bound holds for every intermediate state. Thus even the **least** ancestor of $T^n x$ is typically within a polynomial factor of the entire input scale $X$.

All of these arrivals can be listed together in polynomial time on the input bits, with this failure bound. This includes all the sets $\mathcal I_i$ and all least ancestors. There is no certification that a particular input avoids the exceptional set.

**Early tests.** Fix $C>0$ and $0<a<b<1$. The joint law of all of the following observations changes in total variation by $O_{A,C,a,b}(n^{-A})$ for every fixed $A$ under the replacement described below.

* Keep the native parity word outside $[n^a,n^b]$ and the total odd count.
* Keep up to $C\log_2 n$ high input bits and up to $C\log_2 n$ native bits immediately after date $n$.
* Keep every $\mathcal I_i$ for $0\le i\le C\log_2 n$.

In the replacement, sample the same growth launch and a single independent Haar-uniform $V\in\mathbb Z_3$. Use $V$ in place of $x$ **only** in the ternary eligibility tests of the last item. For a prefix with count $r_i$, write its forward formula as
$$
 T^i x=g_i(x+\sigma R_i),\qquad
 g_i=3^{r_i}2^{-i},\qquad
 R_i=\sum_{0\le j<i,\ e_j=1}(3g_j)^{-1}
$$
where $e_j$ is its departure bit. At the formal target $g_i(V+\sigma R_i)$ keep all legal inverse words satisfying
$$
        g'>g_i\quad\text{or}\quad
        (g'=g_i\ \text{and}\ \sigma R'>\sigma R_i).               \tag{2}
$$
Here $g',R'$ are the corresponding incoming parameters. Legality is the ternary class of [Roots §1](Roots.md) with sign $\sigma$.

In particular at the full bit horizon,
$$
               \Pr_{G_n}(H>0)=D+O_A(n^{-A}),                      \tag{3}
$$
where $0.53033439<D<0.53274467$ as in Roots. The root indicator is asymptotically independent, to this accuracy, of all the retained native labels above. This does not extend to $H>n$, the endpoint test of PR 255. A second consequence is that the two positive bounds of [TiesLate](TiesLate.md) still hold among growth launches in the corresponding fixed binary classes, with limiting probabilities exactly the same $P_1,P_2$. Thus even in this rare population the clock-34 ties genuinely select winners. These statements concern population frequencies and leave prescribed individual starts unresolved.

## 2. Input and elementary estimates

Use the following case of [Early §1][early]. Choose any fixed $0<\alpha<\beta<1$. Sample the $n$ letters independently with odd probability $p$, identifying the unique launch in $[0,X)$. Write $Z$ for the data keeping everything except the orientations of mixed adjacent pairs at even starting positions in $[n^\alpha,n^\beta]$, retaining the pair sums. For $k,l,K=O(\log n)$,
$$
       \left(\lfloor 2^k x/X\rfloor,\ T^n x\bmod2^l,\ x\bmod3^K\right)
$$
can be replaced by independent uniform labels independent of $Z$ with joint total variation error $O_D(n^{-D})$ for every fixed $D$. This follows from its equation (1) with the event unrestricted, summing the maximum error times the number of cells. The signed case follows by reflecting the binary representative $x_+$ to $x_-=X-x_+$, since $T_-^n x_-=3^{r_n}-T_+^n x_+$. The total $r_n$ is visible in $Z$. The leading cell is reflected except at exact boundaries, where there are only polynomially many words, each of exponentially small probability. The zero representative is negligible as well.

For $x>n$ in $G_n$, $g_j\ge\exp(-n/(3x))>1/3$ for $j\le n$. Indeed each physical odd multiplier adds at most the factor $1+1/(3x)$ to the formal one. Thus $r_n\ge pn-1$ and $R_i\le n$. On $r_n\ge pn-1$, converting tilted probabilities to unweighted word counts costs at most $O(2^{hn})$, with the conversion factor depending only on $r_n$. We may ignore all $x\le2^{0.8n}$ throughout at exponential relative accuracy. In fact
$$
                       |G_n|\gg 2^{hn} n^{-3/2}.
$$
Take a fixed positive initial word, such as a single odd step, followed by any word with strictly positive log gains on all prefixes. Such suffixes of length $m$ number $\gg 2^{hm}(m+1)^{-3/2}$ by rotation, as in Roots §8. All prefix gains of the combined word exceed one by a fixed margin, giving physical growth at large inputs for both signs. The same argument applies with either fixed positive prefix in the tie table.

For any $C_0,D>0$, take $b_0=\lceil c_0\log_2 n\rceil$ with $c_0$ sufficiently large. Then
$$
  \#\{x<X:T^{n+b_0}x>X n^{-C_0}\}
                    \ll_{C_0,D} 2^{hn}n^{-D}.                         \tag{4}
$$
Indeed the absolute affine offset is bounded by $(3/2)^{n+b_0}$, so $r_{n+b_0}\ge p(n+b_0)-C_0\log_3 n-O(1)$. This requires $r_n\ge pn-O(\log n)$ even without any initial growth condition. On that larger range the tilted conversion costs $2^{hn}n^{O(1)}$, still admissible since the digit estimate allows arbitrary polynomial savings after $c_0$ is fixed. Use the digit input for $l=b_0$ to replace the next $b_0$ bits by uniform fair letters, with arbitrarily small polynomial error as above. Binary lifting makes these letters uniform given the uniform terminal residue. The resulting count is at most
$$
 2^{-b_0}\sum_{r\ge p(n+b_0)-C_0\log_3 n-O(1)}
                \binom{n+b_0}r
       \le 2^{hn}2^{-(1-h)b_0}n^{O_{C_0}(1)}.
$$
This proves (4). The set
$$
 \mathcal S=\{1\le s<X:T^j s\ge s\ (1\le j\le n+b_0)\}
$$
has the same upper bound. For $s>n+b_0$ use the physical multiplier argument at both dates, getting the same count tests with constant slack.

## 3. A floor for every ancestor of the final site

Throughout, 'negligible' means an absolute count $O_D(2^{hn} n^{-D})$ for a prescribed arbitrarily large $D$. Auxiliary estimates may use larger savings.

### 3.1 Sparse sets of launches

There is a $J$ so large that $x<X n^{-J}$ is negligible on $G_n$. Use the leading-cell part of the digit estimate with $\lceil J\log_2 n\rceil$ bits and the tilted conversion on $r_n\ge pn-1$.

Let $\mathcal U$ denote the complete orbit union of a set $\mathcal S_0$ of launches. If $|\mathcal S_0|\ll 2^{hn} n^{-D-10}$, then even the presence of **any** site $q_i=T^i x$ in $\mathcal U$ is negligible. Indeed use (4) with a sufficiently large $C_0$, discarding the exceptions there. Apply $T^{n+b_0-i}$ to all possible $q_i$ at a fixed date. Their images lie in $\mathcal U\cap[1,X n^{-C_0}]$. The image of a finite subset of $\mathcal U$ loses at most $(n+b_0)|\mathcal S_0|$ points under these steps. By Roots §1, the original number of possible $q_i$ is therefore
$$
 \ll (Xn^{-C_0})^h + (n+b_0+n^2)|\mathcal S_0|.
$$
Each $q_i$ has at most $O(n^2)$ native growth launches at that date. For fixed $r_i$, use $x=q_i/g_i-\sigma R_i$ and $0\le R_i\le n$. Sum over $i$. The orbit bound of Roots §1 also applies to the minus rule since the absolute offset bound is the same.

### 3.2 Bounding the earliest arrival of the minimum

Let $m$ be the least ancestor of $q_n$ and $t$ its first arrival. We have $m\le x$ and all states on that path are at least $m$. Using §3.1 with $\mathcal S_0=[1,n^2]\cap\mathbb N$ and then with the set $\mathcal S$ from §2 gives, off negligible exceptions,
$$
       m>n^2,\qquad t\le n+b_0.
$$
Use (4) with saving $D+10$ or larger in defining $\mathcal S$. Write $j=t-n$ and $e=r'_t-r_n$. Since $m>n^2$, the same physical multiplier argument gives $R'_t\le 2n$ for large $n$.

We claim $e\le B_1$ for some $B_1=O_D(\log n)$ off negligible exceptions. Only $e>0$ matters. Each incoming word has $O(1)$ possible launch values, since
$$
       m\le (X+n)2^j3^{-e}+2n=O(2^t)
$$
and $t\ge pn-1$. At fixed $t,e$ the number of possible words is at most
$$
 \sum_{r\ge pn-1+e}\binom{n+j}r
 \ll 2^{hn}(1-p)^{-j}\theta^e,\qquad \theta=(1-p)/p<1 .
$$
This follows by pricing words at the tilted probability. The factor $(1-p)^{-j}$ is polynomial since $j\le b_0$. Each launch at fixed $t$ determines $q_n$, costing only $O(n^2)$ choices of $x$. This proves the claim by summing.

### 3.3 A large gain ratio forces a rare alignment

Suppose $m<Xn^{-C_1}$. Then for large $n$
$$
       \frac{g'_t}{g_n}=\frac{x+\sigma R_n}{m+\sigma R'_t}
                                \ge n^{C_1-J}/4 .                 \tag{5}
$$
We may choose $C_1$ arbitrarily large after fixing $J$ and $B_1$. If $t>n$ the ratio is at most $3^{B_1}$, so take $t\le n$. Write $d=n-t$ and $h_d=r_d-pd\ge-1$. Align the last $t$ target steps with the whole incoming word. At the beginning of this alignment,
$$
 U=T^d x=3^g m+c,\qquad g=r'_t-(r_n-r_d),\qquad
 c=\sigma(3^g R'_t-R_{\rm suffix}).
$$
Here $R_{\rm suffix}=3^{h_d}(R_n-R_d)$. The identity
$$
 g-h_d=\log_3(g'_t/g_n)
$$
shows $g\ge(C_1-J)\log_3 n-O(1)$, in particular $g>0$. Thus $c$ is an integer with $|c|\ll n3^g$. The first $d$ native letters determine $U$ modulo $3^{r_d}$, so for fixed $g$ they prescribe $c$ modulo $3^{\min(g,r_d)}$. There are $O(n3^{B_1})$ candidates, since $g-r_d=e\le B_1$.

Consider one such candidate before reading the fresh native suffix. Maintain a relation $U=3^k V+c$ starting with $k=g$, $V=m$. Given native bit $a$ the incoming bit $f$ is determined by parity, $f\equiv a-c\bmod2$. Update
$$
       k'=k+a-f,\qquad
       c'=(3^a c+\sigma a-\sigma 3^{k'}f)/2 .
$$
Up to the first hit of zero exponent this recursion stays integral. It is forced by the two actual steps. On a match the exponent holds. On a mismatch, determined before the fresh bit by odd $c$, the exponent goes up with probability $p$ and down with probability $1-p$ under the tilted law. Hence $\theta^k$ stopped at zero is a martingale. The probability of hitting zero by the end is at most $\theta^g$. Any actual aligned word with these counts must hit zero, since the final exponent equals zero.

Union-bound over $d,g$ and the lists of translations for each prefix. The cost is at most
$$
       O(n^3 3^{B_1})\,\theta^{(C_1-J)\log_3 n-O(1)}
$$
under the tilted law. With $C_1$ large enough this gives a negligible count after conversion. No independent launch trits were assumed in this alignment. This proves $m\ge Xn^{-C_1}$.

## 4. From one minimum to every incoming history

Every state on any incoming path to any $q_i$ reaches $q_n$. The preceding lower bound therefore applies to the **entire** path, even if it descends far below its own launch. Take $n'=n+\lceil L\log_2 n\rceil+1$ and use (4) at scale $2^{n'}$ with threshold exponent $C_1+L+2$. For $B=n'+\lceil c\log_2 n'\rceil-n$ with sufficiently large $c$, this makes
$$
             \mathcal S_0=\{1\le s\le n^L X:
                            T^{n+B}s\ge Xn^{-C_1}\}
$$
small enough for §3.1. The polynomial scale change is absorbed by increasing the saving. A visit to $q_i$ at $t>i+B$ would, after appending the native suffix, supply a path of length greater than $n+B$ from $s$ to $q_n$. Thus $s\in\mathcal S_0$ and §3.1 excludes the visit. In particular an early cyclic site, which would allow repeated visits, is also excluded.

For $t\le i+B$ the product of physical correction factors along any such path is between $1/2$ and $2$ for large $n$ by the proved lower bound. Thus $g'_t/g_i$ is comparable to $x/s$, giving the last bound of (1). For each $i,t,r'_t$, enumerate all integer launches in
$$
       |s-2^t 3^{-r'_t}q_i|\le 2(n+B)n^{C_1+L}.
$$
Indeed every prefix gain along the path is at least $\frac12 n^{-C_1-L}$, by the same physical comparison. The displayed radius bounds $R'_t$. Replay each candidate, testing its length, count, endpoint and launch range. There are polynomially many candidates and each replay uses $O(n)$-bit integers. The procedure finds every arrival outside the exceptional set.

## 5. Preserving the physical growth test under the digit estimate

The following detail avoids having to replace physical growth by multiplier positivity using a lower bound on a linear form in logarithms. We show that the launch trits can be made independent of $G_n$ and the retained labels to arbitrary polynomial accuracy in relative counts.

Write $S_j=r_j-pj$. Fix a large height parameter $M$. Choose any fixed number $R$ of disjoint bands $[n^{\alpha_u},n^{\beta_u}]$ with
$$
       a<\alpha_1<\beta_1<\alpha_2<\cdots<\beta_R<b .
$$
Take the first band in which $S_j>M\log_3 n+2$ at every paired starting position. The choice is measurable from $Z$ for each of these bands, as all pair-boundary counts are visible. Except on a set of arbitrarily small polynomial size, every growth word with large launch has such a band.

Here is the estimate for this last assertion under the independent tilted law. Growth requires $S_j\ge-1$ throughout. In any failed band stop at the first low paired position. Conditional on its past, staying above $-1$ for the next $m=\lceil n^{\beta_u}\rceil$ letters costs $O_M((\log n)m^{-1/3})$. To see this, stop the centered walk at exit from $[-1,m^{1/3}]$ or time $m$. The martingale for the walk bounds the probability of upper exit by $O_M((\log n)m^{-1/3})$, using the bounded overshoot. The square martingale with variance $p(1-p)$ bounds the probability of no exit by $O(m^{-1/3})$. These tests end before the next band. Iterating the conditional bounds gives at most $(O_M((\log n)n^{-a/3}))^R$ for total failure with the required lower barrier. Choose $R$ sufficiently large and convert by the visible total count.

On the selected band every orientation keeps $g_j\ge n^M$ across its paired portion. Outside the paired portion all $g_j$ are visible. Enforce $S_j\ge-1$ everywhere, a visible test. Then every offset $R_j$ is at most $n$, and changing orientations inside the band changes any later $R_j$ by $O(n^{1-M})$. Growth in the band itself is automatic for $x>2^{0.8n}$. For other $j$ the growth comparison is
$$
                (g_j-1)x>-\sigma g_jR_j .
$$
For $\sigma=+1$ these are automatic or upper bounds on $x$, and for $\sigma=-1$ they reject or give lower bounds. Every threshold changes by $O(X n^{1-M})$ since $g_j/|g_j-1|\le 2^j+1$. Use one representative set of orientations and the first $k$ high bits of $x$ to decide the combined threshold. The ambiguous interval in $x/X$ has length $O(n^{1-M}+2^{-k})$. Given $Z$, the leading-cell part of the digit estimate bounds the total error by this amount plus an arbitrarily small polynomial error after averaging. Small launches can be discarded by their raw count. Taking $M$ and then $k/\log_2 n$ large enough gives the required accuracy. If more high bits were requested originally, use the larger precision.

The resulting surrogate growth event is determined by $Z$ and the leading cell on each selected band. All retained labels are determined by these data and the terminal residue. Apply the digit estimate once per band, convert to counts and then restore the actual growth event in both laws. This permits the independent replacement of $x\bmod3^K$ jointly with the retained data for any $K=O(\log n)$, with error $O_D(2^{hn}n^{-D})$ for each prescribed $D$.

## 6. The early records

Use (1) to truncate incoming times at $i+B$ with $B=O(\log n)$ for $i\le C\log_2 n$. The cutoff may be increased by another fixed multiple of $\log n$. At large inputs $x>2^{0.8n}$ every integral inverse at these dates gives a positive source of size at least $2^{0.8n}/n^{O(1)}$. All gains and their nonzero differences have size between inverse-polynomial and polynomial bounds. The offsets are polynomially bounded. Thus the smaller-source comparison is precisely (2). All ternary tests use only $K=O(\log n)$ trits. The previous section applies jointly, including all ties.

To remove the cutoff in the independent model, on large growth launches the early native prefix gains are above one at all nonempty dates, by the polynomial separation just noted. Thus in (2) it suffices to consider incoming gains above one. For any fixed native prefix the ternary target is uniform on one class modulo $3^{r_i}$. The expected number of legal words at length $t$ with gain at least one is at most
$$
             3^{r_i}\sum_{r\ge pt}\binom tr3^{-r}
                    \ll 3^{r_i}2^{-(1-h)t}.
$$
Here $3^{r_i}$ is polynomial. A large enough logarithmic cutoff makes the total remaining error negligible even after summing all the initial dates. Divide by the growth count lower bound. This proves the second statement.

At date zero the absence of a legal word of gain above one is exactly the root event in the limiting table. This proves (3) by Roots §§3 and 7. At date 34 on either specified positive prefix the independent model is exactly the tie-cylinder computation. The restriction to that prefix still has the growth count lower bound proved in §2.

[early]: https://github.com/GettysburgResearch/collatz/blob/a3037ee6e0c3def931750c3c48f15d6b049638d4/research/ancestor-jumps-20261222/EARLY.md
[count]: https://github.com/GettysburgResearch/collatz/blob/a3037ee6e0c3def931750c3c48f15d6b049638d4/research/ancestor-jumps-20261222/COUNT.md

[entry]: https://github.com/GettysburgResearch/collatz/blob/a3037ee6e0c3def931750c3c48f15d6b049638d4/research/ancestor-jumps-20261222/ENTRY.md

