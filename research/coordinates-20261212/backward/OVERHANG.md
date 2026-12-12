# Mixing extra digits while retaining real and gap information

**PROPOSED written theorem.** The input is
[HOT](HOT.md), with the same Subspace Theorem and
[ACTIVITY](ACTIVITY.md) dependencies. We adapt the Plancherel
step of [MARKED](../section/MARKED.md), [Tao §6](https://arxiv.org/pdf/1909.03562)
and the mixed modulus argument cited in
[PR225](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md).
Relative to PR225 we use a smaller range of extra digits and
obtain a smaller error in that range. See [HOT](HOT.md) for
the prior unmarked scalar bounds of fourier_wren. Write
$$
 \mathcal E_A(n)=\exp(-A(\log n)^2),
          \qquad \nu=\log2-\tfrac12\log3,\qquad \gamma=\log_2 3 .
$$
All logarithms without a base are natural.

## 1. Statement

Use n independent gaps and $Z_n$ as in HOT. Fix $0<\delta<1$,
and take any odd integer
$$
                 q=3^k d,\qquad (d,6)=1,\qquad
                      1\le q\le\exp(n^{1-\delta}).
$$
Use the simultaneous trit and cofactor observations
$$
               z=Z_n\bmod 3^n q,\qquad
                     z_0=Z_n\bmod 3^{\lfloor n/2\rfloor} .
$$
In addition to the gap histogram (the multiset of all n
gaps), record the exact positions of every gap larger
than $\lceil 8\log_2 n\rceil$. Denote the resulting mark by W.
It retains the total $S_n$, the erasure count
$\sum_{i\le n}\lfloor(G_i-1)/2\rfloor$, and every other
sum of a function of a single gap.

Let $z'$ be chosen uniformly among lifts of $z_0$ to the same
ring as z, conditionally independently of everything else.
For any $A>0$ and any real $|\lambda|\le e^{n/100}$ we have
$$
 \boxed{\quad
    \sum_{w,a}\left|\mathbb E\left[
       e(\lambda Z_n)1_{W=w}(1_{z=a}-1_{z'=a})\right]\right|
               \ll_{A,\delta} \mathcal E_A(n).
 \quad}                                                           \tag{1}
$$
In particular the $\lambda=0$ bound gives mixing in total
variation with the marks retained. One may also replace $e(\lambda
Z_n)$ by a threshold in the **real** $Z_n$, allowed to depend
on the pair $(w,a)$, as proved in §4 below. The actual real
value is used in both summands. The claim does not retain it
as an arbitrary measurable observation.

## 2. Primitive mixed coefficients

Here are details of the extension to mixed characters, including
some that have fewer trits than the number of gaps. In this
section use N gaps,
$$
   \chi(z)=e\left(\frac{\xi[z]_{3^h d}}{3^h d}\right),
                   \qquad (\xi,3^h d)=1 .
$$
Allow $h=0$. For any fixed $0<c<1$, $0<\delta_0<1$, assume
$$
   0\le h\le N+N^{1-\delta_0},\qquad
   1\le d\le\exp(N^{1-\delta_0}),\qquad
                      h\ge cN\quad\text{or}\quad d>1 .
$$
If $|\theta|\le1$ and $|v|\le1$ is any function of the
gaps invariant under interchanging adjacent entries 1 and 2,
then
$$
        |\mathbb E\chi(Z_N)e(\theta Z_N)v|
                       \ll_{A,c,\delta_0} \mathcal E_A(N).          \tag{2}
$$

First suppose $h\ge cN$ and consider the trit annuli in HOT §4
with $h'=h-1$. Use all powers of sixteen R in
$$
                N^{1-\delta_0/2}\le R\le N^{1-\delta_0/4}.
$$
There are $\gg_{\delta_0}\log N$ such powers and every
annulus ends sufficiently before the last gap, because
$R/16\gg N^{1-\delta_0}$. The initial numbers of remaining
trits are R as in HOT. The centered phase denominators in
HOT §1 are now $3^{d_j}d$, with d fixed in one application
of that section and $\log d=o(R)$ uniformly. The corresponding
integers $a_j$ are nonzero and
$$
                a_j=2a_{j+1}+e_j\,3^{d_{j+1}}d .
$$
In the proof of HOT (2) each interval term now has an
additional factor d, and the bound at infinity on $|a_0|$
has one more. Thus the estimated product has at most an
extra $d^{O(1)}=2^{o(R)}$ for a fixed number of intervals.
Valuation separation at 2 is unchanged. The proof of (2)
in HOT therefore applies without any limiting change to
its coefficient. The representation in HOT §3 uses the
same B divided also by d, lifting the residue there to
modulus $d3^{d_*+b_n}$. Everything else through HOT (6)
holds with the displayed range of R and with
$N^{(1-\delta_0/2)/8}$ in place of $h^{1/16}$.
All tests use counts $Q_t\gg_c N$. Thus the real
difference in any swap is exponentially small for
$|\theta|\le1$, outside exponentially small probability
by the binomial estimate, using the predictable restriction
$t\log2-Q_t\log3\ge c\nu N$ at eligible dates.
The trit-plus-cofactor phase difference multiplied by
eight is precisely the tested phase as before. This
gives (2).

For $h<cN$ we have $d>1$. Beyond h gaps the phase
after multiplying the swap difference by eight has only
denominator d. Use disjoint successive pieces of $15R/16$
gaps of the same lengths as above, ending at the end of
the tape up to a fixed buffer of ten gaps and arranged
in order of decreasing R. Their total length is $o(N)$,
so the trits have disappeared, and the real part is
handled exactly as above with a fixed positive lower
bound on $Q_t/N$. In one such piece the tested phases
have form
$$
               a 2^{-j}3^{Q_j}/d \pmod1 ,
$$
with unit a given by the past and $Q_j$ now local.
For the centered numerator there is the recurrence
$$
        3^{Q_{j+1}-Q_j}a_j=2a_{j+1}+e_j d .
$$
Again $e_j$ vanishes if both dates are inactive.
For a raw piece of length L with $Q_j=j/2+o(L)$ the
version of HOT (2) is now
$$
           W_*\ge (1-\gamma/2)L-o(L)
$$
for a cover of active dates by a bounded number of
intervals of total length $W_*$. Indeed unrolling gives
$$
    3^{Q_L}a_0=2^L a_L+
         d\sum_i 2^{l_i}3^{Q_L-Q_{r_i}} T_i,\qquad
    T_i=\sum_{l_i\le j<r_i}
              2^{j-l_i}3^{Q_{r_i}-Q_{j+1}}e_j .
$$
In the same proof remove any terminal interval as before,
leaving a fixed fractional violation on the truncated list.
All interval multipliers obey $|T_i|\le 2^{r_i-l_i+o(L)}$.
The product bound is $2^{\gamma Q_L-L+W_*+o(L)}$ since
$\log d=o(L)$. This suffices for the same contradiction.

The branching argument still applies. To see the real
representation on a reversed fixed piece with total b ones,
use the lift of the terminal numerator modulo $d3^b$ which
is divisible by $3^b$ and agrees with the terminal
numerator modulo d. Dividing that lift by d gives B
for HOT §3. Reversing by t raw steps with $b_t$ ones
then gives $B\,2^t 3^{-b_t}$ modulo one. Advancing the
incoming shift by i multiplies by $2^i$ as required.
Hence the same probability bound holds on each piece.
Since $1-\gamma/2>1/10$, the fraction of active bins
used in HOT §3 is available. Multiplying the bounds and
using the same greedy swaps proves (2) in this case as well.

## 3. Passing to summed absolute error

Put $l=\lfloor n/2\rfloor$. For $l<h\le n+k$ compare the
law on $3^h d$ with the uniform lift from $3^{h-1}d$.
Also compare the law on $3^l d$ with the uniform lift
from $3^l$. Retain the real Fourier factor and W throughout.
Uniform lifting preserves the sum norm of a complex measure,
so it suffices to prove (1) for each comparison, at arbitrary
quadratic-logarithmic precision.

Write $M=3^h d$, using $h=l$ for that last comparison,
and set $r=\lfloor\log_2 M\rfloor$. Stop the gaps at the
first j with $S_j\ge r$. We may use an infinite supply
for this rule. For any fixed $B>0$, up to probability
$O_B(\mathcal E_B(n))$ we have
$$
       j\le .9h,\qquad
       r\le s=S_j\le r+C_B(\log n)^2,\qquad
                      Z_j\le e^{C_B(\log n)^2}.                    \tag{3}
$$
In particular this stops before n. For the first bound
use $r=(\gamma+o(1))h$ and the binomial count of ones
in the first r bits. For the overshoot use the geometric
tail. The last bound follows by taking square roots in
the series and summing expectations, with ratio
$\sqrt3/(2\sqrt2-1)<1$. These restrictions use only
the stopped prefix.

For the W count put $K=\lceil8\log_2 n\rceil$.
Except on probability $O_B(\mathcal E_B(n))$, the total
of all gaps larger than K is at most $C_B(\log n)^2$.
In fact for a single gap G,
$\mathbb E\,2^{G1_{G>K}/2}\le1+C2^{-K/2}$.
Apply this to all n gaps and Markov's inequality.
Use the bound separately on the stopped prefix and the
remaining gaps. The number of possible marks for either
piece is at most $e^{C'_B(\log n)^2}$. For small gaps
there are at most $(n+1)^K$ histograms, and the large ones
are at most $O_B(\log n)$ in number, each with a specified
position and size at most $C_B(\log n)^2$. A prefix and
suffix mark at the specified cut determine the full W.
Discarding the indicated failures, before splitting into
cells, costs at most twice the discarded probability in
each comparison.

Fix j, s and a retained prefix mark. The stopped prefix
gives a complex measure P on residues modulo M using the
factor $e(\lambda Z_j)$. We have
$$
       \max_z|P(z)|\le M^{-1}e^{O_B((\log n)^2)},\qquad
                       \sum_z |P(z)|\le1 .
$$
Indeed the distinct integer numerators $2^s Z_j$ lie
between zero and $M e^{O_B((\log n)^2)}$ by (3), and
the individual gap words have probability $2^{-s}$.
To see distinctness, remove the last term $3^{j-1}$
in the numerator. Successive 2-adic valuations after
removing recovered terms give the increasing exponents
$s-S_{j-1},s-S_{j-2},\ldots,s-S_1$.

For each retained remaining mark the rest of the law
is a convolution factor with argument $3^j2^{-s}Z_{n-j}$
and real frequency $\theta=\lambda3^j2^{-s}$ on $Z_{n-j}$.
Here $|\theta|\le1$ for large n, since
$3^j2^{-s}\le 2\cdot3^{-.1h}$. For the comparison to
$3^{h-1}d$, the frequencies surviving subtraction are
those with full trit conductor h. After multiplication
by $3^j2^{-s}$ the conductor is $3^{h-j}d'$ with
$d'\mid d$. We have
$$
         h-j\ge .1h\gg n,\qquad (h-j)-(n-j)=h-n\le k.
$$
For the comparison at $3^l d$ the frequencies surviving
are those with nontrivial cofactor, still nontrivial after
multiplication. Their trit exponent after multiplication
is at most $l-j$. In every case (2) applies with $N=n-j$
comparable to n and, for example, $\delta_0=\delta/2$.
The specified remaining mark is invariant under the swaps.

Hence each surviving frequency has its suffix Fourier
factor bounded by $O_{F,\delta}(\mathcal E_F(n))$ for
arbitrarily large F. Parseval and Cauchy–Schwarz bound
the sum norm after subtraction for these pieces by
$$
      O_{F,\delta}(\mathcal E_F(n))
               \left(M\sum_z |P(z)|^2\right)^{1/2}
                  \ll_{F,\delta} \mathcal E_F(n)
                                    e^{O_B((\log n)^2)} .
$$
First take B sufficiently large, then F large depending
also on B. There are at most $e^{O_B((\log n)^2)}$
choices of the marks and polynomially many other indices.
Summing with the stated order of choices proves (1).

## 4. Real windows

In fact
$$
      \sum_{w,a}\sup_{u\in\mathbb R}\left|
         \mathbb E\left[1_{Z_n<u}1_{W=w}
                       (1_{z=a}-1_{z'=a})\right]\right|
                      \ll_{A,\delta}\mathcal E_A(n).              \tag{4}
$$
This is stronger than a bound with one common threshold.
It allows a bounded multiplier of uniformly bounded
variation in the real coordinate, separately for every
pair $(w,a)$.

For this assertion a small-ball bound for the unconditional
real law alone would not control the supremum. Instead we
use positivity on the two sides and Fourier smoothing.
Put $p=\lfloor\sqrt n\rfloor$, $U=2^{-p}$. First we claim
$$
     \sum_{w,a}\sup_u
         \Pr\{W=w,\ z'=a,\ Z_n\in[u,u+U]\}
                           \ll_A\mathcal E_A(n).                  \tag{5}
$$
Since $z'$ is uniform on each class modulo $3^l$, the
same sum with $a=z_0$ on that smaller ring equals the
left side. Restrict W to the $e^{O_A((\log n)^2)}$
values in §3 at the desired precision. The total cost
of discarding an event is always bounded by its
probability here, since every term counts only its own
$(W,z_0)$.

Expose the first p fair bits giving j ones. Discard
$j>.55p$ at exponentially small cost in p. The remaining
$N=n-j$ gaps are independent and fresh after the bits
are cut, by the fair-bit construction, even when the cut
is internal to a gap. Their series V gives
$$
                   Z_n=2^{-p}(C+3^j V)
$$
with C the integer intercept numerator of the p bits.
At fixed j those numerators are distinct. For example
their decreasing 2-adic exponents can be removed from
smallest to largest as in §3, with the number of
trailing zeros allowed to be positive.

Fix a small absolute $\epsilon>0$. We can require
$V\le e^{\epsilon p}$ and also that its residue
modulo $3^{l-j}$ have subprobability masses bounded by
$$
                e^{3\epsilon p}\,3^{-(l-j)}
$$
after discarding a further event of probability
$O_\epsilon(e^{-c_\epsilon p})$. For the latter statement
stop its raw length at the first gap end at or beyond
$\lfloor\gamma(l-j)\rfloor$. Require the overshoot to be
at most $\epsilon p$ and the stopped real value at most
$e^{\epsilon p}$, and require this to happen before the
$(l-j)$-th gap. The exceptional probabilities have the
stated bound by the same estimates as in (3). For each
fixed stopping index and total, the residue at that stop
has the claimed bound with factor $e^{2\epsilon p}$
by the prefix numerator count. The later independent
translation preserves that bound by convolution.
Summing over polynomially many indices and totals proves
the bound with the displayed factor. The final restriction
on V can only decrease the retained subprobabilities.

Now fix a residue $a_0$ modulo $3^l$ and a real interval
$[u,u+U]$. The allowed C at fixed j are congruent to
$2^p a_0$ modulo $3^j$, and lie in an interval of length
at most $1+3^j e^{\epsilon p}$. Thus only
$O(e^{\epsilon p})$ values are possible. Each prefix costs
$2^{-p}$ and requires a single remaining trit class
modulo $3^{l-j}$. We can ignore the prescribed W on these
retained events. Summing over $a_0$, W and j therefore costs
at most
$$
      e^{O_A((\log n)^2)}\, 2^{-p} 3^{.55p}e^{4\epsilon p} ,
$$
exponentially small in p for small enough $\epsilon$.
This proves (5), including the cost of the earlier exclusions.

For (4) discard the real tail above $e^p$ at cost
$O(e^{-p/2})$ by the square-root moment when comparing
inequalities. Work on the circle of circumference
$T=4e^p$ represented by $[-T/2,T/2)$. For each threshold
$0\le u\le e^p$ sandwich its test on $[0,e^p]$ between
the indicators of $[-1,u-U]$ and $[-1,u+U]$, each
convolved with uniform probability on $[-U/2,U/2]$.
Thresholds outside this range can use constant tests
there. The two bounds differ on $[0,e^p]$ only within
$2U$ of u. Their Fourier coefficients at nonzero index k
are at most $C\min(1/|k|,T/(U k^2))$, uniformly even when
u varies with $(w,a)$. Truncating at $|k|\le e^{5p}$
costs $O(e^{-p})$ in supremum norm. At every retained
frequency $k/T$ we may use (1), and the sum of uniform
coefficient bounds is $O(p)$. Thus either smoothed test
has the summed error in (4). The gap between them need be
charged only under $z'$ by positivity, and is controlled
by (5) with finitely many intervals. This proves (4).
For bounded variation multipliers use the interval
bound and partial summation, allowing both endpoints
by taking limits.

The argument gives the same conclusions for any coarser W,
and for a comparison that keeps all n trits and only
replaces the extra q classes by uniform. For the latter
apply the averaging operator from level $3^n$ to its
lifts to both sides of (1) or (4). It fixes the ideal law,
and contracts the stated norms. The triangle inequality
therefore costs at most a factor two.
