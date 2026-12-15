# A uniform inverse bound is equivalent to expansion and bounded clock savings

**Proposed theorem.** We compare every member of a family of words to its entire legal inverse tree on either of the two clocks. The direction from expansion and bounded savings to **exponential tails** is elementary. For the converse we use one positive lower bound from [PR 231, TERNARY_TRACE §§1–2, (4)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md) with its dependencies.

[PR 231, BRIDGE_TRACE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/BRIDGE_TRACE.md) considers this ratio on random gap prefixes and [WIDTH](../coordinator/WIDTH.md) uses a critical cut on a hypothetical escaping component. Here the estimates are **uniform over all factors of a language**, even one without any known all-time realization. [EXCESS](EXCESS.md) sharpens the exponential rate with pressure inputs.

## 1. Two conventions

All words run in forward order. Use either of the following throughout.

* A shortcut trajectory of length n uses $T(2u)=u,\ T(2u+1)=3u+2$. Its terminal integer y is required to be a unit modulo three. All competitors have $T^n x=y$ on the positive integers. If the reference word w and competitor v have q and $q'$ odd departures, put
$$
       A_w=3^q 2^{-n},\qquad b=3,\qquad d=q-q'.
$$
* An odd trajectory takes n gaps under $S(x)=(3x+1)2^{-v_2(3x+1)}$ from positive odd integers. Its terminal y is odd. All competitors take n gaps to y, with arbitrary positive gap sizes. Write t and $t'$ for the sums of the respective gaps. Put
$$
       A_w=3^n 2^{-t},\qquad b=2,\qquad d=t'-t.
$$

Thus $A_v/A_w=b^{-d}$ on either clock. We regard a reference as a word **with** its target. A legal inverse word is exactly one giving an integer by inversion. At every bit any required division by three must be exact, since a denominator divisible by three could never disappear. The nontrivial inversions $(2y-1)/3$ or $(2^g y-1)/3$ give positive odd integers whenever integral. In the odd convention all comparisons therefore depend only on w, since the target residue modulo $3^n$ is fixed by w. In the shortcut convention more trits can matter for a competitor with $q'>q$. We keep the indicated target even there. Empty words have one competitor and multiplier one.

Take an arbitrary family $\mathcal W$ closed under all nonempty contiguous segments of each reference, with the corresponding endpoints. For shortcut paths this means every vertex except possibly the first is a unit. For each w put
$$
      N_w(d)=\#\{v:\text{excess }d\},\qquad
      R_s(w)=\sum_v(A_v/A_w)^s=\sum_d N_w(d)b^{-sd}\quad(s>0).
$$
At a fixed n in the gap case the sum is finite by the geometric series on each of the n coordinates. On that clock $R_1(w)=\rho_n(y)/A_w$ in the notation of BRIDGE_TRACE.

**The following conditions are equivalent.**

1. $\sup_{w\in\mathcal W}R_1(w)<\infty$.
2. For some constants $C,L<\infty$, $a>0$, every competitor to every member of the family satisfies $d\ge-L$, and $A_w\ge C^{-1}2^{an}$.
3. For some $\eta>0$,
$$
      \sup_{w\in\mathcal W}\sum_d N_w(d)b^{-d+\eta|d|}<\infty .       \tag{1}
$$

In particular for all gap words on $\{1,2\}$ avoiding 22, the possible savings are zero by [SEPARATED](SEPARATED.md) and $A_w\ge 2^{-1/2}(9/8)^{n/2}$. This gives (1) on the entire language. On shortcut realizations starting odd and avoiding $00,010$, take all their nonempty segments. The same conclusion follows using SEPARATED at the actual endpoints, since the number of odds in length n is at least $n-\lceil n/3\rceil$. Thus even the **cardinality** of a given layer has a power saving over its elementary strip width, uniformly in how long one waits for the merger.

## 2. The critical cut, with a narrow interval at its endpoint

Assume condition 2. For any word u let $u[:i]$ be its length-i prefix and $u[i:]$ the complementary suffix. If its input and output are x and y, write
$$
       y=A_u(x+V_u),\qquad
       V_u=\frac13\sum_{0\le i<|u|}\frac{e_i}{A_{u[:i]}}.
$$
Here $e_i$ is the shortcut odd indicator, or identically one for gaps. For a competitor v cut at the first index j minimizing $A_{v[:j]}$ on $0\le j\le n$. Every nonempty suffix of $v[:j]$ has multiplier strictly below one. Every prefix of $v[j:]$ has multiplier at least one.

At date i let $d_i$ compare $v[i:]$ to $w[i:]$. Then $d_i\ge-L$. On the suffix after the cut, the length-l prefix of $v[j:]$ has multiplier
$$
       A_{w[j:j+l]}\, b^{-d_j+d_{j+l}}
                          \ \ge\ C^{-1}2^{al} b^{-d_j-L}.
$$
Using both bounds, including the empty prefix, gives
$$
       V_{v[j:]}\le\frac13\sum_{l\ge0}
                 \min(1,C 2^{-al}b^{d_j+L})\ll 1+d_j+L.
$$
Consequently the competing integer u at the cut has the form
$$
                  u=b^{d_j}\frac{y}{A_{w[j:]}}-V_{v[j:]} .
$$
At **fixed** $j,d_j$ there are $O(1+d_j+L)$ possibilities, independent of the horizon n. Each u gives just one remaining forward trajectory. This is the finite-word counterpart of the narrow critical-root estimate of WIDTH.

Let $H_s(j)$ be the supremum over admissible positive targets of the sum of $A_f^s$ for length-j words f into that target having all nonempty suffix multipliers below one. Allow nonunit targets in taking this supremum, and take $H_s(0)=1$. Summing the prefix weights and then summing $(1+d_j+L)b^{-s d_j}$ gives
$$
       R_s(w)\ \ll_s\
          \sum_{j=0}^n A_{w[:j]}^{-s} H_s(j).                     \tag{2}
$$

## 3. An elementary estimate near one

For $4/5\le s\le1$ we have on both clocks
$$
            H_s(j)\ll (1+j)^2 2^{8j(1-s)}.                         \tag{3}
$$
Indeed at fixed multiplier A of the prefix f its affine intercept $A V_f$ is at most $j/3$, by summing the suffix multipliers from each correction. Into a single target the number of integer sources is at most $1+j/(3A)\ll(1+j)/A$ since $A\le1$. There are at most $j+1$ choices of A in the shortcut case, with $A\ge 2^{-j}$, proving the bound. On gaps, totals $t'\le8j$ are handled in the same way. For $t'>8j$ use $\binom{t'-1}{j-1}\le2^{0.55 t'}$, by binary entropy at $1/8$. The remaining sum over $t'>8j$ is $O(3^{sj}2^{8j(0.55-s)})=O(1)$.

By (2)–(3), $\sup R_s<\infty$ as soon as $s$ is sufficiently close to one from below, using $8(1-s)<as$. This proves condition 3 since the negative d are bounded below. Condition 3 immediately implies condition 1.

## 4. Recovering expansion

For either clock put $D_j(y)=\sum_{|v|=j} A_v$ over all legal inverse words at y. We use the input
$$
                 D_j(y)\ge c>0\quad(3\nmid y,\ j\ge0).
$$
In the shortcut case the strict words of TERNARY_TRACE §1 have mass uniformly approaching $\Lambda(y)\gg1$ on units, and for bounded j there is the even chain. On the odd clock use the strict words stopped at the j-th one there. The full mass is the cylinder density $\rho_j$.

Assume condition 1 with upper bound K. Each competitor's own weight gives $d\ge-\log_b K$. At each prefix ending at $y_i$ write $M_i=A_{w[:i]}$. Every prefix multiplier is at least $c/K$, by $D_i(y_i)\le K M_i$ and the unit condition. The same is true on all factors. On shortcut trajectories this bounds the lengths of all even runs by a constant.

The ratio $D_i(y_i)/M_i$ increases weakly with i by retaining the given last step in the inverse sum. At each odd departure it increases by at least $c'/M_i$ where i is the **arrival** date. On shortcuts include the even predecessor $2y_i$, also a unit. On odd trajectories there are two unit predecessors among gaps 1 through 6, so at least one distinct from the given one. Indeed $2^g y_i$ runs through the units modulo nine and residues 4 and 7 both work. Thus $c'=3c/64$ suffices on either clock.

It follows that $\sum_{i=1}^n M_i^{-1}\le B$ uniformly. On shortcuts include the even steps by charging each to the next odd arrival or the final date, with bounded multiplicity by the bounded runs. Reciprocals increase during such runs and drop by a factor $2/3$ at an odd step. The bounded final term suffices at a terminal run.

For $1\le i\le n$ we have $1/M_i=(M_n/M_i)/M_n\ge c_1/M_n$ by the uniform factor lower bound, with $c_1=\min(1,c/K)$. Hence $M_n\ge c_1 n/B$. Pick a fixed block length large enough that this is at least two. Concatenating these blocks and the bounded final remainder proves condition 2.

This criterion does not force expansion on an entire ordinary escaping component. In particular a ratio bound at a single launch, uniform only in the endpoint time, does not provide the factor hypothesis. [uniform.py](uniform.py) replays the strict cut and interval bound on finite trees.

