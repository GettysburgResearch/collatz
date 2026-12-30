# Prescribed translations and atypical disagreements

**Explore · PROPOSED.** Keep [Moving](Moving.md) throughout, in
particular $\tau<p<1$, with natural logs. This is an inverse result
with a converse. It characterizes the translations at subexponential
cost in terms of **one deterministic pair of words**. It leaves a
sparse arithmetic exclusion open. We include a reduction for the
error of decoding the first gap below zero drift.

## 1. The words

For two chronological binary words $W,W'$ of equal length $n$
and equal grade $h$, distinguish the dates at which

* the bits coincide, and
* their two numbers of ones **strictly later** coincide.

Call every other date exceptional. These include all dates inside
an excursion of the difference of running counts, even agreements
there. Split the distinguished dates into maximal contiguous runs
and record each length $r_i$ and grade $q_i$. Write
$$
       \mathcal C_p(W,W')=-\log(p^h(1-p)^{n-h})
                                      -\sum_i\log\binom{r_i}{q_i}.
                                                                    \tag{1}
$$
This is nonnegative. It is the negative log probability for
one independent driver to have the given bits at exceptional
dates and just the prescribed grades on the other runs.
If $\mathcal C_p=o(h)$, there are $o(h)$ exceptional dates,
$n=h/p+o(h)$ and
$\sum_i|q_i-pr_i|=o(h)$. Indeed each exceptional bit costs at
least $-\log\max(p,1-p)$, each run costs at least
$r_i D(q_i/r_i\Vert p)$, and the whole event implies grade
$h$ at length $n$, costing at least $nD(h/n\Vert p)$.
Apply Pinsker and Cauchy–Schwarz. The converse follows from
the binomial lower bound up to a factor $1+r_i$, continuity,
and $\sum_i\log(1+r_i)=o(h)$ for sublinearly many runs.

The key property is that replacing each distinguished run on
both arms by the **same arbitrary word of its grade and length**
preserves the rational difference $2^{-n}(B(W')-B(W))$.
Its own terms cancel, and later grades stay fixed for all
other terms. The $B$ here is the usual shortcut numerator in
Moving §2.

## 2. Exact criterion

For any translations $b_h$ modulo $3^h$, along any sequence of
depths tending to infinity,
$$
 \boxed{\begin{aligned}
    O_h(1,b_h)=e^{-o(h)}
        \quad\Longleftrightarrow\quad
        &\text{there exist pairs as in §1 with }\mathcal C_p=o(h),\\
        &B(W')-B(W)\equiv2^n b_h\pmod{3^h}.
 \end{aligned}}                                                   \tag{2}
$$
One may equally allow precision $h-o(h)$ on the right.
No distribution or count of solutions is required there.
In particular the number of translations at overlap at least
$e^{-f(h)}$, for any $f(h)=o(h)$, is $e^{o(h)}$. Indeed by
subsequence contradiction the required costs in (1) are
uniformly $o(h)$ at these translations. The exceptional masks
and bits, lengths and run grades together have only $e^{o(h)}$
possibilities by the same concavity bound, and determine the
translation.

To see sufficiency at full precision, place uniform mass on
all the simultaneous replacements in §1, each with weight
$p^h(1-p)^{n-h}$. Both projections are injective on this list,
so each marginal is dominated by the product law. Reversing
and continuing gives a coupling of mass $\exp(-\mathcal C_p)$
at the required address difference.

For the precision variant, first project both tapes to just
their first $j=h-o(h)$ **gaps** in outer-first order. Do not
retain bits farther in. From any paired prefixes, each next
address trit has two possible values by varying its next gap
between one and two, each of probability at least $p(1-p)$.
The two sets of two intersect after the required translation
in the group of size three. Thus we can retain a pair at a cost
of a factor $p(1-p)$ per extra trit, preserving marginal domination
by using just the selected child of each paired prefix.

## 3. Recovering a comparison almost all the way through

Here is the stronger necessity result used in (2). Start with
**any** subprobability coupling of mass $e^{-o(h)}$ on two
$h$-gap words with the required difference and each marginal
dominated by its product law. Use chronological words, padding
at the beginning by zeros to equalize lengths. Under its
normalization,
$$
                   \mathcal C_p(W,W')/h\to0
                         \quad\text{in probability}.             \tag{3}
$$
We can fix the two typical lengths as in Moving §4. More
generally every restriction below to typical values at polynomial
cost is legitimate in proving (3), since we can first condition
on any putative event of failure of positive probability along
a subsequence. All the resulting word marginals are dominated
by $e^{o(h)}$ times independent bits. Pad by $o(h)$ zeros as
in Moving.

Fix $0<\epsilon<1/4$. Use the suffixes of lengths
$0=L_0<\cdots<L_t=\lfloor(1-\epsilon)n\rfloor$, with $t$
fixed in terms of $\epsilon$ and all increments between
$\epsilon h/10$ and $\epsilon h/2$, possible by nearly equal
spacing. Fix both grades at every cut at typical values within
$o(h)$ of their means, at polynomial cost.

For a cut $L$ let $S,S'$ be the suffixes, $q,q'$ their grades,
$m=\min(q,q')$, $j=h-m$. Put $c=-b_h$ as a fixed integer lift.
Exactly as in Moving §4,
$$
     D_L=\frac{2^L c-B(S)+B(S')}{3^m}\in\mathbb Z,\qquad
                    H(D_L\bmod3^j)=o(h).
$$
The last conclusion uses only the two macroscopic sides of
the cut and the typical counts, not a bound on the representative.
At $L=0$ we already know $D_0$.

In fact $H(D_L)=o(h)$ at **every** mesh point. From $L$ to
$L+\Delta$ add pieces $A,A'$ on the left of the suffixes.
Then
$$
       3^{m_{\rm new}-m}D_{L+\Delta}
              = 2^\Delta D_L-3^{q-m} B(A)+3^{q'-m} B(A').
$$
For fixed $D_L$ the new integer varies in an interval of length
at most $2\Delta\, 2^\Delta 3^{o(h)}$, since the grade of
each added piece is $m_{\rm new}-m+o(h)$. This is below
$3^{h-m_{\rm new}}$ as $h-m_{\rm new}\ge\epsilon h+o(h)$.
Thus its residue and $D_L$ determine it. Induct through the
fixed mesh.

At the last cut apply Moving §5 with both coefficients one.
There are $o(h)$ mismatches in expectation in these suffixes.
Apply also the reading argument of Moving §6 to the **one**
class of matched runs with unequal later grades. The coefficient
of every remaining matched run vanishes identically. Within the
selected class the trit intervals are still disjoint and no
trit ceiling is needed thanks to the exact $D_L$.

If their total length is $M$, the same compression bound gives
$$
 LH(p)-o(h)\le (L-\mathbb E M)H(p)
                            +(1-p)(\log 2)\mathbb E M+o(h).
$$
It follows that $\mathbb E M=o(h)$. We have shown that for
every $\epsilon$ the expected number of exceptional dates on
the tested portion is $o(h)$ after fixing the typical values.
Consequently the fraction of exceptional dates converges to
zero in probability on the whole words. Otherwise first
condition on a fraction bounded below, choose $\epsilon$
smaller than half that bound and repeat the preceding argument.

To finish (3), on any alleged positive-probability failure one
may now retain only pairs with $o(h)$ exceptional dates. Their
masks, exceptional bits and run grades have $e^{o(h)}$
possibilities. For each choice with $\mathcal C_p\ge\delta h$,
the independent probability of the resulting driver words is
at most $e^{-\delta h}$ by (1). Sum and use marginal domination.
This proves (3), and hence necessity in (2).

## 4. Combining with a moving polynomial

For $P_h$ of bounded degree and **prescribed** offset $b_h$,
the following gives a deterministic criterion with no free
translation. By [Nonlinear](Nonlinear.md) first require
$$
 P_h(X)+b_h\equiv 3^r2^d X+c\pmod{3^J},
 \qquad c=P_h(0)+b_h,\quad J=h-o(h),\quad r+|d|=o(h)
$$
coefficientwise, $r\ge0$. Write $j=J-r$. Choose any possible
first $r$ gaps of the output, of total length $t=o(h)$ and
partial address $\beta$, subject to $\beta\equiv c\bmod3^r$.
Allow also $r=t=0,\ \beta=0$.

For this choice put
$$
     e=t+d,\quad u=\max(0,-e),\quad v=\max(0,e),\qquad
                b^*=2^{t-v}(c-\beta)/3^r.
$$
Require a pair in (2) at **full** depth $j$ and translation
$b^*$, with the last $u$ chronological letters of $W$ and last
$v$ of $W'$ all zero. Existence of these choices and pairs
is equivalent to subexponential overlap.

Indeed if a coupling exists we can fix the output prefix at
subexponential cost as in Nonlinear §4. For output tail $Y_1$,
$$
                2^{-v}Y_1=2^{-u}X+b^*\pmod{3^j}.
$$
The two padded tapes have product domination up to $e^{o(h)}$.
Use (3), preserving the pads. Conversely use the replacement
argument in §2 while preserving both pads. For a pad in a
distinguished run, fixing $a$ zeros costs at most a factor
$\binom{n}{a}$ there by counting subsets of zero places.
Only the final run can be cut partially by a pad (or the
single run crossing the inner pad boundary), and this factor
is $e^{o(h)}$ for $a=o(h)$. Erase the pads, project to $j$
gaps and attach the prescribed output prefix. This restores
the graph through depth $J$. To lift to $h$, extend one gap
on each arm, starting from depths $j$ and $j+r$ respectively.
The map $3^{-r}(P_h(X)-P_h(0))$ is integral with unit derivative
and has affine dependence with unit slope on each next trit
since $j\ge1$. The same two-of-three argument applies.
All the costs are subexponential.

## 5. A sparse arithmetic question for first-gap decoding

Let $P_h^{\rm err}$ be the minimum probability of incorrect
prediction of the first gap from $Z\bmod3^h$. At all biases
under consideration this tends to zero. In fact at entropy
rate $s=H(p)/p$,
$$
 H(g_1\mid Z\bmod3^h)
       =s-H(\mu_h)+H(\mu_{h-1})\downarrow0
$$
by conditioning on the first gap and using the rate for
the Cesàro mean. See [Green §3][green] for the earlier version
at $p=3/4$. We have the sharper equivalence
$$
 \begin{aligned}
      P_h^{\rm err}=e^{-o(h)}
      \quad\Longleftrightarrow\quad
         &\exists\, W,W'\text{ of equal length and grade }h,\\
         & B(W')\equiv B(W)\pmod{3^h},\quad
             W'_{n-1}\ne W_{n-1},\quad\mathcal C_p=o(h).
 \end{aligned}                                                   \tag{4}
$$
For necessity take two independent posterior samples given
the trits. Their first-gap disagreement probability is at
least $P_h^{\rm err}$, since the sum of squares of the
probabilities is at most the largest one. Restrict to these
pairs, pad and apply (3). Delete the common trailing zeros,
whose length is $o(h)$ after retaining typical first gaps by
geometric tails. This maintains the congruence since powers of
two are units. Removing that many zeros changes (1) by $o(h)$,
by the binomial factor bound in §4. The last bits now differ.
Conversely the replacements in §2 preserve the final mismatch
and force the same observation. At least one arm incurs error
for any deterministic rule, giving
$2P_h^{\rm err}\ge\exp(-\mathcal C_p)$.

There is an analogous criterion for the ordinary map fiber
$M_n$ of [Zero drift](ZeroDrift.md), at any fixed length
sequence $n\to\infty$ with variable grade. Namely
$\mathbb E(1-M_{n-1}/M_n)=e^{-o(n)}$ under iid chronological
parities if and only if the right side of (4) holds at those
lengths for some grades, with $\mathcal C_p=o(n)$.
For necessity take uniform siblings with replacement, restrict
to final disagreement and fix a typical grade. The trit is
the map constant by [Composite §4](../adversarial/Composite.md).
Project to the last $h$ ones to invoke (3), or use §3 directly
on the equal-length words. For sufficiency use the distinct
paired words of §2. Within any fiber with final-bit counts
$A,B$, uniform siblings disagree with probability
$2AB/(A+B)^2\ge\min(A,B)/(A+B)$. There are at most
$2\min(A,B)$ selected pairs in that fiber. This gives the
lower bound $\tfrac12\exp(-\mathcal C_p)$.

**Open.** [Lift][lift] excludes (4)'s sparse pairs at
$p>\log_3 2$. At $p=\log_3 2$ the stretched exponential
estimate in [Restart](Restart.md) does not give a linear
lower bound in (1). In the remaining interval
$\tau<p\le\log_3 2$, either construct the sparse pairs or
prove a uniform positive cost per trit. Even a negative
answer to their existence concerns a sampled address,
not the convergence of any individual integer.

[green]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/strike/GREEN.md
[lift]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/strike/LIFT.md
