# A local bound for observing a trajectory at one date

**PROPOSED.** Use the shortcut $T(2x)=x$, $T(2x+1)=3x+2$. This proof uses only the written [one-block comparison, Renewal §2](../flip_audit/RENEWAL.md) as an analytic input. No eventual mean, assumptions on multiple trajectories or estimate on delays to 1 are used. The argument depends on summing the **errors** in that comparison against the same observation budget as the main term.

## 1. Observation budget

Let $X$ be uniform on the integers $[2^n,2^{n+1})$, $n\ge1$. An observation consists of functions $0\le F_j(x)\le1$ on positive integers with
$$
 F_{j+1}(x)\le F_j(Tx),\qquad \sup_x\sum_j F_j(x)\le H .
 \tag{1}
$$
Use either all integer indices or just nonnegative indices, with the inequality on the indicated domain. For example the indicator of first visiting a specified target at date $j$ satisfies (1) on nonnegative indices with $H=1$. We allow a different system at each size. The bounds below have absolute constants, subject to the uniformity in the one-block input.

* **All integer indices.** For every $t\in\mathbb Z$,
$$
                     \mathbb E F_t(X)\ll H/\sqrt n .             \tag{2}
$$
* **Nonnegative indices.** If $F_0(x)=0$ for $x>Y$, $Y\ge1$, then uniformly for every $t\ge0$,
$$
             \mathbb E F_t(X)\ll (H+\log(2Y))/\sqrt n .          \tag{3}
$$
Without any support condition we also have $\mathbb E F_t(X)\ll H/\sqrt n$ when $t\ge5n$.

The distinction matters. With nonnegative indices alone, $F_j=1_{\{j=0\}}$ forbids a bound of the form (2) at every date. In particular (3) does not say that there is a small probability of a visit *by* t. On an escaping component a clock measuring shortcut date from a fixed origin extends through negative indices. In that case (2) has no dependence at all on the height of the state being sought.

## 2. A finite family of comparison laws at each scale

Extend the observations to zero by zero. It suffices to bound the mean on $[0,2^{n+1})$, at cost two by positivity. Put $\gamma=\log_2 3$ and $\mu=1-\gamma/2$. Use a model state $(V,a,b)$ at elapsed time $s$, with input law
$$
     3^a U+b,\quad U\text{ uniform on the integers }[0,V),
       \quad 0\le b<3^a,\qquad l=\lceil\log_2 V\rceil.
$$
Start with $(2^{n+1},0,0)$. As in Renewal, continue while $l\ge M$ for a sufficiently large **absolute constant** M. Use $K=\lfloor l^{1/10}\rfloor$ and take $l$ steps. For nonnegative indices also stop if $t-s<l$. When analyzing visits to model states we can ignore this last rule and dominate the visited set by the one without it.

In the model choose a fresh fair word of length $l$ with count $q$. Drop the transition if $q\notin[.45l,.55l]$. Choose the new low-trit residue $b'$ from that same word as in Renewal §2. Set $a'=K$ and
$$
       V_*=\lfloor V 3^{a+q-K}/2^l\rfloor,\qquad
       r=\lceil\log_2 V_*\rceil .
$$
Round $V_*$ **up** to the next multiple $V'$ of $2^{r-\lceil3\log_2 r\rceil}$, retaining it if already on the grid. The exponent is nonnegative by taking M large. Then $\lceil\log_2 V'\rceil=r$, $V'/V_*\le1+2r^{-3}$ and there are $O(r^3)$ possible widths at this new scale. The inequalities
$$
    2l/3\le r\le .90l,\qquad a'\le r^{1/5}
$$
hold on the retained transitions by direct substitution. With $w=\log_2 V+\gamma a$ we have $w'=w-l+\gamma q+O(l^{-3})$. Both the cumulative additive error and the product of all upper rounding factors are bounded absolutely because the block lengths shrink geometrically.

For each fixed model state there is a nonnegative measure $E_{V,a,b}$ on integer outputs, of mass $\ll_B l^{-B}$ for any fixed B, such that the true law of $T^l(3^a U+b)$ is bounded above, as measures, by
$$
       (1+C l^{-3})\cdot\text{model output law}+ E_{V,a,b}.
 \tag{4}
$$
Indeed before rounding, take the positive part of the difference from the subprobability retaining the central counts. Renewal §2 bounds its mass, since the omitted model counts have exponentially small mass. Upward rounding then dominates the old uniform law pointwise at the stated multiplicative price. In particular the error measure does **not** depend on the query date or the elapsed time. Paying additive error for rounding here would pose a problem when summing over all the rounded widths.

Apply (1) through the next block, then (4) to the resulting test at date $t-s-l$. Iterate on the model term only. Up to a bounded factor this gives the model terminal contribution plus the sum of
$$
     \sum_y E_{V,a,b}(y) F_{t-s-l}(y)
 \tag{5}
$$
weighted by model visit probabilities at all continued states. No previous full departure word is conditioned on in (4). The iteration is an inequality for averages with the displayed model input laws.

## 3. A time bound retaining the model state

Let $p_s(V,a,b)$ be the probability of a visit at elapsed time s in the model run to the scale cutoff. Uniformly at every scale,
$$
       \sum_{\lceil\log_2 V\rceil=l,\,a,b}
                  \sup_s p_s(V,a,b)\ \ll\ \frac{(1+l)^6}{\sqrt n}.
 \tag{6}
$$
The placement of the supremum is crucial. Coupling successive counts to one fair stream, write $N_u$ for its count through u letters. At any visit
$$
             w=n+1-s+\gamma N_s+O(1) .                           \tag{7}
$$
For a noninitial visit let d be the preceding block length, so $l/.90\le d\le3l/2$. Just before it the clock was $s-d$ and the width in bits was $O(d)$. When $s-d>0$ we have $s-d\ge n+1$. Hence (7) at that earlier visit places the binomial $N_{s-d}$ in a fixed interval of length $O(d)$, at cost $O(d/\sqrt n)$ by the maximal binomial atom. If $s-d=0$ then $d=n+1$ and the bound holds trivially. The next d fair letters are independent of that visit and determine the new residue $b$ with unconditioned probabilities $\pi_d(b)$ summing to one. Dropping the requirements on their count and on the new width gives an upper bound $O(d/\sqrt n)\pi_d(b)$ for this contribution, with $a=\lfloor d^{1/10}\rfloor$. Sum over b, the $O(l)$ choices for d and the $O(l^3)$ widths. This proves (6) with room to spare. The initial state satisfies it directly.

Now sum (5) over s for each fixed state. The sum of tests for each y is at most H. Thus all comparison errors together cost
$$
      \ll_B \frac{H}{\sqrt n}\sum_{l\ge M}(1+l)^6 l^{-B}
                      \ll H/\sqrt n
$$
by choosing $B=10$. The identical estimate with mass one in place of the error mass, summing over $l<M$, bounds the scale-cutoff contribution. This proves (2).

## 4. When the remaining time ends inside a block

For nonnegative indices it remains to charge visits with $l\ge M$ and $0\le j=t-s<l$. Set $D=M+\lceil 20\log_2(2Y)\rceil$.

First suppose $l\le D$. There can be at most one such terminal visit on a model path, and (7) with $0\le t-s\le D$ gives
$$
                 n+1-t+\gamma N_t=O(D).
$$
Here the unused fair letters can be filled freely after stopping. If $t\ge n+1$ this event costs $O(D/\sqrt n)$ by the binomial bound. If $t<n+1$ then only an initial terminal visit is possible and requires $n+1\le D$, also sufficient for the bound. This lumped estimate avoids a power of $\log Y$ from summing (6).

For $l>D$, the model input y is below $2^{.95l}$ with probability $O(2^{-.05l})$. For all $j\le l$ simultaneously, apart from probability $O(e^{-c l})$, the first j parities have count at least $j/2-.05l$. Indeed the model input modulo $2^l$ has density at most two relative to uniform, and the parity bijection and the maximal fair-walk bound apply. Thus
$$
       \log_2 T^j y \ \ge\ .95l-\mu j-.05\gamma l\ >\ l/2
$$
away from these exceptions, too high for $F_0$ to be nonzero. Consequently each such terminal expectation costs $O(e^{-c' l})$. There are at most l possible elapsed times at a fixed scale with $0\le t-s<l$. Sum using (6) to get $O(1/\sqrt n)$. This proves (3).

For $t\ge5n$ and **no** support condition, use the full model through its scale cutoff at elapsed time S. An early terminal requires $S>t$ or dropping a noncentral transition before reaching t. The latter possibility at a small scale must be handled without counting all dropped transitions. At the early terminal itself, $s>t-l$ and $w\ge l-1$ in (7), so
$$
     \gamma(N_s-s/2)\ \ge\ \mu t-n+(1-\mu)l-O(1).
$$
Since $5\mu>1$ and $s\le10(n+1)$, the maximal binomial bound gives $O(e^{-c n})$ for **any** such visit. Its cost is multiplied by at most H. This finishes the last assertion of §1.

## 5. Two applications

1. Fix a state y and $F_j(x)=1$ if the first visit to y is at j, zero otherwise. Then $\Pr(\tau_y(X)=t)\ll (1+\log(2y))/\sqrt n$ at every date, with an absolute constant. For an escaping y one can do better. On its component assign relative date $d(x)=v-u$ if $T^u x=T^v y$. This is well-defined since y has distinct iterates, and $d(Tx)=d(x)+1$. For *any* set A of h integers put $F_j(x)=1_{\{d(x)+j\in A\}}$ on the component and zero elsewhere, including for negative j outside the component. This gives $\Pr(X\text{ in the component},d(X)\in A)\ll h/\sqrt n$, independent of y. The same proof works with a different A on every escaping component simultaneously.
2. Require $x,Tx,\dots,T^j x$ all distinct and $T^j x\le Y$. For each fixed x the sum over j is bounded by the maximum number of visits below or at Y in any distinct segment. This gives the small-endpoint bound of [Gap](GAP.md). It does not count a late visit after a repetition.

[Finite checks](check_local.py) cover the direction of the transport inequality, the observation budgets, the rounding convention and the elementary estimate for distinct segments. They cannot certify the one-block estimate or the passage to arbitrarily large n.
