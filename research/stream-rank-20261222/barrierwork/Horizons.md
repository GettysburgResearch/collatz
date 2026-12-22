# How long must the offset identities hold?

**PROPOSED.** This note gives finite-horizon versions of [Positions](Positions.md). It also records what unbounded offsets would mean for the rational extension of the shortcut map. All physical transitions in the lower bounds are still finite paths on positive integers.

## 1. Statements

Keep the notation and exact offset identities of [Positions §1](Positions.md), but impose them only on histories of length up to a given horizon. There is no need to assume eventual cycles of the offsets or any sliding update. The future-observation condition after the $2d$ warmup is needed only when the histories and common continuations fit within the horizon. The bound $R$ refers to histories of one common length as in Positions.

* **Contraction.** If $\alpha^9\beta^{11}<1$, claims 1–3 of Positions hold under a horizon polynomial in $d,k$, with no bound on the offsets or on the anchors. More precisely, some fixed polynomial horizon suffices.
* **Expansion.** Suppose $\alpha^9\beta^{11}>1$ and $|p|\le2^B$ on the tested histories for some integer $B\ge1$. A horizon $2d+L+(B+1)\operatorname{poly}(k)$ suffices for $k(B+1)\ge 2^{\Omega(d)}$, with no condition on $R$. Only diameters at aligned phases need to be bounded. This is useful, for example, if offsets of polynomial bit length are to work over arbitrarily long finite inputs.
* **Unbounded histories.** On all finite histories, if reachable offsets are unbounded, the parity-preserving extension of the shortcut map to positive rationals with odd denominators has a divergent orbit. Section 4 specifies a sufficient divisibility condition for the orbit to start at an ordinary positive integer. This is an implication, with no use of a conjecture about rational or integer orbits.

The indicated polynomial horizons are sufficient bounds for the proof. They may be much longer than the input of a particular reduction. The results are specific to the stationary anchors, clocks and counts, even though the offsets may depend arbitrarily on the entire history.

## 2. Contraction from a common prefix

Use either contracting tape construction of [Positions §§6–9](Positions.md). A phase is the start of the fixed test word or of one data chunk. All raw words used within a phase have the same length, multiplier and count. Write $f$ for the number of phases, $K=Lk$ for a common upper bound on the clock of each transition and $J=400$. Put $P_0=P_0(K)\ge1$ for the polynomial logarithm bound of [Positions §4](Positions.md). Every phase multiplier $M$ is at most $1-1/P_0$. The collection of all transition tests at a given time, grouped by phase and spelling, is polynomial in $d,k,R$.

We use two conclusions established there.

1. If every normalized additive correction $E/M$ on the test spellings from one surviving tape at the initial test phase is at most $e$, then at every phase the affine intercepts of actual choices differ by at most $Je$. This follows from the $R$-class comparison at a fixed history length. It holds for **any** common starting history for the compared spellings, provided the prescribed phases have been entered and the comparisons fit in the horizon. The test spellings end with the same raw suffix after the comparison date. The fixed covering class for data chunks is independent of all deletions.
2. When $D$ is an upper bound on the diameter at the starting phase and time, delete at most $(K+1)^2(Y+K+2)$ tapes per test for $Y\ge1$ to ensure $E/M\le KD/(2Y)$. Here the ending offset under the test must identify the tape, as it does after a full period and warmup of the chosen inputs by Positions §2. In using the delay argument, a continuation of length $L+4$ suffices, since $L+4=5\lceil d/3\rceil$. We reserve this length below.

Start each tape at each of its $f$ phases after the **same** $2d$-bit warmup history. Run the actual words around sufficiently many whole periods to have processed at least $2d$ further raw bits, using the smallest possible number of whole periods for this. This preliminary part consumes at most $2d+L$ further bits. Now choose a time coordinate $i=0,\ldots,H$ counting transitions by whole phases, *regardless of their raw lengths*. At every time each tape has a history at each phase. Within a phase at one time all tapes have the same history length. At each transition take the next actual word, giving the history at the next phase and time. Also test the variant spellings from the initial test phase, without using them to generate the next actual histories.

Let $D_i$ be the maximum aligned diameter of offsets of the tapes at time $i$. First, the common crude bound $e_0=K2^K/2$ on $E/M$ gives the intercept comparison $Je_0$ using time zero. Since these are the same affine maps throughout, the intercept comparison applies even to the preliminary part. There the initial diameter is zero at each phase by the common warmup. Each step sends a diameter $D$ to at most $(1-1/P_0)D+(J+1)e_0$. Therefore

$$
                          D_i\le D_{\max}=P_0(J+1)e_0
$$

at all times. This calculation removes even a bit-length condition on the initial offsets and anchors.

Set $\lambda=1-1/(2P_0)$. Choose an integer $H=O(P_0(K+\log(P_0+2)))$ with $\lambda^H D_{\max}<1/2$. For a current family of at least two tapes put

$$
                       X=\max_{0\le i\le H}\lambda^{H-i}D_i .
$$

Then $1\le X\le D_{\max}$ since distinct tapes at time $H$ have different integer offsets. Use the deletion estimate in 2 at every time $i<H$ with $D=X\lambda^{i-H}$ and $Y=4K(J+1)P_0$. Take the union of deletions over all phases, times and spellings. If tapes survive, the normalized corrections at time $i$ are at most $e_i=KX\lambda^{i-H}/(2Y)$. Applying conclusion 1 separately at that same time controls the data intercepts. For surviving diameters $D'_i$ the incoming pairs satisfy

$$
  \lambda^{H-i-1}D'_{i+1}
      \le \frac{1-1/P_0+(J+1)K/(2Y)}{\lambda}\,X
      \le \left(1-\frac{1}{4P_0}\right)X .
$$

The time-zero term is already below $1/2$. Consequently the weighted maximum contracts until at most one tape is left, in $O(P_0\log(D_{\max}+2))$ rounds. The number of tapes removed is polynomial in $d,k,R$, as required in Positions. A horizon of $4d+2L+4+HL$ covers these histories, the tests and the continuations. This proves the contraction assertion.

## 3. Expansion with only a bit bound

Use the expanding family of [Positions §5](Positions.md). There are $2^{\Omega(d)}$ aligned tapes with common multiplier $M>1$ at every block, and $K=Wk$ bounds the clock per block. At time zero, for each tape and phase use its $2d$-bit raw past. For times $i=0,\ldots,H-1$ propagate **all** histories, allowing both spellings at the first phase and actual blocks elsewhere. The alternative spelling preserves the canonical endpoint. Equal offsets at a given phase and time identify the tape by the same future distinction as in §2 above.

Let $D_i$ be the maximum diameter at a given phase across all tapes, and $S_i$ the maximum diameter for a single tape at a single phase. Multiple histories per tape and phase are allowed. If all normalized errors at time $i$ are at most $e_i$, then outgoing pairs and the two spellings at the initial phase give

$$
 \begin{aligned}
       S_i&\le S_{i+1}/M+e_i,\\
       \delta/M&\le S_{i+1}/M+e_i,\\
       D_i&\le D_{i+1}/M+J S_{i+1}/M+(J+1)e_i.
 \end{aligned}
$$

Here $\delta$ is the absolute intercept difference of the alternative spellings and we used $|\Delta|\le J\delta$ for the data intercept difference. There is no loss proportional to the number of histories. In a fixed test the integer value at a minimizing date identifies the tape via its endpoint even when many histories lead there.

Write $P_0=P_0(K)$, $G=(M+1)/2$, $c=4JP_0$, so $G/M\le1-1/(2P_0)$ and $G\ge1+1/(2P_0)$. Choose $H=O(P_0(B+\log(P_0+2)))$ so that

$$
                    G^{-H}(1+c)2^{B+1}<1/2.
$$

For a family of at least two tapes use

$$
               X=\max_{0\le i\le H}G^{-i}(D_i+cS_i)\ge1 .
$$

Apply the same deletions at each $i<H$ with starting diameter bound $G^i X$ and $Y=8K(J+1+c)P_0$. For the survivors all $e_i$ may be taken as $KG^iX/(2Y)$. Applying the three inequalities to the surviving family gives

$$
     G^{-i}(D'_i+cS'_i)\le
        \left[\frac{G}{M}\left(1+\frac{J}{c}\right)
         +\frac{(J+1+c)K}{2Y}\right] X
       \le \left(1-\frac{1}{8P_0}\right) X .
$$

The time-$H$ term is below $1/2$ independently. Starting from $X\le(1+c)2^{B+1}$, a number of rounds polynomial in $B,k$ thus suffices. The number deleted is polynomial in $d,k,B$ since there are only two actual block words and one variant per phase and time. The initial exponential family proves $k(B+1)\ge2^{\Omega(d)}$. The horizon is $2d+WH+L+4$, which has the asserted form.

## 4. What an unbounded stream would imply

Suppose the interface holds on every finite raw history with fixed depth, counts and anchors. Each offset is bounded below by positivity of the block inputs. If both individual multipliers are below 1, the offsets are bounded above too. Indeed each map is dominated above by its contracting affine part plus a constant, and there are only two maps. Equality of a multiplier to 1 is impossible by prime factorization.

If offsets are unbounded, take any one expanding raw letter, and abbreviate its parameters by $A,B,q,k$. Set

$$
             D=3^q-2^k>0,\qquad b=\frac{3^qA-2^kB}{D}.
$$

Extend the shortcut map to rational numbers of odd denominator using the parity of the numerator in lowest terms. An offset $p$ at a history with $p+b>0$ gives a rational start. Observe that

$$
                  p+b=(p+A)+2^k\,\frac{A-B}{D}.
$$

The last term is a multiple of $2^k$ in the ring of odd-denominator rationals. Thus the first $k$ parities agree with those from $p+A$, and the endpoint difference is $3^q(A-B)/D$. If $p'$ is the offset after the chosen letter, then

$$
                T^k(p+b)=B+p'+3^q(A-B)/D=p'+b.
$$

The same identity applies repeatedly on a continuation consisting solely of that letter. At each block the positive rational value grows by at least the factor $3^q/2^k>1$ because every additive term is nonnegative. Intermediate values are bounded below by $2^{-k}$ times the preceding block start. This produces a single positive rational orbit tending to infinity, with exactly $q$ odd departures in every aligned block of length $k$.

If $D$ divides $A-B$, the start is an ordinary positive integer. In general it need not be. Clearing the denominator changes the odd branch of the map, so this argument does not establish ordinary Collatz divergence. It only describes a consequence of allowing unbounded offsets in an all-history exact interface. There is no construction of such a stream here.
