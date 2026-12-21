# Replacing a grid of counts, with an exact initial word

**PROPOSED, SOURCE-QUALIFIED.** Write $T_\pm(2v)=v$ and $T_\pm(x)=(3x\pm1)/2$ on positive odd x. For one fixed sign write $Q_i$ for the odd count and $b_i=2Q_i-i$. Use $\gamma=\log_2 3$ and $\mu=1-\gamma/2$. A fair path has independent equiprobable increments $+1,-1$.

The arithmetic input is [PR 248, Erase §1][erase] at 115c956643a5cb21435eee5f069cd200be97cdb9. Use it with $\eta=.01$ throughout. On H consecutive positive integers, conditioning on any individual residue modulo $3^a$ changes the law of $(Q_l,T^l)$ by
$$
                    O_A(l^{-A}+3^a2^l/H),\qquad a\le .01 l.       \tag{1}
$$
We use a represented class. For the minus rule reflect the interval by $x\mapsto D-x$ where D is a positive multiple of $2^l$ larger than the interval. The positive endpoint is $3^{Q_l}D/2^l-T_-^l x$ and parity histories agree. The comparison is uniform in translates, hence also holds for the minus rule. This extension and (1) do not authorize conditioning on the individual l letters.

## 1. Scales and observations

Let t grow, and round integer lengths upward unless otherwise specified. Use
$$
             r=t^{.001},\qquad g=256r,\qquad K=t^{.08}.
$$
Here g is exactly 256 times the rounded r. The following is useful for distances down to one from an absorbing barrier.

* Read an initial exact word of length s with $t^{.01}\le s\le 300 t^{.03}$. A stopping rule on the initial letters with lengths in this range is allowed.
* Leave a gap of length $128s$ with just its total count observed. From there up to $t-K$ observe the counts at grid endpoints of spacings between g and $2g$. Such a partition exists for all large t. It may depend on the initial word. No individual letters are revealed in these intervals.
* In one application the last K letters are read exactly. In the other only their total is used.

An error called rapid below is $O_A(t^{-A})$ for each fixed A in total variation of finite measures, uniformly in the stated parameters. We always use absolute errors. Prefix sums of these errors remain rapid because the cost of a specified initial word comes with its fair probability.

## 2. Ordinary inputs

Let X be uniform on a consecutive interval of length H. If
$$
                   \log_2 H\ge\mu t+t^{.6}/2,                   \tag{2}
$$
the observations, including the exact last K letters, have rapid error from a fair path. We also use a stopped upper bound for a full octave $[2^n,2^{n+1})$. On this octave, if we count only inputs whose last strict record above the cutoff is at a time $J\ge t$, we may upper-bound any event of the observations through $t-K$ by its fair probability plus a rapid error. The score and cutoff are from [Flux](../records/FLUX.md), $11i-20Q_i$, with $L=2$ for plus and $L=0$ for minus as in [Reflection](../records/REFLECTION.md).

Here is a proof. Track a real interval of width
$$
                         H 3^{Q_i}2^{-i}                        \tag{3}
$$
at date i. On reading an exact word of length d, the initial integers in that word form one residue modulo $2^d$. Their images are precisely one residue modulo $3^q$ in the image interval of the word's affine map, $q$ its count. Rounding endpoints by at most one causes an absolute counting error of at most two per residue. The probability of each word is $2^{-d}$ with relative error $O(2^d/\text{current width})$. One may use half-open real endpoints and intersect with the integers. With starting interval $[a,a+H)$, $a\ge1$ integral, any tiny portions below 1 from advancing an endpoint for the minus map can be removed. Indeed a word of length d moves the lower endpoint from its multiplicative image by $O((3/2)^d)$ at most. More directly one can retain the exact affine endpoints: in the minus case a new lower end below 1 on a single odd step requires the old lower end below 1, and even steps divide by two. For an arbitrary string of steps a lower bound after i letters is $-3^{Q_i}2^{-i}\sum_{j<i}2^j3^{-Q_{j+1}}1_{\{j\ {\rm odd\ departure}\}}$. While all widths are at least W this loses at most $t/W$ of the image length by (3). We may therefore keep positive integers at rapid cost under the width conditions below.

Erase the initial residue imposed by the s letters using (1) at $l=128s$. It preserves the count over that gap and everything observed later. To sample a count interval of length d from an **unconditioned** interval, peel off one letter at a time, erasing the new class at the remaining distance from the next grid endpoint. Do this until r letters remain. All comparisons have $l\ge r$ and the new class exponent is at most one. Read the final r letters as a word and erase their class across the **following** grid interval, of length at least $256r$. In the last grid interval there is no need to erase at its right endpoint in the ordinary case. Either finish with its r letters or read these r and the subsequent K together by the parity bijection. At each intermediate erasure the test is a function of the earlier observations and the pair in (1). The procedure is an iteration of comparisons of output laws. It does not assert independence of the discarded letters from an endpoint.

For detail about the stopping convention, if the width is too small, send that part of the computation to a cemetery state. On (2) require width at least $2^{t^{.2}}$ throughout the comparison. This threshold can be checked just at grid endpoints, including dates s and $s+128s$. On each intervening gap of length $O(t^{.08})$ the log width changes by $O(t^{.08})$ at most. Thus, starting from a safe endpoint, all comparisons there cost a rapid error even if the next endpoint fails the check. The first failure in the fair experiment costs a rapid error by a binomial deviation bound and a union over dates, using (3) and (2). This proves the first claim.

For the octave upper bound require width at least $2^{c_0 K}$ at the inspected endpoints through $t-K$, with $c_0$ a sufficiently small fixed positive constant. Only gaps of length $O(t^{.03})$ are needed. On an actual orbit with $J\ge t$, Flux (5) gives $T^i X\ge\kappa^{-(J-i)}$ for $i\le J$, $\kappa<1$. The multiplicative correction accumulated up to i is bounded above by an absolute constant, by summing reciprocals using that same suffix inequality. Hence (3) is at least a constant times $\kappa^{-(t-i)}$ on the octave. These paths never trigger the stop. Drop the $J\ge t$ test after imposing safe widths and use the output comparison. This gives the claimed upper bound without requiring the record event to be grid measurable.

## 3. Incoming records at any endpoint

For $y>L$ let $A_{t,j}(y)$ give mass $y/z$ to each positive launch z with a strict record at t, ending at y with count j. Write the same symbol for its total mass. These are $yH_{t,j}(y)$ in Flux, and the corresponding rows of Reflection. We use
$$
      \sum_j\sup_y A_{v,j}(y)\le C,\qquad
      \sum_j A_{v,j}(y)=yH(y)+O_B((1+v)^{-B}).                  \tag{4}
$$
For the first see [Concentration §1](../records/CONCENTRATION.md), for the second Flux (7). Both proofs work for the minus sign as in Reflection. The observations in §1 now keep only the count in the final K letters.

The measure on these observations for $A_{t,j}(y)$ differs by a rapid error from the following finite measure, uniformly in y and j.

1. Sample the first $t-K$ letters as a fair path.
2. Append a count q at date K with mass $A_{K,q}(y)$, retaining only the required **combined** total j.

In particular we do not approximate an exponentially rare grade by a relative error in this assertion.

### Deleting an exact prefix

Consider a remaining record of length v, when we want to expose a word of length d and thereafter observe just the total through the next l steps and data determined by that pair. Require $l\ge r$, $d\le .01 l$, $d+l=o(v)$ uniformly, and $v\ge K$. In our applications all lengths except v and the final K are $O(t^{.03})$. For a given word of count q the remaining segment of length $v-d$ must end in a strict record. Its launch u is in one class modulo $3^q$ for the given inverse word. At a residual grade j' put $R=2^{v-d}3^{-j'}$. The possible u are in an interval of length $O(R)$ with $u\asymp Ry$ and $R\ge 2^{(1-.55\gamma)(v-d)}$ by Flux §§2–3. The deleted prefix is legal and positive for u in its class for large v, since $u$ dominates its $O((3/2)^d)$ affine shift. Replacing the old weight by
$$
                      \frac{3^q}{2^d}\frac y u
$$
has exponentially small relative cost in v.

Small final scores in the remaining row can be discarded at an exponential cost in v, even after a factor $3^d$. This is precisely the low-score estimate in Flux §3, obtained by testing a fixed small linear fraction of initial letters for an upward binomial deviation. Otherwise the remaining score is at least a positive constant times v. All strict-record comparisons on the deleted prefix and the initial l steps of the remainder are then automatic, since $d+l=o(v)$. Membership and any permitted subsequent observations depend only on the pair at that l and the fixed word. Apply (1) in the enclosing interval to erase the prescribed u class. It also works with the weight $y/u\ll1/R$ by partial summation. Explicitly, on each initial subinterval of length m the discrepancy in counts after multiplying the class by $3^q$ is $O_A(ml^{-A}+3^q2^l)$, including unrepresented classes by a trivial bound. This gives error $2^{-d}O_A(l^{-A}+3^q2^l/R)$ in the original mass. Increasing the exponent handles a sum over grades. Restoring the omitted scores yields the fair word weight $2^{-d}$ times the remaining record law at its adjusted grade, with rapid error times $2^{-d}$.

### Completing the comparison

Use this deletion for the first word and for single letters until r steps remain in each grid interval. The last r steps are deleted together using l equal to the next grid spacing. At the last such deletion, with only the final K-step grade still to be observed, use $l=256r$ **inside** the last K steps. The remaining record and grade test is determined by that pair after the small-score deletion. This handles the endpoint without observing any particular letter of the remaining K. Each deletion replaces a measure by a fair mixture of shorter ones, so the errors sum over at most t deletions. The initial word can be summed over a stopping rule because its disjoint prefix weights sum to at most one. This proves §3.

[erase]: https://github.com/GettysburgResearch/collatz/blob/115c956643a5cb21435eee5f069cd200be97cdb9/research/complexity-20261220/strike/ERASE.md
