# Two cancellations in the individual octave of a renewal residual

**Explore · PROPOSED · source-qualified.** Use
[PR 237, TAO (1)][tao] and [PR 248, Pair (P)][pair].
The combination of two cancellations is adapted from
[PR 237, Fourier §§2–4][fourier]. The residual and its
translates arise in [PR 239, TWIST §§1–4][twist]. We keep
the full power $m^{-1/2}$ in the discrete squared norm,
removing the arbitrarily small power loss in TWIST (8).
A further application is [Spectrum](Spectrum.md).

## 1. Setup and result

Use $T(2m)=m,T(2m+1)=3m+2$, and $Q_k$ for the count of
odd departures in k steps. Let $|G(x)|\le1$ on the positive
integers satisfy
$$
        G(x)=e(a(x\bmod2))G(Tx),\qquad e(t)=\exp(2\pi i t)
$$
above a fixed cutoff, where a is real. This includes first-hit
clock twists. Constants can depend on the cutoff. Put
$\gamma=\log_2 3$ and
$$
 B(t)={\bf1}_{t\ge0}G(\lfloor2^t\rfloor),\qquad
 R(t)=B(t)-\tfrac12 B(t-1)-\tfrac12 e(a) B(t-1+\gamma).
$$
For any real $l\ge-2$ let $R_l(v)=R(l+v)$ on $0\le v<1$.
Use $\widehat R_l(n)=\int_0^1 R_l(v)e(nv)\,dv$. Let the
integer band $I_m$ have $2^m\le|n|<2^{m+1}$ for $m\ge1$,
and $|n|<2$ for $m=0$.

For every A,
$$
   \boxed{\quad \|\widehat R_l\|_{\ell^2(I_m)}
       \ll_A (1+|l|)^{-1/4}(1+|m-l|)^{-A} .\quad}               \tag{W1}
$$
Consequently the residual coefficients
$C(n)=\int_{\mathbb R} R(t)e(nt)\,dt$ satisfy
$$
                   \sum_{n\in I_m}|C(n)|^2\ll(1+m)^{-1/2}.      \tag{W2}
$$
The series of octave integrals converges absolutely for each n,
by (W1). The same proof works on partial intervals of v,
ensuring ordinary improper convergence. To get (W2), sum the
norms in (W1) over integral $l\ge-2$.

## 2. High frequencies and the elementary norm

Take $l$ large and write $x=2^{l+v}$, $X=2^l$.
The function $R(\log_2 x)$ is constant on each
$[j/3,(j+1)/3)$ for integral j. For a positive proportion
estimate it is enough to use uniform x on $[X,2X)$ since
the log weight has bounded density relative to it.
In the chart $x=2b+u$, $0\le u<2$, the terms are
$G(2b+\lfloor u\rfloor)$, $G(b)$, and
$e(a)G(3b+\lfloor3u/2\rfloor)$ with the indicated coefficients.
Replace the first by its one-step successor times its phase.
Each comparison is between $G(b)$ and $e(a)G(3b+c)$
with a bounded integer c. A counted merger by
$\lfloor l/3\rfloor$ dates gives equality, since both paths
stay above the cutoff. The exceptional probability is
$O(l^{-1/2})$ by Pair (P) and counting complete periods
of the binary input b. Thus
$$
                           \|R_l\|_2\ll (1+l)^{-1/4}.             \tag{W3}
$$
There are $O(1+X/\sqrt l)$ possibly nonzero elementary
intervals, hence at most this order of jumps including the
seam. For $m\ge l$ use translation by $2^{-m-2}$ on the
circle. On $I_m$ its difference multiplier is bounded below
in modulus. A shift can change values only when crossing a
jump, so the squared band cost is $O(2^{l-m}/\sqrt l)$.
For bounded l use boundedness and boundedly many jumps.
This proves (W1) on this side.

## 3. Low frequencies

Now let $m<l$ with $l-m$ large,
$k=\lfloor(l-m)/8\rfloor$, $D=2^{k+1}$.
Use whole intervals $[Db,D(b+1))$ in $[X,2X)$.
For one of these the **ordinary** x integral is
$$
 \int_{Db}^{D(b+1)} R(\log_2 x)\,dx
   =\frac{e(a)}3
       \sum_{s=0}^{3\cdot2^k-1}
          (3{\bf1}_{s\equiv2\bmod3}-1)G(3\cdot2^k b+s).          \tag{W4}
$$
Indeed the even terms of $G(\lfloor x\rfloor)$ cancel
the half-argument integral, leaving exactly the odd selection
minus one third of the full list.

The first k steps in the latter sum stay above the cutoff.
At residue s put $d=Q_k(s),w=T^k s$ with $T(0)=0$. The
test in (W4) is exactly $e(ad)G(3^d(3b)+w)$.
If $c_{d,w}$ are the sums of trit signs within labels then
$$
            \sum c_{d,w}=0,\qquad
            \sum |c_{d,w}|\ll_A D(1+k)^{-A}
$$
by TAO (1) on the interval excluding zero, adding back the
one residue. Here $k\ge\lfloor\log_2(3\cdot 2^k-1)/4\rfloor$
and phases may be chosen per label. Subtract $G(3b)$
inside every group. For each d,w this difference vanishes
except on a proportion $O((1+k)/\sqrt l)$ of b by Pair (P).
Indeed $w\le \exp(O(k))$ by the affine formula, $3b$ has
unit binary slope and there are $\gg 2^{l-k}$ consecutive
values of b. Use horizon $\lfloor l/3\rfloor$ with complete
binary periods up to negligible end losses. All starts for
this comparison are $\gg 2^{l-k}$.

Thus the x mean in each block has supremum bounded by
$O_A((1+k)^{-A})$ and mean absolute value over blocks
$O_A((1+k)^{1-A}/\sqrt l)$. Its root mean square over
blocks is $O_A((1+k)^{-A}/l^{1/4})$ after increasing A.
The same bound holds for the block means in dv, using that
the log weight varies relatively by $O(D/X)$ and (W3).
On at most two incomplete blocks just use boundedness,
costing $O((D/X)^{1/2})$ in the norm.

Subtract on each v block its dv mean. The remaining function
has a primitive vanishing at all block boundaries and of
$L^2$ norm at most $O(D/X)\|R_l\|_2$ by Cauchy–Schwarz on
each block. Its derivative therefore costs on band $I_m$
at most $O(2^mD/X)\|R_l\|_2$ by Parseval. This proves (W1).
For any partial interval the only additional changes are two
possible new endpoints in §2 and two partial blocks here.

[tao]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[fourier]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/FOURIER.md
[twist]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/TWIST.md
