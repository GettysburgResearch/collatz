# Prescribed digit blocks on a single path

**PROPOSED elementary theorem.** Use the positive odd map
$2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$. Here no Subspace Theorem
or Fourier estimate is needed. We use an explicit condition on
one real target, and later give a different result without it
in [LIBRARIES](LIBRARIES.md).

## 1. A zero-density conclusion

Fix a real $\alpha\in(0,1)$ of finite irrationality exponent.
Thus for some $c>0,\mu>0$,
$$
                 |\alpha-u/v|\ge c v^{-\mu}
                 \quad(u,v\in\mathbb Z,\ v>0).                    \tag{1}
$$
For example every irrational algebraic number has this property
by the elementary Liouville inequality. To see that case, evaluate
its minimal integral polynomial of degree d at $u/v$. Its
absolute value is at least $v^{-d}$, and on a fixed neighborhood
of $\alpha$ the derivative is bounded.

Fix a base $b\ge2$ and $0<\delta<1$. On any fixed nonrepeating
positive odd orbit, the number of dates among the first N
with **any** block of length at least $\delta\log_b x_i$
matching the initial fractional digits of $\alpha$ is
$$
                             O(N/\log N).                          \tag{2}
$$
The constant may depend on the fixed data. There is no growth
assumption. The same bound holds counting all possible upper
end positions with such a match, counting each position once,
and even allowing a one-unit tolerance as in (4) below.
These restrictions on a possible escape do not force descent.

One can also count matches beginning at an offset in the
fractional digits of $\alpha$. If the offsets are bounded by
a fixed K, the bound remains (2). If the offsets allowed at x
are $o(\log x)$, the number of dates is $o(N)$.
All these conclusions follow from the more general estimate below.

## 2. Allowing affine targets and varying place values

Write $h_i=\log_2 x_i$ and $E_i=\sum_{k<i}a_k$. Use
$\gamma=\log_2 3$. For $i\le j$ put $d=j-i,\ s=E_j-E_i$.
We have
$$
         x_j=3^d2^{-s}x_i+R,\qquad
         0\le R\le 3^d,\qquad d\le s,\qquad |h_j-h_i|\le s.
                                                                       \tag{3}
$$
Indeed the per-step multiplier is at most $3/2$ and the
added term at most $1/2$, and each ratio of states lies
between $2^{-a_i}$ and 2.

Let S be a fixed finite prime set containing two and three.
Use any set of positive integer place values B for which the
pairs $(v_2(B),v_3(B))$ form a chain in the coordinatewise
partial order. Examples are powers of a single base, products
of successive radices starting at the units position, all
integers coprime to three, or all odd integers. A finite union
of chains works by summing the bounds. Write $B_{\rm out}$ for
the factor of B away from S. At a date with $x=x_i$ mark a hit
if for some such B and integers $P,L,D$ we have
$$
 \begin{split}
      x^\delta\le B\le x^{1+\eta},\qquad
      B_{\rm out},\ |L|,\ D\le x^\eta,\qquad
      L\ne0,\quad D\ge1,\\
         \left|x/B-(P+L\alpha)/D\right|\le 2 x^{-\delta}.
 \end{split}                                                       \tag{4}
$$
There is **no bound on P**. For sufficiently small $\eta\ge0$,
any path of N positive odd states, even with repeats, has
$$
      \#\{i<N:h_i\ge H,\ (4)\}
                 \ll_{\alpha,\delta,S}(N+h_0)(\eta+1/H)           \tag{5}
$$
for $H\ge H_*$ with $H_*$ a sufficiently large fixed constant.
When $L=D=1$ and $B_{\rm out}=1$ throughout and the upper
bound on B is relaxed to $2x$ or $C_0 x$ with fixed $C_0$,
the bound holds with $\eta=0$ even for **pairs** $(i,B)$.

To obtain (2), take S containing all prime factors of b,
use $B=b^F$ for a block with highest position $F-1$, and
let $P=\lfloor x/B\rfloor$. Matching the length l prefix
within one unit in block value gives
$|x/B-P-\alpha|\le 2 b^{-l}$, and $B\le b x$.
Apply the pair result at $H=(\log_2 N)/2$. Distinctness
bounds smaller states by $\sqrt N$, with $O_b(\log N)$
positions each. To offset the target by A take $L=b^A$,
$D=1$, absorbing the resulting integer part into P.
A bounded offset therefore uses $\eta=O_b((K+1)/H)$,
absorbing also the factor b on the place value bound.
For sublogarithmic offsets use (5) at arbitrarily small
fixed $\eta$ for sufficiently large x.

## 3. Local separation

Choose a small $\theta>0$ depending only on the fixed data.
For $M\le h_i<2M$, sort the hits by boxes of side $\theta M$
in the coordinates
$$
              E_i,\quad v_l(B)\log_2 l\quad(l\in S).
$$
We claim that any two hits in the same box have
$d\le C\eta M$ for fixed C. In the special pair version
with $\eta=0$, $L=D=1$, $B_{\rm out}=1$, they are identical.

Take two such hits in order $i\le j$, using primes on
parameters of the second hit, and put
$$
           U=3^d2^{-s}B/B'=m/n
$$
in lowest positive terms. Both m and n are at most
$2^{C_S(\theta+\eta)M}$ by the box bounds and (3).
Dividing (3) by $B'$ and using (4) gives
$$
  \left| (mD'P-nDP')+(mD'L-nDL')\alpha\right|
                        \le 2^{-\delta M+O_S((\theta+\eta)M)+O(1)} .
                                                                       \tag{6}
$$
In particular the term $R/B'$ before clearing denominators is
at most $3^{\theta M}2^{-\delta M}$. The coefficient of
$\alpha$ is at most $2^{O_S((\theta+\eta)M)+O(1)}$ in absolute
value. If nonzero, (1) contradicts (6) for small enough
$\theta$, then small enough $\eta$, then large M.

Therefore $U=(L'/D')/(L/D)$. Its orders at two and three
are both $O(\eta M)$. If d were larger than a sufficiently
large constant times $\eta M$, the identity for U would give
$$
             v_2(B)>v_2(B'),\qquad v_3(B)<v_3(B'),
$$
contrary to the chain condition. In the special pair version
this first gives $d=0$ and then $U=1$ and $B=B'$. The proof
of (6) did not use the upper bound on B, which is needed
only for the box count.

## 4. Counting occupied boxes

Use dyadic ranges $M\le h_i<2M$ starting at $M=H$ and
doubling. At a given M there are boundedly many boxes in the
prime coordinates, by the upper bound on B. Each occupied
$E_i$ bin of length $\theta M$ accounts for at most
$O(1+\eta M)$ hit dates after summing the boundedly many
other boxes. In the pair case use $O(1)$ hit pairs.

The sum over all occupied E bins of their lengths is
$O(N+h_0)$. Indeed $E_{N-1}\le 2(N-1)+h_0$ by the odd
recursion and $3x+1\le4x$, and every $h_i\le h_0+N$.
Choose one E bin at a given scale containing a specified
point of the real line. If the point belongs also to an
occupied bin at a scale at least four times as large,
the two representative dates violate $|h_j-h_i|\le s$
from (3), since $s$ is at most the sum of the two bin lengths.
Here $\theta<1/8$ suffices. Thus overlap is bounded and all
these bins lie in an interval of length $O(N+h_0)$. Summing
$O(1+\eta M)$ using $M\ge H$ proves (5).
