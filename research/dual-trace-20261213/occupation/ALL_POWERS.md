# Sharp Fourier summability for the count of odd departures

**Proposed written theorem.** Use the shortcut
$T(2x)=x$, $T(2x+1)=3x+2$, the count $Q_n$ of odd departures
in n steps and a uniform input X modulo $2^n$. Put
$$
 B_n(a)_j=\mathbb E\,\mathbf1_{Q_n(X)=j}e(aX/2^n),\qquad
 M_n(a)=\sum_j |B_n(a)_j|,\qquad e(v)=\exp(2\pi i v).
$$
Then for **every fixed real $p>2$** there is $c_p>0$ with
$$
             \boxed{\displaystyle
        \sum_{0\ne a\bmod2^n} M_n(a)^p \ll_p n^{-c_p}.}             \tag{1}
$$
At $p=2$ the sum is at least $1-O(n^{-1/2})$ by the per-count
Parseval identity and subtraction of the zero frequency before
summing counts. Thus the exponent threshold for decay is exact.
The proof actually gives $c_p=(p-2)/2-o(1)$ in the sense that
one may take any smaller positive exponent than $(p-2)/2$.
The single frequency $a=2^{n-1}$ gives a lower bound
$\gg_p n^{-p/2}$.

In particular all the uniform conclusions of
[THREE_STARTS](THREE_STARTS.md) hold by Fourier inversion.
The analytic parts of the proof below need only elementary
finite harmonic analysis and binomial estimates. Its local
matrix estimate uses [TRIPLE_ENERGY §§2–3](TRIPLE_ENERGY.md)
and its uniform pointwise estimate uses
[THREE_STARTS §§1–2](THREE_STARTS.md). Neither the real-return
estimate nor the window theorem used later in THREE_STARTS is
used here.

The new step is to bound the frequency energy **recursively**
when a specified collection of blocks has exceptional rows.
One must retain the complex amplitudes through each intervening
stretch. Bounding every block by its matrix of absolute entries
would lose the orthogonality.

## 1. Blocks and masks

Let $p_t(q)=2^{-t}\binom tq$, taken to be zero outside $[0,t]$.
The chronological bits $b_i$ of a word are independent and fair.
Write
$$
      Y_t=-\sum_{i<t} b_i2^i3^{-\sum_{j\le i} b_j}=-3^{-Q_t}C_t
$$
for its binary intercept and $C_t$ for the integer numerator
$2^t T^t X-3^{Q_t}X$. Odd denominators in binary characters
are reduced at the indicated modulus. If a block of t bits
starts with cumulative count l and ends with cumulative count s,
and R bits remain after the block, its complex matrix is
$$
   L_{s,l}=\mathbb E\,\mathbf1_{Q_t=s-l}
                        e(-\theta_s C_t),\qquad
   \theta_s=[3^{-s}a]_{2^{t+R}}/2^{t+R}.                            \tag{2}
$$
Indeed, if the block begins after m letters, its contribution
to the input is $2^m3^{-l}Y_t$. The product of the matrices in
chronological order, acting on the count-zero unit vector, gives
$B_n(a)$ when the blocks fill the n letters. This is the ordinary
product with the first block on the right. We have
$|L_{s,l}|\le p_t(s-l)$, so these matrices and any entrywise
restrictions have both first and second operator norms at most
one by convolution.

Fix a large integer h, independent of all lengths. Mark the
**exceptional** rows by the following universal test depending
only on t, R and the current frequency and count,
$$
      \exists j\ge0,\quad 3^j\le2h,\quad
                      \|3^j\theta_s\|\le 2h\,2^{-t}.              \tag{3}
$$
Here the norm is distance to the nearest integer. A block may
be left unrestricted, required to end on (3), or required to
end off (3). The corresponding restrictions are called free,
exceptional and ordinary, respectively. The following two
facts about the test are central.

* For fixed s and fixed $y=3^{-s}a\bmod2^R$, at most $C_h$
  residues a modulo $2^{t+R}$ have (3). Indeed at each j a
  bounded number of arcs of length $O_h(2^{-t})$ must contain
  $\theta_s$, and its numerator is fixed modulo $2^R$.
* For every $\epsilon>0$ one can take h large enough that for
  every $t\ge2$, all R and a, the **ordinary** block in (2)
  has second operator norm at most $C_\epsilon t^{-1/4+\epsilon}$.
  This statement includes a band of arbitrary length in the
  incoming count l.

For the second fact first discard $|s-l-t/2|>\sqrt t\log t$.
The operator norm of the discarded entries is smaller than every
inverse power of t by convolution. Partition the incoming l-axis
into intervals of length $\lceil\sqrt t\log t\rceil$. Each interval
maps into an s-interval of at most four times that length, and
these output intervals overlap with bounded multiplicity.
Thus by Cauchy–Schwarz it suffices to prove the asserted bound
on each such rectangle.

On one rectangle the proof of TRIPLE_ENERGY (3) applies with
the local scale t in every estimate. For clarity, split s into
residue classes of fixed spacing g with $3^g>4h$. Each
off-diagonal relation of order h at circular distance at most
$2^{-t}$ forces
$\|P\theta_{s_*}\|\le2^{-t}$ at the largest supported index,
where $0<|P|\le 2h3^{O(\sqrt t\log t)}$ and $3^{v_3(P)}\le2h$.
The remaining frequencies have spaced h-fold sums. The moment
estimate on $C_t$ in §2 of that note, or the Gram matrix proof
of [ENDPOINT (7)](ENDPOINT.md) with squares summed over the
counts, gives Hilbert–Schmidt norm
$O_\epsilon(t^{-1/4+\epsilon})$ there. In detail the bound
at count q before summing squares is
$O_h(p_t(q)^{1-1/(2h)} t^{C/h}+t^{-10})$ for an absolute C,
and $\sum_q p_t(q)^{2-1/h}\ll_h t^{-1/2+1/(2h)}$.
On the removed rows take a nearest fraction with denominator
dividing P and error at most $2^{-t}$. If the reduced denominator
is a power of three then (3) holds. Otherwise the pairing and
mixed-pair argument of TRIPLE_ENERGY §3 bounds each entry by
$O_h(t^{-1})$, since the power of three dividing the denominator
is bounded and its logarithm is $O_h(\sqrt t\log t)$. There are
$O(t(\log t)^2)$ entries on the rectangle. This proves the
second fact. In particular the denominator $2^{t+R}$ need not
be comparable to $2^t$.

## 2. A recursive square bound for any prescribed exceptional blocks

Consider a string of N letters with some disjoint blocks required
to be exceptional and the rest free. Use $M_{\mathcal I,N}(a)$
for the sum norm over the final count of the resulting **complex**
amplitudes, with the constraints $\mathcal I$ imposed before
summing words. For $0\le v\le N$ put
$$
       D_v(\mathcal I,N)=
          \left(\sum_{2^v\mid a\bmod2^N}
                                M_{\mathcal I,N}(a)^2\right)^{1/2}.
$$
Suppose the first required block has length t following m free
letters, with $R=N-m-t\ge v$ subsequent letters. Denote by
$\mathcal I'$ the remaining constraints in this suffix, now
indexed locally. Then
$$
             D_v(\mathcal I,N)\le C_h
               \left(\frac{m+t+1}{t+1}\right)^{1/4}
                                       D_v(\mathcal I',R).          \tag{4}
$$

To prove this fix s, the count after $m+t$ letters. Let $U_s(a)$
be the amplitude through these letters, without imposing (3).
For each fixed $a_0\bmod2^{t+R}$, Parseval on the $2^m$ high
lifts gives
$$
      \sum_{a\equiv a_0\bmod2^{t+R}} |U_s(a)|^2
          = \sum_l p_m(l)|L_{s,l}|^2
          \le C(t+1)^{-1/2}p_{m+t}(s).                            \tag{5}
$$
Indeed L is fixed on those lifts. Each first word of length m
has normalized weight $2^{-m}$ and a different binary intercept
modulo $2^m$. Its character on the lifts is therefore distinct.
For the inequality use $|L_{s,l}|\le p_t(s-l)$, the maximum
binomial atom and binomial convolution.

The later word, at this s, has character parameter
$y=3^{-s}a\bmod2^R$. The tests imposed on that word are exactly
the original tests (3) at y with the counts now starting at
zero. In particular they do not depend on the choice of high
lift. Thus the first norm for the full vector is bounded by
$$
           \sum_s \mathbf1_{\text{(3) at }s}
                        |U_s(a)| M_{\mathcal I',R}(y).
$$
Use the triangle inequality in the frequency square norm.
At fixed s, group first by y, then use the bounded multiplicity
of $a_0$ and (5). The condition $2^v\mid a$ is equivalent to
$2^v\mid y$ here. Summing over s costs
$\sum_s\sqrt{p_{m+t}(s)}\ll(m+t+1)^{1/4}$, proving (4).

In the absence of constraints,
$$
 D_v(\varnothing,N)^2
           \ll \sqrt{\frac{N+1}{v+1}}\,\log(2N+2).                 \tag{6}
$$
This follows from THREE_STARTS (4) with subgroup order $2^{N-v}$,
which gives $O((v+1)^{-1/2})$ for the sum of squares before
the first norm over counts. Cauchy–Schwarz over the central
$O(\sqrt N\log(2N+2))$ counts and binomial tails in the individual
Parseval norms give (6). We include the zero frequency in (4)–(6).

## 3. The choice of scales

We show the following distributional bound for every pair of
fixed constants $A>1$ and $0<\rho<1$,
$$
                \sum_{a:\ M_n(a)>n^{-A}} M_n(a)^2
                                       \ll_{A,\rho} n^\rho .         \tag{7}
$$
Choose $0<\tau<\rho/8$ and an integer $G>16(A+2)/\tau$.
Fix $\eta=1/J$ for a sufficiently large integer J that
$\eta(G+2)<\rho/8$ and $\eta<\tau/2$. They are fixed in the
limit. Put $N_i=\lceil n^{1-i\eta}\rceil$ for
$i=0,\ldots,I$ where I is the largest i with $1-i\eta\ge\tau$.
The length of block i, $1\le i\le I$, is $t_i=N_{i-1}-N_i$.
Then $t_i\ge N_{i-1}/2$ for large n and all these lengths
are at least $n^\tau/2$. There are only a fixed number of blocks.

Group nonzero frequencies by the largest $b\le I$ for which
$v_2(a)\le N_b$, taking $b=0$ if the first block would
already exceed the available length. In group b, decompose only
the first b blocks, leaving $N_b$ letters free, and put
$$
               v=\begin{cases} N_{b+1},& b<I,\\
                                0,& b=I .
                 \end{cases}
$$
Every frequency in the group is a multiple of $2^v$, and
$N_b/(v+1)\ll n^{\tau+\eta}$. All energy estimates on this group
can be enlarged to the subgroup of these multiples, regardless
of the upper bound on the valuation.

Expand the product through block b into at most $2^b$ terms
requiring either ordinary or exceptional at each block, using
the test in §1 with h chosen for $\epsilon=1/8$.
On a term with at least G ordinary blocks the first norm of the
output is at most
$$
                  C_J\sqrt{n+1}\, n^{-\tau G/8}
$$
by the second operator norm bounds and Cauchy–Schwarz on the
output. This also bounds any final unconstrained block by second
operator norm one. In total these terms contribute less than
$n^{-A}/2$ for large n.

On every other term expand each of its fewer than G ordinary
requirements as free minus exceptional. The resulting terms
each have fewer than G free blocks before the final $N_b$
letters. For any such term apply (4) repeatedly. If r free
blocks immediately precede an exceptional block, the ratio in
(4) before its fourth root is at most $C n^{r\eta}$, because
$t_i\ge N_{i-1}/2$ and there are r adjacent scale ratios.
At the end, if $r_*$ free blocks remain in addition to $N_b$
letters, the last unconstrained string has length at most
$C n^{r_*\eta}N_b$. Applying (6) to it and counting each free
block once shows that the squared frequency norm of the first
norm of this term is bounded by
$$
               C_{J,h}\,n^{(G\eta+\tau+\eta)/2}\log(2n+2).
$$
This includes the case of no required exceptional blocks.
Only a bounded number of terms and groups occur. On the set
in (7), at least half of $M_n$ must be accounted for by the
sum of their absolute contributions. The triangle inequality
in frequency square norm proves (7), including zero separately.

## 4. Conclusion

Uniformly for all nonzero frequencies one has
$$
                        M_n(a)\ll_\epsilon n^{-1/2+\epsilon}.
                                                                    \tag{8}
$$
Indeed, if the character has order $2^d$ with $d\ge n/2$,
apply THREE_STARTS (7) at length d with its middle block
$\lfloor d/3\rfloor$ and convolve with $p_{n-d}$. For $d<n/2$
the top-bit pairing in [ENDPOINT §2](ENDPOINT.md) gives the
stronger $O((n-d)^{-1/2})$.

Fix $p>2$. On the nonzero part of the set in (7) multiply (7)
by the $(p-2)$-th power of (8). On its complement multiply the
global square sum $O(\sqrt n)$ by $n^{-A(p-2)}$. Taking A
sufficiently large, and $\rho,\epsilon$ sufficiently small, gives
$$
  \sum_{a\ne0}M_n(a)^p\ll_{p,\sigma} n^{-(p-2)/2+\sigma}
                  \qquad(\sigma>0).
$$
At $a=2^{n-1}$ the count vector is half the difference of
adjacent translates of $p_{n-1}$, hence has first norm
$\max p_{n-1}\asymp n^{-1/2}$. This checks the lower bound
in the introduction.

The large-frequency estimate (7) permits substantial energy
on very small coefficients. It gives no assertion of independence
for two starts with an arbitrary affine relation, and does not
evaluate the count sequence for any fixed positive integer.
