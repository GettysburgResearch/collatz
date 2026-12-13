# Choosing primes and states after seeing both ends of a path

**PROPOSED written theorem.** Use the positive shortcut T and
$n,Q_n,J_*$ as in [SPARSE](SPARSE.md). On N consecutive
positive integers $I=[A,A+N)$, $N=2^L$, sample X with
$$
    \nu(x)=F(x)/(N\rho),\qquad
    F(x)=G(Y(x)),\quad Y(x)=(Q_n(x),T^n x),\quad n\ge J_*,
    \qquad 0\le G\le1,\qquad \rho=\mathbb E_I F\ge L^{-D}.
$$
There is no upper bound on A. For example one can condition
on reaching one for the first time at a specified pair of
clocks by [HITS](HITS.md), using its enclosing interval and
negligible replacement.

Record both Y and the word W of the first k departure
parities, $0\le k\le L$. Put $M=2^{L-k}$. After seeing
both, choose an early state and a prime, and read the
multiplicative character of the state modulo that prime.
The prime may be **much larger than the square of M**.
The state, prime and character may even change depending
on the results of previous readings.

Here is a precise version. Fix $0<\sigma<1$,
$1/2<\beta\le1$, $\xi>0$, $D>0$. At every node of a
finite decision tree, either stop or do the following.

* Choose a prime $p\ge2^{\xi L^\beta}$ unused on this
  branch, and a subgroup of $\mathbb F_p^\times$ of index
  $t_p\ge2$.
* Choose $0\le i\le k$. Read which coset contains
  $T^i X\bmod p$. If the value is zero, terminate with
  a separate failure symbol. Otherwise continue by the
  indicated branch.

Use any tree depending on $(W,Y)$, subject to these bounds
on every branch for a sufficiently small $c=c(\sigma,\xi)>0$.
$$
        \prod_p p\le M^{4-\sigma},\qquad
        \prod_p t_p\le 2^{cL^\beta}.                              \tag{1}
$$
The comparison experiment retains the **actual** $(W,Y)$
and uses a fresh uniform coset at each decision, never
reporting a failure. The total variation distance between
the joint laws of $(W,Y)$ and the entire transcript in the
two experiments is
$$
         \boxed{\displaystyle
             O_{\sigma,\xi,\beta,D,\epsilon}
                        (L^{1/4-\beta/2+\epsilon})}               \tag{2}
$$
for every fixed $\epsilon>0$. The constant c in (1)
can be chosen independent of $\epsilon,\beta,D$.

One can replace the state reading by **any affine form**
in $z=(X-x_W)/2^k$ with slope nonzero modulo p, where
$x_W$ is the first representative of the prefix in I.
There is also a polynomial twist version. For any fixed
degree bound d, reduce c in (1) depending also on d.
Weight each transcript probability by
$$
             e(P_{W,Y,\mathrm{transcript}}(z)),\qquad
                          e(t)=\exp(2\pi i t),
$$
for arbitrary real polynomials of degree at most d.
In the comparison experiment keep the original X in this
weight while generating the transcript by the independent
coset rule. Then the sum of absolute differences of the
complex masses on $(W,Y,\mathrm{transcript})$ still
satisfies (2), now with constants depending also on d.

For example take one prime $p\asymp M^{3.9}$ and read a
quadratic residue sign, with $k=L-\lceil L^{2/3}\rceil$.
This leaves $2^{\lceil L^{2/3}\rceil}$ choices on a word
under the unweighted law. Even if a date, p and an affine
shift are chosen from W and Y, the sign is asymptotically
fair in joint law by (2) with $\beta=2/3$. With $M=N$
the theorem allows an index which is a small fixed power
of N when available. A single modulus carrying many
different state readings is a different problem. For
$p\asymp M$ see [fields §1](../fields/README.md).

## 1. A short sum with a polynomial phase

Here is the arithmetic input, with its proof for clarity.
It is a form of the classical Burgess argument. See also
[Heath-Brown and Pierce](https://doi.org/10.1112/jlms/jdv009)
for mixed sums at prime modulus. Let q be an odd squarefree
integer and $\chi$ a product of nonprincipal multiplicative
characters, one at each prime dividing q, extended by zero.
For $q\le M^{4-\sigma}$, $q>1$ there exists
$\eta=\eta(\sigma,d)>0$ such that uniformly for any integer
interval J of length M and real polynomial P of degree
at most d,
$$
                 \left|\frac1M\sum_{x\in J}\chi(x)e(P(x))\right|
                                \ll_{\sigma,d} q^{-\eta}.          \tag{3}
$$
The complete sums below use the classical Weil bound.
We give details to allow many different prime factors in q.

We can assume q large. Partition J into intervals of
length $K\le\sqrt q$ with $K\ge q^{1/4+\theta}$ for
$\theta=\sigma/40$. Indeed $M\ge q^{1/(4-\sigma)}$,
and for larger M use $\lceil M/\lfloor\sqrt q\rfloor\rceil$
nearly equal pieces. Write $d_1=d(d+1)/2$. Take an integer
$s\ge 2+(d_1+1)/\theta$ and put
$$
       B=\lfloor q^{1/(2s)}\rfloor,\qquad
       A_0=\lfloor K q^{-\theta/2}/B\rfloor .
$$
There are $A_0 q^{-o(1)}$ integers $1\le a\le A_0$
coprime to q by inclusion-exclusion, since $A_0$ is at
least a fixed positive power of q, $\tau(q)=q^{o(1)}$
and $q/\varphi(q)\le\tau(q)$.

On one piece let $v(u)$ count pairs $(x,a)$ with x in
the piece, a as above, $u=x/a\bmod q$. Then
$$
             \sum_u v(u)\le K A_0,\qquad
             \sum_u v(u)^2\ll K A_0\log(2A_0).                   \tag{4}
$$
For fixed $a,a'$ divide the congruence
$a'x-a x'=0\bmod q$ by $\gcd(a,a')=g$, a unit.
As x and $x'$ vary, the divided expression varies across
a range of length at most $2K A_0/g<q$, hence must be
a single fixed multiple of q on hits. The coprime
coefficients then give at most
$1+K g/\max(a,a')$ pairs. Summing this proves (4), since
$\sum_{a\le a'}\gcd(a,a')\le a'\tau(a')$ and
$\sum_{a'\le A_0}\tau(a')\ll A_0\log(2A_0)$.

For $u\bmod q$ write
$$
       Z(u)=\sup_{\deg P_1\le d}
         \left|\sum_{1\le b\le B}\chi(u+b)e(P_1(b))\right|.
$$
We claim
$$
             \sum_u Z(u)^{2s}\ll q^{1/2+o(1)} B^{2s+d_1}.          \tag{5}
$$
It suffices to take a grid of $O_d(B^{d_1})$ coefficient
vectors, losing a factor $\log^{O_{d,s}(1)}(2B)$.
Indeed ignore the constant coefficient and in coefficient
j use the grid of $2B^j+1$ equidistant points on the
circle. The sum is a trigonometric polynomial with degree
at most $B^j$ in that coordinate. Interpolation by the
Dirichlet kernel on this grid costs $O(\log(2B^j))$ in
supremum norm by its geometric sum bound, summing inverse
distances after the nearest grid point. Iterate over j.

At a fixed grid point expand the moment. A tuple of
$2s$ shifts b in which no value occurs just once has at
most s different values. All such tuples contribute
$O_s(q B^s)$. Otherwise select a singleton $b_j$.
For each prime $p\mid q$ where $b_j$ differs from all
other shifts modulo p, the complete sum of the character
product is $O_s(\sqrt p)$. Indeed write conjugate
characters as powers one less than the local character
order. The polynomial has at most $2s$ distinct roots,
and at $-b_j$ the exponent is one or one less than the
order. Thus it cannot be a constant times a power of
that order and the classical multiplicative Weil bound
applies. Use p at the remaining primes. By the Chinese
remainder theorem the complete sum for the tuple is
bounded by
$$
         q^{1/2+o(1)}
               \prod_{i\ne j}\gcd(q,|b_i-b_j|)^{1/2}.
$$
The factor $(O_s(1))^{\omega(q)}$ is $q^{o(1)}$.
For fixed $b_j$ each other shift contributes in sum
at most
$$
     \sum_{1\le |h|\le B}\gcd(q,|h|)^{1/2}
        \le2B\sum_{d'\mid q}(d')^{-1/2}\le B q^{o(1)} .
$$
This proves (5), since $B^s\asymp q^{1/2}$.

Average the original sum over translations by $a b$ on
the piece. The endpoints cost $O(A_0 B)$, and
$\chi(x+a b)=\chi(a)\chi(u+b)$ with $P(x+a b)$ a polynomial
in b. Thus after division by K the bound is
$$
 \begin{aligned}
    &O(q^{-\theta/2})+
        \frac{q^{o(1)}}{K A_0 B}\sum_u v(u)Z(u)\\
    &\hspace{4mm}\ll q^{-\theta/2}
       +q^{o(1)}
         \left(\frac{q^{1/2+\theta/2}B^{d_1+1}}{K^2}\right)^{1/(2s)}.
 \end{aligned}
$$
Here Hölder uses (4) with exponents $1-1/s,1/(2s)$
on the two sums and (5) with exponent $1/(2s)$.
Since $(d_1+1)/(2s)\le\theta/2$, the bracket is
$O(q^{-\theta})$. This proves (3).

## 2. One fixed leaf on a fixed word

Fix a word w and a possible terminal value y. The
shortcut parity bijection gives its starting class
$x=x_w+2^k z$ with $0\le z<M$. Indeed changing bit j of
the start preserves the earlier parities and flips the
one at j, since the resulting difference there is an odd
multiple of the changed high unit. Equivalently the two
lifts at each stage differ at date j by $3^{Q_j}$.
All states through k are affine in z with slopes
$2^{k-i}3^{Q_i}$, units at every prime in the statement
for large L.

We compare on all M values of z, holding the **instructions**
at $(w,y)$ fixed, without imposing $Y=y$ yet. On any
particular terminal leaf $\ell$ of the tree its actual
indicator $H_\ell(z)$ is a product of coset indicators
on affine forms and possibly a final indicator of zero.
Write $a_\ell$ for its independent probability, zero for
failure and $\prod_{p\ {\rm on\ branch}} t_p^{-1}$ otherwise.
Uniformly for every polynomial phase of degree at most
$d'=\max(1,d)$,
$$
      \left|\mathbb E_{z<M} e(P_2(z))
                          (H_\ell(z)-a_\ell)\right|
                  \ll 2^{-c' L^\beta}                              \tag{6}
$$
with $c'=c'(\sigma,\xi,d)>0$. For a failure, a single
affine vanishing costs at most $1/p+1/M$. For any
nonempty tree $M\ge 2^{\xi L^\beta/4}$ by (1).

For the other leaves use character orthogonality on
the quotient groups. For each coset the expansion has
absolute coefficient sum one, with all characters
zero at zero, even the trivial character. Replacing
the trivial characters by the constant one costs at
most $\sum_p(1/p+1/M)$ including all expansion terms,
negligible here since the depth is at most $4L^{1-\beta}/\xi$.
The all-trivial contribution cancels exactly. In each
remaining term let q be the product of the primes of
nontrivial characters. At each such prime write the
affine form as slope times $z+t_p'$ and absorb the
slope in a unit factor. A **single** integer t congruent
to $t_p'$ at all these distinct primes converts the
whole product to a unit multiple of $\chi(z+t)$.
Now $2^{\xi L^\beta}\le q\le M^{4-\sigma}$, so (3) with
$d'$ gives (6), translating the polynomial as well.

There are at most $2^{cL^\beta}$ successful leaves, since
their comparison probabilities sum to one and each is at
least $2^{-cL^\beta}$. Each internal node has at least
two nonfailure children, so there are at most this many
failure leaves too. Taking $c<c'/3$, (6) summed over
leaves remains exponentially small in $L^\beta$.

## 3. Returning to the specified terminal pair

We adapt the projection by squares in
[fields §4](../fields/README.md) to the small mass $\rho$.
On I put $f_y(x)=\sqrt{F(x)}\mathbf1_{Y(x)=y}$. Use the
common list from SPARSE with exponent $\epsilon/2$ and
squared error parameter
$$
                \delta=L^{1/2-\beta+2\epsilon},
$$
decreasing $\epsilon$ so this tends to zero. Project
each $f_y$ to that list of size S, writing $a_y$ for
the projections. We have $\log S=O(L^{\beta-3\epsilon/2})$.
Averaging the SPARSE estimate on $\sum_y\epsilon_y f_y$
over independent fair signs gives
$\sum_y\|f_y-a_y\|_2^2\le\delta\rho$. All these signed
tests have the same squared norm $\rho$. Consequently
$$
    \sum_y\||f_y|^2-|a_y|^2\|_1\le2\sqrt\delta\,\rho,
       \qquad
    \sum_y\|\widehat{|a_y|^2}\|_1\le S\rho .                       \tag{7}
$$
Physical norms use normalized counting on I. For the
Fourier absolute sums use Cauchy on the common support of
$\widehat a_y$ followed by the convolution bound.

In the difference of joint laws, possibly twisted, insert
the density $|f_y|^2/\rho$ in each summand for y. Replacing
it by $|a_y|^2/\rho$ costs $O(\sqrt\delta)$ in total by (7),
since the absolute total of the two leaf laws for each
$(w,y,z)$ is at most two. When $a_y$ is used on a word
never giving y, use any admissible instructions there.
Expanding each squared projection in Fourier series, each
frequency restricts on that word to a constant times
a linear phase in z. Combine it with any transcript
phase and apply (6), summing first over the leaves as
in §2, then averaging over the $2^k$ equally sized classes,
then summing over y and the frequencies by (7). This
costs at most $O(S\,2^{-c'L^\beta/2})$, negligible.
This proves (2).

The theorem allows choices based on a word and a terminal
value, with the discrepancy **averaged** over their actual
joint distribution. It makes no uniform claim at a specified
word of exponentially small probability, or about the
marginal distribution of Y. It cannot by itself distinguish
a positive trajectory reaching one from a failure.

## Checks

Run `python3 -B check_burgess.py` in this directory. The
finite checks test the incidence count, the singleton
bound on complete quadratic sums, the Chinese remainder
shift for distinct affine readings, and the leaf probability
count. They do not certify the analytic estimates.
