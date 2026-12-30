# From common suffixes to a bounded entropy loss

**Explore · PROPOSED.** This uses the translated good-word exclusion
[Drift (10)–(12)](../cycle-obstruction/Drift.md). The basic
version is elementary. We obtain fast decoding, a finite formula
for the common mass at a rational map and a uniform error, on a
whole interval extending **below** real drift zero. Compare
[Lift][lift] for the stronger exponential error strictly above
real drift zero and [Offsets §5](Offsets.md) for the wider bias
range without an error rate. See [Returns](Returns.md) for
irrational coefficients and for moving isometries.

## 1. Two different clocks

Let $p$ be in a sufficiently small fixed closed neighborhood of
$\alpha=\log_3 2$ inside $(\tau,1)$, with $H(\tau)=\tau\log3$
and $\tau$ interior. Write
$$
       E(h)=C\exp(-c(\log h)^\lambda),\qquad \lambda=2.
$$
Constants may change at each use. The strengthened Drift estimate
with the inputs of [Sparse](../cycle-obstruction/Sparse.md) allows
$\lambda=2+1/9$ throughout. Logs are natural.

Write $\sigma$ for the law on $\mathbb Z_3$ of
$$
       Z=\sum_{i\ge1}3^{i-1}2^{-g_1-\cdots-g_i}
$$
for independent gaps of probabilities $p(1-p)^{g-1}$ on $g\ge1$.
Equivalently draw outer bits independently with bias $p$ and
compose the maps $F_e(x)=(3^e x+e)/2$, outermost first. A gap
ends with the next one and includes all zeros before that one.
For a **chronological** binary word $U$ of length $s$, grade $i$,
its last letter is outermost. Write
$$
 F_U(x)=\frac{3^i x+B(U)}{2^s},\qquad w(U)=p^i(1-p)^{s-i},
$$
using [Moving §2](Moving.md). Thus specifying $U$ means fixing
the first $s$ outer bits in reverse order. The remaining address
is independent with law $\sigma$ before any coupling.

Let $L(x)=2^d x+b$, $d\in\mathbb Z$, $b\in\mathbb Q\cap\mathbb Z_3$.
Write $b=u/v$ in lowest terms with $v>0$, and choose
$$
             t=\max(0,-d,\nu_2(v)),\qquad s=t+d.
$$
Thus $2^t b$ is integral at 2. Let $\mathcal P_L$ consist of all
pairs of chronological words $U,V$ of lengths $s,t$ such that
$$
             F_V=L F_U,\quad\text{equivalently}\quad
       i=j,\qquad B(V)-B(U)=2^t b,                              \tag{1}
$$
where $j$ is the grade of $V$. The empty word is allowed.
Each word occurs in at most one pair by parity bijectivity.
Both lengths can be increased by the same amount without
altering the common mass below.

For a coupling of two infinite bit tapes with both marginals
dominated by product measure, suppose their addresses satisfy
$Z'\equiv L(Z)\bmod3^h$ on its support. Then
$$
   \boxed{\quad\text{mass on pairs with }(U,V)\notin\mathcal P_L
                         \ \le E(h).\quad}                       \tag{2}
$$
This is uniform for
$|d|+\log(2+|u|+v)\le h^{1/10}$.
In particular, writing $\sigma_h$ for the depth-$h$ law,
$$
 \operatorname{ov}(\sigma_h,L_*\sigma_h)
 =\sum_{\mathcal P_L}\min(w(U),w(V))+O(E(h)).                    \tag{3}
$$
Lift the common measure on residues by conditional sampling
to prove the upper bound. For the lower bound use each pair
with a common independent tail, possible since the pairs have
no repeated projections. The same lower bound works at infinite
precision, where there is equality. The weights in each
minimum have the same ratio $(1-p)^d$ in the order $U,V$.

In particular (3) has empty sum for a nonzero integer
translation, or if the reduced denominator of $b$ has a nontrivial
odd part. For any other fixed rational 3-adic unit slope which
is not a power of two, [Moving §1](Moving.md) gives exponential
decay uniformly over offsets. That last assertion uses the
Rényi estimate. It holds also for varying rational unit slopes
of logarithmic height $o(h)$ that are never such powers, by
clearing denominators in Moving (1).

## 2. Proof without padding

After removing $U,V$ write $X,Y$ for the two remaining addresses.
Then
$$
             3^jY\equiv 3^i X+C\pmod{3^h},\qquad
             C=B(U)-B(V)+2^t b.
$$
Take $n=\lfloor h/2\rfloor$ further **bits** on each side
and put them in chronological order to form $w,w'$ of grades
$k,k'$. Under each dominating law they are unconditioned
independent bits. In particular the exceptional mass for
either word failing Drift's good set is at most $E(h)$ in
total. We do not need to condition on the two removed words.

Write $e=i-j$, $U_0/V_0=C/3^j$ with positive denominator in
lowest terms. The bounds of Drift (10) hold for large $h$,
since $|e|$ and the logarithmic height are $O(h^{1/10})$.
Indeed, $B(U),B(V)$ have log sizes $O(1+s+t)$.
To verify the congruence, first reduce
$$
       2^n C\equiv3^jB(w')-3^i B(w)
                          \pmod{3^{\min(j+k',i+k)}} .
$$
Here both exponents are below $h$. Multiply by $V_0$,
then divide by $3^{\min(i,j)}$, obtaining exactly Drift (10).

For two good words, Drift therefore gives suffixes $P,P'$ of the
same length $l\in[n^{1/4},n^{1/2}]$ and grades $q,q'$ such that
$$
             i+q=j+q',\qquad 3^j B(P')-3^i B(P)=2^l C .         \tag{4}
$$
As $C$ is integral at 2 the input residues
$-3^{-q}B(P)$ and $-3^{-q'}B(P')$ coincide modulo $2^l$.
Hence $P=P'$ by parity bijectivity. This forces $i=j$, then
$C=0$, proving (1) and (2). The same binary argument shows
directly that extending both lengths by the same amount in
(1) merely appends identical inner bits, leaving the sum in
(3) unchanged.

## 3. A bounded loss, with a limit

Let $Z_h=Z\bmod3^h$, $H_g=H(p)/p$. For some finite constant
$D_p$ and any $h>r\ge1$,
$$
 \begin{split}
    &\Pr(\text{error decoding the first }h-r
                   \text{ gaps from } Z_h)\le E(r),\\
    &H(g_1,\ldots,g_h\mid Z_h)=h H_g-H(Z_h)
                                  = D_p+O(E(h)).                 \tag{5}
 \end{split}
$$
For the first gap couple two independent posterior tapes given
$Z_h$. At $L=\mathrm{id}$ our proof of (4) uses $s=t=0$,
so their first $\lfloor n^{1/4}\rfloor$ outer bits agree outside
mass $E(h)$. Except for a geometrically small probability they
already include a one. Thus first-gap disagreement is at most
$E(h)$, and dominates the error of a maximum posterior predictor.
Peel off one predicted gap at a time. On correct earlier
predictions the predictor has precisely the trits it would have
given the true earlier gaps. The latter experiment has a fresh
tail by independence. Summing the first-error bounds over
remaining precisions above $r$ proves the first line with a
smaller exponential constant.

For the second line, specifying $g_1$ turns $Z_h$ into an
injective function of the remaining depth-$(h-1)$ trits.
Consequently
$$
        H(g_1\mid Z_h)=H_g+H(Z_{h-1})-H(Z_h)\le E(h).
$$
For the inequality encode the error flag then on error encode
the true gap with its product probabilities. The flag entropy
is at most the binary entropy of the error probability for
small errors. The expected cost of the gap on error is bounded
by Cauchy–Schwarz since the information in one gap has bounded
second moment. Both are absorbed in $E(h)$ by reducing $c$.
Sum over $h$, using $Z_0=0$ and that $Z_h$ is determined by
the first $h$ gaps. This proves (5) with
$D_p=\sum_{h\ge1}H(g_1\mid Z_h)$.
Every fixed number of gaps is recovered almost surely from
the complete address, so the address law has no atoms.

The bound concerns the **average** conditional entropy. It
permits arbitrarily atypical trits at a prescribed address.
Neither (2) nor (5) makes an actual positive orbit independent.

[lift]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/strike/LIFT.md
