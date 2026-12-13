# Short-divisor upper bounds on one inverse cell with a binary prefix

**PROPOSED written estimate.** With
$T(2v)=v,\ T(2v+1)=3v+2$, $Q_i$ odd departures in i
steps and $D_i=11i/20-Q_i$, take
$$
 E=\{x\ge1:T^t x=y,\ Q_t(x)=j,\ D_i(x)<D_t(x)\ (0\le i<t)\},
                  \qquad |j-t/2|\le C\sqrt t,\qquad
                    R=2^t/3^j.
$$
Use a fixed positive y prime to three, sufficiently large
that the interval I in [CELLS](CELLS.md) has all elements
comparable to its length $N=2^L\asymp R$. More generally
the same proof applies to any such interval of length
$N\asymp R$ containing E. Put $\ell=\log N$ and
$\rho=|E|/N\asymp_C1/\sqrt L$ as in CELLS. Constants may
depend on the comparison constants for the interval.

For fixed distinct shifts $h_i$ and fixed smooth real functions
$F_i$ of compact support on $[0,\infty)$ put
$$
 \lambda_F(n)=\sum_{d\mid n}\mu_{\rm M}(d) F(\log d/\ell)
$$
for positive n with Möbius function $\mu_{\rm M}$.
For fixed k, there is a sufficiently small constant
$\kappa>0$ such that, with $m=\lfloor\kappa L\rfloor$,
any binary class w modulo $2^m$, $a=2$ or 4 and any
integer shift $|v|\le\sqrt N$ satisfy
$$
 \boxed{\displaystyle
 \frac1N\sum_{\substack{x\in E\\x=w\bmod2^m}}
        \prod_{i=1}^k|\lambda_{F_i}(x+v+h_i)|^a
                \ll \rho\,2^{-m}\ell^{-k}.}                      \tag{1}
$$
This permits smoothing a sparse prime-cluster weight
without losing the cell density. It uses [PREFIX](PREFIX.md)
and [MOMENTS (4)](../renewal/MOMENTS.md), with their
dependencies, and the argument of [LOCAL](../primes/LOCAL.md).
The scale of admissible odd moduli in PREFIX depends on the
error exponent sought there. We keep track of this dependence
to avoid a circular choice.

## 1. Small odd progressions inside a prefix

Fix $P=5k+10$, then choose $\kappa$ small enough as a
function of P. For every $d\le N^\kappa$ odd and every
residue b modulo d we have
$$
 \frac1N\#\{x\in E:x=w\bmod2^m,\ x=b\bmod d\}
       =\frac{2^{-m}}{d}
          \left(H_m(q(w))+O_P(\ell^{-P})\right),\qquad
                   0\le H_m(q(w))\ll_C\rho,                     \tag{2}
$$
where $q(w)$ is the prefix odd count.

Indeed $D_t=t/20+O_C(\sqrt t)$ on grade j.
All strict checks through $n=\lfloor L/3\rfloor$ hold
automatically since $D_i\le11i/20$ and
$L=(1-(\log_2 3)/2)t+O_C(\sqrt t)$.
Thus E is a test of $(Q_n,T^n)$. Use the proof of PREFIX
(3) at $l=m$. Its required time bound holds since
$n-m>(1+\kappa)L/4$ for small $\kappa$. The resulting
$H_m(q)$ is the average over the scaled interval
$3^q2^{-m} I$ of the condition from the remaining t minus
m steps. With this q the strict checks up to n are
automatic on every continuation having final grade j,
so it counts precisely the restriction to that interval
of the strict inverse cell at $t-m,j-q$ and target y.
By MOMENTS (4) the total number in that cell is at most
$$
              O\left(\frac{2^{t-m}3^{-(j-q)}}{\sqrt{1+t-m}}\right),
$$
including zero for impossible grades. Dividing by the
interval size $\asymp N3^q2^{-m}$ proves (2). Uniformity
in the count is what lets us use a **fixed positive
fraction of L** for m even on this sparse sample.

## 2. Selberg majorization with the same fixed prefix

Write $P_v(x)=\prod_i(x+v+h_i)$ and fix $p_0>2k$ larger
than the pairwise differences in absolute value.
Let $\mathcal S$ be any subset of the primes
$p_0<p\le z\le N^\xi$, where $\xi=\xi(k,\kappa)>0$ is
sufficiently small. In (2) restrict $d\le N^{\kappa/4}$
to integers coprime to $\mathcal S$. The normalized count
on the left after adding $p\nmid P_v(x)$ for every
$p\in\mathcal S$ is at most
$$
             \ll_{k,C,\kappa}
          \rho\,\frac{2^{-m}}d\prod_{p\in\mathcal S}(1-k/p).
                                                                    \tag{3}
$$
To prove this take squarefree divisors a composed of primes
from $\mathcal S$ and at most $N^{\kappa/8}$, including 1.
Use multiplicative $g(a),u(a)$ with $g(p)=k/p$,
$u(p)=k/(p-k)$ and put
$$
    G=\sum_r u(r),\qquad
    z_a=\frac1{g(a)G}\sum_{a\mid r}
                    \mu_{\rm M}(r/a)\mu_{\rm M}(r) u(r)
$$
on this support. Then $z_1=1$,
$|z_a|\le\prod_{p\mid a}(1-k/p)^{-1}$ and
$\sum_{a,b'}z_a z_{b'}g([a,b'])=1/G$ by inversion as in
LOCAL §1. Here $[a,b']$ denotes lcm. By Markov on the
normalized untruncated product,
$G\ge\tfrac12\prod_{p\in\mathcal S}(1-k/p)^{-1}$ since
$\sum_{p\in\mathcal S}k\log p/p\le(\kappa/16)\ell$
for small enough $\xi$ and large N.

Use $(\sum_{a\mid P_v(x)} z_a)^2$ to majorize the
restriction. For lcm $[a,b']$ the corresponding congruence
has density $g([a,b'])$ by distinctness of the k roots.
Apply (2) on each of its residues combined with b modulo d,
since $d[a,b']\le N^\kappa$. The signed main term has factor
$1/G$. For the error the sum of absolute densities is at most
$$
    \sum_{a,b'}|z_a z_{b'}|g([a,b'])
      \le\prod_{p_0<p\le z}(1+3k/p+O_k(p^{-2}))\ll_k\ell^{3k}.
$$
Thus the error after factoring out $2^{-m}/d$ is
$O(\ell^{3k-P})$, absorbed in (3) since
$\rho\gg_C\ell^{-1/2}$ and the product in (3) is
$\gg_k\ell^{-k}$. In particular the exponent needed of P
is independent of how small $\kappa$ must be.

## 3. Large primes in the divisor weights

As in LOCAL §2 extend each $F_i$ smoothly with compact
support to the real line, then use Fourier inversion.
Hölder with the absolute transforms as integration weights
reduces (1) to averaging
$$
        \prod_{\substack{p\mid P_v(x)\\p>p_0}}
                    \min(2^a,(T\log p/\ell)^a),
               \qquad T=1+\max_i|t_i|,
$$
where $t_i$ are the Fourier variables. It suffices to
lose a fixed polynomial in T as the transforms decay
rapidly. Primes at most $p_0$ have bounded cost.

Take $z=N^{\xi/T}$ and for $p_0<p\le z$ include p in
$\mathcal S$ independently with probability
$1-(T\log p/\ell)^a$. The expected indicator of
avoiding the roots at these primes is exactly the small
prime portion of the product. The expectation of the
product on the right in (3) is at most
$O_{k,\xi}((1+T)^k\ell^{-k})$ by Mertens and
$\sum_{p\le z}(T\log p/\ell)^a/p=O(1)$ when $z\ge2$,
or trivially for $z<2$.

For the other r distinct prime divisors above
$\max(p_0,z)$, use
$$
         16^r\le C_1
            \sum_{\substack{d\mid P_v(x),\ d\le N^{\kappa/4}\\
                      d\text{ squarefree},\ p\mid d\Rightarrow
                                               p>\max(p_0,z)}}
                                      C_2^{\omega(d)} .
$$
Here $\omega$ counts distinct prime divisors. Indeed
$\log P_v(x)\le2k\ell$ for large N, so the product of the
smallest $\lfloor\kappa r/(8k)\rfloor$ of these primes
occurs, and sufficiently large $C_1,C_2$ depending on k
and $\kappa$ suffice. For each d use (3) in the
$k^{\omega(d)}$ possible residues. The extra sum of
$k^{\omega(d)} C_2^{\omega(d)}/d$ costs only
$O_{k,\kappa,\xi}((1+T)^{O_{k,\kappa}(1)})$ by Mertens
on the primes between $\max(p_0,z)$ and N. This factor
multiplies the main upper bound and its already absorbed
error together. No enlargement of P is needed. Integrating
proves (1).
