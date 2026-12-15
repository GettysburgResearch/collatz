# Terminal trits from every supplied starting unit

**PROPOSED written theorem, source-qualified.** We combine
[TERMINAL (2a)](TERMINAL.md) with strict prefix packing.
This removes the exceptional set of starting trit addresses
for fair inverse words. A consequence gives exact clocks at
other tilts with a growing terminal prescription as well.

## 1. Testing the whole inverse row

Read inverse bits as in TERMINAL. Use the notation of
[PR 231, TERNARY_TRACE §1][T]. Write $D(t,k)=22t-35k$.
A word is strict if $D$ is positive at every nonempty
prefix, using its bit length and number of ones.
Let $U_y(t,k;v)$ be the total weight of strict legal
words of length $t$ and grade $k$ from $y\in\mathbb Z_3$
starting with the bit string $v$. Each word has weight
$3^k2^{-t}$. Omit $v$ for the whole row. Write $U_y(t,k;v,z)$
to require the output trits to be $z\bmod3^l$ as well.

Fix $c>0$ and $0<\eta,\delta<1$. Take $D(t,k)\ge ct$ and
$$
             t^\eta\le s\le c_0 t,\qquad l\le s^{1-\delta}
$$
with $c_0>0$ sufficiently small depending on $c$.
Then for **every** $y$ and $B>0$,
$$
 \boxed{\quad
 \sum_{|v|=t-s}\max_{z\bmod3^l}
  |3^l U_y(t,k;v,z)-U_y(t,k;v)|
                       \ll_{c,\eta,\delta,B} t^{-B}.\quad}         \tag{1}
$$
The same holds requiring a final one in both counts.
By [MARKOV §7](MARKOV.md) one may even take $l\le c_1s$
for a sufficiently small **fixed** $c_1>0$. The
bound allows an arbitrary whole-prefix event and even a
separate choice of $z$ for each prefix.

Indeed choose $c_0<c/22$ so small that
$3^{k+l}\le2^{t-s}$ for large $t$, possible because
$22/35<\log_3 2$. Put $u=t-s$. After date $u$ the
score condition holds automatically since $D(t,k)-22s>0$.
Fix the last $s$ bits' grade $j$. The law of the output
$y_v$ of strict legal prefixes of grade $k-j$, using
weights $3^{k-j}2^{-u}$, has bounded density relative to
Haar through $j+l$ trits. In fact
$$
      3^{k-j}y_v=2^u y-d_v,\qquad 0\le d_v\ll 2^u.
$$
The upper bound follows by summing the intercept on
strict prefixes. The $d_v$ are distinct by successive
binary valuations as in [LOWER §2](LOWER.md).
A prescribed output class fixes $d_v\bmod3^{k+l}$,
so has mass at most
$O(3^{k-j}2^{-u}(1+2^u3^{-k-l}))=O(3^{-j-l})$.

Let $A$ be the fixed-count operator of TERMINAL for the
remaining $s,j$, restricting the last bit if requested.
The remaining weights are exactly $K(s,j)A$ for
$K(s,j)=2^{-s}\binom{s}{j}$, or $(j/s)K(s,j)A$ for
the restricted case, omitting empty lists. The terminal
discrepancy for $A$ is a function of just $j+l$ trits.
The preceding density bound lets us sum it over prefixes
at a cost of a constant times its Haar $L^1$ norm.
For $j/s$ in a small fixed interval about $1/2$, this
is $O_A(s^{-A})$ for every exponent $A$ by TERMINAL (2a),
using there any fixed $1<v<2$ and a slightly smaller
$\delta$. Outside this interval use $3^l+1$ since the
row mass integrates to one. The corresponding $K$ tail
is exponentially small in $s$, proving (1). For the
linear extension use the linear-depth version of TERMINAL
(2a), reducing $c_1$ also to absorb $3^l$ on the tail.

For **all** legal words in place of strict ones (1) holds
with an additional factor $\sum_{d\le k}G_d(y)$, the
last-minimum mass from [T, §2][T]. Indeed split at the last
minimum of $D$. The strict suffix has score at least $ct$
and length at least $ct/22$, so use the same proof on
it with the same $s$, reducing $c_0$ if necessary. Sum
the prefix weights. In particular the additional factor
is bounded for each fixed positive integer. Alternatively
at positive integer $y$ use $0\le d_v\le2^u y$ directly
for a factor $1+y$, permitting $y$ of arbitrary fixed
polynomial size in $t$.

## 2. Keeping a logarithmic gap cap

Let $t=2n$ and $k=n$, require a final one, and write
$L=\lceil(1+\epsilon)\log_2 t\rceil$ for any $\epsilon>0$.
Keep strict words from any supplied unit $y$ and prescribe
the terminal residue $z\bmod3^l$ arbitrarily for
$l\le c_2 n$ with a sufficiently small fixed $c_2>0$.
Then the number with **every gap
at most $L$** is
$$
     \boxed{\quad
        (4/3)^n 3^{-l} K(2n,n)
                   \big(\Lambda(y)/2+o(1)\big).\quad}             \tag{2}
$$
Here $\inf_{\rm units}\Lambda>0$, and the error is uniform.
One may also use any integer cap $L$ with $t2^{-L}=o(1)$.
For the count without the gap constraint this follows from
(1) and [T, §1][T], since deleting a final zero subtracts
$\tfrac12 U_y(t-1,k)$ from the unrestricted strict mass.
The asymptotic for either total follows from $U=K*J$ with
rapidly summable $J$ there, as in [LOWER §2](LOWER.md).

We bound the cost of a run of $L$ zero bits. By decreasing
the cap to $\lceil 2\log_2 t\rceil$ if necessary we may
assume $L=O(\log t)$, since excluding a shorter run also
excludes a longer one. Throughout
this proof, by rapid error at date $a$ we mean
$O_B((1+a)^{-B})$ for every $B>0$, uniformly in the
chosen date of the run and the starting unit. Write
$U(a,k)=U_y(a,k)$ without a final-bit constraint.
We will use
$$
  \sum_k U(a,k)\ll1,\qquad
  \max_k U(a,k)\ll(1+a)^{-1/2},\qquad
  \sum_{|k-a/2|>a/20}U(a,k)\ \text{is a rapid error}.
$$
These follow from $U=K*J$, splitting at date $a/40$ in $J$,
then using the binomial maximum or binomial large deviations.

For $L\le i\le t$ let $U_i(a,k)$ impose the run in
positions $i-L+1,\ldots,i$ on $U(a,k)$, for $a\ge i$.
At $a_0=i+\lceil\sqrt i\rceil$ we claim
$$
  \sum_k U_i(a_0,k)\ll 2^{-L}+\mathrm{err}(i),\qquad
  \max_k U_i(a_0,k)\ll 2^{-L}/\sqrt i+\mathrm{err}(i) .           \tag{3}
$$
Inspect the last $b=\lceil 3\sqrt i\rceil$ bits at $a_0$.
This includes at least $L'=\min(L,\lfloor\sqrt i\rfloor)$
of the specified zeros. At $a_0-b$ discard grades outside
the above central range, at rapid cost **for the completed
word**, since their completions are outside
$|k-a_0/2|\le a_0/25$ for large $i$ and the same
binomial bound works there. On the central prefix grades
strictness in the tail is automatic. Use (1) at $a_0-b$
to replace the entering trits through depth $b$ by Haar
with the old grade masses, with rapid error in the
maximum relative discrepancy times mass. This is legitimate
for nonnegative tests of the last $b$ bits, since under
Haar every specified legal continuation of grade $j$ has
mean weight $3^j2^{-b}3^{-j}=2^{-b}$. Thus the row is
bounded by convolution of the earlier row with a
subprobability on the last grade of total mass $2^{-L'}$,
plus a rapid error. Since $2^{-L'}\le2^{-L}+2^{-\lfloor\sqrt i\rfloor}$,
this proves (3).

For $a\ge a_0$, the recurrence is
$$
       U_i(a+1,k)=\tfrac12\{U_i(a,k)+U_i(a,k-1)\}
                      +E_i(a,k),\qquad
       \sum_k |E_i(a,k)|\le\mathrm{err}(a).                       \tag{4}
$$
Indeed the zero extension contributes exactly its half.
At central old grades the one extension is allowed if
the trit state is $2\bmod3$, and its weight multiplier
is $3/2$. Apply (1) with $l=1$ and $s=\lceil\sqrt a/2\rceil$,
since $i\le a-s$ for large $i$. Grades outside the
central range have rapidly small aggregate mass, and a
single extension has bounded multiplier.

Convolution from $a_0$ to $t$ now gives, for $a_0\le t$,
$$
     U_i(t,k)\ll_B t^{-1/2}(2^{-L}+i^{-B}).
$$
For $i\ge t/3$ use the maximum in (3) and sum (4).
Otherwise use the total in (3) and the binomial maximum
for dates through $2t/3$, bounding later errors directly.

Finally take $b=\lfloor\alpha t\rfloor$ with sufficiently
small fixed $\alpha>0$. For runs
ending by $t-b$, remove the terminal condition after
multiplication by $3^l$ at rapid additive cost by (1)
with $s=b$ and $c_2$ sufficiently small. Then drop the last-bit
requirement and sum the preceding estimate over $i\ge L$.
The resulting cost is $o(t^{-1/2})$.
Later runs have **all** $L$ zeros in the last $2b$ bits.
Use (1) at $t-2b$ with a fixed small fraction for the
smoothing length and precision $2b+l$, taking $\alpha$
sufficiently small first and then $c_2$ sufficiently small. Exactly as in (3), the earlier row has maximum
$O(t^{-1/2})$, and for central grades one can use Haar in
its place on those trits up to a rapid error in density.
For each specified tail word of grade $j$ the terminal
condition fixes its entering address modulo $3^{j+l}$.
Hence its mean weight times $3^l$ is $2^{-2b}$.
Noncentral prefix grades cannot even reach the required
grade $n$ here for such $\alpha$. Summing the binomial convolution with the
run constraint gives $O(t^{-1/2}2^{-L})$ per run plus a
rapid error. This proves (2).

## 3. An exact total at any supercritical entropy

Let $H(a)=a\log a-(a-1)\log(a-1)$ in nats, the entropy
of the geometric gap of mean $a>1$. Suppose $s/n$ stays
in any compact interval where $H(a)>\log3$. Prescribe any
unit $y$ and any terminal **unit** cell $z\bmod3^l$,
$1\le l=o(n)$. Let $N_n(y,s,z)$ count the
legal inverse paths of $n$ gaps of total $s$ with these
ends, keeping every gap at most $\lceil\log_2 n\rceil$.
Then uniformly in the total and terminal choice,
$$
       \boxed{\quad n^{-1}\log\inf_{y\ \rm unit}N_n(y,s,z)
                     =H(s/n)-\log3+o(1).\quad}                   \tag{5}
$$
The analogous infimum for unrestricted gaps has the
same rate. Indeed for the upper bound average over Haar
units. Each of the $\binom{s-1}{n-1}$ unrestricted words
has probability $\tfrac32\,3^{-n-l}$ of giving this
terminal condition. For the lower bound put
$m=\lceil\sqrt{nl}\rceil$. Reserve $m$ gaps with total
$2m$ for (2), using $L=\lceil\log_2 n\rceil$ since
$m2^{-L}=o(1)$ and $l=o(m)$. This reaches
the specified cell from every unit.

For the other $n-m$ gaps of total $s-2m$ use
[CAPPED (3)](CAPPED.md) with a sufficiently large **fixed**
cap $K$ to reach a unit. Its maximizing entropy
$h_K(a)$ tends uniformly to $H(a)$ on this compact
interval and a small neighborhood. For example, truncate
the geometric law to $K$ letters and mix in a point at $K$
to restore the mean, losing $o(1)$ in entropy uniformly.
Hence the interior condition of CAPPED holds for $K$
sufficiently large. Its bound is uniform on this interval
by compactness and the sequential form there. Taking
$n\to\infty$ first then $K\to\infty$ proves (5). The
entry phase may also use the pattern and subinterval
bounds of CAPPED (1)–(2), with the corresponding entropy
in place of $H$.

Thus deep prescribed terminal cells do not prevent
exponentially many predecessors even at mean gap three.
The $o(n)$ in the logarithm in (5) leaves the critical
series in [ATOMS](../global/ATOMS.md) open. Formula (1)
has only absolute precision and cannot replace its
relative counterpart in that tilted range.

[T]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md

