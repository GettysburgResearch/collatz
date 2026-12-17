# Three prescribed counts and an ordinary integer equality

**Proposed written theorem.** For every triple of central grades we
obtain a local limit, with a power error, for exact equality of a
signed sum of three numerator integers to a prescribed integer.
We also obtain a lower bound at every congruence class modulo
$2^n$ with all three counts prescribed separately. The latter
conclusion in [Three Numerators][T] was averaged over the
counts, allowing exceptional tuples. The interval of biases in
[Landings](LANDINGS.md) is broader, but uses four words.

We use [All Powers §1][P] for its local matrix bound,
[Joint §§1–3][J] for the two-window argument, and
[Two Copies (1)][C] for its pointwise bound. The positive lower
bound in the congruence result uses [Three Numerators (6)][T].
These are research inputs with the cited dependencies. The
proof of the fixed-count estimate below uses the square
calculation of [Three Numerators §1][T] with a different
induction and a real shift.

## 1. Statement

Use the notation of [Landings](LANDINGS.md). Set $p=1/2$ and
write $\mu$ for the joint intercept law in
$\mathbb R\times\mathbb Z_3$. Use $H(a)=\log_2(2+|u|+3^m)$
for $a=u/3^m$ in lowest terms, with $m=0$ at zero.
Take $0\le z\le1$ and a count k with $|k-n/2|\le A\sqrt n$.
On $v\bmod2^n$ put
$$
   G_{n,z}(v)=
      \begin{cases}
         f_{1/2,z}(a),& v\equiv a\bmod2^n,\ H(a)\le n^{9/10},\\
         0,&\text{otherwise}.
      \end{cases}
$$
Here remainders of rational numbers use the inverse of three.
The listed frequencies are distinct for large n, by clearing
the denominators. For every $d>2$ there is $c_d>0$ such that
uniformly in z and k,
$$
 \boxed{\quad
       \|W_{n,k}(\cdot+z)-G_{n,z}\|_{\ell^d}\ll_{A,d} n^{-c_d},
       \qquad
       \sum_{H(a)>L}|f_{1/2,z}(a)|^d\ll_d(1+L)^{-c_d}.
       \quad}                                                     \tag{1}
$$
The first norm uses counting measure on the finite grid,
the second on $\mathbb Z[1/3]$. In particular this includes
the central value itself at each even n.

For arbitrary signs $\sigma_i\in\{-1,1\}$, draw three independent
words of length n with prescribed counts $k_1,k_2,k_3$ in this
range. Let $H_\sigma$ be the density of the signed sum of three
independent copies of $\mu$ on the product group. Then for some
$c>0$ uniformly in every ordinary integer h,
$$
 \boxed{\quad
     2^n\Pr\left(\sum_{i=1}^3\sigma_i D_i=h\right)
         = H_\sigma(h/2^n,h/2^n)+O_A(n^{-c}).
      \quad}                                                       \tag{2}
$$
The density is continuous and vanishes at real infinity.
There is a corresponding congruence result with the strictly
positive minimum of [Three Numerators (6)][T]. The lower
bound there is on the compact quotient. [Triads](TRIADS.md) proves positivity throughout the interior of
the support on the product in (2) by a separate argument.

## 2. A square recursion for one count on a shifted grid

For clarity define
$$
   A_{N,k}(v;z)=p_N(k)W_{N,k}(v+z),\qquad
                      p_N(k)=2^{-N}\binom Nk .
$$
Use zero for invalid grades. Fix the desired total count k,
and split the chronological N-letter tape into blocks, with
cumulative counts from zero up to k. A block of length t that
starts at count l, ends at count s and has R letters after it,
has matrix
$$
 L_{s,l}=\mathbb E_{1/2}
   [1_{Q_t=s-l}e(-\theta_s D_t)],\qquad
              \theta_s=3^{k-s}(v+z)/2^{t+R}.                     \tag{3}
$$
This uses ordinary real multiplication and follows by
concatenation, since the suffix has exactly $k-s$ ones.
The entry from count zero to k of the product is $A_{N,k}$.

Use the exceptional rows
$$
        \|3^j\theta_s\|\le 2h_0\,2^{-t}
                    \quad\text{for some }j\ge0,\ 3^j\le2h_0
                                                                    \tag{4}
$$
with the fixed large parameter $h_0$ of [All Powers §1][P] at
$\epsilon=1/8$. The ordinary part has second operator norm
$O(t^{-1/8})$, and the unrestricted or exceptional part has norm
at most one. Here are the details about the shift in this use
of the matrix input.

* The unrestricted bound follows from convolution by $p_t$.
  For the ordinary estimate the proof of All Powers §1, including
  [Triple Energy §§2–3][E], uses
  $\theta_s=3\theta_{s+1}\bmod1$ to reduce a relation on a row
  interval to an integer multiple of its last frequency. It
  then uses spacing on the circle, approximation by fractions
  with bounded three-part in their denominators, and the
  fixed-count cancellation at the other rational rows. All these
  steps there are for real phases. The reduction is valid in
  (3), where the relation even holds over the reals. Truncating
  the count indices to $0,\ldots,k$ just restricts the rows and
  columns. The character argument on high lifts below will use
  integrality of $3^{k-s}$, which is why we keep k fixed.
* At fixed s and fixed $v\bmod2^R$, at most $O_{h_0}(1)$
  lifts modulo $2^{t+R}$ meet (4). For each j the multiplier
  $3^{j+k-s}$ is odd, so these phases run over a shifted
  uniform grid of size $2^t$.
* If the block follows m free letters, write $U_s(v)$ for
  the amplitude through the end of that block at s, without
  (4). At fixed $v\bmod2^{t+R}$, on the $2^m$ high lifts
  Parseval gives
  $$
       \sum_{\rm lifts}|U_s(v)|^2
        =\sum_l p_m(l)|L_{s,l}|^2
        \ll(t+1)^{-1/2}p_{m+t}(s).                               \tag{5}
  $$
  Indeed the earlier m-letter words have distinct lift
  frequencies $3^{k-l} D_m$ modulo $2^m$, since each is
  $-3^k$ times its own starting residue. The extra z changes
  only phases. For each earlier word the next block is
  constant on those lifts.

For a list $\mathcal I$ of required exceptional blocks with the
other letters free, impose also the cut that the count in the
suffix after each required block is within
$\sqrt{R+1}\log n$ of $R/2$. Here n is the original total
length throughout. Omitting the other counts costs less than
any inverse power of n pointwise in the unnormalized
coefficient for a bounded number of blocks by the fair
binomial bound. Square the modulus of the restricted coefficient
and sum over $v\bmod2^N$, denoting the result by
$E(\mathcal I,N,k)$ at a fixed shift z. With m, t, R as in
(5) for the first required block, we have
$$
 E(\mathcal I,N,k)
  \le C_{h_0}\log(2n)\sqrt{\frac{R+1}{t+1}}
                   \sum_s p_{m+t}(s)\,E(\mathcal I',R,k-s).      \tag{6}
$$
Indeed the cut leaves $O(\sqrt{R+1}\log(2n))$ possible s.
Apply Cauchy–Schwarz with this cost. The remaining coefficient
at $k-s$ depends only on $v\bmod2^R$, with the **same shift**
and the same tests using the local count. Apply the second
bullet above and (5). This proves (6).

The unrestricted initial estimate is exactly
$E(\varnothing,N,k)=p_N(k)$ by Parseval and distinctness
at grade k. Consequently by binomial convolution
$$
       E(\mathcal I,N,k)
       \le p_N(k)\prod_{i\in\mathcal I}
            C_{h_0}\log(2n)\sqrt{\frac{R_i+1}{t_i+1}} .          \tag{7}
$$
This costs one central binomial atom less than the estimate
summing over final counts. It requires no partition by binary
valuation.

[T]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/THREE_NUMERATORS.md
[P]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/ALL_POWERS.md
[E]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/TRIPLE_ENERGY.md
[C]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/TWO_COPIES.md
[J]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/JOINT.md

## 3. Large coefficients

For $d>2$ and $\rho>0$ we claim
$$
          \sum_{v\bmod 2^n} |W_{n,k}(v+z)|^d\ll_{d,A,\rho} n^\rho .
                                                                    \tag{8}
$$
Indeed the global square sum is $1/p_n(k)\ll_A\sqrt n$.
It suffices to bound the square sum on $|W|\ge n^{-B}$
for B chosen sufficiently large.

Use the scales of All Powers §3. Choose $0<\tau<\min(\rho/8,1/8)$,
then an integer $G>16(B+3)/\tau$ and then $\eta>0$ with
$\eta(G+2)<\tau/2$. Use $N_i=\lceil n^{1-i\eta}\rceil$
through the largest index I with $1-I\eta\ge\tau$. Block i
has length $t_i=N_{i-1}-N_i\ge N_{i-1}/2$ for large n and
leaves $R_i=N_i$ letters. Keep the final $N_I$ letters free.

Expanding into ordinary and exceptional masks, each term with
at least G ordinary blocks has unnormalized amplitude
$O_{\tau,\eta}(n^{-\tau G/8})$ by the matrix bound. There
are a bounded number of terms. In each other term expand
ordinary as free minus exceptional. Up to the negligible
cut error, these terms are as in (7), with fewer than G
missing blocks. In (7) the product of the square-root factors
is bounded by
$$
           C_{\tau,\eta}\sqrt{\frac{N_I}{n}}\,n^{\eta G/2}
                    \ll_{\tau,\eta} n^{-1/2+(\tau+\eta+\eta G)/2}
$$
by telescoping. Divide by $p_n(k)^2$ in (7). On the selected
set the pointwise errors can be absorbed into $|W|/2$.
The sum of squares on this set is $O(n^\rho)$ after accounting
for the bounded powers of the logarithm, proving (8).

## 4. Uniform approximation

For some $c>0$ we claim
$$
               \sup_{v,z}|W_{n,k}(v+z)-G_{n,z}(v)|\ll_A n^{-c}.
                                                                    \tag{9}
$$
Use the quantitative arc argument of [Joint (3)–(5)][J]
on $x=(v+z)/2^n$ with $H=\lfloor n^{3/4}\rfloor$. It gives
the bound $O_A(n^{-c})$ unless
$$
   x=\frac b{2^l}+\frac r{3^m}+\frac t{2^n}\pmod1,\qquad
      l,m\le H,\quad |t|\le 2^{2H},                              \tag{10}
$$
with integers $b,l,r,m$, nonnegative exponents. For precision
about H, the only changes in that proof are the following.

* A path with no jump between H and $n-H$ gives (10) by the
  exact integer relation of [Arcs §3][A], splitting the rational
  part by coprimality. The mixed-pair bound [Joint (5)][J]
  does not depend on H.
* Hide the same windows of length $\lfloor n^{1/2}\rfloor$,
  in the first and last $\lfloor H/2\rfloor$ dates. On a path
  with at most $\epsilon\log n$ jumps the chance of touching
  one is $O(n^{-1/4}\log n)$. The intervening corridor still
  leaves at least $H/2-1$ steps after the first interior
  jump for the comparison of the two possible counts. This
  exceeds the $n^{1/8}/10$ steps used there. All the
  hypergeometric and interval bounds of Joint §§2–3 are
  unchanged. Thus the same argument gives power saving.

Given (10), take $M=\lceil n^{19/20}\rceil$. The joint law
of the first and last M bits differs from independent fair
bits by $O_A(n^{-c})$ in total variation. Indeed at a specified
string with s ones its density relative to fair is
$p_{n-2M}(k-s)/p_n(k)$. On $|s-M|\le\sqrt M\log n$ Stirling
gives ratio $1+O_A(\sqrt{M/n}\log^2 n)$, and both tails are
smaller than any inverse power by sampling concentration.

The dyadic factor of (10) depends only on the first l bits,
since $D=-3^k X\bmod 2^l$. The second factor depends on
the last M bits whenever they contain at least m ones.
The expected error on truncating the real phase
$e(-tB_n)$ to those bits is exponentially small in M: use
$|e(u)-1|\ll\sqrt{|u|}$, the symmetric mean bound of
[Landings §2](LANDINGS.md) and $|t|\le2^{2H}$. The same
tail bounds hold upon extending the independent fair inverse
bits to infinity.

Thus if the dyadic factor is nontrivial, we get a power
saving by averaging the fair first bits. If it is trivial,
the small parameter required is
$$
                    a=t-z\in\mathbb Z[1/3],\qquad
                    a\equiv v\pmod {2^n},\quad H(a)=O(H).
$$
Indeed $v+z=2^n r/3^m+t\bmod 2^n$. The limiting phase from
the last block is exactly
$e(-(a+z)B_\infty+\{a B_3\}_3)$, because
$a=v-2^n r/3^m\bmod 2^n$ and trit fractional parts use this
same equality. This gives $W=f_{1/2,z}(a)+O_A(n^{-c})$.

For completeness, on **every** listed $H(a)\le n^{9/10}$,
use (3) of Landings with $\xi=0$, which is an exact phase
identity at $v\equiv a$. The last M bits suffice with the
same power error, since $9/10<19/20$. We conclude (9)
by using (10) only on the remaining frequencies.

[A]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/ARCS.md

## 5. Passing to the limit

We record an unconditioned estimate so that finite errors need
not be summed over exponentially many frequencies. Put
$W_n^*(v+z)=\sum_k A_{n,k}(v;z)$. Then (8) holds for $W_n^*$
as well. Its full square sum is at most
$(\sum_k\sqrt{p_n(k)})^2\ll\sqrt n$ by the triangle inequality
and binomial bounds. On $|W_n^*|\ge n^{-B}$ restrict first to
$|k-n/2|\le\sqrt n\log n$, at negligible pointwise cost.
Apply the mask decomposition in §3 for each such k, without
dividing by its atom. The discarded errors are still negligible
after summing over k. By (7) and telescoping, the retained terms
at count k have squared norm
$O(p_n(k)n^{-1/2+\rho/2})$ with the parameters of §3.
Cauchy–Schwarz over the $O(\sqrt n\log n)$ counts proves the
required square sum on this set and hence the claim.

Now fix $2<b<d$. On $L<H(a)\le2L$ take $n=\lceil L^2\rceil$.
At $v\equiv a$ the exact phase identity of Landings and the
independent tail estimates give
$$
            W_n^*(v+z)=f_{1/2,z}(a)+O(e^{-c n}).
$$
The terminal bits here are already iid and can use the
entire length n. The listed residues are distinct and number
$\exp(O(L))$. Thus the b-power sum on this shell is
$O_{b,\rho}(L^{2\rho})$ for every $\rho>0$ uniformly in z.
The pointwise bound of [Two Copies (1)][C] gives
$|f_{1/2,z}(a)|\ll L^{-1/4}$ on this shell: the product of
$2+|a+z|$ with the trit order of a has logarithm comparable
to $H(a)$. Choose $\rho$ small and sum over dyadic shells
to prove the second part of (1). The same argument allows
any fixed power greater than two in that assertion.

Use (8) at b and the summability just proved to bound the
b-power sum of the error in (9) by $O(n^\rho)$. Apply (9)
to the remaining $d-b$ powers, choosing $\rho$ small again.
This gives (1).

## 6. Local limits and the role of the three counts

For (2) expand the ordinary Fourier inversion as in
[Landings §5](LANDINGS.md) but with three factors, conjugating
the negative ones. Replace each by the corresponding G by
(1) at three and Hölder, costing $O_A(n^{-c})$. On a
surviving frequency use
$$
   e((v+z)h/2^n)=e((a+z)h/2^n-\{a h/2^n\}_3).
$$
Restore the tails at the same cost. Integration over z and
summation over a give Fourier inversion on the full product
with an absolutely integrable transform by (1), proving (2).

If instead we impose the congruence modulo $2^n$, use just
$z=0$ in this argument. With S the quotient by diagonal
integers and $\pi$ its projection, this gives
$$
  2^n\Pr\left(\sum_i\sigma_i D_i=h\bmod2^n\right)
      =g_\sigma(\pi(h/2^n,h/2^n))+O_A(n^{-c}).
$$
Here $g_\sigma$ is the density on S from Three Numerators.
That note's (6) now implies a lower bound by a positive
constant uniformly in h and in **all choices** of the three
central counts, for n large. The exact equality result has
neither this compactness nor this positivity argument. For
example three terms of the same sign impose a sign restriction
on h.

A related consequence for the three actual launch residues
uses the frequency permutation by $-3^{k_i}$ in each factor.
For three equal prescribed counts this immediately gives the
same congruence estimate with argument $-3^k h$ in place of h.
It does not give a result for a single prescribed launch.

The [finite replay](check_central.py) compares transfer products
with direct word enumeration and verifies the Parseval identity
in (5) numerically, including two nonzero real shifts.
