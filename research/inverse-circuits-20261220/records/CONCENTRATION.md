# A Gaussian tail up to the last strict record

**PROPOSED, SOURCE-QUALIFIED.** Use [Flux §§1–3](FLUX.md) with its map, score and cutoff. We use (5)–(7) there. In particular this uses the translated comparison in [PR 248, Renewal (14)][renew]. No stopping-time assumption, angular correlation theorem or estimate on other cycles is needed.

Take X uniform on the ordinary integer octave $[2^n,2^{n+1})$ above L. Let J be the time of its last record above L, including time zero. Write $Y=T^J X$. The maximum here uses **every intermediate date**, including times between strict records. For constants $C,c_1>0$ depending only on the fixed parameters,
$$
 \Pr\left(\max_{0\le i\le J}|Q_i(X)-i/2|\ge u\right)
       \le C\exp(-c_1u^2/n),\qquad u\ge0.                        \tag{1}
$$
Also
$$
  \Pr\left(\left|J-\frac{n-\log_2 Y}{\mu}\right|\ge u\right)
               \le C\exp(-c_1u^2/n).                            \tag{2}
$$
These are upper bounds. No sharp Gaussian constant in the exponent is claimed. The estimate gives an exponential bound at every fixed linear displacement. A bound smaller than every inverse polynomial on the incoming recurrence alone would lose this feature.

## 1. Starting a short block at a record

Let $\ell_0=\log_2(1/\kappa)>0$. For fixed v let $R_v$ denote that v is a strict record with $T^vX>L$, including $v=0$. For a set E of binary parity words of length m we claim
$$
 \Pr(R_v,\ T^vX\ge 2^m,\ \text{next m letters in E})
                              \le C |E|\,2^{-m}.                  \tag{3}
$$
To see the required uniformity over grades, put $W_{v,j}(z)=zH_{v,j}(z)$ for $z>L$. The proof of Flux (7) actually gives
$$
     \sum_j\sup_{z>L}|W_{v+1,j}(z)-
                    (W_{v,j}(z)+W_{v,j-1}(z))/2|\ll_B(1+v)^{-B}.
$$
Indeed the block discrepancy, small-score count and weight replacement estimates there hold per grade uniformly in z. Thus $\sum_j\sup_z W_{v,j}(z)\le C$, by iteration or convolution. This order of supremum and sum is important.

Fix $Q_v=j$ and $T^vX=z$. Its contribution to probability is at most $2H_{v,j}(z)$ since $X<2^{n+1}$. By Flux (6) the possible z lie in
$$
                 [2^{n-v}3^j,\ C_2\,2^{n-v}3^j].
$$
Restrict to $z\ge2^m$. In this interval of bounded ratio, the sum of $1/z$ for which the next m letters lie in E is $O(|E|2^{-m})$. This follows by the parity bijection on every complete period of $2^m$ integers, bounding an incomplete period by a full one. Sum over j to obtain (3). This gives an absolute estimate even for very rare E. No conditional independence between blocks is being asserted.

## 2. A prescribed time inside a long gap

Write $Z_i=Q_i-i/2$. Choose an integer $D>1+1/\ell_0$. For arbitrary $s\ge0$, $h\ge1$, $w\ge0$,
$$
    \Pr(J\ge s+Dh,\ |Z_{s+h}-Z_s|\ge w)
                    \le C\exp(-c_3w^2/h).                        \tag{4}
$$
On this event let v be the last record at or before s and put $r=s-v$. We have $T^vX\ge2^{\ell_0(r+Dh)}$ by Flux (5). During the first r steps after v the score never exceeds its value at v. In particular for $k=\lfloor\min(\ell_0,1)r\rfloor$ the number of odd letters in those k steps is at least $\theta k$. Using (3) and the binomial tail, the cost for each r is at most $C\exp(-c_4r)$. Small r are covered by increasing C.

If $r+h\le\ell_0(r+Dh)$, apply (3) also to the first $r+h$ letters, testing only the last h. This gives the second bound $C\exp(-2w^2/h)$ for that r by the fair binomial estimate. Take the geometric mean of the two upper bounds and sum over r. In the complementary case $r>c_5h$ by the choice of D. Sum just the first bound, which is enough since $w\le h/2$ on a nonempty event. This proves (4). It avoids paying a factor of order n for choosing a previous record.

## 3. All dates at once

By Flux (5), $J\le(n+1)/\ell_0$. Take N a power of two enclosing this horizon with $N=O(n)$. Test every aligned dyadic interval $[s,s+h)$ inside $[0,N)$, where h is a power of two, at threshold $w_h=u(h/N)^{1/4}$. By (4) the chance of any violation on a block with $s+Dh\le J$ is at most
$$
           C\sum_{k\ge0}2^k
                  \exp(-c_3(u^2/N)2^{k/2})
           \le C'\exp(-c_6u^2/N) \quad (u\ge\sqrt N).             \tag{5}
$$

For any $i\le J$, partition $[0,i)$ by starting with $[0,N)$, discarding parts outside the prefix, taking a whole block as soon as $s+Dh\le i$, and otherwise bisecting until length one. Use the trivial bound $1/2$ for untested singletons. At each length at most $2D+2$ blocks are taken. Indeed each parent that needed subdivision and met the prefix started in $(i-2Dh,i)$ for children of length h. Thus on the good event
$$
              |Z_i|\le (2D+2)\big(1+\sum_{h=1,2,4,\ldots,N}w_h\big)
                        \le C_D u
$$
simultaneously for all such i. Rescaling u and enlarging C for small u proves (1). Finally $\log_2 X=\mu J-\gamma Z_J+\log_2 Y+O(1)$ by Flux (6), giving (2).

## 4. What was stopped

The existence of a record **after** a tested block forces enough binary digits before it. This is the reason for the factor D in (4). Extending (1) to all times after J by the same reasoning would be invalid. Even a path already at 1 has its own fixed parity pattern afterwards. In [Deadlines](DEADLINES.md) we treat the time after J as the remaining time of one ordinary integer, with no randomness assumption about its orbit.

[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
