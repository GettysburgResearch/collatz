# Global rank on every long simple odd path

**PROPOSED written theorem.** Take distinct positive odd
integers $x_0,\ldots,x_{N-1}$ with
$2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$.
Write $H_i=\log_2 x_i$ and assume $H_0\le C N$,
with C fixed. Let $0<\delta<1$ and E be **any** set of
at least $\delta N$ edges $i\in[0,N-2]$. Use binary logs,
and put
$$
       U=\log N,\qquad
       R=U^{3/2}\sqrt{\log U},\qquad
       R'=R\frac{\log\log U}{\log U}.
$$
We consider N sufficiently large. Uniformly in these choices:

1. For **every** prime p, the valuation vectors of the
   $x_i$ and $x_{i+1}$ at edges in E have rank
   $\gg_{C,\delta} R$ over $\mathbb F_p$. The same applies
   over the rationals. In particular the square classes
   alone require this many generators.
2. There are $\gg_{C,\delta} R'$ distinct edges in E and
   integer exponents $b_i,c_i$ at those edges so that
   the valuation vectors of
   $$
                         x_i^{b_i}x_{i+1}^{c_i}                    \tag{1}
   $$
   generate a free direct summand of the prime valuation
   lattice **of rank the number chosen**. Equivalently
   the same chosen vectors are independent over every
   prime field. This part uses the second bound of
   [POWERS (1)](../divisors/POWERS.md), hence the classical
   Baker–Wüstholz theorem. Part 1 is elementary.

One may delete up to a sufficiently small constant times
R prime coordinates beforehand in part 1, or times $R'$
in part 2. In the latter case we mean that the direct
summand conclusion holds after deletion. Part 2 concerns
products on edges. We do not select single states there.

This applies to prefixes on every fixed escaping trajectory,
and to one lap of every cycle of least odd period N regardless
of its spread. Indeed on a cycle $A=\sum_{i<N}a_i\le2N$
by multiplying the recurrences. The denominator
$2^A-3^N$ is a positive integer, and the numerator
$\sum_{i<N}3^{N-1-i}2^{a_0+\cdots+a_{i-1}}$ has log less
than $4N$. This proves the starting bound with $C=4$
at any phase. One may drop the final wraparound edge at
a cost of one edge. The conclusions require prime diversity
on any hypothetical failure but do not exclude a failure.

The elementary inputs are [CLASSES](../divisors/CLASSES.md)
and a projection argument related to
[SATURATION](../divisors/SATURATION.md). We give the needed
uniform estimates below. In particular there is **no**
upper-height test on the dates, and no lower bound on
the initial state relative to N.

## 1. The information cost on a chosen set of primes

Use $v(x)=(v_\ell(x))_\ell$, over the primes. For any
chosen set S of r primes, $1\le r\le U^2$, the integer
vector $v(x_i)|_S$ can be encoded losslessly with mean
length over the dates
$$
                         \ll_C B_r,\qquad B_r=\frac{r^{2/3}}{(\log(2r))^{1/3}}                  \tag{2}
$$
bits. The set S is known to both sides and can be chosen
after seeing the trajectory.

For a subpool of b primes all at least $2^w$, $w\ge1$,
count the incidences $v_\ell(x_i)\ge k$, $k\ge1$.
Partition the dates into consecutive groups of h dates
and a possible shorter last group. First occurrences
within groups cost at most $b(1+N/h)$. Every further
one can be charged to a pair $i<j$ in the same group
with $\ell^k\mid\gcd(x_i,x_j)$. Write
$A_{i,j}=\sum_{i\le t<j}a_t$. Then
$$
      2^{A_{i,j}} x_j=3^{j-i}x_i+
                 \sum_{t=i}^{j-1}3^{j-1-t}2^{A_{i,t}} .
$$
The final sum is positive with log $O(A_{i,j})$, so
at most $O(A_{i,j}/(kw))$ primes can be charged to the
pair. A group's total clock bounds each such $A_{i,j}$
there. Since $a_i\le 2+H_i-H_{i+1}$, the sum of these
group clocks is $\le2N+H_0$. Thus the total incidence
count divided by N is at most
$$
   b/N+b/h+O_C(h^2/(kw))\ll_C b/N+b^{2/3}(kw)^{-1/3},              \tag{3}
$$
taking $h=\lceil(bkw)^{1/3}\rceil$ when $b>0$.

Use (3) separately below $\sqrt r$ and above or at it,
with $w=1$ and $w=\max(1,\tfrac12\log r)$ respectively.
The sum of the two bounds is
$O_C(r/N+r^{2/3}(k\log(2r))^{-1/3})$.

### Encoding the exponents

Once the support is known, use a prefix code of length
$O(1+\log v_\ell)$ for each positive exponent, for instance
binary length in unary followed by binary digits. This
cost sums (3) at powers of two. There are only
$O_C(\log N)$ powers to test since $H_i\le H_0+i$.
Thus the average cost is $O_C(B_r)$ by geometric summation.

### Encoding the support by the next occurrence

Writing the prime indices individually would lose a
logarithm. Instead group the supported primes by the
distance to their next occurrence on the path. Put
$$
     h_0=\lceil(r\log(2r))^{1/3}\rceil,\qquad h_j=2^j h_0,
$$
and end at the first J with $h_J\ge B_r$.
Then $h_J=O(B_r)$. Encode in unary the next $h_J$
values of a starting at the current date, padding by
zeros past the final edge. Their mean cost is $O_C(B_r)$
since each actual clock entry is used at most $h_J$
times. The receiver can now compute all the intercepts
to those future dates.

For $h=h_j$ list the primes in S dividing at least
one of the next h available intercepts from the current
date. Their number $m_i(h)$ has mean
$$
                      \overline m(h)\ll_C h^2/\log(2h).           \tag{3a}
$$
Indeed the product of the intercepts has log at most
a constant times h times the total of the next h
available clock entries. The mean log is $O_C(h^2)$.
At most h primes are below h and each larger one costs
at least $\log h$ bits for $h\ge2$. The same estimate
at $h=1$ is immediate.

The supported primes with a next occurrence within
$h_0$ dates can be specified by one bit per member
of the first list. Their average cost is $O_C(B_r)$
by (3a). For $1\le j\le J$ the group with next
occurrence at distance in $(h_{j-1},h_j]$ is a subset
of the list at $h_j$. Its size $e_i$ has mean at most
$r/h_{j-1}\ll B_r 2^{-j}$, since the gaps between
consecutive occurrences of each prime sum to at most N.
Give its size and the index of that subset in the list
of all subsets of that size. The mean index cost is
at most
$$
   1+\overline e\log\left(\frac{\mathrm e\,\overline m(h_j)}
                                       {\overline e}\right)
                  \ll_C 1+B_r(1+j)2^{-j}.                        \tag{3b}
$$
The first bound follows from the binomial coefficient
bound and concavity, or Jensen with weights proportional
to $e_i$, treating zero entries by continuity. For the
second use $\overline m(h_j)\ll_C B_r 4^j$ and maximize
the first bound over the allowed $\overline e$.
Sum (3b) over j.

For all other supported primes including the last
occurrence of each, give the actual indices within S.
There are at most $r/N+r/h_J$ of these on average,
so this costs $O(B_r)$ on average as well, using
$(r/B_r)\log(2r)\ll B_r$. All group sizes together
cost $O(\log^2(2r))=O(B_r)$ bits in fixed length.
This proves (2). The bounds are for integer valuations
before taking **any** residue.

## 2. Two consecutive power classes

For any fixed prime p and any fixed pair of classes
$D,E'$ modulo positive rational pth powers, at most
$O_C(\sqrt N)$ edges with **one fixed** $a_i=a$ have
$x_i$ in class D and $x_{i+1}$ in class $E'$.
Take their unique positive integer representatives with
exponents in $[0,p-1]$. At a hit
$$
            x_i=D y^p,\quad x_{i+1}=E'z^p,\qquad
                          3D y^p+1=2^a E'z^p.                    \tag{4}
$$
Order the hits by y. They have distinct y and their
ratios $y/z$ strictly increase. For the next pair
$y',z'$ put $\alpha=(2^a E'/(3D))^{1/p}$. Then
$$
 \frac1{zz'}\le y'/z'-y/z
         <\alpha-y/z\le\frac1{3pD y^{p-1}z}.
$$
Also $z\le (4D)^{1/p}y$. It follows that
$y'/y>z'/z\ge 3y^{p-2}$.
Thus there are $O_C(\sqrt N)$ hits with
$H_i\le\sqrt N$.

For the rest, first take $p\le N$. On dates with
$H_i>\sqrt N$ apply [CLASSES (1)](../divisors/CLASSES.md)
to any five hits in a division clock window of length
$\lfloor\sqrt N/320\rfloor$ starting at the first hit.
Their ranks outside two and three are at most one
since the first class is fixed, contradicting the rank
lower bound two. The log p condition there holds for
large N. Start successive windows at the first unused
hit. The clock bound gives $O_C(\sqrt N)$ windows.
If $p>N$ and high hits are possible, each y is bounded
by $2^{C+1}$ since $H_i\le(C+1)N$. This proves the
uniform claim. For $p\ge3$ the growth above also gives
$O_C(\log N)$ hits without the window argument.

## 3. Fixed-prime rank

Throughout take $\eta=1/200$, $M=\lfloor N^{1/10}\rfloor$.
Discard edges with $a_i>M$ at a cost $O_C(N/M)$.
If all endpoint vectors in E belong modulo p to a
subspace of rank r, choose r pivot prime coordinates
so that projection is injective on that subspace. If
$r=0$ use the empty projection. For $r\le c R$,
(2) and Markov give, on all but $\delta N/4$ edges,
codes of length $\le\eta U$ at **both ends**, on taking
$c=c(C,\delta)$ sufficiently small. Indeed
$B_r=O(c^{2/3}U)$ in that range.
There are at most $O(N^{2\eta})$ pairs of codes.
Each determines both full classes modulo p by projection.
By §2 there are at most $O_C(MN^{2\eta}\sqrt N)=o(N)$
remaining edges in E. This contradicts the size of E
and proves part 1. The rational rank is at least any
rank after reduction. Deleting prime rows can lower
the rank by at most the number deleted. The integer Smith
form then gives this many unit factors as well, since
each prime dividing a given factor divides all subsequent
ones. This gives simultaneous independence of
$\gg_{C,\delta} R$ products if arbitrary supports within
the endpoints of E are allowed.

## 4. Prime fields allowed to vary across edges

For part 2 retain a subfamily of at least $\delta N/2$
edges in E, either all low with $H_i\le U^{10}$ or all
high with $H_i>U^{10}$. Use the same choice throughout.
Let G be the group generated by both endpoints of at most
$c R'$ previously chosen edges in this subfamily and the
at most $c R'$ deleted primes. We claim there is a further
edge i in the subfamily such that
$$
     \text{for each prime p, at least one of }x_i,x_{i+1}
                    \text{ lies outside }G\mathbb Q_+^{\,p}.      \tag{5}
$$
Here $c=c(C,\delta)$ is small. It suffices to bound the
number of edges where both endpoints are covered at the
**same** prime p, which can vary with the edge.

Take the integer valuation matrix of the generators and
a nonzero minor D of order r, the rational rank. Use
$D=1$ at rank zero. Denote its rows and columns by I,J.
We have $r\le3cR'$,
$\log|D|=O_C(r U)$ by Hadamard, and
$\log|D|=O(r\log U)$ in the low case because then
$H_{i+1}\le H_i+1$. Call primes dividing D exceptional.

**Exceptional primes in the low case.** For each such p
let $k_p$ be the deficiency from r of the minor's rank
modulo p. Then $\sum k_p\log p\le\log|D|$, since a
deficiency $k_p$ implies $p^{k_p}\mid D$ by the integer
Smith form. We can enlarge I by at most $k_p$ rows
to obtain a projection injective on the full generator
span modulo p. Adjoin these extra rows for all exceptional
primes together. Their total number is
$O(r\log U/\log\log U)$, by taking $k_p\le r$ for the
primes below $\sqrt{\log U}$ and using the weighted
sum above the cutoff. Thus the final set of rows has
size $O(c R)$. It suffices for every prime.

**Exceptional primes in the high case.** We can discard
all their double hits directly. For each such p a window
starting at a high hit with division clock length
$L=\lfloor U^{10}/(64(r+4))\rfloor$ contains at most
$r+3$ high hits for this p. Indeed $r+4$ first endpoints
in the generator span modulo p would contradict CLASSES (1),
since $\log p\le\log|D|=O_C(rU)\le U^{10}/(4(r+4))$
for large N. The clock sum gives a total of
$O_C((r+3)(1+N/L))$ hits per exceptional prime. There
are $O_C(rU)$ of them, hence the discarded total is $o(N)$.
Use only I for the remaining primes in this case.

In either case (2) applied to the chosen common projection
leaves at most $O(N^{2\eta})$ code pairs, on discarding
at most $\delta N/8$ edges for long codes. As before
discard $a_i>M$. At each of the primes $p\le M$ or any
remaining exceptional prime a pair of integer projections
determines the two full classes on hits. By §2 the total
over these primes is
$$
                O_C((M+rU)M N^{2\eta}\sqrt N)=o(N).              \tag{6}
$$

For all other primes use the same rational reconstruction
as [SATURATION §2](../divisors/SATURATION.md). For each
of the two fixed integer projections let y be its
restriction to I. With B the generator matrix put
$$
                  w=B_{\cdot,J}B_{I,J}^{-1}y .
$$
Use the zero vector if $r=0$. The entries of $Dw$
are integers of bit size $O_C((r+1)U)$ by the
determinant formula. At any hit with $p\nmid D$, the
full valuation vector equals w modulo p. All vectors
can be taken on the finite union of prime coordinates
of generators and states.

If either w has a coordinate outside the **integer set**
$\{0,\ldots,M\}$, fix one such coordinate $\ell$ for the
code pair. Dates where $v_\ell$ of that endpoint exceeds
M cost $O_C(1+N/M)$ per pair. In fact consecutive such
dates have clock gap $\gg M$ by the intercept estimate
in §1. Otherwise the prime must divide one of the
nonzero integers $D(w_\ell-t)$, $0\le t\le M$. This
gives $O_C(M(r+1)U)$ possible primes per pair. With §2
their total cost, including the earlier large-coordinate
discard, is
$$
         O_C\big(N^{2\eta}
           (1+N/M+M^2(r+1)U\sqrt N)\big)=o(N).
$$

Finally suppose both w vectors have all entries in that
integer set. For $p>M$, the first endpoint must be
$x_i=D_0 z^p$ for the single integer $D_0$ represented
by its w. This uses nonnegativity of the actual valuations.
There is at most one occurrence with $z=1$. The others
have $H_i>M$. The second estimate of
[POWERS (1)](../divisors/POWERS.md) for $f(X)=X$
gives $O_C(N/\sqrt M)$ of these, even allowing p
to vary. Summed over code pairs this is still $o(N)$.
This proves (5).

## 5. Choosing one product per edge

Repeat (5) greedily until $\lfloor cR'\rfloor$ edges
are selected. A previously selected edge can never meet
(5) again. Work in the integer prime lattice with the
prescribed deleted coordinates removed. Before each edge
take the saturation of the subgroup spanned by **both**
endpoints of all earlier edges, meaning the intersection
of their rational span with the lattice. We need a product
on the new edge primitive modulo this saturation.

To ensure that (5) works for this last requirement, use
the following refinement of §4 at exceptional primes.
Projection on I is injective modulo every p on the
saturated span whenever it is so on a rank-r minor of
a basis of that span. At $p\nmid D$ this already holds,
as the original r independent columns still have rank r.
For $p\mid D$ in the low case, I sees rank at least
$r-k_p$ even on the saturated span. Adjoin at most
$k_p$ further pivot rows for **that span** instead.
In the high case the exceptional-prime window bound
only used rank at most r. The saturated span has rank r
modulo p by Smith form. Thus §4 holds with the span
saturated at every prime, with identical bounds.
Including the deleted prime generators before saturating
is equivalent to saturating after deletion in the
quotient by those prime axes.

The quotient lattice by this saturation is free abelian.
The two new endpoint vectors project to columns in it
which never both vanish modulo any p. The gcd of all
their entries is therefore one. By the two-column
Smith form, some integer combination is a primitive
vector in this quotient. Choose that combination for (1).
Modulo each prime the resulting vector lies outside
the span of all earlier endpoint vectors. Hence the
chosen combinations are independent simultaneously
over every prime field. Their integer Smith factors
are all one, proving part 2.

## 6. Subsets of dates, and products at two dates

Two variants of the elementary rank bound will be useful.
For each fixed K and $\delta>0$ we have the following.

* The **single** states from any $\delta N$ or more dates
  have rank $\gg_{C,\delta}R$ modulo every prime.
* For at least $\delta N$ pairs $i<j<N$ with **distinct**
  first endpoints and $j-i\le K$, the products $x_i x_j$
  have rank $\gg_{C,\delta,K}R$ modulo squares.

Both conclusions permit deletion of a sufficiently small
constant times R prime coordinates. We give the details,
as separation between the two endpoints matters.

For the first variant take consecutive dates i and j in
the selected subset. For the second take the given pairs.
Both endpoint lists have multiplicities $\le K$ in the
second variant and at most one in the first. The total
of $A_{i,j}$ is $O_{C,K}(N)$, using disjointness of the
interval interiors in the first variant and multiplicity
at most K in the second. Hence $\gg_{C,\delta,K} N$
pairs have a common triple $h=j-i,A=A_{i,j},c$ where
$$
                   2^A x_j=3^h x_i+c
$$
and $h,A,c$ are bounded positive integers. This uses the
clock tail bound and then the pigeonhole principle.
In the first variant no dependence on K is needed.

For the first variant, at fixed paired classes and p the
equation in (4) becomes
$3^h D y^p+c=2^A E'z^p$. With
$\alpha=(2^A E'/(3^h D))^{1/p}$ the hits have
$$
           0<\alpha-y/z\le c/(p3^h D y^{p-1}z)\ll_c z^{-2},
$$
using $z\ll_c D^{1/p} y$. Ratios strictly increase with y.
In a dyadic interval $Z\le z<2Z$ these distinct rationals
are separated by at least $1/(4Z^2)$, so there are $O_c(1)$
of them. Thus hits with $H_i\le\sqrt N$ cost $O_{C,\delta}(\sqrt N)$
by $H_j\le H_i+h$. The rest obey the same bound by the
first-endpoint window argument of §2. Now use §3 with
these pairs and this bound, encoding both projections.

For the second variant suppose $x_i x_j=D y^2$ with D
squarefree. Then
$$
       (2\cdot3^h x_i+c)^2-4\cdot 3^h 2^A D y^2=c^2.
$$
Again the distinct ratios $(2\cdot3^h x_i+c)/y$
in a dyadic interval for y lie within $O_c(1/y^2)$
of the same real number, and give $O_c(1)$ hits there.
This handles $H_i\le\sqrt N$. In a window of clock length
$\lfloor\sqrt N/1280\rfloor$ from a higher hit there
can be at most four such higher first endpoints. Otherwise
include the five second endpoints as well. The total clock
span is at most $\sqrt N/640$ for large N and there are
at most ten distinct dates. By CLASSES (1) the valuation
map on those dates modulo two has kernel dimension at
most three, even deleting two and three. The five formal
pair sums are independent since their first positions
are distinct and each second position is later. Their
images thus have rank at least two, contrary to the fixed
class. This proves the $O_{C,\delta,K}(\sqrt N)$ multiplicity
bound. In §3 choose the pivots for the product subspace
and encode the two endpoint projections separately.
They determine the projected product and hence its full
class. The same contradiction proves the second variant.
