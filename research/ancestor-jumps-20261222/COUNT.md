# A rate for the ordinary least-ancestor profile

**PROPOSED.** [Transfer](TRANSFER.md) supplies the needed arithmetic comparisons locally.
For $T(2v)=v$, $T(2v+1)=3v+2$ write
$$
 A_n=\{0<x<2^n:T^i x>x\ (1\le i\le n),\
                      T^j m\ne T^n x\ (0<m<x,\ j\ge0)\}.
$$
All launches here are positive ordinary integers. With the notation
of [Walk](WALK.md), [Entry](ENTRY.md) and [Jump sizes](SIZES.md),
$$
 \boxed{\displaystyle
    |A_n|=2^{Hn} n^{-3/2}
              \left(c_\infty F(\{pn\})+O(n^{-1/2})\right).}       \tag{1}
$$
In particular this gives the same order of normalized error as the
one proposed for plain growth in [PR 248, Profile §1][profile].
The size of individual jumps at growing indices is smaller than this
error. The jump theorem is proved separately on the limiting function.

## 1. Arithmetic inputs and the local tests

Freeze [PR 248, Survival][survival] at
**b352f7e78bb61331ebe6f831968a3d899f47403c**. The short route uses the three source-qualified ingredients below.
For a self-contained route relative to classical results, use Transfer §1
for the first and third, and Transfer §§2–4 in place of the second.
The latter proves only the replacement needed for the joint tests.

* By §2, unequal scores at lengths at most $2n$ differ by at least
  $2^{-o(n)}$ uniformly, by the rational Subspace Theorem. For starts
  at least $2^{0.8n}$, strict growth through $n$ is equivalent to a
  positive word, since the cumulative log correction on a growing
  path is $O(n2^{-0.8n})$. The same argument applies to a path staying
  strictly above its start for up to $n+O(\log n)$ steps.
* By formula (6), among growth survivors through $n$ below $2^n$, a
  record keeping the two end blocks and total count can be compared
  with independent uniform launch trits. Use the record hiding mixed
  pair orientations in a fixed interior band as in [Phase §1][phase].
  For sufficiently small fixed $\alpha>0$ we use the first and last
  $L=\lfloor\alpha n\rfloor$ letters, $L$ trits, and no other labels.
  Any event on these data costs error $O_D(n^{-D}M_n)$ in counts,
  $M_n=2^{Hn}L_n$, for any fixed $D$. Indeed sum the maximum error
  per record over trit labels, canceling the factor $3^L$ in (6).
* By formula (7), for $B=O(\log n)$, the number of $0<x<2^n$ staying
  at least $x/2$ through $n+B$ is $O(2^{-(1-H)B}M_n)$.

Take $\alpha<1/10$, decreasing it as needed. A length-$n$ word
identifies a unique residue modulo $2^n$, because adding $2^i$ keeps
the first $i$ parities and changes the state there by an odd integer.
Positive words give positive representatives. The two tests we apply
on positive words of score $s$ are $E_L$ at the input and $T_L(s)$
at the end, defined in [Entry §1](ENTRY.md) and [Bridge §2](BRIDGE.md).

For the first test, eligibility at prefix $a$ of the target for an
incoming word $v$ is exactly integrality of
$$
          m=3^{\sigma(a)-\sigma(v)}(x+R(a))-R(v).                \tag{2}
$$
Indeed the endpoint is an ordinary integer and division back through
$v$ leaves only a power of three in the denominator. The word then
holds by binary lifting. The trit test needs only $x\bmod 3^L$.
For positive $v$ and $x\ge 2^{0.8n}$, a better score gives $0<m<x$.
Indeed the ratio is separated from one, is at least $(2/3)^L$, and the
two normalized intercepts are at most $n$. At equal scores (2)
uses the exact intercept comparison. The same reasoning at the full
endpoint proves soundness of the terminal rejection since $s>0$ and
$|v|\le L<n$. Negative prefixes can be dropped before applying these
comparisons. A meeting at a prefix extends to the final endpoint.
Thus either rejection excludes membership, up to negligible small
starts.

## 2. Reducing the unlimited clock

We include the argument adapted from [Ancestors §1][anc] to specify
how the unbounded time is treated. Set $B=\lceil C_0\log_2 n\rceil$
for a sufficiently large constant $C_0$. Discard starts not dropping
below $x/2$ by $n+B$, using §1. At any fixed endpoint $Y$ at time $n$
there are $O(n^2)$ positive-word launches since for each count the interval
for $x=3^{-s}Y-R(w)$ has length at most $n$.

If a smaller positive launch reaches $Y$ but none does so within
$n+B$, take its last value $m<x$ before $Y$ and the remaining length
$l>n+B$. Then $m\ge x/2$ as $T(m)\le2m$. It stays above $m$ through
$l$. Its first strict drop below $m$ occurs after $l$ and by $l+B$,
by following the common future to the drop below $x/2$. Thus each
such $m$ permits at most $B$ possible lengths $l$ and endpoints.
The half-height input on $m<2^n$ bounds this loss by
$O(n^2 B\,2^{-(1-H)B}M_n)$, which can be made $O(n^{-2}M_n)$.

When there is a competitor through $n+B$, take the smallest positive
one, then its earliest arrival. It stays strictly above its own start
after departure by those minimalities. Starts of either arm below
$2^{0.8n}$ cost at most $O(n^2(n+B+1)2^{0.8n})$ by counting endpoints.
Hence we may use a positive competitor word $v$ of length $l\le n+B$.
Equation (2) at the full target and separation force a better score
or a better intercept on a tie. If $q(v)>q(w)$ for $l\le n$, or
$q(v)>q(w)+B$ for $l>n$, trim through the excess over $q(w)$ ones.
This leaves a strictly shorter word than $n$ with count $q(w)$.
Dropping negative prefixes preserves a strict advantage. Its inverse
is still a smaller positive integer by (2) and separation, or directly
by reversing the original positive orbit and comparing multipliers.
We have reduced to
$$
          q(v)\le q(w)\quad(l\le n),\qquad
          q(v)\le q(w)+B\quad(n<l\le n+B).                      \tag{3}
$$

## 3. Cost of missed comparisons

Suppose first $l\le n$, $d=n-l$. Align on the right as in Entry §3
and let $j$ be the first fusion date within the aligned part.
We claim that among all positive words, the $P$ mass at fixed score
$s>0$ admitting such a comparison is at most
$$
       C(1+s)L_d\,e^{-c j^{1/4}} L_{n-d-j}                      \tag{4}
$$
for each $d,j$. The physical trits need not be independent here.
After the initial $d$ letters of height $h$, the possible parameters
obey Entry (4), by (3) above. If fusion is early, use just the
prefixes through that fusion in bounding $c$. The relation at the
cut gives at most $2j+1$ choices at each $g\ge h$ independently of
the launch. Apply Entry (3) to the next $j$ letters. Completion from
height at most $h+j$ to $s$ uses Walk (1) and costs
$O((1+h+j)(1+s)L_{n-d-j})$. Sum $g\ge h$ and then $h$ with Walk (1)
on the first $d$ letters, absorbing polynomials in the exponentials.
This proves (4), including empty end pieces.

If $d+j\le L$, the initial test detects the comparison since the
common tail can be removed. Dates $j>L/2$ cost less than any inverse
power after summing (4). For $l\le L/2$ the terminal test detects
the comparison unless the last $L$ bits contain fewer than $L/2$
ones. The exceptional event has exponentially small $P$ mass by
$p>1/2$. Otherwise a miss needs $d>L/2$ and $n-d>L/2$.
Summing (4) over $j$ first replaces the last two factors by
$O(L_{n-d})$. The remaining convolution is
$O((1+s)L_n/\sqrt L)$. All these $P$ bounds convert to counts by
multiplication by $2^{Hn}\rho^s$ at score $s$ and summation.

Now $l=n+e$ with $1\le e\le B$. Failure of the initial test to detect
a better arrival requires first fusion at $j>L-e$. In the notation of
Entry §4, $0\le b'=q(v)-q(w)\le B$ by score and (3), and $|g|\le B$.
The translation has denominator dividing $3^{\max(0,-g)}$ and
magnitude $O(n(1+3^{2B}))$. There are only polynomially many choices
of parameters and extra letters. Use the signed estimate of Entry §2
under fresh target letters. Since $j\gg n$ this costs less than any
inverse power, even allowing all parameters and converting to counts.
In this argument neither the actual input nor the competitor is
resampled after conditioning.

## 4. Conclusion

The two tests differ from the physical least-ancestor event on
$O(M_n/\sqrt n)$ launches. Replace the launch trits in these tests
by independent uniforms using §1. The resulting count, up to the
stated errors, is
$$
                 2^{Hn}\sum_{s>0}\rho^s B_{n,L}(s),
$$
on the grid $s=q-pn$. By [Bridge (4)](BRIDGE.md), $L\asymp n$
and the summable polynomially weighted geometric tail, this gives
(1). Extending the main term beyond $q=n$ costs exponentially little.
This proof needs neither the lower bound nor the unlimited-clock
relative mixing conclusion of PR 248 for $A_n$.

If one additionally imports [Ancestors §6][anc] for its stated
sufficiently small linear range of $k$, the same estimate holds at
the full horizon $n$ below $2^{n-k}$ with the right side multiplied
by $2^{-k}$. That extension requires the separate relative estimate
for the rare leading-zero label.

[survival]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/survive/SURVIVAL.md
[phase]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/survive/PHASE.md
[anc]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/survive/ANCESTORS.md
[profile]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/survive/PROFILE.md
