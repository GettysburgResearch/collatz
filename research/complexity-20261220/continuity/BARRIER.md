# A local law for the maximum over all future dates

**PROPOSED.** Use [Record](RECORD.md) for the positive shortcut $T(2v)=v,\ T(2v+1)=3v+2$, $S_t=t-2Q_t$ and $A=\sup_{t\ge0}S_t$. Take $X$ uniform on the integers in $[2^n,2^{n+1})$, $\gamma=\log_2 3,\ \mu=1-\gamma/2,\ k=\lfloor n/\mu\rfloor$. The inputs besides the finite record bound are the written [Phase §§1–3](../prediction/PHASE.md) and [Renewal §§1–3](../flip_audit/RENEWAL.md). The assertion about invariant labels also uses Renewal §§5–6. These inputs need review.

## 1. Laws on the positive integers

For every $\epsilon>0$, uniformly over integers $a\ge0$,
$$
 \boxed{\quad
   \Pr(A(X)=a)=\sqrt{\frac{2}{\pi k}}e^{-a^2/(2k)}
                      +O_\epsilon(n^{-1+\epsilon}).\quad}         \tag{1}
$$
In fact the total variation distance to $\lfloor\sqrt k\,|Z|\rfloor$ for standard normal Z is $O_\epsilon(n^{-1/2+\epsilon})$.

Write $\tau_\ell=\inf\{t:S_t=\ell\}$ with value infinity for a miss and let $S^*$ be a simple symmetric random walk starting at zero. For integers $1\le\ell\le n$, put
$$
                   d_\ell=\lfloor(n-\gamma\ell/2)/\mu\rfloor .
$$
Use $\tau_\ell^*$ for the first visit by this walk **through date $d_\ell$**, recording infinity otherwise. Uniformly in this range,
$$
        d_{\rm TV}(\tau_\ell(X),\tau_\ell^*)
                        \ll_\epsilon \ell n^{-3/2+\epsilon}.       \tag{2}
$$
All launches with at least as many odd as even departures in **every** prefix have octave probability
$$
    \Pr(A=0)=\sqrt{2/(\pi k)}+O_\epsilon(n^{-3/2+\epsilon}).
                                                                    \tag{3}
$$
For a strict odd majority at every positive date the leading term is halved, with the same error. These are tests over an entire trajectory, each decidable at a finite horizon by Record. They differ from the [survivor condition](../survive/SURVIVAL.md) of staying above the initial integer.

For any $|f|\le1$ with $f(Tx)=f(x)$ everywhere on positive integers, the conditional expectation of $f(X)$ on either rare population in (3) tends to its ordinary mean $p_f$. The same is true on $A=a$ for every **fixed** $a\ge0$. It follows for example that the success density on these samples remains p, even though a mere unconditional $o(1)$ error would permit either population to consist entirely of failures.

## 2. The renewal calculation can retain barriers

An extension of Renewal §2 is essential here. Give a length-l word nonnegative weight at most one of the form
$$
                         \prod_{i=1}^{l} g_i(Q_i),\qquad 0\le g_i\le1.
                                                                    \tag{4}
$$
Each $Q_i$ is its prefix count through i letters. In the comparison of the joint count and endpoint, weight the true measure by (4) on the actual departures, and the model by (4) on its auxiliary fair word **before** drawing the fresh uniform index. The two subprobability laws still differ by $O_B(l^{-B})$ in sum norm for every fixed B, uniformly in the tests. This does not permit retaining the entire word in total variation.

Here are the changes to the proof.

* Given all consecutive pair counts in Phase §1, the even-date factors are fixed and every odd-date factor depends on just that pair's orientation. In a mixed pair the two weights $a,b$ give modulus $|a+b e(z_i)|/2$ with $e(t)=\exp(2\pi i t)$. By convexity the maximum on $[0,1]^2$ occurs at a corner. On a white date it is at most $\max(1/2,\cos(\pi/100))<1$. Thus a test forcing just one orientation retains a factor at most $1/2$. White-date and mixed-pair exceptional costs are still computed under the original fair measure. This proves the **weighted** versions of Phase (2) and Renewal (3), including the small ternary denominator extension. For odd word length condition on the last bit and the prescribed total as there.
* In Renewal §2.1 at fixed total count q and suffix count $q_1$ the prefix and suffix weights in (4) separate, because the suffix starts at count $q-q_1$. The suffix Euclidean bound only decreases at the counting step, since each retained mass is at most the corresponding unweighted mass. The prefix estimate just proved applies also after stopping at the prescribed number of ones. Condition on the stopped portion, translate subsequent count tests by its count, and bound the already determined factors by one. No change to the length bounds, trimming or level sum is needed.
* The strip and endpoint errors for the integer representatives in Renewal §§2.1–2.2 are dominated by their unweighted bounds. A translation by a whole input block preserves every factor in (4). Hence the partial-block comparison applies as well.

In the iteration, tests on the elapsed global count are translated by the elapsed count and date at the start of each block. **Only** these two parameters, the width data and the endpoint are needed to run subsequent filters. The model concatenates iid fair bits for its auxiliary words at the adaptively chosen lengths. Telescope by replacing one block at a time as in Renewal §3, with the past filters included as weights. The sum norm controls all remaining tests bounded by one. For a cutoff M on the next block length, the total error including noncentral counts is $O_B(M^{-B})$. The [small replay](check_barrier.py) checks the pair cancellation reduction and the reflection identities used below.

## 3. A deterministic time before the width can run out

It suffices to take $0<\epsilon<1/4$. Run §2 on the two full cubes $[0,2^{n_0})$ for $n_0=n,n+1$, with $T(0)=0$. Subtract the smaller cube from twice the larger in probability normalization to recover the octave. Set
$$
 M=\lceil n^{\epsilon/4}\rceil,\qquad
 D=\lfloor(n-\gamma\ell/2-4M)/\mu\rfloor .
$$
For large n, $D\asymp n$ uniformly in $\ell\le n$. At the terminal date U of the recursion the width identity on central blocks, in both experiments, is
$$
           2M\ge w_{\rm end}=n_0-\mu U-\gamma S_U/2+O(1).
$$
On a path with $S_U<\ell$ this is impossible for $U\le D$. Therefore on survival below $\ell$ the sampler cannot stop too early. In testing $\tau_\ell>D$ simply impose $S_i<\ell$ through $\min(D,U)$, a filter of form (4). One can add any restriction on $S_D$. A first hit at any prescribed $t\le D$ likewise uses the strict barrier through $t-1$ and equality at t, assigning weight zero on termination before t. Thus each of these events agrees with its fair-walk probability up to $O_B(n^{-B})$ for every B, by raising the input exponent. This comparison is **absolute**.

If one also inserts $f(X)$, replace it by $f(T^U X)$ on the actual path by invariance, extending f arbitrarily at zero. In the model the terminal uniform index is fresh conditional on the auxiliary history including every filter and the final parameters. Its length has binary logarithm at least $2M/3-O(1)$ and its ternary multiplier exponent meets Renewal (2), by Renewal (6). Thus the weighted answer is $p_f$ times the fair probability, with error bounded by $O_f(M^{-c})$ times that probability plus $O_B(n^{-B})$. This estimate survives the cube subtraction.

## 4. The narrow unsampled interval

By Record (1), any first hit of $\ell$ has time below $d_\ell+4+\gamma/(2\mu)$. Consequently a hit after D requires survival through D and $1\le\ell-S_D\le C M$, for an absolute C. The same implication applies to the truncated fair clock. For $r\ge1$ reflection gives
$$
 \Pr(\max_{s\le D} S_s^*<\ell,\ S_D^*=\ell-r)
         =p_D(\ell-r)-p_D(\ell+r)
         \ll \ell r D^{-3/2},                                     \tag{5}
$$
where $p_D(j)=\Pr(S_D^*=j)$. For the bound integrate $2\sin(\ell u)\sin(ru)\cos^D u$ with measure $du/(2\pi)$ on $[-\pi,\pi]$. Integer frequencies bound the sine product by $\ell r\,{\rm dist}(u,\pi\mathbb Z)^2$. Sum (5) for $r\le CM$ and use §3. The probabilities of hits after D on the two sides are $O(\ell M^2 n^{-3/2})$ plus a rapidly decreasing error. The early atoms cost only a sum of $O(n)$ rapidly decreasing errors. This proves (2), including misses by subtraction.

For $\ell=1$ the fair survival probability through $d_1$ is $p_{d_1}(0)$ or $p_{d_1}(1)$ according to parity. Stirling and $d_1=k+O(1)$ yield (3). For strict odd majorities impose $S_i<0$ through D with $\ell=1$ in §3. The fair event requires a negative first step followed by a walk staying nonpositive through $D-1$ further steps. A later first violation on a true path would require a first positive excess from $TX$ at date at most $k+3+\lceil1/\mu\rceil$, by Record since $TX<2^{n+2}$. Thus the same final band estimate (5) with $\ell=1$ bounds the difference from imposing the strict condition only through D. Replacing D by k in the leading term costs $O(M n^{-3/2})$. This proves the strict version. The weighted estimates of §3 now prove conditional mean convergence on both populations, also on $A<\ell$ for fixed $\ell$ and by subtraction on $A=a$ for fixed a.

## 5. Uniform local probabilities

For $a\le\sqrt n\log n$ subtract the two survival probabilities at levels $a+1,a$. In the fair experiment one may use the same horizon $d_{a+1}$ for both at cost $O(a n^{-3/2})$, by (5) at distances bounded by the constant difference of the horizons. For $a=0$ use just level one. By reflection the difference is $p_{d_{a+1}}(a)$ or $p_{d_{a+1}}(a+1)$ according to parity. Stirling gives the expression in (1) with error $O(n^{-1}\log^4 n)$ from this fair term, since $d_{a+1}=k+O(\sqrt n\log n)$ and the parity adjustment is at most one. Applying (2) with a smaller exponent gives (1).

Beyond this range the **whole** tail is rapidly decreasing. Apply §3 at $\ell=\lfloor\sqrt n\log n\rfloor$. Early hits are bounded by the fair maximum tail plus rapidly decreasing error. Any late hit requires $S_D\ge\ell-CM$ on survival, also a rapidly decreasing fair tail. Summing the central local errors with a smaller exponent again, and replacing each normal density value by its integral over the corresponding unit cell, proves the total variation assertion.

## 6. Rare at launch, frequent on every failure

There is an elementary orbit contrast for the **strict** population of §1. Define $D(x)=1_{\{S_i(x)<0\ {\rm for\ all}\ i\ge1\}}$. By Record it is decidable in a number of shortcut steps linear in the bit length. The identity
$$
       \boxed{\quad\sum_{i=0}^{t-1}D(T^i x)=A(x)-\sup_{s\ge t} S_s(x)\quad}       \tag{6}
$$
holds exactly. Indeed $A(x)=\max(0,S_1(x)+A(Tx))=S_1(x)+A(Tx)+D(x)$ because the inner sum can be negative only when it is $-1$. Telescope and shift the supremum by t.

On success the count in (6) stabilizes at $A(x)-S_{\tau(x)}(x)$ from the first hit of 1 onward. Every failing x satisfies for all t
$$
            \sum_{i=0}^{t-1}D(T^i x)
       \ \ge\ A(x)+\frac{1599}{1600b}t-\frac{2}{\gamma}\log_2 x,
       \qquad b=\frac{\gamma}{2\mu}.
$$
Indeed it avoids all integers through 4096 by the [small replay](../response/check_counts.py). Writing $\gamma'=\log_2(3+1/4096)$ gives $0\le\log_2 x+\gamma' Q_s-s$ for every s. Use $2/\gamma'-1\ge1599/(1600b)$, since $\gamma'-\gamma<1/8192$ and $\gamma\mu>3/10$. Apply (6). In particular a failure would have lower time frequency above 26 percent for a test whose probability on ordinary octaves, **even within its own fixed component**, is asymptotic to $1/\sqrt{2\pi k}$ by §1. There is no assertion of equidistribution along an individual orbit. The [record replay](check_records.py) also tests the one-step identity behind (6).
