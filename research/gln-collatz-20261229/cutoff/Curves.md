# Independent Collatz futures on polynomial curves

**Explore · PROPOSED · source-qualified.** The separating
codes and Weil bounds in [the source audit](../first-pass/Source.md)
suggest separating observations first, then checking all
linear combinations of their frequencies. Here there is an
actual application of a classical finite-field theorem.
The codes are the projected parity observations of
[Sparse](../analytic/Sparse.md), with the integer
intercepts restored in [Ordinary](Ordinary.md).
No conclusion of the new Lean repository is an input.

## 1. One parameter

Let p be prime and $d=\log_2 p$. Let
$1\le r\le(\log d)^{2/5}$. Take polynomials $P_i$ in one
variable over $\mathbb F_p$, linearly independent modulo
constants, of degrees at most $p^{2/5}$. With z uniform
modulo p take **ordinary** positive starts
$$
              x_i=A_i+[P_i(z)]_p,\qquad A_i\ge1 ,
$$
where representatives lie in $[0,p)$. At $t_*$ of
[Joint](Joint.md) with $\delta=.08$, $N=p$, the vector of
exact integer endpoints and grades, hence also the entire
future of every coordinate, has law within
$$
           O(\exp(-c d^{1/25}))                                  \tag{C1}
$$
in sum norm of that for independent ordinary uniform starts
in the corresponding intervals. This includes joint tests of
first visits as specified there. Constants are uniform in
the coefficients, the polynomials and the translates.

Indeed for every nonconstant linear combination with degree m
the Weil bound gives absolute additive character mean at most
$(m-1)/\sqrt p$ over the field. See [Theorem 3.1][weil],
used here only for $1\le m<p$ in a prime field, where
the exceptional polynomial forms cannot occur by degree.
Thus (J1) holds with room to spare. More generally any
fixed power saving below degree $p^{1/2}$ suffices on
changing $\delta$. If z ranges instead over an interval of
length at least $p^{.8}$, assume independence modulo
**affine** polynomials and degrees at most $p^{.15}$.
Expanding its indicator costs $O(\log p)$ in Fourier sum
norm. Every new phase is still nonconstant and the loss
after renormalization is at most $p^{.2}$, proving the
same assertion.

## 2. Several powers with the same base

Write $\langle u\rangle_p$ for the representative in
$[1,p]$. Apply §1 with $A_i=1$, $P_i(z)=z^{a_i}-1$
for any distinct positive $a_i\le p^{2/5}$. This includes
the modular squaring iterates with $a_i=2^i$ up to that
bound. It is essential here that the input be reduced
**before** applying T. No reduction is made during T.

Label each $\langle z^{a_i}\rangle_p$ by success at reaching
1. Equally one can require reaching it by
$\lfloor5\log_2 p\rfloor$. In each case write $u_p$ for
the respective fraction in $[1,p]$. The vector has law
within (C1) of r independent Bernoulli variables of parameter
$u_p$. Both $u_p$ tend to $d_1>0$ by [Samples §3](Samples.md)
and [Components](Components.md). Consequently
$$
 \Pr_z\{\text{all r succeed}\}^{1/r}\longrightarrow d_1.         \tag{C2}
$$
Indeed $u_p^r\ge e^{-O(r)}$ dominates (C1). More generally
the same relative comparison applies to **every** binary
pattern if even one actual failure exists, since in that
case $d_1<1$. It applies also to patterns of membership
in any fixed finite list of distinct components of positive
density. Use finite p frequencies for relative errors.
No rate to the limiting component masses is assumed.


## 3. Many tests and adaptive choices

Fix any set of L distinct degrees from the allowed range.
Write $B_a(z)$ for the binary success test of §2.
For even $2\le R\le(\log d)^{2/5}$ and $0<\eta<1$,
$$
 \Pr_z\left\{\left|\frac1L\sum_a B_a(z)-u_p\right|\ge\eta\right\}
 \ \le\ \left(\frac{C R}{\eta^2 L}\right)^{R/2}
         + C\eta^{-R}\exp(-c d^{1/25}).                         \tag{C3}
$$
Expand the centered R-th moment. Every product has at
most R distinct degrees, so its expectation changes by
at most (C1) on replacing the labels by independent
Bernoulli variables of mean $u_p$, with repetitions
identified. The averaging weights sum to one.
For the independent model integrate the tail
$2e^{-2Lt^2}$ against $Rt^{R-1}$ and apply Markov.
One can take a union bound over many predetermined sets.
For example if $L\ge\exp(d^{1/10})$ and $\eta$ is fixed,
then up to $\exp(d^{1/30})$ sets satisfy the concentration
bound simultaneously off a set of probability $o(1)$.

An adaptive procedure that sees **only the previous binary
answers** and uses them to choose up to R distinct degrees
has transcript law within $O(2^R\exp(-c d^{1/25}))$ of
independent answers. Fix its private random bits. Each leaf
is one prescribed pattern on fixed degrees and there are
at most $2^R$ leaves. This does not allow the procedure to
inspect z when choosing a degree.

## 4. Distinction from ordinary powers

[PR 237, Windows][win] already proves component independence
for fixed distinct degrees of **unreduced** powers and
treats shifts and prime bases. §§1–3 concern a different
input rule with growing degree, growing number of
observations and absolute errors on the finite future law.
They do not assert a new proof of that result. Neither
statement forces the common success probability to be one.

[weil]: https://toc.cs.uchicago.edu/articles/v009a021/v009a021.pdf#page=9
[win]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/WINDOWS.md
