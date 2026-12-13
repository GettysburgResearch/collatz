# Removing the logarithm in lift recovery

**PROPOSED written theorem.** In the notation of [OVERLAP](OVERLAP.md),
for every $k\ge1$ and $b\ge0$,
$$
       \boxed{\displaystyle
       e(k,b)\asymp\min\left(1,\frac{b+1}{k}\right).}              \tag{1}
$$
The lower bound is proved there. We prove the upper bound here
with the same two inputs [PR 229 DENSITY][F] and [PR 231 PAIR][P].
In particular the error in estimating the integer lift alone from
$Y_k$ is of exact order $1/k$. We do not require the entropy
asymptotic of [DECODE](DECODE.md) for either bound.

A pair in the integral of OVERLAP charges the *product* of the
two masses. For the error probability there is an additional
denominator, the total mass at the observation. We use it by
merging all candidates on one side which have already synchronized.
Only the number of distinct survivors on this side matters.
The number of plausible integer starts per date is unrestricted,
so an initial compression by the endpoint bound in
[BINS (2)](BINS.md) is important in the proof.

## 1. Moving windows

It suffices to show that for all large N and $0\le b\le N/8$,
$$
                  \sum_{k=N}^{2N} e(k,b)\ll b+1 .                \tag{2}
$$
Indeed $e(k,b)$ is nonincreasing in k. For a given depth K use
$N=\lfloor K/2\rfloor$ and the trivial bound for large b or
small K.

Use $s\in[0,1)$ and the expansion (4) of OVERLAP at $Y_k=3^k s$.
Write the densities by label as $D_i$ at fixed k and their
sum as $D$. We have
$$
            D-\max_i D_i\le \sum_{i\ne j} D_iD_j/D ,
$$
with zero ratio if $D=0$. Expand the two numerators into their
summands as in (4) of OVERLAP. Keep the full denominator. In
any pair denote the two dates by $t,t'$. A summand has
$p=-\lfloor 2^t s\rfloor+a$ for $a\ge0$, and is bounded by
$C(1+a)^{-2}$. For (2) it costs $O(1)$ to discard pairs
involving any of
$$
        t>5N,\quad a>N^3,\quad |t-2k|>\epsilon N/4               \tag{3}
$$
on either side, for a sufficiently small absolute constant
$\epsilon>0$ fixed below. Indeed a discarded summand pays at
most twice its own mass. The date distribution is that of the
kth success in fair Bernoulli trials, with an exponential tail
at the indicated deviations. For $t\le5N$ the sum of the
pointwise bounds over $a>N^3$ is $O(N^{-3})$ per date.
We always have $t\ge k\ge N$.

Split into dyadic shells $A\le1+a<2A$ and $A'\le1+a'<2A'$.
By symmetry take $A\ge A'$ on the first side. Write
$H_0=\lceil\sqrt N\rceil$. Use the short range
$|t-t'|\le H_0$ with $H=H_0$, and the ranges
$H<|t-t'|\le2H$ with $H=2^j H_0$, $j\ge0$. We can restrict to
$H\le\epsilon N$. Each pair is covered at least H times by
$$
              t=n+h,\quad t'=n+h',\qquad 0\le h,h'\le 3H
$$
as $N/2\le n\le5N$ varies over the integers. For each H split
$[0,3H]$ into a bounded number of integer intervals of diameter
at most $H/8$. For the long ranges keep only pairs of intervals
$I,I'$ at distance at least $H/2$. For the short range no
separation is needed. Thus for each $A,A',H,I,I'$ we can
upper bound by summing the contribution of these windows over
n and dividing by H. We may enlarge each window by dropping
the range restrictions within $I,I'$.

## 2. One common sequence of fair bits

For each n use
$$
               s=2^{-n}(\alpha-P)\pmod1 ,
$$
where $0\le\alpha<1$ is uniform and P is independently Haar
binary, represented by any integer modulo $2^n$. This gives
uniform s. The real summand is $f(a+\{2^h\alpha\})$. Up to an
integer period $2^{n+h}$ the start is
$$
      2^h P+d,\qquad d=-\lfloor2^h\alpha\rfloor+a.
$$
Thus each candidate $i=(h,a)$ has an initial grade and state
$$
       j_i=q_h(d),\qquad X_i=3^{j_i}P+T^h d.
$$
From this point to the date n use the same stream of low bits
of P for all candidates. Define its grade at common date u by
$K_i(u)=j_i+q_u(X_i)$ and its state by $T^u X_i$. Two candidates
are **fused** if these grades and states agree. Once fused they
stay fused. Equality of states at equal grades does not depend
on the chosen representative of P modulo $2^u$, since the
changes on both arms are the same multiple of $3^{K_i(u)}$.
This also applies to the change of the representative of s.

The waiting period h is different for different candidates.
After this initialization, conditional on $\alpha$ and the
first u low bits of P, each state at date u is an odd affine
function of the remaining fresh Haar bits, with slope
$3^{K_i(u)}$. In particular, we may apply PAIR to any two
candidates with an integer offset from this date, and
$q_u(X_i)-u/2$ is a martingale with increments of modulus
$1/2$. We can use a single P in estimating the integrals for
all n. This is only an identification of their probability
spaces, not a claim about sampling the same s at all dates.

## 3. Representatives for the second side

Let $m=\lfloor N/3\rfloor$ and $r=\lfloor\lambda N\rfloor$,
with $\lambda>0$ sufficiently small. We choose a list B of
candidates which covers every candidate on the second side by
fusion at common date r. We allow extra candidates and ignore
the odd-start requirement in forming this cover. We need only
$h'\in I'$ and $0\le a'<2A'$. For each $h'$ include the
anchor $(h',0)$ if it has not fused by r with the preceding
anchor $(h'-1,0)$, and always include the first anchor of $I'$.

At each $h'$ first reduce the starts with $0\le a'<2A'$ by
identifying equal grades and states after
$L=\lfloor (\log_2(2A'))/4\rfloor$ steps from their original
starts, including the waiting period in this count. By the
interval proof of [BINS (2)](BINS.md), valid for translated
signed intervals verbatim, there are at most
$$
                      C(A')^{1-\delta}                           \tag{4}
$$
remaining candidates at this $h'$, with $\delta=1/256$.
Use the least $a'$ in each class. The identification is known
from the low L bits of the original base start
$2^{h'}P-\lfloor2^{h'}\alpha\rfloor$. For all large N we have
$L<r$. Include such a representative in B only if it has not
fused by common date r with the anchor for $h'$. This completes
the cover.

For $0\le u\le r$ let $B_u$ use the same selection but require
nonfusion only until common date u. For $u<L$ include all of
(4) without that comparison. For $u\ge L$ the list is known
from $\alpha$ and the low u bits of P. The lists are nested
with $B\subseteq B_u$, and
$$
       \mathbb E\# B_u\ll 1+
          \frac{H(A')^{1-\delta}(1+\log(2A'))}{\sqrt{u+1}} .    \tag{5}
$$
Here are the details. For two consecutive anchors the earlier
base start $x=2^{h'}P-\lfloor2^{h'}\alpha\rfloor$ is binary
Haar independently of the next binary digit v of $\alpha$.
One step from the later anchor $2x-v$ gives x if $v=0$
and $3x-1$ with grade one if $v=1$. PAIR (1) for $h'+u$
steps gives $O(1/\sqrt{u+1})$ for this comparison.

For (4), at a fixed $h'$ the base start is itself Haar.
Condition on its first L bits only. The choices in (4) are
then fixed. Its post-L states for a representative and anchor
are affine in fresh Haar bits. Their grade gap is at most L
and the integer offset is at most $(2A')^{C_0}$ in modulus for
an absolute $C_0$. This last bound follows by using a base
representative in $[0,2^L)$ and the bound
$|T^L x|\le(3/2)^L(|x|+1)$. Apply PAIR (3) with exponent $1/2$
for another $C_1\log(2A')$ steps so the expected half moment
of the normalized offset is bounded. The grade gap grows by
at most one per step. Restarting PAIR (1) now gives
$O((1+\log(2A'))/\sqrt{u+1})$ for nonfusion by date u, using
the trivial estimate if $u$ is less than twice the total
preliminary length. Summing proves (5). This argument uses
the unconditional Haar base start for (5), not Haar conditional
on all of $\alpha$.

## 4. Charging the denominator

Fix a first candidate $i=(h,a)$ and n. It contributes at just
one possible grade k. Assign the second-side terms to members
of B to which they have fused by r, using any tie convention.
At a common date $n\ge N/2$, members assigned to the same
representative have identical grades, final states, and last b
chronological parities, since $n-b\ge r$. At the common grade
their lift labels coincide by (4) of OVERLAP. Their total actual
mass is at most D. Thus the contribution summed over k and n
for this i is at most
$$
      C A^{-2}\,\mathbb E\sum_{j\in B} V_{ij},\qquad
      V_{ij}=\sum_{N/2\le n\le5N}
       \mathbf1_{K_i(n)=K_j(n),\ \sigma_{ij}>n-b},              \tag{6}
$$
where $\sigma_{ij}$ is the common-date fusion time. The
additional representatives used in making the cover do not
need any positive density of their own.

Let $M_i(u)=q_u(X_i)-u/2$. We will prove
$$
 \mathbb E\sum_{j\in B}V_{ij}
   \ll (b+1) e^{-c H^2/N}\,
            \frac{H(A')^{1-\delta}(1+\log(2A'))}{\sqrt N}.      \tag{7}
$$
For the short range the exponential here is just a bounded
factor.

Write $\mathcal F_u$ for $\alpha$ and the first u bits of P.
At common date m denote the absolute grade gap by G and the
normalized offset in PAIR by U, separately for each pair $i,j$.
From (8) of OVERLAP, restarted at m,
$$
       \mathbb E[V_{ij}\mid\mathcal F_m]\ll
           (b+1)(1+U^{1/4})e^{-cG^2/N}.                           \tag{8}
$$
The argument applies because $n-b\ge m$ throughout (6).
Moreover
$$
                 \mathbb E[U^{1/2}\mid\mathcal F_r]\ll1.           \tag{9}
$$
Indeed choose the representative $0\le P<2^r$ at date r.
Both states in that calculation, and the relative offset, have
modulus at most $\exp(C_2(H+r+\log N))$ since the starts have
modulus $O(2^{3H+r}+N^3)$ and the grade is at most $3H+r$.
This bound is sufficient by the geometric contraction PAIR (3)
during the $m-r$ fresh steps. Choose $\lambda$ and $\epsilon$
sufficiently small in terms of $C_2$ and the contraction factor
for exponent $1/2$.

By (5), (8) and (9), this proves (7) in the short range,
since $H\ge\sqrt N$. In the long ranges we may assume
$|j_i-h/2|\le H/32$ and likewise for all possible second
candidates with their own $h'$. Failure has probability
$O(N^{C_3}e^{-cH})$ by the binomial tail over $\alpha$ and
a union bound. Any polynomial cost on this event is harmless
since $H\ge\sqrt N$ and $H^2/N\le H$. Thus the initial grade
gap is at least $H/8$. If $G\ge H/16$, (8) supplies the desired
exponential. Otherwise either $|M_i(m)|$ or $|M_j(m)|$ is at
least $H/32$.

## 5. Large deviations on the surviving list

For a fixed first candidate i we have
$$
 \mathbb E\sum_{j\in B}
   \mathbf1_{\max(|M_i(m)|,|M_j(m)|)\ge H/32}
 \ll e^{-cH^2/N}\,
        \frac{H(A')^{1-\delta}(1+\log(2A'))}{\sqrt N}.             \tag{10}
$$
Indeed first treat increments from r to m of size at least
$H/64$ on either arm. Given $\mathcal F_r$ the binomial bound
applies to each arm separately and B is known, so (5) gives
the result for these increments.

For the earlier increments put $u_s=\lfloor r/2^s\rfloor$
for $s\ge0$. For every interval $[u_{s+1},u_s]$ with
$u_{s+1}\ge\max(1,L)$ test both increments against
$c_4 H 2^{-s/4}$, taking $c_4>0$ small enough that their
thresholds sum to less than $H/128$ per arm. The initial
unused interval has length $O(1+L)=O(\log N)$ and cannot
supply the remaining $H/128$. Enlarge B to $B_{u_{s+1}}$
for each test. Conditional on $\mathcal F_{u_{s+1}}$ each
candidate has probability at most
$C\exp(-c(H^2/N)2^{s/2})$ of this increment. Taking expectations
using (5) costs an additional factor $O(2^{s/2})$ over the
size bound at r. Summation proves (10).

To use (10) in (8) with the offset factor, apply
Cauchy–Schwarz on the measure consisting of expectation
and counting $j\in B$. The second moment of $1+U^{1/4}$ is
bounded on average by (9), since B is $\mathcal F_r$-measurable.
This only reduces the exponential constant. The proof of (7)
is complete.

## 6. Summing

There are $O(HA)$ possible first candidates. Multiplying (7)
by $C A^{-2}$ in (6), by $O(HA)$, and by $1/H$ for the
moving windows gives a bound
$$
   C(b+1)\frac{H}{\sqrt N}e^{-c H^2/N}
      \frac{(A')^{1-\delta}(1+\log(2A'))}{A}.
$$
The sum over dyadic heights $A\ge A'\ge1$ converges uniformly,
and the dyadic sum in H is bounded. The number of pairs of
subintervals $I,I'$ is bounded. This proves (2) and hence (1).

The argument sums over actual continuous s. Its use of fresh
binary P up to date n does not supply fresh bits beyond the
resolution of a prescribed dyadic grid.

[F]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
