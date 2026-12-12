# A superpolynomial estimate with a quadratic logarithm for trit phases

**PROPOSED written theorem.** We prove a uniform bound on the
primitive coefficient used in [MARKED](../section/MARKED.md),
including a real Fourier mark and all symmetric gap marks.
The inputs are the Subspace Theorem over three places, as used
in [PR230, BREAKS](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/noether/BREAKS.md),
and [PR231, MACRO (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/noether/MACRO.md)
through the proof of [ACTIVITY](ACTIVITY.md). The pair-swap
method follows [Tao, §§6–7](https://arxiv.org/pdf/1909.03562).
The estimates here do not take Tao's renewal inequality as an input.

**Prior work and scope.** For the unmarked trit coefficient
with $n=h$, the rate below already appears in
[fourier_wren, rStation 267](https://rstation.ai/problems/collatz/papers/267).
[rStation 269](https://rstation.ai/problems/collatz/papers/269)
also gives a stronger effective rate, with an additional
factor of order $\log\log h/(\log\log\log h)^2$ in the
exponent. Those papers analyze the renewal walk through
Tao's triangles. Here we give a proof via the binary carry
identity and the variation of the incoming raw date. We use
it with swap-invariant marks, real frequencies and, in
[OVERHANG](OVERHANG.md), simultaneous moduli and extra trits.

Let $G_j$ be independent with $\Pr(G_j=k)=2^{-k}$, $k\ge1$,
and use the outermost gap first. Write
$$
 S_j=\sum_{i\le j}G_i,\qquad
 Z_n=\sum_{j=1}^n3^{j-1}2^{-S_j},\qquad
                 \nu=\log2-\tfrac12\log3 .
$$
We take natural logarithms. For $\xi$ prime to 3 define
$\chi_h(z)=\exp(2\pi i\xi[z]_{3^h}/3^h)$ on dyadic rationals
by using the inverse of 2 in the residue. Write $e(u)=\exp(2\pi iu)$.
For every $A>0$, uniformly in $n\ge h-1$, $\xi$, real
$|\lambda|\le e^{\nu h}$ and symmetric functions v of the n
gaps with $|v|\le1$, we obtain
$$
 \boxed{\quad
  \left|\mathbb E\left[
      \chi_h(Z_n)e(\lambda Z_n)v(G_1,\ldots,G_n)\right]\right|
                            \ll_A e^{-A(\log h)^2}.
 \quad}                                                           \tag{1}
$$
The same proof allows v to depend arbitrarily on the ordered
gaps outside the last $o(h)$ positions before gap h. Specifically
it suffices that v be invariant under interchanging adjacent
gaps 1 and 2 among positions $h-\lceil h^{9/10}\rceil$ through
$h-1$, for all sufficiently large h. Divisions by the probability
of an event in the marks are **not** part of the bound.

## 1. Many separated macroscopic tests

Take an integer R tending to infinity. On N consecutive binary
steps let $d_j=R-Q_j$, with $Q_j$ the count of ones among the
first j steps, and suppose
$$
      N\asymp R,\qquad d_N>0,\qquad
               \max_{j\le N}|Q_j-j/2|=o(R).
$$
We use positive integer $R$ and index $j=0,\ldots,N$ here.
Let $a_j$ be the centered residue of $a\,2^{-j}$ modulo
$3^{d_j}$, for an integer a prime to 3. Say j is active if
$|a_j|\ge 3^{d_j}/10$. The following deterministic estimate
will permit many trials at each scale.

Suppose the active dates can be covered by a **bounded**
number of real intervals of total length W. Then
$$
             W\ge N-(\log_2 3)R-o(R) .                    \tag{2}
$$
The estimate holds uniformly in a. To prove it put
$$
          a_j=2a_{j+1}+e_j3^{d_{j+1}} .
$$
The integers $e_j$ are bounded, and vanish when both dates
are inactive, by the bounds on the centered residues. Enlarge
and round the covering intervals by $O(1)$ per interval to
cover all nonzero $e_j$ in $[0,N)$ by disjoint integer intervals
$[l_i,r_i)$. On a sequence violating (2), pass to convergent
normalized endpoint lists with a fixed number of intervals.
Merge across gaps of size $o(N)$, at no limiting cost. A
terminal gap of size $o(N)$ can be included in the last interval.

Unrolling gives
$$
    a_0 = 2^N a_N+\sum_i 2^{l_i}3^{d_{r_i}}T_i,\qquad
         T_i=\sum_{l_i\le j<r_i}
                2^{j-l_i}e_j3^{d_{j+1}-d_{r_i}} .
$$
In particular $|T_i|\le 2^{r_i-l_i+o(N)}$, since
$d_{j+1}-d_{r_i}\le (r_i-j)/2+o(N)$ uniformly.
We may assume the gap from the final interval to N is
$\gg N$. In fact after merging, if there is a terminal
interval $[l_i,N)$, shorten the original list of steps
to length $l_i$ and drop that interval. The loss in W and N
is the same up to $o(N)$, so the fixed fractional violation
persists and the new length is still comparable to R. End
activations of the shortened list are irrelevant as only
indices of nonzero $e_j$ need to be covered. Use the shortened
list in the unrolled identity if necessary.

Pass to a further subsequence and discard identically zero
terms in the sum, keeping the list of nonzero ones fixed.
Use the integer vector with coordinates
$$
          2^N a_N,\qquad 2^{l_i}3^{d_{r_i}}T_i.
$$
All coordinates have modulus at most $2^{O(N)}$. Use the
coordinate forms at 2 and 3, and at infinity replace the
first form by the sum of the coordinates. Their product of
absolute values is at most
$$
        |a_0|\,2^{-N}\prod_i |T_i|
             \le 2^{(\log_2 3)R-N+W+o(R)} .
$$
If only the first coordinate remains, its 2-adic
divisibility and the bound on $|a_0|$ are already
contradictory. Otherwise the Subspace Theorem for rational
forms at infinity, 2 and 3 gives a fixed nontrivial rational
relation along a subsequence, since the displayed bound is
exponentially small. But the 2-adic valuation of every
remaining interval term belongs to $[l_i,r_i+o(N)]$,
and that of the terminal term is at least N. The gaps
between these ranges tend to infinity, so the term of
least valuation after multiplying by fixed nonzero integer
coefficients cannot cancel. This proves (2).

## 2. Branching when varying the incoming date

We need a variant of the local branching estimate ACTIVITY (6).
Let $b_t$ be a clock on an integer interval $[0,n]$, starting
at zero and moving up by zero or one, with increments in
$[.45d,.55d]$ over all distances $d\ge L$. Take
$$
                 Y_{i,t}=B\,2^{t+i}3^{-b_t},\qquad B>0 ,
$$
for integer i, with no size restriction on B. Here t will be
read in **reverse** raw-bit order within a fixed piece. Call
a date active if $Y_{i,t}$ has distance at least $1/10$ to
the integers. The local estimates in ACTIVITY §§1–2, i.e.
(4), (5), propagation and (6), hold also in this setting.

Indeed the recurrence and (5) are unchanged. For propagation,
if all dates within $100R_0$ of t are inactive at i, (5)
makes $\|2^aY_{i,t}\|_{\mathbb R/\mathbb Z}<1/10$ for
$0\le a\le R_0$ when $R_0\ge L$ and the enlargement fits.
For the local statement use the proof of ACTIVITY §2 with
$R_0$ for its R. Everything through the choice of $h,K$ is
unchanged, including the positive odd integer D at the first
inactive date t of each selected stretch. In its (9) use
instead
$$
    u=a+j,\quad 1\le j\le K,\qquad
    Y_{i+a,t-u}=2^{-j}3^\ell D+O(2^{-U/12}),\qquad
                  \ell=b_t-b_{t-u}.
$$
Now $0\le\ell\le2h$. At fixed j the increments of $\ell$
over distances $d\ge L$ are at least $.45d$, so the bound
on multiplicity of marks is still valid. The row horizon
in MACRO can be taken as $2h+r+1$. The K consecutive dates
tested are **before** t, within $2h$, contained in the
enlargement $I^*$ since t is at or after the first date
of I and $2h<R_0$. For different t they are disjoint by
U-separation. Thus the middle-half test, marking and
contradiction all hold, with no change to the exponents.

Here is a consequence on a single interval of indices.
Fix the large integer $A_0$ as for the construction in
ACTIVITY §§3–4 and put $M=A_0^J$. Suppose L is large and
$L\le M^{1/10}$. Let I be an interval of dates with its
$500M$-enlargement in the domain. In any M consecutive
indices i, all but $O(M^{1-\eta})$, for an absolute
$\eta>0$, satisfy
$$
   \text{some active date in I}
     \ \Longrightarrow\
    \text{at least }M^{1/2}\text{ active dates in }
             I+[-300M,300M].                                      \tag{3}
$$
To see this, if there is any active test take the largest
index $i_*$ with one and choose an active date there.
Use the initial block $[i_*-M,i_*)$ of indices and this
date at its right endpoint. This block need not be aligned,
as only the uniform choices of consecutive children are
needed. It contains all the indices of interest below
$i_*$. Discard $i_*$ itself.

Use the tree construction of ACTIVITY §3 with factor $A_0$
and this initial block. The replacements above give exactly
the one-step bounds there. The total drift is at most
$201M$ and the required enlargements are within $500M$.
The number b of steps down to the terminal blocks is at least
$.9J-1$. When an index and then a path are sampled as in
ACTIVITY, the chance that more than $b/10$ steps are bad
is at most $e^{-100b}$ by the argument of (11) there.
Thus outside $O(Me^{-100b})$ indices, paths with at most
that many bad steps have probability at least half.
At such an index each good path has probability at most
$\lfloor A_0^{4/5}\rfloor^{-.9b}$. Distinct paths produce
distinct terminal dates by the separation in the construction.
This gives at least $M^{1/2}$ dates for large J, proving (3).
The exponent $\eta$ here is independent of any number of
intervals to which the estimate might later be applied.

## 3. A probability cost on one annulus

Encode the iid gaps by independent fair bits, a gap ending at
each one. Use raw-bit dates, so a date indicates a number of
bits already read. Fix a power $R=16^j$ and take $15R/16$
successive gaps, starting with remaining conductor R.
At date t in this piece write $Q_t$ for its count of ones
and evaluate the phase
$$
                \frac{[a\,2^{-t}]_{3^{R-Q_t}}}{3^{R-Q_t}},
                        \qquad 3\nmid a.                          \tag{4}
$$
Use the active test of §1. Fix any $P>0$. For all sufficiently
large R we claim
$$
   \Pr\{\text{fewer than }R^{1/8}\text{ active dates}\}
                               \ll_P R^{-P} .                     \tag{5}
$$
The bound is uniform in a, so a can be specified by the
entire past up to the start of the piece.

Choose a large fixed integer m, a power of two, depending on P.
Divide these $15R/16$ gaps into m successive equal bins of
$g=15R/(16m)$ gaps. For large R this is integral. With failure
probability $\ll_P R^{-P-1}$, the following conditions hold,
using sufficiently large $C_P$ and $L=\lceil C_P\log R\rceil$.

* The complete raw length N obeys $N=15R/8+O(R^{2/3})$,
  and all prefix counts differ from half their length by
  at most $R^{2/3}$.
* On all subintervals of raw length $d\ge L$, counts are
  in $[.45d,.55d]$.

Indeed apply the elementary binomial bounds through the
first $3R$ bits, adjusting the constant in the first length
estimate. The bound includes all subintervals by a union
bound. Call these conditions regularity. By (2), on every
regular realization for large R, at least $m/10$ bins
contain active dates. Otherwise the corresponding bin
intervals, including endpoints, would cover all active dates
with total length at most $(m/10)(2g+O(R^{2/3}))$,
less by a fixed multiple of R than
$(15/8-\log_2 3)R$. The o-term in (2) is uniform here
because m is fixed.

Use a block of four consecutive bins, testing its third bin.
The conditional probability given all gaps before the block
that

* the third bin has some active date,
* the last three bins together have fewer than $R^{1/8}$
  active dates and satisfy the second regularity condition

is $O_m(R^{-\eta_1})$ for a fixed $\eta_1>0$ independent
of m and P. The onset may depend on both.

To verify this, fix all bits of the last three bins, leaving
only the first bin's total length S random. Its maximal atom
is $O(g^{-1/2})$ and
$\Pr(|S-2g|>\sqrt R\log R)\ll_m e^{-c_m(\log R)^2}$
by the binomial formula for the position of the g-th one.
The phase at the start of the fixed three bins has a fixed
remaining conductor, and its numerator is a fixed unit
times $2^{-S}$ in the trits. Reading dates backwards in
these three bins, let $n$ be their raw length, $b_t$ their
cumulative count from the right, and $d_*$ the remaining
conductor at their right end. At reversed date t the
conductor is $d_*+b_t$. As S decreases by i from any
reference value, the phase modulo one takes the form
$$
                     B\,2^{t+i}3^{-b_t}.
$$
In fact take B to be the positive residue of the numerator
at the right end for the reference value, lifted to modulus
$3^{d_*+b_n}$, divided by $3^{d_*}$. Here the numerator
at that end means the original unit times the inverse
power of 2 for **all** elapsed bits. It is thus defined
to the larger precision. A single reference with S above
the whole testing range by $2M$ will allow every needed
i to be nonnegative, including the auxiliary blocks in (3).

Take $M=A_0^J$ maximal below $\sqrt R$. Partition the
central S range into $O_{A_0}(\log R)$ intervals of length
M, allowing an overhang. In reverse order the dates of the
third bin form I of (3), and both margins are at least
$g>500M$ for large R. Also $L\le M^{1/10}$ and
$M^{1/2}>R^{1/8}$ eventually. Thus the indicated event
requires S in $O(M^{1-\eta}\log R)$ positions in the central
range. The atom and tail bounds give the claimed probability,
for instance with $\eta_1=\min(\eta/4,1/8)$.

Among at least $m/10$ active bins we can choose at least
$\lfloor m/100\rfloor$ to be third bins of disjoint four-bin
blocks, for large m. Discard the first two and last bins,
then keep a most frequent residue class modulo four.
On regular realizations with fewer than $R^{1/8}$ active
dates, every selected block satisfies the preceding block
test. For any fixed selection the conditional bounds multiply
by exposing blocks in order, leaving intervening gaps
unrestricted. There are at most $2^m$ selections. Taking
m large enough in terms of P proves (5).

## 4. Combining annuli and making swaps

Take $h'=h-1$, and at raw date t in the full tape use
$$
  \theta_t=\frac{[\xi 2^{-t}]_{3^{h'-Q_t}}}{3^{h'-Q_t}}
                        \pmod1,\qquad Q_t<h'.
$$
Use the active test $\|\theta_t\|_{\mathbb R/\mathbb Z}
\ge1/10$. For each power of sixteen $h^{1/2}\le R\le h^{4/5}$
apply (5) starting just after $h'-R$ gaps. The test then
has exactly form (4) with its unit a determined by the past.
These gap intervals have disjoint interiors and there are
$\gg\log h$ of them. Thus for every fixed $A>0$,
$$
 \Pr\left\{\begin{array}{c}
     \text{fewer than } h^{1/16}\text{ active dates}\\
     \text{with } h'-h^{4/5}\le Q_t\le h'-h^{1/2}/16
       \end{array}\right\}
                           \ll_A e^{-A(\log h)^2}.                 \tag{6}
$$
Indeed every annulus must then fail, and the probabilities
in (5) multiply. Take P sufficiently large depending on A.
Shared boundary dates need no independence and the tests
on one annulus include its right endpoint.

For the real mark we further restrict the tested dates by
$$
               t\log2-Q_t\log3\ge (3/2)\nu h .
$$
On the displayed count range the discarded-date probability,
meaning the probability of discarding any date, is exponentially
small in h. This follows from the binomial bound, since the
first date in that range is at least $(2-o(1))h$ on typical
tapes, and failure requires a fixed fractional deviation. Thus
(6) holds also for the restricted test.

Scan the tape in order. At every eligible active date reveal
the next four bits as a block, then resume scanning. At other
dates reveal only one bit. Stop after the tested count range.
The choice of a block is made before its four bits are read.
Each such block has probability $1/8$ of being one of
$$
                         1101,\qquad1011 .
$$
In that case hide the choice between these two outcomes.
The schedule and all subsequent active tests use only the
count after this block and the later bits. Conditional on
what is revealed, the hidden choices are independent uniform.
This follows also by multiplying the probabilities of the
successive disclosures. Both words start and end with one,
and the two complete gaps after their first one are exactly
1 and 2 in either order. The chosen range ensures these
gaps lie in the allowed positions even for $n=h-1$.
Hence v does not depend on any hidden choice.

The contribution to $Z_n$ from the two alternatives differs
by $(3/8)3^{Q_t}2^{-t}$, and changes in distinct blocks
add independently since all subsequent counts and times
are unchanged. In the trit phase the difference, multiplied
by eight, is $\theta_t$ modulo one. Thus its distance to the
integers before that multiplication is at least $1/80$.
The real phase difference is at most
$(3/8)e^{-\nu h/2}$ in absolute value by the restricted
test. Every hidden choice therefore contributes a factor
of modulus at most a fixed $\rho<1$ to the conditional
Fourier expectation for large h.

The number of scanned blocks is at least a quarter of the
number of eligible active dates. The number of hidden choices
among the first k such blocks is binomial with parameter $1/8$
if missing trials are completed with fresh randomness.
This last statement is about the completed sequence, without
conditioning on there being k blocks. Indeed at each trial's
starting date the four fresh bits are independent and fair,
and a missing trial can be assigned from a separate independent
queue. It follows that having k or more trials but fewer than
$k/16$ hidden choices costs $O(e^{-c k})$. Take
$k=\lfloor h^{1/16}/4\rfloor$. Averaging the conditional
expectation bound and using (6) proves (1).

The argument permits a bounded mark determined by the order of
gaps elsewhere, or by the multiset on the swap range. It gives
no pointwise statement for a prescribed complete gap word.
The onset is ineffective because of (2) and MACRO.

## 5. Verification boundary

[Hot.lean](Hot.lean) checks the arithmetic of both recurrences
in §1 and [OVERHANG §2](OVERHANG.md). The clock D in the
file is $d_j$ for mixed trit conductor and $Q_N-Q_j$ for
pure cofactor. The second clock U is identically zero
in the first case and equals D in the second. Theorem
`TritHot.Path.unroll` gives the integer vector
identity for arbitrary disjoint blocks covering the carries.
Theorem `TritHot.excludes` excludes an integral
relation by 2-adic separation under the explicit size
inequality on every pair of nonzero terms. The interval
factor T absorbs the fixed cofactor d when applying that
theorem. The carry lemma for a one-trit denominator drop
is `TritHot.cold_drop`, with the other cases in
`TritHot.cold`.

[check_hot.py](check_hot.py) verifies the carry and
reverse-phase identities and swap bound in finite examples,
and compares direct chronological trajectories to the
mixed-modulus decoding in [SLIDING](SLIDING.md). The
Subspace Theorem, choices of scales and probability
estimates are written proofs.
