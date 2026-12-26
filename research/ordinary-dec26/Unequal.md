# An information bound from unequal parity intervals

**Explore · PROPOSED.** Take the positive shortcut $T(2x)=x$,
$T(2x+1)=3x+2$. Use the distinct paths or primitive cycles and
subsequential limits of [Endpoint](Endpoint.md), including the
optional conditioning on the leading real digits in §5 there.
No further arithmetic input is used. In particular, the only
separation estimate below is the fixed-parameter application of the
rational Subspace Theorem in Endpoint §2.

Let $h$ denote any one of those profiles on $[0,1]$, normalized
by the available width in bits. Suppose the stationary parity law
misses a word of length $l$. For example, a fixed ratio between
maximum and minimum height forbids sufficiently many successive
even departures. Put
$$
 D(s)=h(1)-h(1-s),\qquad d(s)=D(s)/s.
$$
Then for positive constants $c,C$ depending only on $l$,
$$
 \boxed{\displaystyle
 d(s)\le C\exp\big(-c(\log(1/s))^{1/3}\big)\qquad(0<s\le1).}       \tag{1}
$$
This rules out, for example, all inverse powers of the logarithm as
lower bounds on the remaining entropy per new digit along a sequence
of relative widths tending to zero. In particular
$\sum_{j\ge1}j^A d(2^{-j})$ is finite for every fixed $A$.
The order of limits matters. The theorem gives no finite-height
threshold for the individual parity bits.

The argument uses one short unknown interval against an interval
of variable, usually much larger length. Accordingly it will be
important that in the next lemma there is **no** cost for information
between the sum and the larger summand V.

## 1. A one-sided inequality for binary addition

Let $W=U+V$ in $\mathbb Z/2^m$, and condition on arbitrary finite
data $K$. Suppose that on reading each full $l$-bit window of W from
the low end, a specific value depending on K and the preceding
low bits of W occurs with probability at most $\epsilon$. This
probability is **averaged** over those data, separately for each
window. For a forbidden parity word of an ordinary state, the value
is given by the bijection of residues with parity prefixes.

Write
$$
 B=\mathsf I(U;V\mid K)+\mathsf I(U;W\mid K).
$$
There is a constant $A_l$ such that
$$
 \frac{\mathsf H(U\mid K)}m
 \le \frac{l}{m}+
 H_2\!\left(\min\left\{\tfrac12,A_l(B/m+\epsilon)\right\}\right).
                                                                    \tag{2}
$$
Here $H_2$ is binary entropy. All information measures use base two.

First work on $\mathbb Z/M$, $M=2^l$, without conditioning, allowing
a fixed carry in the sum. Let $b=I(U;V)+I(U;W)$, and let $p$ be the
smaller of the two parity probabilities of U. We claim
$p\le C_l(b+\Pr(W=w_*))$ for any $w_*$. Assume $p>0$.
For each parity choose a value u of that parity on which the sum
of the two divergences of the conditional V and W laws from their
marginals is at most $b/p$. This is possible by averaging.
By Pinsker, for either choice the W law is within
$2\sqrt{b/p}$ in total variation of the translate of the V law
by u plus the carry. Thus the W law differs from its translate by
an odd step by at most $4\sqrt{b/p}$. That step generates the group.
Averaging over its first M multiples puts W within
$4M\sqrt{b/p}$ of uniform. If $\Pr(W=w_*)<1/(2M)$ this implies
$p\le64M^4b$. Otherwise the claimed bound is immediate.

For a window starting at bit j condition on $K,U_{<j},V_{<j}$,
where the subscript indicates all lower digits. These determine
the carry and the forbidden value. Use the preceding bound and
average the smaller parity probabilities. For any one starting
offset modulo $l$, the sum of the local $I(U_{\rm win};V_{\rm win})$
with this conditioning is at most $I(U;V\mid K)$ by the chain rule,
including any initial or final partial windows in the partition.
For the other mutual information use
$(U_{<j},V_{<j})\leftrightarrow(U_{<j},W_{<j})$. The analogous
bound is $I(U;W\mid K)$. Summing over offsets costs a factor $l$.

To bound the entropy with the extra prefix $V_{<j}$ removed costs
at most $I(U;V\mid K)$ in total, by the chain rule on single bits.
For the bits with the finer conditioning, Jensen gives $H_2(\min(1/2,C_l(lB/m+\epsilon)))$
for the first part with uncovered digits counted separately. For
$x\le1/4$, $H_2(2x)-H_2(x)\ge c_0x$ for some absolute $c_0>0$
by integrating the derivative over $[x,3x/2]$.
Increase $A_l$ sufficiently to absorb the charge and use the trivial
bound one when the argument is capped. This proves (2).

## 2. The cost of a short interval

Work first at rational widths. Write H for the available bit length
after any leading digits have been specified. Fix $s=1/r$ and
$m=\lfloor H/r\rfloor$, with r a fixed integer. Use the first r
blocks and one observation of length m starting j blocks after
their end, exactly as in Endpoint §2. Average j uniformly from 1
to J and take the normalized entropy limits, first as H tends to
infinity and then along $J\to\infty$. Pass to common subsequences
for the finitely many observations at each J.

Let $g(t)$ be the resulting entropy **divided by H** of the remote
observation given the first $(1-t)r$ blocks and any leading digits.
Use $t=0,s,2s,\ldots,1$. Always include the lag j as side information.
Then
$$
            0\le g(t)\le s,\qquad g(s)\ge D(s) .                 \tag{3}
$$
The second bound is the last-term separation estimate (4) of Endpoint,
used at each fixed lag. The limit as J grows allows shifting the
conditioning interval by any fixed number of blocks at no cost,
since at most that many summands of size $\le s$ change in the
lag average. The conditional version uses the change of origin
for the leading digits from Endpoint §5.

Take the first $tr$ blocks as A, the last **one** as B, and their
intervening blocks as M. Here $s\le t\le1-s$. Give the remote
addition formula (3) of Endpoint the side data K consisting of M,
the lag, the arithmetic auxiliary data and any leading digits.
The arithmetic data cost $o(H)$ for each fixed r,J. Let U be the
contribution of B, V the contribution of A plus the known terms,
and W their sum, the observed ordinary residue. Then in the same
successive limits
$$
\begin{aligned}
 \mathsf H(U\mid K,A)/H &\longrightarrow g(s),\\
 \limsup \mathsf I(U;V\mid K)/H
   &\le D(t+s)-D(t)-D(s),\\
 \limsup \mathsf I(U;W\mid K)/H
   &\le g(t+s)-g(t).
\end{aligned}                                                     \tag{4}
$$
Indeed given A we can replace U by W. For the second line bound by
the conditional information of A and B given M and the leading
digits, at cost $o(H)$, then subtract the four interval entropies.
For the third line U is determined by B and K. Conditioning on B
leaves the entropy of W at the shifted conditioning interval
of length $1-t$. The full conditioning interval without B has
length $1-t-s$.

The parity prefix of the observed residue has the same window
frequencies as the sampled path up to an error tending to zero,
uniformly in the window within these fixed parameters. Thus (2)
applies with $\epsilon=o(1)$. For any integer N with $2Ns\le1$,
average (4) over $t=Ns,(N+1)s,\ldots,(2N-1)s$. The last line
telescopes to at most $s/N$, and the second to at most
$s(2d(2Ns)-d(Ns)-d(s))$. By convexity of D, d is nondecreasing.
Consequently for some t the total of the last two bounds, divided
by s, is at most $2(d(2Ns)-d(s))+1/N$. Apply (2) at that t using
$H(U\mid K)\ge H(U\mid K,A)$. We obtain
$$
 d(s)\le H_2\!\left(\min\{1/2,
             A_l(2(d(2Ns)-d(s))+1/N)\}\right).                   \tag{5}
$$
This is a constraint even if the entropy at earlier times is
strictly below the entropy of independent blocks.

## 3. Summing across scales

For $0<u\le1$ the inverse of binary entropy on its increasing branch
is at least $c_1u/\log(e/u)$ for an absolute $c_1>0$. This follows by
substituting a small multiple of $u/\log(e/u)$ in
$H_2(x)\le x\log_2(e/x)$. Work on dyadic s. Whenever $d(s)>0$ take
N the least power of two at least
$C_l'\log(e/d(s))/d(s)$, with $C_l'$ sufficiently large. Either
$2Ns>1$ or (5) gives
$$
 d(2Ns)\ge d(s)\left(1+\frac{c_l'}{\log(e/d(s))}\right).
$$
Start at $s=2^{-k}$ with $L=\log(e/d(s))$. Each successful step
multiplies d by at least $1+c_l'/L$, so there are at most $O_l(L^2)$
of them. Each uses $O_l(L)$ dyadic levels, including the last
attempt which overshoots width one. Hence $k=O_l(L^3)$.
This proves (1) on dyadic widths, and monotonicity gives the rest.

**What is still missing.** For $h(t)=\min(\alpha t,d_*)$ with
$0<d_*<\alpha<1$ the tail is exactly flat at sufficiently small
widths. The asymptotic bound (1) alone cannot exclude such profiles.
It does not prove a universal drift or rule out any given finite
cycle.
