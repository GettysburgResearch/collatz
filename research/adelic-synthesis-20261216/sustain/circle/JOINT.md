# Joint coverage of any fixed number of reduced prime powers

**PROPOSED.** Use the notation and the uniform real phase estimate
of [Spectrum](SPECTRUM.md). No assumption on the spread of heights is
needed for the first result. The distinction between $M$ and $D$
matters when the odd count $n$ shares primes with $M$.

**Theorem.** For every fixed $K$, on every sufficiently long primitive
positive integer cycle, any selection of at most $K$ distinct full
prime powers of $D=M/\gcd(M,n)$ divides the order of one common
nonzero Fourier mode of the height word. Here a nonzero mode means
$\widehat x(k)\ne0$. In particular if $\omega(D)$ stays bounded,
$$
      \max_{\widehat x(k)\ne0}\gcd(o(k),D)=D,
             \qquad r\ge\varphi(D).
$$
Indeed a multiple of $D$ has at least $\varphi(D)$ conjugates.
For primes of $M$ absent from $n$, the result uses their **full**
powers in $M$. This settles the large-period version of the
[three-clock question](../../CYCLE_THREE_CLOCK.md) when none of
the three primes divides $n$.

## 1. Choosing independent phase offsets

Suppose instead that a sequence of counterexamples has $M\to\infty$.
Pass to a subsequence so the number $l\ge1$ of selected primes is
fixed and the primes $p_i$ in each position either stay fixed or
tend to infinity. Write $A_i=v_{p_i}(M)$ and $a_i=v_{p_i}(D)>0$.
As in Spectrum §3, a mode whose order lacks $p_i^{a_i}$ is killed
by $S^{h_i}-1$, where $S$ is forward shift and
$$
                      h_i=M/p_i^{A_i-a_i+1}.
$$
It is killed for **any multiple** of this shift. A missing joint
mode would make the product of all $l$ such differences annihilate
the heights, for every choice of multiples.

Take pairwise distinct fixed primes $d_i$. For a fixed $p_i$ set
$d_i=p_i$, reserving other primes for the remaining positions.
As $-nh_i/M$ has order exactly $p_i$ modulo one, multiples
$t_i$ of $h_i$ can be chosen so that
$$
                       -nt_i/M\longrightarrow 1/d_i\pmod1.
$$
For fixed $p_i$ use equality, otherwise use its finer and finer grid.
Put $P=\prod_i d_i$. The limits of the phases of the $2^l$ subset
sums $t_B=\sum_{i\in B}t_i$ are $r_B/P$ modulo one, where
$$
                r_B=\sum_{i\in B}P/d_i\pmod P.
$$
These residues are all distinct, by testing modulo each $d_i$.

## 2. Why the alternating sum cannot vanish

More generally choose *any* base date $t$, possibly depending on the
cycle, and fixed nonzero rational coefficients $c_B$. Uniformly in
the base date, the absolute value of
$$
                 \sum_B c_B x_{t+t_B}
$$
is bounded below along this subsequence by a positive constant
times $\max_B x_{t+t_B}$, after deleting finitely many cycles.
Otherwise pass to a further subsequence where the ratio tends to
zero, divide by a largest entry, and take limits of every normalized
entry. Choose the largest entry at the same subset $B_*$ throughout.
For each nonzero limit $y_B$, Spectrum (2) gives
$$
       \log_3 y_B=(r_B-r_{B_*})/P\pmod1,
       \qquad y_B=3^{m_B}(3^{1/P})^{r_B-r_{B_*}},\quad m_B\in\mathbb Z .
$$
Use representatives $0\le r_B<P$. Multiplication by
$(3^{1/P})^{r_{B_*}}$ gives a nontrivial rational relation on
distinct members of $1,3^{1/P},\ldots,3^{(P-1)/P}$. At least the
largest entry survives. This is impossible by Eisenstein at 3 for
$X^P-3$. Vanishing entries cause no difficulty.

In particular $c_B=(-1)^{|B|}$ rules out the alleged product of
differences. This proves the theorem. No rate in $K$ follows from
the subsequence argument.

## 3. One additional prime power under a spread condition

Write $R=\max x/\min x$ and
$\Delta=M\log2-n\log3$. Assume along the cycles that
$$
                            R\Delta\longrightarrow0 .
$$
Then, for any selection in the theorem and any **one more prime**
$p\mid M$ outside it, a common mode can be required to contain
$p^{v_p(M)}$ as well, even when $p\mid n$.

When $p\nmid n$ this follows from the theorem with $K+1$. Otherwise
put $h=M/p$ and $w_t=x_{t+h}-x_t$. At a date t call the pair
separated if $\log_3(x_{t+h}/x_t)$ is within
$2\Delta/\log3$ of a nonzero integer. By the phase estimate and
$p\mid n$, all other pairs have $|w_t|\ll\Delta \max x$.
For a separated pair,
$$
                  |w_t|\ge \tfrac12\max(x_t,x_{t+h})
$$
for sufficiently large periods. Some pair is separated. Otherwise
all ratios are $1+o(1)$, uniformly, and the shortcut rule forbids
any parity disagreement since $\min x\to\infty$. Equal parity at
every date would force a period $h$ by the usual binary itinerary
argument.

Suppose joint coverage fails along a subsequence. Choose $t_i$
as in §1 for the original $l$ primes. At a date $t$ maximizing
$|w_t|$, the extra difference identity reads
$$
                    \sum_B(-1)^{|B|}w_{t+t_B}=0.
$$
Divide by $|w_t|\ge\frac12\min x$. Every nonseparated pair now
contributes $O(R\Delta)=o(1)$, so the maximizing pair is separated.
For each separated pair both heights after normalization are
bounded by two. Divide instead by the larger height of the
maximizing pair and pass to limits for all separated pairs, taking
their set of indices fixed. The two heights in a pair have the same
limiting phase modulo one when their limits are positive. As in §2
their difference is therefore a rational multiple of the same
$(3^{1/P})^{r_B}$ after a common normalization. The maximizing pair
has nonzero limiting difference. Eisenstein again forbids this
relation.

This covers, in particular, bounded spread and one extra prime.
It gives no general conclusion for two or more primes lost from
the rotation. The [rational examples](TRANSLATES.md) illustrate why
a full-period statement must take account of the common factors.
