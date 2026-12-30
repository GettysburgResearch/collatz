# A larger elementary margin at the single-deadline boundary

The power-of-two construction of [OneDeadline §2](OneDeadline.md) gains a further term beyond $\gamma\log_2 L$, with $\gamma=\log_2 3$. The argument uses binary digit transitions under repeated multiplication by three. It involves no assumption about Collatz convergence, hit densities or logarithmic forms.

**Proposed strengthening.** The large-slack conclusions of OneDeadline hold for unbounded nondecreasing $s$ satisfying
$$
          s(L)\le \gamma L+\gamma\log_2 L
                     +L^{1/10}                    \tag{1}
$$
for all sufficiently large $L$. The gain $L^{1/10}$ can absorb the preceding logarithmic term if one uses an exponent slightly larger than $1/10$ in the proof. It suffices to strengthen the fast and late construction in that note. The forbidden residue classes, comparison by equal binary lengths, and all arithmetic definitions are unchanged.

## 1. Using the whole progression of exponents

Use the notation of OneDeadline §2. The fast endpoint at fixed time $h$ is to be $2^\ell$ and the other $2^\ell-1$. The congruence $2^\ell\equiv u\bmod3^a$, $a\ge1$, fixes $\ell$ modulo $P=2\cdot3^{a-1}$. For a large integer $n$, take $\ell_0$ to be its least solution at least $n$, then
$$
         \ell_j=\ell_0+Pj,\qquad 0\le j<n.
$$
The desired surplus in the late time follows if some $3^{\ell_j}-1$ has more than $n^{0.102}$ odd departures on its next $n$ steps. These steps precede any visit to 1, since $3^{\ell_j}-1>2^n$.

## 2. What few odd departures would imply

Suppose all $3^{\ell_j}-1$ have at most $k$ odd departures on those $n$ steps. For a state $x$ with odd positions $0\le t_1<\cdots<t_q<n$, $q\le k$, we have
$$
       3^kx\equiv-\sum_{i=1}^q 3^{k-i}2^{t_i}\pmod {2^n}.
$$
This is the finite affine word formula. Thus each odd residue
$$
        X_j=3^{k+\ell_j}\bmod 2^n,\qquad
        X_{j+1}=3^P X_j\bmod 2^n                               \tag{2}
$$
is a sum of at most $k+1$ signed terms $\pm 3^e2^t$, with $0\le e\le k$ and $0\le t<n$, including the term $3^k$ at position zero.

Call position $r$ a transition if the bit $b_r$ differs from $b_{r-1}$, with $b_{-1}=0$ and $0\le r<n$. Position zero is a transition of every odd number. For $k\ge1$ put $B=4k+6$. Every transition lies in one of the at most $k+1$ intervals $[t,t+B]$ from those signed terms. Otherwise every term starting no higher than $r$ has exponent $t<r-B$, so their sum has magnitude at most $2k3^k2^{r-B}<2^{r-2}$. Terms starting higher do not affect these bits. The bits at $r-1,r$ would both be zero or both be one. At $r=0$ oddness itself requires a term there. We use this covering bound at every date. We take $k$ positive throughout.

## 3. An averaged splitting inequality for multiplication by a fixed power of three

For $w\ge1$ integral let $M_w(j)$ be the maximum number of marked transitions in $X_j$ that are pairwise at least $4w$ apart and at positions at most $n-4w$. For the following argument we only need that $X_{j+1}=3^P X_j\bmod2^n$. The bound is
$$
             M_d(j)+M_d(j+H)\ge 3M_{32d}(j)                  \tag{3}
$$
for each integer $d\ge\max(2,P)$ with both dates in range, where $H=\lceil 4d/P\rceil$. Here is a proof including the carry issue.

Put $w=32d$, so $4d\le PH\le5d$. For each mark $r$ of a maximizing selection at scale $w$, work inside $[r-w,r+w]$, truncated at zero. The intervals for different marks are separated by at least $2w$. Either there are three transitions $4d$ apart already in this interval, or the following two empty stretches exist.

* To the right there is a stretch of $10d$ consecutive positions free of transitions. Indeed otherwise each of $[r+4d,r+14d)$ and $[r+18d,r+28d)$ would contain one. These two together with $r$ would suffice for three.
* If $r\ge w$, the same argument with the reflected intervals gives a stretch to the left.

In the latter case, place a cut $u$ immediately after the right empty stretch, and a cut $l$ after the left one, taking $l=0$ when $r<w$. Use the signed expansion
$$
        X_j\equiv\sum_{p=0}^{n-1}(b_{p-1}-b_p)2^p\pmod{2^n}.
$$
Let $S$ be the signed sum between the two cuts, at positions in $[l,u)$, and $A$ the sum below $l$. The sum $S$ is nonzero. Its lowest nonzero term lies at some $v\le r$ and the terms above it are multiples of $2^{v+1}$. Therefore $v_2(S)=v$. We have $|S|<2^{u-10d}$ and $|A|<2^{l-10d}$ if $l>0$, otherwise $A=0$.

At date $j+H$ the bits below $u$ are those of the signed integer
$$
                     Z=3^{PH} S+3^{PH} A\pmod {2^u}.
$$
The first term is an odd multiple of $2^v$, the second has magnitude less than $2^{v-2}$ since $3^{5d}<2^{8d}$. Hence $v$ is a transition, including when $v=0$. A negative second term borrows across position $v$, changing both compared bits together. Moreover
$$
               2^{v+4d}<|3^{PH}(S+A)|<2^{u-2}.
$$
If $Z>0$, the position just above its highest one bit is another transition. If $Z<0$, take the position just above the highest one bit of $-Z-1$, since the low $u$ bits are complemented. In either case the new position is at least $v+4d$ and below $u$. Thus both positions lie in $[r-w,r+w]$ and are separated by at least $4d$.

Each old mark therefore supplies either three admissible marks at date $j$ or one at $j$ and two at $j+H$. Distinct old marks have separated intervals, and every new position is below $n-4d$. This proves (3).

## 4. Iteration and the time bound

Suppose $k=\lfloor n^{0.102}\rfloor$ in §2, and put $w_*=B+1$. Let $m$ be maximal such that $w_0=32^m w_*\le n/8$. Start with the first $\lfloor n/2\rfloor$ dates starting at zero. There is always a transition at zero, so the sum of $M_{w_0}$ over these dates is at least $\lfloor n/2\rfloor$. At each stage divide the width by 32, say to $d$, and extend the date interval by $H\le4d$ dates on the right. Then the sum of $M_d$ over this longer interval is at least $3/2$ times the previous sum by (3). Indeed each of the two sums on the left of (3) is bounded by the entire longer sum. The extensions in total are at most $4w_0/31$, so all dates stay within (2).

Since $P$ is fixed, $w_*$ eventually exceeds $P$. At the last width every date has $M_{w_*}\le 2k$, since each covering interval in §2 has diameter $B<4w_*$. Consequently
$$
        2kn\ge (3/2)^m\lfloor n/2\rfloor,
        \qquad k\gg(n/k)^\beta,\qquad
                 \beta=\log_{32}(3/2).
$$
This contradicts $k\le n^{0.102}$ for all large $n$, since $\beta/(1+\beta)>0.104$.

Thus for some $\ell=\ell_j$ there are more than $n^{0.102}$ odd departures on the first $n$ steps from $3^\ell-1$. Use the linear lower bound on the remaining time. The slow arm has first-hit time at least
$$
          h+\ell+\log_2(3^\ell-1)+\gamma n^{0.102}.
$$
The fast arm still has time exactly $h+\ell$. All original octave exponents $L$ equal $\ell+O(1)$ with $n\le \ell\le (P+1)n$. This proves the separation required under (1), with room for arbitrary fixed powers-of-two scalings as in the original argument. In fact every fixed exponent strictly below $\beta/(1+\beta)$ can replace $1/10$ in (1), by using an intermediate exponent in the definition of $k$.

The averaged inequality has a separate interpretation. In any block of $n$ successive multiplications by three modulo $2^n$, starting from any odd seed, the **average** number of binary transitions is $\gg n^{\log_{32}(3/2)}$. Run the same summation with $P=1$ and final width two and omit the sparse covering argument. In particular this gives the same lower bound up to a constant for the average binary digit sum on that block, since a run of ones contributes at most two transitions.
