# How much history must a Rule 110 stream retain?

**PROPOSED.** This extends the fixed-clock argument in the companion note on streaming two generations. The lower bound permits a different clock and odd count for raw 0 and raw 1, together with many possible offsets for the same logical state. The critical device is a covering of a finite set of weighted sums. Its numerical scale cancels, so no separation estimate for high-degree digit polynomials is needed.

## 1. Model and conclusion

Use $T(2x)=x,\ T(2x+1)=3x+2$ on positive integers. Write $Q_k$ for the number of odd departures in the first $k$ steps. Fix depth $d\ge1$. The canonical Rule 110 state consists of $d$ entries in $\{0,1,2\}$. At each level the two previous bits $a,b$ have code $s=b(1+a)$. On bit $c$ emit $(c,1,1-c)_s$, replace $s$ by $c(1+[s\ne0])$, and feed the emitted bit to the next level. Initially all entries are zero. For a raw history $u$ write $s(u)$ for the resulting vector. It depends only on the last $2d$ bits once that many bits have arrived.

For each finite history $u$ allow an arbitrary integer offset $p(u)$. Suppose for $c=0,1$ there are integers $A_c,B_c,k_c,q_c$, with $1\le k_c\le k$, such that

$$
 T^{k_c}(A_c+p(u))=B_c+p(uc),\qquad
 Q_{k_c}(A_c+p(u))=q_c,\qquad A_c+p(u)>0.                 \tag{1}
$$

Equal offsets after the warmup must give equal future last-level output streams under every common continuation. This holds, for instance, when one observes a specified departure in each slot. Only this implication about future outputs will be used. Define

$$
 R=\max_s\#\{p(u): |u|\ge2d,\ s(u)=s\}.
$$

**Theorem.** If $R$ is finite, then

$$
                         kR\ \ge\ 2^{\Omega(d)}.                      \tag{2}
$$

There is no bound on the anchors or on the magnitudes of the offsets. In particular, a stationary scheme with polynomial steps per bit must retain $\Omega(d)$ extra bits of history for some fixed canonical state. A scheme remembering only the canonical state and $w$ additional raw bits must have $\log_2 k+w=\Omega(d)$. Any periodic phase index that is encoded in the offset can also count toward $R$.

Equation (1) is an exact offset interface. Clock and count may depend on the incoming bit, though they are fixed across histories for that bit. The claim does not cover arbitrary history-dependent timings, modular-only interfaces, or computing a single final bit on one specified input length. It gives no general lower bound on Collatz prediction.

## 2. Four words with two roles

Let $F$ apply Rule 110 to every consecutive triple, indexed by the rightmost input used. Write strings in chronological order. Put

$$
 A=\mathtt{00110001},\quad J=\mathtt{1111000100110001},\quad
 G=AA=\mathtt{0011000100110001},\quad H=\mathtt{0011000111010001}.
$$

Two elementary checks govern the construction.

* For $a,b\in\{A,J\}$, $F^4(ab)$ is $ab$ with six leading and two trailing bits deleted. Every window of nine bits in a concatenation meets at most two tiles. On such a bi-infinite concatenation four levels therefore reproduce the same stream with delay two, using the indicated rightmost alignment. The shifted stream is still a concatenation with an appropriate phase. By iteration $4m$ levels give delay $2m$.
* The change $G\leftrightarrow H$ replaces 0100110 by 0111010. The two substrings agree in their first and last two bits and have first row 10111. Thus the first-level output stream is unchanged even across seams, and the final canonical state after a whole changed tile is unchanged from any initial state. The last assertion follows because the raw trailing pair agrees and every higher level has seen exactly the same inputs.

Use four words of length 48. The first index $i$ transmits data and the second $\theta$ changes the history without changing the canonical endpoint at fixed $i$.

| $i$ | $W_{i,0}$ | $W_{i,1}$ | Baseline after changing every $H$ to $G$ |
|---|---|---|---|
| 0 | $GHJ$ | $HGJ$ | $GGJ$ |
| 1 | $GJH$ | $HJG$ | $GJG$ |

Each word has 27 zeros and 21 ones. The two baseline words are distinct. For all four words the true clock and odd count of (1) are identical.

## 3. The deterministic affine displacements

Let $a=3^{q_0}/2^{k_0}$ and $b=3^{q_1}/2^{k_1}$. Ignore for the moment the positive additive corrections from odd departures. The resulting affine maps for individual bits are

$$
 f_0(z)=az+aA_0-B_0,\qquad f_1(z)=bz+bA_1-B_1.
$$

For a word $U$ let $f_U$ be their chronological composition, so $f_{UV}=f_V\circ f_U$. The slopes of $f_G,f_H,f_J$ are

$$
 \lambda=a^{10}b^6,\qquad \mu=a^9 b^7,\qquad \nu=a^8 b^8,
 \qquad \lambda\nu=\mu^2.
$$

Write $f_{W_{i,\theta}}(z)=\rho z+b_{i,\theta}$, with common $\rho=\lambda\mu\nu=\mu^3$. Define

$$
 \delta_i=b_{i,0}-b_{i,1},\quad \delta=\max_i|\delta_i|,\qquad
 \Delta=b_{0,0}-b_{1,0}.
$$

There is an absolute polynomial $P=P(k)\ge1$ such that

$$
 |\Delta|\le P\max(1,\rho^{-1})\delta,\qquad
 \frac{\max(1,\rho)}{|1-\rho|}\le P.                          \tag{3}
$$

Here and below changing the origin in the offset line does not alter differences of maps having equal slopes.

For the only external number-theoretic ingredient use [Matveev's theorem](https://doi.org/10.1070/IM2000v064n06ABEH000314), for example in the formulation of [Ddamulira, Luca and Rakotomalala, Theorem 2](https://arxiv.org/pdf/1707.07229#page=2). For fixed positive algebraic numbers and integer exponents $O(k)$, a product unequal to 1 differs from 1 by at least $(k+2)^{-C}$, with $C$ depending on the numbers. Apply this also to the inverse product. In particular $\rho\ne1$ by prime factorization and the last bound in (3) follows.

If $\lambda\ne\mu$, move the fixed point of $f_G$ to zero. This is possible since $\lambda\ne1$. Write $h,j$ for the new intercepts of $f_H,f_J$. Then

$$
 \delta_0=\nu(1-\lambda)h,\qquad
 \delta_1=(1-\lambda\nu)h+(\mu-\lambda)j,\qquad
 \Delta=(\nu-1)h+(1-\mu)j.
$$

Consequently

$$
 (\mu-\lambda)\Delta=(\mu-\nu^{-1})\delta_0+(1-\mu)\delta_1.
$$

The ratio $\max(\lambda,\mu)/|\mu-\lambda|$ costs at most a polynomial in $k$ by the same theorem with $\mu/\lambda=b/a$. Also

$$
 \frac{|\mu-\nu^{-1}|+|1-\mu|}{\max(\lambda,\mu)}
 \le 2+\mu^{-1}+\mu^{-2}\le 4\max(1,\rho^{-1}),
$$

using $\nu^{-1}=\lambda/\mu^2$. This proves (3) in this case.

If $\lambda=\mu$ then $a=b$. Let $g,h,j$ be the intercepts of the three tile maps in the original coordinates, and $D=f_1(0)-f_0(0)$. The changed positions give

$$
 h-g=a^5(a^2+a-1)D,\qquad j-g=a^{14}(a+1)D.
$$

Now $\lambda=\mu=\nu=a^{16}$, $\delta_0=\nu(1-\lambda)(h-g)$ and $\Delta=(\nu-1)(h-j)$. Thus

$$
 |\Delta|\le a^{-16}\left(1+\frac{a^9(a+1)}{|a^2+a-1|}\right)|\delta_0|.
$$

The prefactor is $O(\max(1,a^{-48}))$ for $a\notin[1/4,2]$. Inside that interval apply the logarithm estimate to $a/((\sqrt5-1)/2)$, which is never 1 since $a$ is rational. This completes (3).

## 4. One covering used twice

Take $t=2\lceil\log_2(R+1)\rceil$. Call $t$ consecutive words of §2 a chunk. Its common multiplier and clock are

$$
 M=\rho^t,\qquad K=t(27 k_0+21 k_1)\le48tk .
$$

For a binary word $u$ of length $t$ put

$$
 L(u)=\sum_{j=0}^{t-1} u_j\rho^{t-1-j}.
$$

Define $\eta$ to be the least possible maximum diameter in $L$-values when partitioning the binary words into at most $R$ classes. Fix an optimal partition and choose its largest class $\mathcal U$, so $|\mathcal U|\ge2^t/R\ge 2^{t/2}$.

Two uses of this definition are important.

1. On a chunk with constant data $i$, choosing the second indices according to a string $\theta$ changes the affine intercept by $-\delta_i L(\theta)$ from its all-zero choice. Starting at one offset, all $2^t$ choices give the same final canonical state, hence at most $R$ different final offsets. If the exact additive errors on these paths lie in $[0,E_*]$, partitioning by final offset gives
   $$
                       |\delta_i|\eta\le E_*.                       \tag{4}
   $$
   This holds also when $\delta_i=0$.
2. On a chunk with all second indices zero, changing the data from $u$ to $v$ in $\mathcal U$ changes the affine intercept by at most $|\Delta|\eta$. Thus testing (4) on one all-zero and one all-one data chunk suffices to bound *all* shifts used to transmit data.

The partition remains fixed through every subsequent deletion. No new factor $R$ is lost at each scale.

## 5. The family of test histories

Let $m=\lceil d/4\rceil$ and $n=\lfloor(2m-6)/(48t)\rfloor$. If $n<6$, then $d=O(t)$, already giving (2) asymptotically. Otherwise take periodic input streams with aligned periods of $n$ chunks. The first chunk has all-zero data, the second all-one data. Each remaining chunk independently uses an arbitrary member of $\mathcal U$ as its data. Use zero second indices throughout. There are

$$
 N=|\mathcal U|^{n-2}\ge2^{(n-2)t/2}=2^{\Omega(d)}
$$

such labeled tapes. Their common period length in raw bits is $48nt\le2m-6$.

At each chunk boundary, after warmup, the canonical state of any tape is that of the corresponding baseline tape in §2. This follows from the identical first-level outputs and last two raw bits, taking a sufficiently long past. Consider histories of two tapes at the same phase modulo $n$. Supply the common continuation $AAA\ldots$ aligned at that boundary. Equal offsets force equal future depth-$d$ outputs. Applying $4m-d\le3$ more levels to those outputs forces equality of depth-$4m$ outputs from date six of the continuation onwards. On the two baseline tapes the delay is $2m$. Thus the last $2m-6$ raw baseline bits agree, covering a whole period. As the fixed-width baseline words $GGJ$ and $GJG$ are distinct, the tapes coincide. In particular **any given offset at a given phase identifies at most one tape**. This remains true for the ending positions of the variant paths used for (4), because changing the second indices within a chunk leaves its canonical endpoint intact.

To obtain stationary offset sets without any hypothesis about how the extra history is updated, start each periodic input from the empty history. At each phase the canonical state is eventually fixed, so only $R$ possible offsets remain. The next offset is deterministic by (1). Hence the offset sequence eventually runs around a cycle, possibly over several periods. Keep all offsets of this cycle at each phase of the tape. Each has an incoming and an outgoing transition by one chunk on the same cycle. These are finite-history witnesses. There is no assumption of an infinite ordinary Collatz trajectory carrying a periodic input.

For any nonempty subfamily let $D$ be the maximum, over the $n$ phases, of the integer diameter of the union of the retained cycle offsets at that phase. Diameter zero implies at most one tape. We will halve $D$ repeatedly at polynomial cost.

## 6. Controlling additive errors

For a fixed raw chunk $w$, concatenate the local paths (1), translating at each boundary by $A_{\rm next}-B_{\rm previous}$. These translations describe the offset identities, not an intervention in an ordinary orbit. Put $m_i=3^{Q_i}/2^i$ along the concatenated $K$ steps, starting with $m_0=1$, and let $\ell=\min_i m_i$. If $\epsilon_j$ is the parity at departure $j$, the final offset from $p$ is

$$
 f_w(p)+E,\qquad E=\frac M2\sum_{j=0}^{K-1}
                    \frac{\epsilon_j}{m_{j+1}},\qquad
 0\le E\le MK/(2\ell).                                           \tag{5}
$$

Indeed a single departure adds $\epsilon_j/2$ beyond its linear part, and subsequent slopes multiply to $M/m_{j+1}$. The same expression through a minimizing date, with $M$ replaced by $\ell$, gives error at most $K/2$ there.

Fix a phase and a chunk to be used either as the next actual chunk of the tested tapes or as one of the variants in (4). For $Y\ge1$, at most

$$
                       C_Y=(K+1)^2(Y+K+2)                         \tag{6}
$$

tapes in the subfamily have **any** tested starting offset with $\ell\le Y/D$, provided $D>0$. Group the bad paths by one minimizing date and the odd count there. The word is fixed, so the boundary translations contribute the same quantity at that date within each group. Indeed at every earlier slot boundary the cumulative clock and count are fixed by the raw symbols. The coefficient of the initial offset is $\ell$. Hence all integer values in a group lie in an interval of length at most $Y+K/2$. Each value determines the final offset by the common remainder of the path, so identifies at most one tape by §5. Summing proves (6). This is the minimum-multiplier argument of [PR 254, ROWS §4](https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/ROWS.md), applied at a chunk boundary.

At each phase test all possible actual chunks grouped by raw word, at most $2^t$. At the first two phases test all $2^t$ variants as well. Delete the union of bad tapes. At most $(n+2)2^t C_Y$ are deleted. Every surviving cycle offset satisfies

$$
                            E\le E_*=MKD/(2Y)                       \tag{7}
$$

for the indicated tests. If any tape remains, use its first two phases to obtain (4) for both $i$.

## 7. Halving and conclusion

For two surviving cycle offsets at a common phase let $x$ be their signed difference and $x'$ that of their successors. If all indicated errors obey a common upper bound $E_*$, then (3) and (4) show that

$$
        |x'-Mx|\le |\Delta|\eta+E_*
              \le \big(P\max(1,\rho^{-1})+1\big)E_* .
$$

At the first two phases the deterministic displacement difference is zero anyway. Let $D'$ be the maximum surviving diameter. Since every cycle point has an incoming and outgoing transition, use an incoming pair at maximum diameter for $M<1$ and an outgoing pair for $M>1$. Thus

$$
 D'\le \frac{P\max(1,\rho^{-1})+1}{|1-M|}E_*.
$$

For $t\ge1$, $M\max(1,\rho^{-1})\le\max(1,M)$ and $\max(1,M)/|1-M|\le P$ by (3). With $Y=2KP(P+1)$, (7) therefore gives $D'\le D/4$.

Before any deletion, (5) gives a crude simultaneous error bound $E_*=MK2^K/2$. Applying (4) and the same pair argument to the full family gives $D\le P(P+1)K2^K/2$. After $O(K+\log(k+2))$ rounds the integer diameter has reached zero or the family has disappeared. Therefore

$$
 2^{\Omega(d)}\le N
 \le 1+O(K+\log(k+2))(n+2)2^t C_Y
 \le \operatorname{poly}(d,k,R).
$$

Here $2^t\le4(R+1)^2$, and all polynomial degrees are absolute. Absorbing the polynomial in $d$ proves (2).

## 8. Boundary and checks

The proof demands a large number of offsets even after fixing a single canonical state. It does not show that this many different offsets require exponentially many **bits**. A linear number of extra bits can already store that many offsets. A natural next test is a construction preserving the forgotten part of the raw input without resetting it. The comparison in §4 would then have many distinct ending offsets available.

The accompanying checker tests the four local shift identities, the silent replacement, the affine algebra in rational arithmetic, and the covering calculation on small examples. These are finite checks only. The lower bound is a written argument for independent review.

