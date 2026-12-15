# Additive energy for ordinary inverse origins

**Proposed theorem with the relative entropy input of
[PR 231, FINITE §1 (3)][F].** We transfer a Fourier-moment
exponent from *unrestricted dyadic parity digits* to sums of
*ordinary integers with a common Collatz endpoint*. The latter
can be tested at trit frequencies. The transfer is on the
exponential scale. It does not give polynomial control of the
moments, even if the dyadic exponent vanishes.

All logarithms and entropies here are to base two. Use the
shortcut $T(x)=x/2$ on even integers and $T(x)=(3x+1)/2$ on
odd ones, allowing either sign. Write
$$
   \gamma=\log 3,\quad h=H_2(p),\quad r=\gamma p,\quad
   G=h-r,\quad u=1-r,\qquad 0<p<1.
$$
Assume
$$
                         u>0,\qquad 2G\ge u.                      \tag{1}
$$
In particular this includes $p=1/3$ from [ATOMS](ATOMS.md).

## 1. Statement

For an integer $L\ge1$ let $\eta_{p,L}$ be the probability on
$\mathbb Z/2^L$ obtained by prescribing independent Bernoulli-p
parities at the first L shortcut steps. Indeed, for a length-L
parity word w of grade $s=|w|_1$, set
$$
       D(w)=\sum_{i:w_i=1}2^i 3^{\#\{j>i:w_j=1\}},\qquad
        T^L x=\frac{3^s x+D(w)}{2^L},                             \tag{2}
$$
indexing from zero. The source residue is $x=-3^{-s}D(w)\bmod 2^L$,
by the parity bijection, which also follows by undoing each
affine step modulo decreasing powers of two. For even $d\ge4$ put
$$
 M_{d,L}(p)=\sum_{\xi\bmod2^L}|\widehat\eta_{p,L}(\xi)|^d,\qquad
 A_d(p)=\lim_{L\to\infty}\frac1L\log M_{d,L}(p).
$$
Use ordinary Fourier transforms of measures, with the zero
coefficient equal to total mass. Then
$$
     0\le A_d(p)=\inf_{L\ge1}\frac1L\log M_{d,L}(p)
                               \le\log(1+|1-2p|^d).                \tag{3}
$$
In fact $2^{-L}M_{d,L}$ is the probability that d independent
residues have equal sums of their first and second halves. For
any specified right side and any odd multipliers on the d terms,
the probability of the congruence is at most this, by Fourier
inversion and Hölder. Given the initial L bits of each of d
independent words of length $L+m$, the remaining m bits specify
independent $\eta_{p,m}$ residues. If the initial congruence is
satisfied, the remaining sum condition on these residues has
odd multipliers $3^{-s_i}$ with signs by (2). Hence
$M_{d,L+m}\le M_{d,L}M_{d,m}$, proving (3) by subadditivity
and $L=1$.

For each n let $X_n$ be a nonempty set of ordinary integers
with common endpoint $T^nx=y_n$. Suppose that on each element
the n-bit parity string has empirical pattern frequencies
converging to those of independent Bernoulli-p bits. This means
uniform convergence across $X_n$ for each fixed finite binary
pattern, counting overlapping occurrences. Let $E_d(X)$ count
ordered d-tuples in $X^d$ with equal sums of first and second
halves. We claim
$$
      \boxed{\displaystyle
       \limsup_n n^{-1}\log E_d(X_n)\le dG-u+A_d(p).}              \tag{4}
$$
There is no condition on the growth, sign or trit digits of $y_n$.
If $X_n$ is in an interval of length at most $2^{un+o(n)}$ and
$3^m\le 2^{un+o(n)}$, then for
$\nu_n=2^{-Gn}\sum_{x\in X_n}\delta_{x\bmod3^m}$,
$$
         \sum_{\xi\bmod3^m} |\widehat\nu_n(\xi)|^d
                          \le 2^{(A_d(p)+o(1))n}.                 \tag{5}
$$
Indeed, the congruence of the sums modulo $3^m$ has at most
$1+O_d(2^{un+o(n)}/3^m)$ possible ordinary differences. Each
specified difference occurs at most $E_d(X_n)$ times by
Cauchy–Schwarz on the two representation functions. Orthogonality
then gives (5). The same conclusion holds for probability
normalization when $|X_n|=2^{Gn+o(n)}$.

For instance take $p=1/3$ and a strict inverse record cell
of [PR 237, PRESSURE (3)–(4)][P] at $\beta=.565$, with $k/n\to p$
and any common unit terminal, including $-2$. Its parity words
are the same as for any positive terminal in the same trit class
modulo $3^k$, by (2) and inverse legality. With the indicated
pressure hypotheses one may remove a fraction smaller than any
inverse power of n to get $X_n$ obeying the empirical assumption
and $|X_n|=2^{Gn+o(n)}$. Use a diagonal sequence of fixed tests
in (4) of that reference. The interval bound is automatic here,
since the odd fraction of every suffix is below $\beta$ and
$D(w)/2^n$ in (2) is bounded by a converging geometric sum.
The same applies to other parameters in (1) admitting that
strict-cell input.

One effect is that the number of trit coefficients larger than
$2^{-\delta n}$ in magnitude is at most
$$
                 2^{(C_p\delta\log(1/\delta)+o(1))n}             \tag{6}
$$
for every small fixed $\delta>0$. Take $d=O_p(\log(1/\delta))$
even in (3) so that $|1-2p|^d\le\delta$, and apply (5).
The order of limits matters. No uniform error as $\delta\to0$
is claimed.

## 2. Synchronizing clocks and controlling the carries

Fix a block length L. Split $X_n$ by the sequence of grades
$s_j$ of its N full length-L blocks in forward order, and by
the individual trailing bits, where $N=\lfloor n/L\rfloor$.
By
$$
 E_d(X)^{1/d}=\left\|\sum_{x\in X}e^{2\pi i x\theta}
                                \right\|_{L^d([0,1])},
$$
the triangle inequality bounds $E_d(X_n)$ by
$((L+1)^N2^L)^d$ times the largest class energy. Work with
a maximizing class. In its deterministic clock string, the
empirical law of any fixed number of consecutive block grades
converges to the corresponding iid binomial law. Indeed,
aligned block samples of any of our words have only one
possible subsequential limit. Viewed in bits this limit is
shift-by-L invariant and its average over the L translates is
the Bernoulli law by hypothesis. Ergodicity of that law under
shift by L proves the assertion. This works for every fixed
alignment length, including multiples of L.

Take a uniform additive tuple in the class. Write $\epsilon_i=1$
on the first half and $-1$ on the second. For the i-th word in
block j let $w_{ij}$ denote its parity substring. The integer
carries $S_j=\sum_i\epsilon_i T^{jL}x_i$ satisfy
$$
 S_0=0,\qquad
 S_{j+1}=2^{-L}3^{s_j} S_j+
                    2^{-L}\sum_i\epsilon_i D(w_{ij}).             \tag{7}
$$
The additive terms are bounded in terms of $L,d$. The carries
are tight when the observation date j is uniform in $[0,N)$,
uniformly in the chosen tuple.

Here are details for tightness. Write $a_j=\gamma s_j-L$,
bounded by L in magnitude. Group these in disjoint windows
of K blocks. A full window is bad if its average exceeds
$-uL/2$. For fixed K the limiting fraction of sites in bad
windows is $\delta_K\to0$ as $K\to\infty$ by the iid binomial
law. Include the incomplete final window among bad sites.
Any interval of length $l\ge C_u K$ with sum exceeding
$-uLl/4$ contains a fraction at least $c_u>0$ of bad sites.
This follows by bounding the two partial end windows by $2KL$
and using $a_j\le L$ even on bad sites. Thus only
$O_u(\delta_K+o(1))$ of the dates can have any such interval
immediately preceding them. To see the covering bound, greedily
select disjoint witness intervals in decreasing order of length,
so their triples cover the union, whose size is at most three
times the number of bad sites divided by $c_u$. Shift the
count of right endpoints by one. At all remaining dates the
products in the expansion of (7) for lengths $l\ge C_u K$
are bounded by $2^{-uLl/4}$, and the shorter products are bounded
in terms of K and L. This proves tightness.

Extract a stationary limit of the block words, clocks and S
viewed from that random date along a subsequence attaining the
limsup of class log energy per block. Use arbitrary padding at
both ends and diagonal extraction on finite windows. The
clock marginal is iid binomial, hence the same in almost every
ergodic component. In each such component $S_0$ is determined
by the word past. Indeed the product over the last m steps
tends to zero almost surely by negative mean log multiplier,
and its product with $S_{-m}$ tends to zero in probability by
stationarity. Expand (7) from $-m$ to get the measurability.


## 3. Charging one additive constraint and d−1 endpoint constraints

In a limiting ergodic component, read blocks in **reverse**
order. Write $\mathcal E_i$ for the entire clock process and
the entire word processes for coordinates before i. Set
$$
 h_i=H(w_{i0}\mid\mathcal E_i,\ w_{ij}:j>0).
$$
These are relative entropy rates, in bits per block. Their
sum is the joint word entropy rate relative to the clocks,
by the finite-alphabet chain rule. This sum can equally be
computed in forward order. One justification for both facts
is that the rate conditional on a full stationary environment
equals the difference of the joint and environment rates.
For finite alphabets this follows by bounding the block
conditional entropy from below by conditioning on the entire
environment and word past, and from above, away from block
boundaries, by conditioning on a fixed window of the
environment and a fixed word past. Let the window tend to
infinity. Also $h_i\le Lh$ by the expected grade and the
Bernoulli cross-entropy bound.

In forward order, condition the tuple block on the word past
and all clocks. In particular we know $S_0$ and $s_0=s$.
By (7), the d block source residues from (2) must have signed
sum congruent to $S_0\bmod 2^L$. Under independent Bernoulli-p
bits this condition alone costs probability at most
$2^{-L}M_{d,L}$. Every block tuple with the specified common
grade has probability $p^{ds}(1-p)^{d(L-s)}$. Bounding the
entropy by log support size and averaging in s gives
$$
              \sum_i h_i\le d Lh-L+\log M_{d,L}.                  \tag{8}
$$

Now expose the actual finite tuples one coordinate at a time.
Only the first $d-1$ coordinates are needed since the last
integer is determined by the sum. Given the endpoint the
parities specify the integer, and the trailing bits were
fixed in our class. The normalized log class energy is thus
a sum of $d-1$ finite conditional entropy rates. We claim its
upper limit is at most the component average of
$$
                  \sum_{i<d}(h_i-rL)_+.                         \tag{9}
$$
In the finite chain rule for coordinate i reveal the blocks
in reverse order. Conditional on dates and blocks already
revealed, the current terminal is known by undoing (2) from
$y_n$. For any fixed m and away from the ends its residue
modulo $3^{s_j+\cdots+s_{j-m+1}}$ is a function of the next
m blocks in reverse order, including the current one. It is
the intercept of the corresponding composition with current
block outermost. Thus the ith rate is bounded above, up to
$O_{d,L}(m/N)$, by the random-date entropy of the ith block
given the following finite data.

* Its m preceding blocks in reverse order.
* The clocks and earlier coordinates in a radius-m window.
* The indicated trit residue.

Indeed, adding the date, full earlier coordinates and full
already exposed part of this coordinate yields exactly the
conditioning of the chain rule in the interior. These data
are finite-window functions. Pass to the stationary limit
and then let m tend to infinity. The third item gives the
whole trit address, since future grade in reverse order
diverges almost surely. This conditional entropy is the
average of its component versions. More explicitly, backward
averages of cylinders in the first two items recover the
ergodic component of the projected process on clocks and
coordinates through i. The projection of almost every full
ergodic component is ergodic. Hence the projected component
is measurable from the conditioning and gives the same
integral as decomposing the full process.

Apply [FINITE §1 (3)][F] in each component with environment
$\mathcal E_i$. At grade s the list of digits $D(w)$ for
words of that grade has distinct residues modulo $2^L$ by
(2), and grade zero gives only zero. Replacing blocks by
digits is invertible given the clock. The mean log trit
modulus is $rL>0$. The identity therefore gives exactly
$(h_i-rL)_+$ for the limiting conditional entropy with the
trit address added. This proves (9).

If all $h_i$ for $i<d$ are at least $rL$, use (8) to bound
(9) by
$$
          d Lh-L+\log M_{d,L}-(d-1)rL
                  =(dG-u)L+\log M_{d,L}.
$$
Otherwise use $h_i\le Lh$ to bound (9) by $(d-2)GL$, no
larger by (1). Restore the class factor to obtain
$$
  \limsup_n n^{-1}\log E_d(X_n)
        \le dG-u+\frac{\log M_{d,L}+d\log(L+1)}{L}.
$$
Let L tend to infinity and apply (3). This proves (4).

## 4. Scope

At $p=1/3$, the loss $A_d$ in (4) is at most
$\log(1+3^{-d})$ and can be tested from above by (3) at
larger finite L. See [check_additive.py](check_additive.py)
for exact small checks. The additional proposed result
[DYADIC](../weights/DYADIC.md), with its indicated sparse-clock
inputs, proves $A_d=0$ for every sufficiently large even d
in the full range (1). Thus (6) improves to
$2^{(C_p\delta+o(1))n}$ with that input. We have no such
claim for a specified small d such as six. The zero exponent
still leaves the question of pairing (5) with the
faster-than-polynomial but potentially subexponential decay
in [MASKS](MASKS.md). In particular this gives no decision
on convergence of the critical tree series in ATOMS.

[F]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/FINITE.md
[P]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md

