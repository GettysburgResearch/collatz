# Varying rational forms at two finite places

**PROPOSED, written proof.** A quantitative independence test for
integer vectors varying with the scale. It uses [Gap §§2–3](Gap.md),
[Balance](Balance.md), [Polynomial](Polynomial.md), [Scales](Scales.md)
and the variable dimension estimates in [Positive §3](Positive.md).
The only external Diophantine approximation input for the quantitative
claim is the grid lemma cited in Scales. A separate qualitative
variant uses the ordinary Subspace Theorem. All logs here are binary.

## 1. Statement

Fix a sufficiently large integer $d$ and a real number
$2^{-d^{40}}\le\lambda\le1$. Among the powers of two $n\ge1$, at most
$O(d^{42})$ admit **any** of the following witnesses.

* Choose $1\le m\le d$ and an integer vector $y$ with
  $1\le |y_i|\le 2^{dn}$.
* Choose two nonsingular integral $m\times m$ matrices $L_2,L_3$
  with entries of magnitude at most $2^{\beta n}$, where
  $\beta=\lambda\,2^{-d^{36}}$. Require all $(L_p y)_i\ne0$.
* Require both
  $$
   \sum_i\log|y_i|+\sum_{p=2,3}\sum_i\log|(L_p y)_i|_p
                        \le -n/d^2                                \tag{1}
  $$
  and
  $$
   a\in\mathbb Z^m,\quad \|a\|_\infty\le2^{\lambda n},
                  \quad a\cdot y=0\quad\Longrightarrow\quad a=0.    \tag{2}
  $$

No fixed choice of the matrices or dimension is required across
scales. The bound is on the **count** of dyadic scales. It gives
no bound on the largest exceptional one. Dimension one is
impossible since the scalar matrices cost at worst $2\beta n$
in (1) and $|y_1||y_1|_2|y_1|_3\ge1$.

## 2. Successive minima

Discard the $O(d^{42})$ sizes with $\log n\le d^{42}$.
Use the full lattice
$$
 \Lambda=\{u\in\mathbb Z^m:
     (L_p u)_i\in p^{\nu_{pi}}\mathbb Z\ \text{for all }p,i\},
 \qquad
 \nu_{pi}=v_p((L_p y)_i),\qquad
 D=\prod_{p,i}p^{\nu_{pi}} .
$$
Here
$$
 D/\prod_p|\det L_p|\le \det\Lambda\le D.
$$
Indeed for one prime the index is the size of the image of
$L_p\mathbb Z^m$ in the product of row residue groups.
The cokernel has size at most $|\det L_p|$ by taking a quotient
of $\mathbb Z^m/L_p\mathbb Z^m$. The two images multiply by
the Chinese remainder theorem.

Use the norm $\max_i|u_i|/|y_i|$. The logarithms $\ell_j$ of
successive minima, ordered increasingly, satisfy
$$
 \begin{split}
  -dn\le \ell_1\le0,\qquad &\ell_m\le\log D\le4d^2n,\\
  \frac{n}{2d^2}\le\sum_j\ell_j &\le
                 \log D-\sum_i\log|y_i|.
 \end{split}                                                     \tag{3}
$$
For the upper bounds use $y\in\Lambda$, $D\mathbb Z^m\subseteq\Lambda$,
$\log|(L_p y)_i|\le2dn$ and Minkowski's second theorem.
For the lower bound on the sum subtract from its displayed upper
bound at most $\log(m!)+\sum_p\log|\det L_p|=O(d\log d+d\beta n)$
by the determinant estimate. Then apply (1).

Clip the ordered list to $[0,n/(4d^3)]$. Some consecutive gap
has size at least $n/(4d^4)$, with right endpoint positive.
Let $k$ be its lower index. The first $k$ independent greedy
vectors span $y$, by $\ell_{k+1}>0$. Their span has Euclidean
projective height greater than $2^{\lambda n}$. Otherwise
take any nonzero primitive maximal minor and adjoin one row,
expanding to obtain an integer relation on $y$ with entries
bounded by that height, against (2). Here primitive means all
maximal minors have been divided by their common gcd.

Apply Gap §§2–3 to the successive-minimum columns themselves,
using exterior degree $r=m-k$, real scaling exponents
$u_i=\log|y_i|$, and the exterior powers of $L_p$ at the
finite places. Set
$$
             M=d^4 n,\qquad g=1/(4d^8),\qquad N=\binom m r .
$$
Gap gives a hyperplane of height greater than $2^{\lambda n}$
in dimension $N$ with integral spanning columns satisfying
its exterior bounds, with discount $gM$ on one coordinate at
infinity. The finite-place bounds have weights $-\nu_{pi}\log p$
on the original rows since they only use divisibility.
The real weights are $u_i+\ell_{\pi^{-1}(i)}$ as in Gap.
All the weights in the underlying dimension have magnitude
at most $5M$, and their sum across places and rows is at
most zero by (3). The additive error at infinity in the
exterior bounds is at most $3d^2$.

## 3. The varying coefficient costs

Follow Positive §3 with
$$
 t=\lceil C_0d^7/g^2\rceil=O(d^{23}),\qquad
             \epsilon=g/(10^6 d\,2^d).
$$
Suppose there are $t$ surviving sizes with
$n_{h+1}/n_h\ge 8\,2^d t^2/\epsilon$. Use $M_h=d^4n_h$
in Polynomial, with $M_*=M_t$.
The weight restriction and special-coordinate restriction in
Polynomial §§1–2 only require invertible exterior changes over
$\mathbb Q$. Thus their dimension estimates apply to these
matrices. Keep the notation $L,Q_h,R_h$ of Polynomial and set
$$
       S=\sum_h R_h,\qquad B=\sum_h R_h(1+\beta n_h).
$$
The bound for the integer polynomial there becomes
$$
                         \log\|P\|_1\ll d^5 B .                    \tag{4}
$$
To verify this, for each finite prime clear a common denominator
$(\det L_p)^r$ from the inverse exterior matrix in each block.
Both the resulting entries and the denominator have log
magnitude at most $O(d^3(1+\beta n_h))$ when nonzero,
by the adjugate formula and the minor expansion.
Each condition on a coefficient after inverse substitution
therefore has a common denominator of log magnitude at most
$O(d^3 B)$ across its unknowns. After clearing this denominator,
its entries are bounded by $2^{O(d^5 B)}$, including
the generator norms and the $N_h^{R_h}$ expansion costs
from Polynomial §3. Pigeonholing as there gives (4).
The same denominator bound shows that at either prime the
coefficients of $P$ when expanded in those forms have
log $p$-adic norm at most $O(d^3 B)$. The forward forms
are integral, as needed for the derivative estimates.

By $R_h\le 2^{d+1}L/M_h$ we have
$$
       B\le 2^{d+1}tL\,(1/n_1+\beta)/d^4 .
$$
The log left side in Scales (3) for the grid lemma is at least
$\lambda L/d^4$. The log right side is at most
$$
              O(d^5 B)\,2^d(3t^2/\epsilon)^t
                \le L\,2^{O(d^{24})}(1/n_1+\beta)
                <\lambda L/d^4.
$$
The last inequality follows from $\log n_1>d^{42}$ and the
hypotheses on $\lambda,\beta$. The ratio of degrees also
satisfies the cited lemma by the spacing of $n_h$.

The resulting nonzero integral coefficient $Z$ of a translated
polynomial now satisfies, exactly as in Scales §3,
$$
 \sum_{v=\infty,2,3}\log|Z|_v
 \le O(d^5 B)+3gtL/10^4-gtL/400
                           +72 d\,2^d t L\epsilon<0 .
$$
Indeed (4) and the two denominator bounds account for the new
costs. Grid combinations and the real error charge at most
$O(d^2 S)$ more, absorbed since $S\le B$. Loss of weights
from taking derivatives is unchanged. This contradicts the
product formula. The greedy selection uses $O(td)=O(d^{24})$
dyadic positions after the initial threshold. This proves §1.

## 4. Qualitative variant

For fixed $d$, suppose $n$ runs through any sequence tending to
infinity and the two integral matrices are uniformly bounded.
Suppose (2) is replaced by absence of a nonzero relation of
**any fixed bounded height** for all sufficiently late vectors,
with thresholds allowed to depend on the bound. Then (1)
cannot hold infinitely often.

Indeed pass to constant $m,L_2,L_3$ and use the $p$-adic
Subspace Theorem as in [Dictionary §2](Dictionary.md).
Divide the vector by its coordinate gcd if necessary. This
can only decrease the left side of (1) since the product
of the gcd's norms over the three places is at least one.
The primitive vector has projective height at most $2^{dn}$,
so (1) gives an exponent saving at least $1/d^3$ in the
unnormalized product of linear forms. A finite union of proper
rational subspaces gives a bounded-height relation infinitely
often, a contradiction. As in §1, the dimension-one case uses
the product formula and boundedness of the two scalars.
