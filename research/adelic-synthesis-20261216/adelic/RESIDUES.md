# Nearly orthogonal real readings in one deep binary and ternary cell

**Proposed elementary transfer.** Fix $a>0$ and $0<\epsilon<1$. Put $H=\log X$ and take the same floor-preserving odd orbit and the same $n\asymp H^{2/3}$ as in [Multiscale](MULTISCALE.md), using a sufficiently small constant there. No orbit is resampled in the argument. Set $P=X^a$. All logarithms below are natural.

There is a constant $b>0$, depending only on $a,\epsilon$, such that for each cut j we can form a set $\mathcal B$ of at least $\exp(4bH^{4/3})$ distinct rationals of the form
$$
   B=\prod_{i<n}\left(1+\frac1{3x_i}\right)^{v_i},\qquad
   v_i\in\mathbb Z,\quad |v_i|\le X^\epsilon.
$$
The set is chosen **before** sampling any auxiliary primes and has these properties.

* $|B-1|\le X^{-1+\epsilon}$ and $B\equiv1\pmod {6^{\lfloor bH^{4/3}\rfloor}}$ for every B. Congruence means that the denominator in lowest terms is a unit there and the reduced numerator and denominator are congruent.
* With the same D integer frequencies as in Multiscale, the rectangular matrix $D^{-1/2} e(t\log B)$ retains **all** its column singular values in $[1-X^{-1/2},1+X^{-1/2}]$.
* For
  $$
       m=\left\lfloor bH^{1/3}/a\right\rfloor
  $$
  take an ordered tuple of m different primes in $[P,2P]$ and let q be their product. For a proportion $1-o(1)$ of such tuples the following holds. All members are units modulo q and, for **every** $z\bmod q$,
  $$
    \#\{(B_1,\ldots,B_6)\in\mathcal B^6:
     B_1 B_2+B_3 B_4+B_5 B_6\equiv z\pmod q\}
            =(1+o(1))\frac{|\mathcal B|^6}{q}.                    \tag{1}
  $$
  The relative error is uniform in z. One can demand this for all $n+1$ cuts at once with each cut's own fixed set. Thus the local targets at a growing list of auxiliary primes can be arbitrary and simultaneous.

## 1. Selecting the common cell

Run Multiscale with exponent $0<\tau<\min(\epsilon/4,a/100)$ and denote its column rationals by $A=\exp(v\cdot\beta)$. They are positive and distinct by full column rank. Since $n=O(H^{2/3})$ and $\log x_i=O(H)$, the log of each numerator and denominator in lowest terms is $O(nHX^\tau)$. In particular the number of possible pairs $(v_2(A),v_3(A))$ is $\exp(O(H))$. Take a largest fiber. Divide all its A by a fixed member and then take a largest residue class modulo $6^{\lfloor b H^{4/3}\rfloor}$ of these units. Finally divide all the retained numbers by a common retained member. Thus every final B is a ratio of two original A in the same fiber. The stated lower cardinality follows for b small enough since $\log D\gg H^{4/3}$. The coefficient bound follows by subtraction, and $|\log B|\le 2n X^\tau/(3X)$ gives the real estimate.

At the matrix level we took a subset of columns and multiplied each row by a phase of modulus one. The bounds on the restricted operator hold on its whole column space by extending the input by zeros. This proves the singular value claim.

## 2. Every coordinate projection of an auxiliary tuple

Let $N=|\mathcal B|$. Remove primes dividing any $3x_i$ or $3x_i+1$ for $i<n$. This discards $O(nH/\log P)$ primes from a pool of size $\gg P/\log P$ by the prime number theorem. A random tuple meets the discarded set with probability $o(1)$. Sample without replacement from the remaining pool.

Fix a nonempty subset of s coordinates of the tuple, let d be the product of those primes, and let $\mu_d$ be the probability mass function of the uniform B reduced modulo d. For two different reduced rationals $B=u/v$, $B'=u'/v'$, the nonzero integer $u v'-u'v$ has log absolute value $O(nH X^\tau)$. It has at most $O(nH X^\tau/\log P)$ prime factors in this pool. Hence the probability of a collision in all s coordinates is at most
$$
                         P^{(-1+1/40)s}
$$
for all sufficiently large X, by $\tau<a/100$. The mean of $\sum_z\mu_d(z)^2$ is at most $N^{-1}+P^{(-1+1/40)s}$. Since $m\log P\le bH^{4/3}$, Markov's inequality gives
$$
    \sum_z\mu_d(z)^2\le P^{(-1+1/12)s}
$$
except on a set of probability $O(P^{-s/20})$. A union bound works over all $2^m-1$ subsets and even all cuts because $m=O(H^{1/3})$.

## 3. Three bilinear sums

For a nontrivial additive character modulo q let d be its conductor. It is a product of s of these primes. On $\mathbb Z/d$ the character is $e(tz/d)$ with t coprime to d. The unnormalized Fourier matrix $e(tuv/d)$ has operator norm $\sqrt d$. Thus
$$
   |\mathbb E e(t B_1 B_2/d)|\le \sqrt d\sum_z\mu_d(z)^2
                \le (2P)^{s/2} P^{(-1+1/12)s}.
$$
The three independent pairs cube this bound. For each subset there are at most $(2P)^s$ characters of that conductor. The sum of all nontrivial Fourier magnitudes is at most
$$
                 (1+2^{5/2} P^{-1/4})^m-1=o(1).
$$
Fourier inversion yields (1). The conclusion also holds for one prime $P=\exp(bH^{4/3})$ in place of the tuple, with $m=1$, by the same proof.

## What this tests

This is a statement about **auxiliary rational products** whose generators are all on a single ordinary trajectory. It is not a claim of modular randomness for an individual iterate. In fact deep concentration at two and three and high numerical rank at the real place coexist with complete additive coverage at most auxiliary tuples. Any attempt to force an inconsistency from those three features alone must account for the heights of the product coefficients. Here these heights come from the explicit transformations in Multiscale.
