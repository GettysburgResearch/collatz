# Exact counts near bias one third without a Subspace Theorem

**Proposed written theorem with the integer computation of
[Six](../bands/SIX.md).** The contraction of the heat estimate
also controls all the grades before taking absolute sums. We
use a slightly faster rate for the two pure masks. This gives
a summable sequence of **amplitudes** on the boundary and
allows the last long string of interior steps to be used
directly for the prescribed grade. No Diophantine approximation
input from [Grades](GRADES.md) is required in this variant.

## 1. Claims

Use the notation $P^f_{n,k}(v)$ of [Grades §1](GRADES.md), with
f a complex function of the last J parities, $|f|\le1$. At each
frequency let
$$
 A_n(v)=\sum_k \sup_{|f|\le1}|P^f_{n,k}(v)|,\qquad
 L_{n,g}(v)=\sum_k g(k)\sup_{|f|\le1}|P^f_{n,k}(v)|,
$$
where g is any nonnegative sequence on the integers. The choices
of f can be independent across v and k. Use all n letters if $n<J$.
The notation suppresses p and J. Write $\|\cdot\|_{d,n}$ for
the counting norm over odd residues modulo $2^n$.

There are closed intervals I and D containing $1/3$ and 6,
respectively, in their interiors, independent of J, such that
for $p\in I,d\in D,n\ge1$ we have
$$
 \boxed{\begin{aligned}
 \|A_n\|_{d,n}^d&\ll_J (1+n)^{-(d-1)/2},\\
 \|L_{n,g}\|_{d,n}^d&\ll_J (1+n)^{-d/2}\sum_k g(k)^d .
 \end{aligned}}                                                   \tag{1}
$$
In particular the bounds (1)–(3) of Grades hold at six near
one third. Even for an individual grade we will need to track
the whole function g in handling lower orders.

For fixed J and any single grade k we also get the following
uniform tightness. For every $\epsilon>0$ there is a finite set
$\mathcal F$ of pairs $(\xi,a)\in
(\mathbb Z[1/2]/\mathbb Z)\times\mathbb Z[1/3]$ such that the
sum
$$
        (1+n)^{d/2}\sum_{v\bmod 2^n}
               L_{n,1_{\{k\}}}(v)^d                              \tag{2}
$$
over v **outside** the following collection is at most
$\epsilon$, for all sufficiently large n:
$$
             v=2^n\xi+3^k a\pmod {2^n},
                         \qquad(\xi,a)\in\mathcal F .             \tag{3}
$$
Reduce odd denominators by inversion. The absence of an extra
factor of $n^{1/2}$ in the second bound of (1) is important.

## 2. A boundary estimate with summable constants

Keep the parameters and packet indices of Six. Use j for a
boundary time and u for its trit order. The boundary indices are
$$
 (j,0),\quad j\ge0,\qquad
 (\lceil\gamma u\rceil,u),\quad
 (\lfloor\gamma u\rfloor,u),\quad u\ge1,\quad\gamma=\log_2 3.
$$
At such an index b write $t_b\ge1$ for a fixed mask length.
When $n\ge J+t_b$ and $n>t_b$, splitting at that length gives
$$
     L_{n,g}(v)\le\sum_q |P_{t_b,q}(x)|
                   L_{n-t_b,g_q}(2^{t_b}3^{-q}x),\qquad
            x=v/2^n,\quad g_q(k)=g(q+k),                           \tag{4}
$$
in character notation, with $P_{t,q}(x)$ as in Six §2 for bias
p. This follows by convolution of grades and the triangle
inequality, since the mark stays on the remaining tape.
Take $g=1$ for $A_n$. Let $F_{n,b}(g)$ denote the d-norm of
$L_{n,g}$ over the frequencies with index b at level n.
As in Six §§4–5, there are nonnegative weights $c_{b,q}$ with
$$
 F_{n,b}(g)^d \le
       \sum_q c_{b,q}\|L_{n-t_b,g_q}\|_{d,n-t_b}^d,\qquad
       \sum_q c_{b,q}\le B_b^d.                                 \tag{5}
$$
In detail, sum the column of $G_{t_b}^{d-1}|P_{t_b,q}|$
over each fiber in b, and take its supremum over output
frequencies. The same constants apply if restricted to subsets
with specified output restrictions at each q. We will use two
properties of these choices:
$$
 \begin{gathered}
    B_b\ll(1+j)^{-\beta},\quad\beta>1,\qquad
               j/2\le t_b\le .95j\quad\text{for large j},\\
    \sum_{h,r}v_{h,r}^d+\sum_{u\ge1} B_{(\lfloor\gamma u\rfloor,u)}^d
                      \le \kappa <1 .                            \tag{6}
 \end{gathered}
$$
Here v has boundary values $B_b$ at the left and ceiling,
zero below the ceiling for positive r, and otherwise
$v_{h,r}=(1-p)v_{h-1,r}+p v_{h-1,r-1}$ with zero extension.
The floor values are charged separately and are never parents.

Here is the justification, including the uniformity in p and d.
First shrink I around $1/3$. The finite active bound
$G_{12}\le .37$ of Six (7) holds with strict slack by the
integer calculation, uniformly over phases. It persists by
continuity since changing p changes the mask sum by at most
the sum of the absolute changes in the $2^{12}$ word masses.
Use $i=\lceil .46 n\rceil$, $j'=n-12$ in Six (9), which holds
with binomial parameter p. The three deviation probabilities
are exponentially small uniformly, since
$$
          .631\cdot .46<1/3<.63(1-.46)<.63 .
$$
As $.37<.46^{5/4}$, induction with a sufficiently large fixed
constant yields
$$
                         R_t+W_t\ll (1+t)^{-5/4}.                \tag{7}
$$
Indeed the coefficient on the comparison sequence is bounded
strictly below one for large n, leaving room for the exponential
term. For the left boundary take $t=\lfloor .9j\rfloor$ at
large j. The injection in Six (11) still works. Its real
error is $O(2^{-j}\sum_{l<t}[2(1-2p/3)]^l)$ by the word
formula, exponentially small in j. At the other boundaries take
$t=u$, so only the pure real estimate is needed. These choices
give the first line of (6) with any fixed
$1<\beta<\inf_{d\in D}5(d-1)/(4d)$ when D is sufficiently small.

For the second line of (6), begin at the central pair $(1/3,6)$
with exactly the choices of Six, including the infinite
$11/j,10/u$ tails. The d-norm on all rows and extra floors is
at most $.271368^{1/6}$. Replace the choices for $j\ge j_0$
by the faster estimates just obtained. The extra d-norm cost
tends to zero as $j_0\to\infty$. To see this, the contribution
of a single boundary value to the propagated rows is dominated
by its product with the unrestricted binomial kernel
$$
                    b_l(a)=\Pr(\operatorname{Bin}(l,p)=a),
                    \qquad l\ge0 .
$$
This holds by induction, since resetting later boundaries to
zero can only decrease that contribution. The d-th power sum
of this kernel over l and a is bounded uniformly for our
parameters by
$\sum_{l\ge0}O((1+l)^{-(d-1)/2})$, using the binomial maximum.
Thus Minkowski and $\sum_{j\ge j_0,u}B_{(j,u)}\to0$ justify
the replacement. The floor contributions cost even less.

Fix $j_0$ this large. At the finitely many remaining indices,
the estimates in (5) can be increased continuously from their
central upper bounds. For the column estimates the change in
each summand is uniformly small by continuity on the compact
range of mask values, and a fiber has at most $2^{t_b}$
points. For the large fixed lengths the same reasoning works
with their injection estimates. For definiteness use the
central bounds plus the uniform errors. The finite-source
propagations are continuous in p and d in the sum in (6) by
the binomial bound, with the tail of the source list uniformly
small as just proved. Hence after shrinking I and D this sum
stays strictly below one. This proves (6).

## 3. The sum over all levels

It is useful to preserve the shell parameter
$s=n-h=2+\lfloor\log_2|m|\rfloor$ at an interior step. Write
$F_{n,h,r}(g)$ for the norm at an arbitrary index, zero at
impossible indices. For $h>\lceil\gamma r\rceil,r>0$, we have
$$
 F_{n,h,r}(g)\le (1-p) F_{n-1,h-1,r}(g)
                      +p F_{n-1,h-1,r-1}(g_1)                   \tag{8}
$$
for $n>J$. This is the one-bit case of (4) followed by
Minkowski, using that both images preserve s and the odd factor
m and are separately injective. Indices at level one are kept
separate.

Let $M_N=(\sum_{1\le n\le N}\|A_n\|_{d,n}^d)^{1/d}$. For
$g=1$, sum (5) over n through N, and apply (8) in the d-norm
over n. The resulting row norms are bounded by the solution
with the prescribed boundary $M_N B_b$, plus errors from
$n\le J$ or at the boundaries $n<J+t_b$ or $n\le t_b$.
These errors have bounded norm depending only on J. Indeed
there are only finitely many of them because $n\ge j+2$
on a boundary and $t_b\le .95j$ for large j. Charge each as
an extra source with its full finite bound and propagate by
the binomial kernel. Include level one separately. Consequently
$$
       M_N\le \kappa^{1/d}M_N+O_J(1),\qquad
       \sum_{n\ge1}\|A_n\|_{d,n}^d\ll_J1.                        \tag{9}
$$
In particular
$$
             \left(\sum_{s\ge2} F_{s+j,j,u}(1)^d\right)^{1/d}
                        \le B'_b,\qquad \sum_b B'_b\ll_J1,       \tag{10}
$$
by (5), with $B'_b\ll_J B_b$ except at finitely many b.

## 4. The last long interval of interior steps

We prove both bounds in (1) by induction. In the first case use
$g=1$, $\alpha=(d-1)/(2d)$, in the second $\|g\|_d=1$,
$\alpha=1/2$. The inductive assumption, for every $m<n$, is
$$
               \|L_{m,g}\|_{d,m}\le K (1+m)^{-\alpha}           \tag{11}
$$
for all allowed g. It applies to every translate of g. The
constant K will be chosen large depending only on J and the
fixed neighborhoods.

In (8), unroll backwards until the first boundary. One can
treat the finitely many $n\le J$ as extra stopping sites.
A contribution from $(j,u)$ to $(h,r)$ has weight at most
$b_{h-j}(r-u)$, and the boundary norm to use is precisely
$$
               F_{s+j,j,u}(g_{r-u}),\qquad s=n-h .              \tag{12}
$$
This follows since the number of translated steps is exactly
$r-u$, irrespective of their order. An extra floor contributes
only to itself. Treat a stopping site at a small level similarly
with the same kernel domination. For each shell the unrestricted
kernel is an upper bound on the sum of all admissible path
weights with the given endpoints. For large n split the output
as follows.

* At $h\le n/2$ all encountered boundary input levels
  $m=s+j-t_b$ are at least $n/2-O(1)$ and strictly below n.
  Thus (5), (8) and (11) bound the output by $K$ times the
  corresponding value v or floor value in (6), times
  $(1+m_{\min})^{-\alpha}$ with the minimum over the applicable
  paths. For every fixed h, $m_{\min}=n-O_h(1)$. Consequently
  the norm over these h, with the floors included, is at most
  $K(1+n)^{-\alpha}(\kappa^{1/d}+o(1))$. The error is uniform
  by the uniform tail estimate following (7). In this estimate
  one keeps the boundary resets of (6).
* For $h>n/2$, first take paths with $j>h/2$. Now
  $j>n/4$ and $m=s+j-t_b\ge .05j$. By (5), (11), (12) and
  kernel domination, their total d-norm is at most
  $O(K n^{-\alpha})\sum_{j>n/4,u}B_{(j,u)}=o(K n^{-\alpha})$.
  Here the implied constant includes the bounded norm of the
  unrestricted binomial kernel. This includes any extra floors
  in these rows.
* On the remaining paths $h-j\ge n/4$. For $g=1$, the d-th
  power sum over r of the kernel is $O(n^{-(d-1)/2})$.
  Multiplying by (12) to the d-th power and summing over h,
  hence s, costs $O(n^{-(d-1)/2}(B'_b)^d)$ by (10).
  For the second case use the maximum $O(n^{-1/2})$ of the
  kernel and the inequality
  $$
          \sum_{a\in\mathbb Z} F_{s+j,j,u}(g_a)^d
                            \le F_{s+j,j,u}(1)^d .             \tag{13}
  $$
  At each v this follows from the triangle inequality in
  sequence norm in a, since each $g(a+k)$ has norm one and
  the sum of the individual grade maxima is $A_{s+j}(v)$.
  Sum over v. The cost is now $O(n^{-d/2}(B'_b)^d)$. Each extra
  stopping site costs $O_J(n^{-\alpha})$ in norm by the same
  proof. Sum these costs in norm over b by (10), for a total
  $O_J(n^{-\alpha})$ independent of K.

These three estimates prove (11) at n once n is sufficiently
large and K is then chosen sufficiently large. Increase K to
cover the bounded initial range as well. The gap in (6) is
uniform, so this proves (1).

## 5. Where the norm can concentrate

First prove the claim (2)–(3) at odd residues. Take the
limsup, as n tends to infinity, of the supremum over $p,d,k$
of the normalized **norm** outside a fixed finite list of pairs.
Let T be the infimum of this quantity over finite lists. It is
finite by (1). We will prove $T\le(\sup_{d\in D}\kappa^{1/d})T$.

In the last case of §4 take $g=1_{\{k\}}$. We may first keep
only finitely many b by (10). For these b, the contributions
with unbounded s tend uniformly to zero as the cutoff on s is
increased. This follows from the same bound with (10)
restricted to large s and the first estimate in (1), which
is summable. Thus s, j and u are bounded on the retained
paths. A nonzero summand has $0\le k-(r-u)\le s+j$. At a
frequency coming from such a path we have $v=3^r m$ centered
and $|m|<2^s$. Hence
$$
           v=3^k(3^{r-k}m)
$$
is covered by a finite list with $\xi=0$. The same applies
at bounded extra stopping sites. The second case of §4 already
costs $o(1)$ after normalization. In the first case take only
bounded h, using the uniform tail of v from (6) for the rest.

It remains to treat these bounded h. For any $\delta>0$ use a
list on the input side with limsup below $T+\delta$. A prefix
of length t and grade q takes the index k to $k-q$ and the
frequency to $v'=3^{-q}v\bmod 2^{n-t}$. If $v'$ satisfies (3)
there, then for some $0\le i<2^t$ the original v satisfies
(3) with the pair
$$
                  ((3^q\xi+i)/2^t,\ a).
$$
This uses any fixed representative of $\xi$. The list of all
such pairs for the bounded total lengths and grades is finite.
Outside it we may therefore use the restricted version of
(5) and (8), with the input restricted outside the original
list at the boundary transfer. Only bounded shifts of n occur,
so the cost at these h in limsup is at most
$(\sup_{d\in D}\kappa^{1/d})(T+\delta)$. Taking the union with
the finite list from the long last stretch, and sending all
errors to zero, proves the desired inequality. Thus $T=0$.

For all residues use the following argument, as in Grades §5.
If the exact level is $s\le n-J$, the terminal mark is beyond
the first s bits. The grade weights on these s bits in absolute
value may be bounded by $g(i)=\Pr(\operatorname{Bin}(n-s,p)=k-i)$.
For $s\le n/2$ use $\max g\ll n^{-1/2}$ and the summable first
bound of (1), with a unit term for $s=0$. These orders are
tight with $a=0$. For $n/2<s\le n-J$ the second estimate
gives a normalized d-th power cost
$O((1+n-s)^{-(d-1)/2})$. Thus only bounded $n-s$ remain
at this end. For each such difference, condition on every
string of these last $n-s$ bits. Its count l is bounded and
the remaining mark uses at most J final bits of the length-s
tape. Use the primitive assertion at grade $k-l$ and multiply
the frequency back by $2^{n-s}$. This replaces a by
$2^{n-s}3^{-l}a$, still a finite list. This proof also covers
$s>n-J$. It proves (2)–(3), as well as the total all-orders
bound in Grades (2) by the same estimates.

In (1)–(3) the power d is fixed within each sum. All estimates
are uniform on the compact intervals chosen above. In
particular we may use the ordinary even power six when
estimating real shifts.
