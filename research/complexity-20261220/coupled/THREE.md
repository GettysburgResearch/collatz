# Preserving the entire descent oracle by permuting three odd images

**PROPOSED obstruction, source-qualified.** This strengthens [SWAP](SWAP.md) for the *one-bit* question in [SIGNAL](../oracle/SIGNAL.md). It preserves every indegree, gives the required sign of the cycle product, and keeps every odd step on every failed trajectory strictly above multiplication by $3/2$. Our proof uses the [sparse incoming row bound](ROWS.md), [PR 230, FLOW (first claim)][F] and [PAIR (1)][P] for translated progressions, the fixed-hit statements in [BINARY §5](../landing/BINARY.md), [LAGS §3](LAGS.md) and [FLIPS](../landing/FLIPS.md), including their named dependencies. We give a small **unconditional** finite construction in §6.

## 1. Claim and limits of the obstruction

Let $T(2v)=v,\ T(2v+1)=3v+2$, $\ell(v)$ be binary length, $\gamma=\log_2 3$, and
$$
             G_{U,\lambda}(v)=
         \mathbf1\{\exists\,1\le j\le\lambda\ell(v): U^j v<v\}.
$$
Fix positive integers K, M, H, a small $\epsilon>0$ and
$$
       1\le\Lambda<1+\frac{\gamma-1}{\mu}=3.81884\ldots,
                      \qquad \mu=1-\gamma/2 .
$$
Under the inputs above there is a map U obtained by cyclically permuting the T-images of just three odd inputs $a>b>c>K$ with the following properties.

* For **every positive integer v** and **all** $1\le\lambda\le\Lambda$ simultaneously,
  $G_{U,\lambda}(v)=G_{T,\lambda}(v)$. In fact through $\lfloor\Lambda\ell(v)\rfloor$ the tables of first descent **dates and values** differ at exactly one launch, a. Both drops from a occur by its bit length.
* Every vertex has exactly the same count of even and odd predecessors for U as for T. The even rule and all transitions through K are unchanged. The relative change on every edge is less than $\epsilon$. For every input v and $0\le j\le H$, $U^j v\equiv T^j v\bmod 2M$.
* The cycle $1\leftrightarrow2$ is preserved. Every odd step on every trajectory missing 1 under U satisfies $U(v)>3v/2$. U adds a cycle of length $L>K$, with q odd departures and $0<L-\gamma q<\epsilon$. Its vertices are all above K and the largest is less than $3+\epsilon$ times the smallest. Every one of them reaches 1 under T.
* U loses a set of original successes of natural density strictly between 0 and $\epsilon$ and gains none. Both success and failure under U have positive density. The hit-1 label for U has the full generic middle-bit disagreement rate $2(1-C)p_U(1-p_U)$ of [LAGS §1](LAGS.md). The event of a meeting by $5n$ with no lag in $\{-1,0,1\}$ has positive lower probability.

This rules out deducing a strict deficit from the stated properties and even the exact full oracle table. It does not rule out using the **exact** odd branch on every input. In particular the encoder in SIGNAL uses affine copying beyond these constraints. It still identifies the original source's behavior via the common oracle table. Its conclusion for the modified source would be false. A finite modification of T is not an alternative trajectory of T.

## 2. Two prescribed returns

We give details because preserving a one-bit answer for *every* launch involves starts upstream of the three changed edges. Decrease $\epsilon$ below $1/10$. Take
$$
      P=2^{H+1}\cdot 3M,\quad R=v_2(P),\quad P_o=P/2^R .
$$
Choose positive integers s,w with $\eta=s-\gamma w>0$ arbitrarily small. Then take integers $L,q$ arbitrarily large with
$$
  0<\delta=L-\gamma q<\eta/10,\qquad \gcd(2^L-3^q,P)=1.
$$
The last condition is available by the totient and irrational rotation argument of [SWAP §2](SWAP.md), with $\delta$ arbitrarily small as required in §§3–4. Put $r=L-s,\ u=q-w$, so
$$
                    \gamma u-r=\eta-\delta>0 .
$$
Require $r>R+5$ and $L>K$. The choices of $\eta,\delta$ can ensure $2^\eta<1+\epsilon/5$. They can also make $\lceil(j+\eta)/\gamma\rceil=\lceil j/\gamma\rceil$ for $1\le j\le R+2$, a fixed finite list.

The first return is from a to b in L steps under T. Prescribe cumulative odd counts
$$
        m_0=0,\quad m_j=\lceil j/\gamma\rceil\ (0<j<L),
                     \quad m_L=q.
$$
These are admissible binary increments. The first is odd, the last two are odd then even, as $m_{L-2}=q-1,m_{L-1}=q$. Require also b odd. Write $x=T(a), z=T(b)$. To impose $x\equiv z\bmod 3P$, use [SWAP (6)](SWAP.md) with modulus parameter $3P$ and the length L word formed by moving the first increment to the end. The extra factor of three is harmless since $2^L-3^q$ is a unit there. This gives one class of x modulo $2^L\cdot 3P$, and $a=(2x-1)/3$ is integral because $z\equiv2\bmod3$. The class of b itself is a progression of step $2\cdot3^qP$ by its affine formula from x. The first step from a goes to x, so indeed $T^L a=b$. Throughout that class,
$$
             b=2^{-\delta}a+O(1),\qquad
             T^j a=2^{\gamma m_j-j}a+O(1)>a\quad(0<j<L)         \tag{1}
$$
for large a. All implied constants may depend on the fixed words. The first L states are distinct for large a by the different slopes and irrationality. Also $a-b=2(x-z)/3$ is a multiple of $2^{H+1} M$.

The shorter return, from c to a point d just above b, has counts
$$
        m'_0=0,\quad m'_j=\lceil(j+\eta)/\gamma\rceil\ (0<j<r),
                       \quad m'_r=u.
$$
Again these are binary increments, with $m'_{r-1}=u$, and the first $R+2$ agree with those of the first return. For $0<j<r$ the slope $2^{\gamma m'_j-j}$ is strictly above $2^\eta$, since $(j+\eta)/\gamma=(j+s)/\gamma-w$ is irrational. Impose $c\equiv a\bmod P_o$ by fixing a residue of c modulo $P_o$ in addition to its prescribed r parities. The residue of a is already fixed because the x spacing is divisible by $3P_o$. The common parity prefix gives $c\equiv a\bmod 2^{R+2}$, hence $T(c)\equiv T(a)\bmod P$. With these constraints $d=T^r c$ ranges over an arithmetic progression of **odd** step $3^u P_o$, since c varies by $2^r P_o$.

For large N choose the two endpoints b,d in the ranges
$$
     0.6\cdot 2^N\le b\le0.7\cdot 2^N,\qquad
            b2^{\delta/3}\le d\le b2^{2\delta/3}.                 \tag{2}
$$
Then $a>d>b>c$ and all four integers have length N, since
$$
              c=2^{-(\eta-\delta)}d+O(1),\qquad a=2^\delta b+O(1).
$$
In particular $a/c<2^\eta$ for large N, so $T^j c>a$ for $0<j<r$. Relative changes between the three odd images are less than $\epsilon$.

## 3. Many successful continuations that stay high

Put $h=R+1$. On its progression b has fixed initial h parities because the step has two-order h. Its first departure is odd and its next $h-1$ parities are the initial ones of z, which match those of x by the congruence modulo P. Thus the first h steps of b have cumulative counts $m_j$ for $1\le j\le h$. In choosing $\delta$ require also $\gamma m_j-j>2\delta$ for this fixed initial range. Consequently $T^j b>a$ for $1\le j\le h$ by (1).

Choose
$$
              \Lambda<\beta(1+(\gamma-1)/\mu),\quad \beta<1,\quad
              t_0=\lfloor\beta N\rfloor .
$$
On b's progression the slope of $T^h b$ in the progression index is odd. Impose $T^h b\equiv-1\bmod 2^{t_0}$ and require d to have the same residue as b modulo $2^{h+t_0}$. This latter choice is available on d's odd-step progression by the Chinese remainder theorem. Thus d follows the same first $h+t_0$ branches, ending with $t_0$ odd steps. From (2) the initial h outputs for d are even larger than those for b.

We call a choice on either row good if the trajectory from b or d stays above a through dates $1,\ldots,\lfloor\Lambda N\rfloor$ and reaches 1 by $N^2+h+t_0$ steps. For b take all of its interval in (2), and for d take the indicated interval at any b in that range. The proportion of good choices tends to the positive original success density p, uniformly for these intervals. Here are both estimates.

1. Each eligible row has step $A_i2^{h+t_0}$ with $A_i$ fixed odd. At time $h+t_0$ its states form a progression of odd step $A_i3^{m_h+t_0}$, with logarithmic height in bits $N+(\gamma-1)\beta N+O(1)$ by the all-odd formula. The row length V has $\log_2 V=(1-\beta)N+O(1)$. All primes in the step are fixed, and the step is at most a fixed power of V. For **each** fixed $0\le w\le \Lambda-\beta$, the next $\lfloor wN\rfloor$ steps have odd count $wN/2+o_{\Pr}(N)$ by the translated progression count theorem in [FLOW][F]. Indeed the strict precritical condition after converting scales is $\mu w<1+(\gamma-1)\beta$. Our choice gives the stronger $\mu w<(\gamma-1)\beta$. Thus at each such date the base-two log height is at least
   $$
             N+((\gamma-1)\beta-\mu w)N-o_{\Pr}(N)
   $$
   by nonnegative affine intercepts. The positive linear margin is uniform over w. Apply this on a fixed mesh finer than half the smallest margin in units of N. Each step can lose at most one bit of logarithmic height. Hence all intermediate states up to the deadline are above a except with probability $o(1)$. The prefix of h steps and the odd ascent were checked directly.
2. At $N^2$ **further** steps [PAIR (1)][P] compares the endpoint distribution on each image row with the law from the full image interval in total variation up to $o(1)$. Partial end periods cost $O(1/V)$ by trimming. The interval has length comparable to its height, with fixed constants allowed to depend on $\delta$. Test final membership in $\{1,2\}$. The mean for the full interval tends to p by natural density and [BINARY §5](../landing/BINARY.md) on a bounded number of octaves, since $N^2$ exceeds five times all those bit lengths. This proves the good proportion. Uniformity follows by applying the same estimates to any violating sequence of intervals.

## 4. Preventing further changed first drops

The crucial selection is an a for which **no** $b<X<a$ reaches a within $\Lambda N$ steps while staying at least X. Recall that before imposing the long odd run the x spacing was $2^L\cdot 3P$. Thus after imposing it, the corresponding a spacing is
$$
                            2^{L+1+t_0}P.                          \tag{3}
$$
In particular its odd part is $P_o$, independent of how large L is. Put $D=L+1+t_0+R$. Among all length-N integers in its binary row modulo $2^D$, the a candidates prior to testing goodness have fraction bounded below by a constant times $1/P_o$, uniformly for small $\delta$ as N grows. This follows from (1) and the fixed width of the b interval in (2). Also $D/N\to\beta<1$.

Apply the long-witness bound following [ROWS (5)](ROWS.md), with bit scale $N-1$, fixed deadline factor 5 and low length D. It bounds the proportion on the whole binary row of endpoints admitting such X with arrival time greater than J by
$$
                  O(2^{-(1-H_*)J})+o(1),
                        \qquad H_*=h_2(1/\gamma)<1 .
$$
Indeed the candidate X is comparable to the endpoint and the witness has no drop from X. The exponent condition on D is satisfied for any fixed margin smaller than $1-\beta$. Choose J sufficiently large, depending on p and $P_o$, that this removes at most a fraction $p/4$ of all a candidates. This choice precedes that of L, since the constant on the first term is independent of the low length and word.

To exclude times $1\le t\le J$, choose $\delta$ so small that
$$
              2\delta<\min_{1\le t\le J,\ 0\le v\le t}|t-\gamma v|.
$$
The right side is positive. On the putative witness, $\log_2(a/X)$ lies in $[0,\delta+O(2^{-N})]$ by (1), and differs from $\gamma Q_t(X)-t$ by $O(J2^{-N})$ by summing the odd-step corrections. This is impossible for large N. We have thus retained a positive proportion of good b choices with the required exclusion. All parameter choices are made before taking N large.

For each retained b there are exponentially many good choices of d in (2). We may insist that the original a path never visits c and that the original c path never visits a or b. For each b its a path has length $O(N^2)$ to 1, hence at most $O(N^2)$ possible c starts occur on it. Conversely on each good c path at most $O(N^2)$ candidate a or b values occur. The correspondence from b to a and d to c is injective. There are $O(2^{N-t_0})$ possible choices on either side and $\gg 2^{2(N-t_0)}$ good pairs before these exclusions, with fixed constants. Thus a vanishing fraction is excluded. This gives all the required avoidances.

## 5. Why no launch changes its answer

Set
$$
                U(b)=T(a),\quad U(a)=T(c),\quad U(c)=T(b)
$$
and change no other transitions. This gives the desired indegrees. Agreement of the three old images modulo $2^{H+1}M$ gives the iterate congruences by induction as in SWAP. The b cycle now runs through $T(a),\ldots,T^{L-1}a,b$. It is simple by (1), its odd count is q, and its largest vertex divided by b is below $3+\epsilon$ for N large by $2^{\gamma m_j-j}<3$ and $a/b\to2^\delta$. The only downward adjustment is at a. It leads to a successful trajectory, by the avoidances in §4. The changed edge at c also leads to success.

Take any launch X and the largest deadline $\lfloor\Lambda\ell(X)\rfloor$. Up to its first visit to a changed input, its trajectory is the same under T and U. If a strict descent has already occurred, or if no such visit occurs by the deadline, there is nothing to prove. A first visit to c requires $X\le c$, and neither continuation drops within the time left, by §3 and $d>b>c$. At b one has $X\le b$ and neither continuation drops either. The same holds at a for $X\le b$.

Suppose the first changed input is a with $b<X\le a$. Then $\ell(X)=N$ and the trajectory up to a has stayed at least X. By §4 the only possibility is $X=a$ itself. Its first strict drops occur at L under T and r under U, with values b and d respectively. Both dates are below N. Thus precisely this first-drop record changes, and none of the one-bit answers in §1 changes.

The only lost successes are in $B_b\setminus B_a$, where $B_v$ denotes the original basin of v. Indeed no path from c hits b or a, and the paths redirected from c and a are successful. Just as in [SWAP §4](SWAP.md), $B_{4b}$ lies in the difference, since the original penultimate pair before b is odd then even, with last input $2b$. The small positive density bound, generic FLIPS law for the new hit-1 mark and positive lag anomaly now follow by the arguments of SWAP §§4–5. For the lag witness a prior visit to c before $4b$ is also impossible because it would imply a visit to b on the original c trajectory.

## 6. A small exact example

For $a=1915,\ b=1819,\ c=1787$ the three new odd images are
$$
             U(a)=2681,\qquad U(b)=2873,\qquad U(c)=2729.
$$
Every first-descent **bit** through binary length is unchanged. For the check one only needs the 1915 starts through a, since any first encounter from above a already gives a strict drop. Exactly one first-drop record changes. From a, the date and value move from $(8,1819)$ to $(11,1910)$. The new cycle is
$$
      1819,\ 2873,\ 4310,\ 2155,\ 3233,\ 4850,\ 2425,\ 3638
$$
followed by 1819. It has five odds in eight steps and hence $3^5<2^8$. The three image differences are multiples of 48. The two routes redirected to success and the original success of the cycle vertices can all be checked by direct iteration. [Replay](check_swap.py) exhausts the descent questions and checks these finite assertions. This example is separate from the large parameter choices in §§2–5.

## 7. Two exact limitations

The number of changed **records** in §1 cannot be reduced to zero for this type of insertion. More precisely, suppose a permutation of finitely many odd images of T adds a cycle of length L with at least one changed input b on it. Suppose b is the largest changed input on any U trajectory missing 1, $L\le\ell(b)$, and all odd steps on such trajectories exceed multiplication by $3/2$. Then $U(b)=T(a)$ for a changed input $a>b$, since T is the smallest possible integer odd image above that factor. By maximality a reaches 1 under U. Following T from a traverses the new cycle from $U(b)$ up to and including its next changed input. That input is at most b, so T drops strictly from a within at most L steps. Its first lower value is on the new cycle. Under U a cannot visit that value. Thus some first-drop record through bit length must change. The construction meets these hypotheses since b is its only changed failure. This does not treat an arbitrary inserted cycle with $L>\ell(b)$ or other changes on larger failed inputs.

Also, retaining the same indegrees and the lower bound $U(v)>3v/2$ at **every** odd input would force $U=T$. With the even rule unchanged, odd images must occur with exactly their old multiplicities. Each would have to be at least its original value, so induction through the increasing list of odd inputs leaves no possible change. In §1 exactly one altered input violates the odd bound, on a trajectory that still reaches 1.

[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md

[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
