# Polynomially many leading and future labels

**PROPOSED.** This is a consequence of [Early](EARLY.md) and
[Transfer](TRANSFER.md) for the actual least-ancestor population
$A_n$ of [Count](COUNT.md). It gives an effective route for logarithmic
budgets. [PR 248, Ancestors §6][anc] proposes a stronger linear budget
by an ineffective route. We do not need that statement here.

For any fixed $A,D>0$ and $2^{k+l}\le n^A$, give $X\in A_n$ the label
$$
           V=(\lfloor 2^kX/2^n\rfloor,T^n X\bmod 2^l).
$$
The second part is equivalently the next $l$ parity letters by binary
lifting. A record $R$ may retain all even-date counts $Q_{2i}$ in the
first $n$ letters, the final count, all letters outside
$[n^{1/5},n^{4/5}]$, and $X$ modulo $3^K$ for $3^K\le n^A$.
Then, writing counts on $A_n$,
$$
 \sum_r\max_v\left|2^{k+l}\#\{R=r,V=v\}-\#\{R=r\}\right|
                               \ll_{A,D} n^{-D} M_n.              \tag{1}
$$
No uniformity of the trits themselves on $A_n$ is claimed. The
maximum inside the sum allows the label to depend on the retained
record, including its actual low trits.

## Full comparison test

Use the clock cutoff $B=\lceil C_0\log_2 n\rceil$ of Count §2 with
$C_0$ large enough that the exceptional cost there is
$O(n^{-D-A-3}M_n)$. The last passage argument uses the half-height
bound of Transfer §1. On positive words compare **all** target dates
$i\le n$ with all incoming dates $l'\le i+B$ subject to Transfer (1)
with $l'$ in place of $l$. This detects a smaller ancestor through
the cutoff by the trimming argument of Count §2. For soundness all
positive competitors with score at least the prefix score must be
considered, with the larger intercept required on ties. The inverse
in Count (2) is positive on the relevant ordinary endpoint because it
is integral and each valid reversed branch sends a positive integer
to a positive integer. Equivalently, nonpositive ordinary launches
cannot reach a positive endpoint. The smaller-launch inequality uses
the score gap and $R\le n+B$ as in Count §1. Extending a detected
meeting gives an arrival by $n+B$.

Apply Transfer §§3–4 to this full comparison. Nothing in the
localization needs a gap between the last target date and $n$.
The longer-clock detection still uses only the first $J$ letters,
while a shorter-clock cut uses the last $g$ ones before it and at most
$J$ following letters. There is no terminal test here. Choose $C_1$
and the fixed number of padded bands large enough that discarded
word mass is $O(n^{-D-A-6})$. The product bound in Transfer §4
allows this for any fixed exponent by increasing the number of
separated intervals inside $(1/5,4/5)$. Thus up to the stated errors
the membership test uses positivity, the selected band record, and
$B$ trits.

## Counting by record

On each possible selected band use Early (1) with $\max(K,B)$
trits and the two binary labels. The total number of labels is
polynomial. As before positivity factors by pair and the selection
of a band is visible. On a fixed fine record retain only the trits
passing the comparison. Early (1) replaces each joint label count by
the uniform share of the fine record's positive-word count. Summing
the errors over trits costs at most their number, already present in
the normalization. The same comparison with no binary labels gives
the marginal on retained trits. Taking the difference proves (1)
on the fine records, including the maximum over binary labels.
The coarser $R$ follows by the triangle inequality. Multiplication
by $2^{k+l}$ on the discarded sets is covered by the extra $n^A$
in the error budget.

In particular requiring $k$ leading zeros gives, uniformly for
$0\le k\le A\log_2 n$,
$$
 \#\{x\in A_n:x<2^{n-k}\}
 =2^{Hn-k} n^{-3/2}\left(c_\infty F(\{pn\})+O_A(n^{-1/2})\right).
$$
The phase uses the full horizon. A fixed pair of label values, even
at these growing lengths, preserves the law of $R$ up to a total
variation error smaller than any fixed inverse power, by (1) and the
positive profile bound.

[anc]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/survive/ANCESTORS.md
