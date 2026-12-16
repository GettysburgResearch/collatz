# Uniform control of the whole discounted trace at one target

**PROPOSED, assuming the joint fine-scale estimate (J) of [Source](SOURCE.md).** The clock differences of [Charge](CHARGE.md) are absolutely summable over **all depths** at a single target, uniformly after discounting cycle laps and dividing by the target. This gives alternative proofs of the fixed-target and moving-target limits in [Clock](CLOCK.md) and [Track](TRACK.md). The arguments here do not import a first-landing law or a pointwise ternary trace limit. Strict positivity of the trace on units, quantitative power bounds at large thresholds and the identification by a logarithmic component mean would still use additional inputs.

## 1. A single bound for every target

Keep all the notation of Charge. For a positive odd $z$ let $d(z)=1$ if $z$ is nonperiodic, and $d(z)=1-\lambda_z$ if $z$ is periodic, with $\lambda_z$ the product of $3v/(3v+1)$ around its odd cycle. In either case
$$
            d(z)\sum_{i\ge0:S^i x=z}W_i(x)\le1                  \tag{1}
$$
for every odd $x$. A first visit has weight at most one and any subsequent visits are discounted geometrically. Then, with the restriction on the right side of [Charge (1)](CHARGE.md), for every $A>0$,
$$
 \boxed{\quad
 \sup_z d(z)\sum_{i\ge0}\|D_{i,z}|_{x>Y}\|_1
                           \ll_A(1+\log Y)^{-A}\quad(Y\ge1).
 \quad}                                                        \tag{2}
$$

Take one interval in $[X,2X]$ and $j=\lfloor\epsilon\log_2 X\rfloor$ for a fixed $0<\epsilon<1/4$. The long clocks $T_j(x)>4j$ account for $O(X^{-\eta})$ in normalized count for some $\eta>0$, as proved in Source. By (1) their total contribution before any cancellation is at most twice that bound. For the early dates $0\le i<j$ on the other launches, a visit to $z$ is described by an inverse word of total at most $4j$. Each word identifies at most one launch. Counting all compositions of positive integers through $4j$, including the empty word, gives at most $2^{4j}$ such pairs of launch and visit date. Their cost is at most $2^{4j+1}/X$.

For the dates $i\ge j$, take the full interval without a clock restriction and group at $(s,w)=(T_j(x),S^j x)$. In this cell, the vector of signed contributions indexed by $(i,\text{clock})$ is $H_j(x)^{-1}$ times the vector with entries at $i=j+l$ given by
$$
       d(z)\mathbf1_{S^l w=z}\,W_l(w)\,
                 \delta_{s+T_l(w)}*K_x\qquad(l\ge0).
$$
Its norm apart from $H_j(x)^{-1}$ is at most two by (1) at $w$. For each fixed cell it has zero sum over $x\bmod3$. Apply [Source (4)](SOURCE.md) with the reciprocal weight $H_j(x)^{-1}$. Combining the bounds and summing the intervals above $Y$ gives (2), using (1) directly for any bounded initial range.

There is also the following useful version with the **entire predecessor set of depth one**,
$$
  \sup_z d(z)\sum_{u:Su=z}\sum_{i\ge0}\|D_{i,u}|_{x>Y}\|_1
                      \ll_A(1+\log Y)^{-A}.                     \tag{3}
$$
For a contributing visit $S^i x=u$ one has $S^{i+1}x=z$ and $W_i(x)\le(4/3)W_{i+1}(x)$. Thus (1) pays for all these visits at cost $4/3$. In the early count use the inverse word of length $i+1\le j$ at $z$. In the later vector include $u=S^l w$ as a coordinate and use the same bound at $w$. This proves (3).

## 2. The ordinary limit and the local clock

Iteration of the definition of $D$ gives the exact formula
$$
   Q_{n,z}=\pi_n+z\sum_{i=0}^{n-1}D_{i,z}*\pi_{n-i-1}.            \tag{4}
$$
At fixed $z$ the sum of the norms of $D_{i,z}$ is finite by (2) and (1) for $x=1$. Consequently
$$
  h(z):=1+z\sum_{i\ge0}\sum_sD_{i,z}(s)
       =\lim_n\rho_n(z)\ge0,\qquad
              \|Q_{n,z}-h(z)\pi_n\|_1\longrightarrow0 .           \tag{5}
$$
For the last assertion each fixed term is convolved with a clock differing in length from $n$ by a fixed integer. A fixed additional translation also changes this clock by $o(1)$ in norm as in Charge §3. Use summable domination over $(i,s)$.

The limit is harmonic. For $u_a=(2^a z-1)/3$ with $a\ge1$ giving an integer, one has $3\,2^{-a}u_a\le z$. From (4),
$$
 \sum_a3\,2^{-a}\sup_n\rho_n(u_a)
   \le 3+z\sum_{u:Su=z}\sum_{i\ge0}\|D_{i,u}\|_1<\infty
$$
by (3), treating $x=1$ separately. Thus $\rho_{n+1}(z)=\sum_a3\,2^{-a}\rho_n(u_a)$ passes to the limit by domination. Also $h(z)=0$ if $3\mid z$.

For fixed $B<\infty$ the central estimate is
$$
         \sup_{|s-2n|\le B\sqrt n}
          \left|\frac{Q_{n,z}(s)}{\pi_n(s)}-h(z)\right|\to0 .     \tag{6}
$$
Take a small fixed $\eta>0$. In (4) the terms $i\le (1-\eta)n$ divided by $\pi_n(s)$ are bounded in magnitude by $C_{B,\eta}z\|D_{i,z}\|_1$ since $\pi_n(s)\asymp_B n^{-1/2}$ and $\|\pi_m\|_\infty\ll m^{-1/2}$. For each fixed $i$ and shift $v$, $\pi_{n-i-1}(s-v)/\pi_n(s)\to1$ uniformly on this central window by Stirling's formula. Summable domination deals with all these terms.

For the later terms first omit the portion of $D_{i,z}$ from $x>e^{cn}$ at cost $O_{A,c,z}(n^{-A})$ in (4) before division, by (2). Here $c>0$ is a small fixed constant. For the other launches use $\|K_x\|$ coefficientwise, namely $|K_x(a)|\le2\pi_1(a)$. After convolution and multiplication by $z$, each launch at date $i$ costs at most
$$
  2\,3^i 2^{-s}\binom{s-T_i(x)-1}{n-i-1}
$$
at clock $s$, interpreted as zero outside the positive-clock range. Since $s\le3n$ for large $n$ and $0\le n-i-1\le\eta n$, the binomial coefficient is at most $(3e/\eta)^{\eta n}$. There are at most $ne^{cn}$ pairs to consider. Choose
$$
                c+\eta\log(3e/\eta)<\log(4/3).
$$
The resulting bound is exponentially small even after division by $\pi_n(s)$. This proves (6).

## 3. The uniform motion

Let $\mathcal A_Y$ be the union of forward odd orbits from the odd launches through $Y$. On its complement,
$$
          \sup_{n\ge0}\frac{d(z)\rho_n(z)}{z}
                 +\frac{d(z)h(z)}z\ll_A(1+\log Y)^{-A}.          \tag{7}
$$
Indeed the part of (4) from $x\le Y$ vanishes there, and $z>Y$. Apply (2) and then (5). This decay is weaker than the power bound obtained using additional inputs in [Front](FRONT.md).

For an escaping component $E$, take $y=y_E$, $z_m=S^m y$ and $t_m=T_m(y)$. Then
$$
   \boxed{\quad
    \sup_{n\ge0}
    \left\|\frac{Q_{n,z_m}}{z_m}
             -\delta_{t_m}*B_{E,m-n}\right\|_1\longrightarrow0 ,
           \qquad \frac{h(z_m)}{z_m}\longrightarrow p_E .
    \quad}                                                       \tag{8}
$$
In (4) divided by $z_m$, discard $\pi_n/z_m$ at vanishing cost. In each remaining $D_{i,z_m}$ restrict to $x\le Y$ at total cost bounded by (2) since $d(z_m)=1$. For the profile use [Charge (5)](CHARGE.md), restricting its signed array to the same initial launches. This costs $O_A((1+\log Y)^{-A})$ uniformly by Charge §2. For each retained $x\in E$ of class $C_k$, the unique visit to $z_m$ is at $i=m-k$ for all sufficiently large $m$, and $T_i(x)=t_m+v(x)$. The condition $i<n$ is exactly $k>m-n$, and $n-i-1=k-(m-n)-1$ is the convolution length in Charge (5). Thus the finite restrictions agree up to replacing $1/H_i(x)$ by its limit $1/H(x)$. This replacement costs $o_Y(1)$ as $m\to\infty$, independently of $n$. Other components do not contribute. First take $m$ large and then let $Y$ increase. For the second assertion take the total masses and then $n\to\infty$ using (5) and Charge (6).

The estimates above still allow a nonzero moving array. On the trajectory of a fixed launch the signed terms from that launch in (4) can remain of fixed size at a moving date, while (2) controls only the aggregate of the large launches. In particular no rate for the ordinary limit in (5) uniform in all targets follows.
