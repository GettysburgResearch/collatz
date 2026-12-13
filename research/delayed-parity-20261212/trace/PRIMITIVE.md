# Sharp logarithmic decay and a product formula for parity profiles

**PROPOSED written theorem.** Use the simultaneous real and
ternary series and the notation of [JOINT](JOINT.md). For positive
odd h prime to three write
$$
        B_s(h)=F_s(h/2,h/2),\qquad G_h=\sum_s B_s(h).
$$
Thus $G_h=C_h$ of [SIGNED](SIGNED.md), the parity profile
constant of [Wren and Weaver, Paper 95](https://rstation.ai/problems/collatz/papers/95)
as identified in
[PR 229, Profile (3)](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Profile.md).
We claim
$$
 \boxed{\displaystyle
        |G_h|\le\sum_s |B_s(h)|\ll\frac1{1+\log h}.}              \tag{1}
$$
The implied constant is ineffective. Here and below the
restriction $3\nmid h$ matters since $G_{3h}=G_h$.

For fixed positive a and b prime to six and integers $k=k(n)$
with $(2k-n)/\sqrt n\to z$ finite, let
$h_n=2^{n+1}a+3^k b$. Then, with $\varphi$ the standard
normal density,
$$
 \boxed{\displaystyle
           n G_{h_n}\ \longrightarrow\
                     -2z\varphi(z) G_a G_b .}                    \tag{2}
$$
In particular (1) is sharp. Take $z=1$ and $a=b$ with
$G_a\ne0$, available by PR 229, Profile or [SIGNED (1)](SIGNED.md).
The sequence has $\log_2 h_n=n+O(1)$ and consecutive ratios
tending to two. It follows also that
$\sup_{h\ge H,\ (h,6)=1}|G_h|\asymp 1/\log H$ for $H\ge2$.
The ingredients for (1) are [mixed character decay](JOINT.md)
and [SEPARATION (1)](SEPARATION.md), including the classical
Subspace Theorem for the latter. No unverified parity conjecture
is assumed.

## 1. Localization to one index

Put $L=1+\lfloor\log_2 h\rfloor$. We prove for every $A>0$
and all r,s,
$$
      \min(|B_r(h)|,|B_s(h)|)
             \ll_A L^{-1}(1+|r-s|)^{-A}.                         \tag{3}
$$
The individual bound $O(1/L)$ follows from JOINT (3) with
initial pair $(h/2^L,h/2^L)$ and $L-1$ steps for $L\ge2$.
If $D=|r-s|>L$, one of the two indices has distance at
least $D/2$ from the center $-(L-1)/2$. JOINT (3) with
exponent $2A$ then gives (3), also using JOINT (4) for
$L=1$.

For $10\le D\le L$ expose the outermost $m=\lfloor D/5\rfloor$
fair bits of the series. Write their affine map as
$(3^q v+C)/2^m$ in application order. They are uniformly
random chronological words. As a phase in turns,
$$
   3^s h C/2^{m+1}-\{3^s h C/2^{m+1}\}_3
                = [3^s h C]_{2^{m+1}}/2^{m+1}\pmod1 ,
$$
using inversion of three on the right. Indeed subtracting the
ternary fractional part leaves a dyadic rational, and the
subtracted fraction has odd denominator so has zero numerator
modulo $2^{m+1}$ after multiplication by $2^{m+1}$. Hence
$$
 B_s(h)=\sum_{q=0}^m M_{m,q}(3^{s+q}h)\,
                 F_{s+q}(h/2^{m+1},h/2^{m+1}),                   \tag{4}
$$
where
$$
 M_{m,q}(l)=2^{-m}\sum_{w:Q_m(w)=q}
                 e\left([3^{-q}l C_w]_{2^{m+1}}/2^{m+1}\right).
$$
These are the negatives of the masked sign coefficients of
SEPARATION §1. In particular $\sum_q |M_{m,q}(l)|=a_m(l)$
for a **fixed** odd residue l. All the F factors in (4)
are $O(1/L)$ by JOINT (3), since $L-1-m$ dyadic steps remain.

Assume $r>s$. For any choices of grades $q,q'$ the two
frequencies $3^{r+q'}h$ and $3^{s+q}h$ are related modulo
$2^{m+1}$ by multiplication by $3^{D+q'-q}$, an exponent
between $4m$ and $8m$. In particular this holds for the
respective grades maximizing the absolute values of the M
factors. By SEPARATION at least one of the two maxima
is $O_A(m^{-A-1})$. Summing the corresponding row proves
(3). Bounded D uses the individual estimate.

Take $s_*(h)$ maximizing $|B_s(h)|$ (any index if all
vanish). The maximum exists by the tails in JOINT. Then
$$
              |B_s(h)|\ll_A L^{-1}(1+|s-s_*|)^{-A}.              \tag{5}
$$
This is a bounded-width localization, with an index
depending on the numerator. Summing proves (1).

## 2. Two separated contributions

For each fixed integer d we prove
$$
 n B_{d-k}(h_n)\ \longrightarrow\ -2z\varphi(z)G_a B_d(b).
                                                                    \tag{6}
$$
By additivity of the character, the random phase is the
product of the characters for $F_{d-k}(2^n a,2^n a)$ and
$F_d(b/2,b/2)$ on the **same** sample. Expose the outermost
$m=\lceil C\log n\rceil$ bits with C a sufficiently large
constant. For the second character keep only their intercept
$C_w/2^m$, discarding the scaled remaining series.
In mean modulus the real error is
$$
    O_{b,d}\left(\mathbb E\sqrt{3^{Q_m}2^{-m} R'}\right)
         \ll_{b,d}\left(\frac{1+\sqrt3}{2\sqrt2}\right)^m
$$
by the square-root moment. The trit character is unchanged
when $Q_m+d\ge0$, and the other event has exponentially
small probability in m for fixed d. Thus the combined
error is $o(1/n)$.

For the first character the exposed intercept contributes
exactly one, since $2^{n-m}a C_w$ is an integer and powers
of three use the diagonal character. Its remaining
conditional expectation is
$$
              F_{d-k+Q_m}(2^{n-m}a,2^{n-m}a).
$$
After multiplication by n this tends to
$-2z\varphi(z)G_a$ uniformly for $0\le Q_m\le m$ by
[SIGNED (12)](SIGNED.md). Indeed
$(2(k-d-Q_m)-(n-m))/\sqrt{n-m}\to z$ uniformly.
Taking expectations gives (6).

To justify summing, first observe for **any** sequence
$|d_n|\to\infty$ that $n B_{d_n-k}(h_n)\to0$.
Pass to subsequences on which $d_n/\sqrt n$ has an extended
real limit w. When w is infinite this follows from JOINT (3)
and the center $-n/2+O(1)$ for $h_n/2$. For finite w,
expose $m=\lceil n^{3/4}\rceil$ bits instead. In the real
error the multiplier $3^{d_n/2}$ is at most exponential
in $O(\sqrt n)$, and the exceptional trit probability
is still exponentially small in m. In the first character
$Q_m=m/2+o_{\Pr}(\sqrt n)$, so the scaled conditional
expectation tends in probability to
$-2(z-2w)\varphi(z-2w)G_a$ by SIGNED (12). It is uniformly
bounded by JOINT (3), so it may be replaced by that constant
in mean. The remaining expectation is $B_{d_n}(b)+o(1)$,
which tends to zero. This proves the observation.

Finally along any subsequence take a further one on which
$s_*(h_n)+k$ stays bounded or tends to infinity in absolute
value. In the bounded case (5) supplies a summable majorant
in d for (6). In the unbounded case the observation implies
$n\sup_s|B_s(h_n)|\to0$. All the limits in (6) are then
zero, and (5) centered at the moving maximum shows that
$n\sum_s |B_s(h_n)|\to0$ too, by dominated convergence
in $s-s_*(h_n)$. This gives (2) in both cases.
