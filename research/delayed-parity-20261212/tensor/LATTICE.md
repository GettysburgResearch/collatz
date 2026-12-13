# The Gaussian cut formula for lattice points in boxes

**PROPOSED, conditional on results of
[OpenAI, Arithmetic tensor geometry](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex).**
We propose a bounded-error extension of its
[exact subgroup theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L7003-L7040).
This covers a restriction relevant to ordinary Collatz
parity. Each block intercept ranges over an interval of
integers inside a larger group, possibly of exponentially
greater size. Passing to the full group can overestimate
the required tensor value by a term linear in the number
of bits.

## 1. Formula

Fix positions $x_j\in\mathbb R^d,\ j\in J=\{1,\ldots,m\}$,
where $d\ge1$. As in the preprint let H be an ordinary
complex spectral system on the whole flat. Group registers
at equal positions. For a set function f vanishing at
$\varnothing$, write
$$
 W_x(f)=\frac{\sqrt{2\pi}}2\mathbb E_g
 \int_{\mathbb R}[f(I_t)+f(J\setminus I_t)-f(J)]\,dt,\qquad
 I_t=\{j:\langle x_j,g\rangle>t\},\quad g\sim N(0,I_d).
$$
Let $\Delta(V)=\sqrt{2\pi}\mathbb E_g\max_{v\in V}\langle v,g\rangle$.
All logs are binary.

Take **any** additive subgroup $\Lambda\le\mathbb Z^m$,
possibly of lower rank, and set
$$
 C=\Lambda\cap\prod_j[-B_j,B_j],\quad
 T_C=\sum_{u\in C}\bigotimes_j e_{u_j},\quad
 f(I)=\log|\pi_I C|,
$$
with nonnegative integer bounds $B_j$. Let $h(I)$ be the
entropy of the I projection of a uniform member of C.

**Proposed theorem.** For every H as above, uniformly in
the system,
$$
   H(T_C;x)=W_x(f)+O_x(1)
           =W_x(h)+O_x(1).                                       \tag{1}
$$
Here and below constants may depend on the fixed
placement, including m, but are **independent** of the
subgroup and bounds. Moreover for any fixed nonzero tensor Y
with coefficients in $\mathbb C$, if $h_Y$ denotes the
entropy function of the **uniform distribution on its
support**, then
$$
                     H(Y;x)\ge W_x(h_Y).                         \tag{2}
$$
The quantitative bound in (1) uses a partition in §4
that accounts for every lattice point including those
on a face of the box.

The inputs from the pinned preprint are local monotonicity,
additivity on tensor products, joint convexity in positions,
translation invariance, transport by wires, the normalized
mean width formula for a common index, and the
[readable-label inequality](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L734-L798).
We use these rules without independently verifying that
paper. In particular a label with q possible values
locally readable at every point of P can be copied to
additional points Q with increase at most
$$
              [\Delta(P\cup Q)-\Delta(P)]\log q.
$$
An index with M choices shared on the whole placement
allows any sum of M local images of one tensor at an
extra cost of at most $\Delta(\{x_j\})\log M$. If the
summands instead have different origins, the spectral
sum rule bounds the value by the maximum of their
values plus this extra cost.

## 2. Gathering support words

For a finite nonempty set V write $Y^V(x)$ for the tensor
with symbol j copied at every $x_j+v,\ v\in V$, the
coefficient included only once. By the preprint's
[convexity argument](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L7060-L7099),
$$
 H(Y^V(x))\le H(Y;x)+\Delta(V)\log|\operatorname{supp}Y|.        \tag{3}
$$
Indeed at placement with all offsets zero the copies
are local. At placement with all $x_j=0$ the tensor is
obtained locally from a shared index listing the support,
with the coefficient supplied at one point. Use joint
convexity with weights $1-1/q$ on the first placement
dilated by $q/(q-1)$ and $1/q$ on the second placement
dilated by q. Let q increase to infinity.

We recall the chamber construction from the preprint's
[projection-order argument](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L7224-L7363).
Order the coordinates by decreasing $u_j=\langle x_j,g\rangle$,
breaking permanent ties by index order. Write
$$
 a_j(g)=f(\text{through } j)-f(\text{before }j)
$$
in that order. Summation by parts in the order and pairing
g with $-g$ give
$$
                W_x(f)=\sqrt{2\pi}\mathbb E_g\sum_j a_j(g)u_j.    \tag{4}
$$
Indeed the sum on the right before averaging is
$f(J)\min_j u_j+\int_{\min u}^{\max u} f(I_t)\,dt$.

Take the hyperplanes where two distinct positions tie and
also the coordinate hyperplanes. Sum symmetric segments
normal to them, one segment of positive length per
hyperplane, obtaining a zonotope with vertex set V.
Each chamber exposes a different vertex v, by taking the
maximizing endpoint in every segment. Scale the segments
so $h_V(g)=\max_{v\in V}\langle v,g\rangle>\max_j|u_j|$
for all $g\ne0$. The normalized width increase in copying
from $p+tV$ to $(t+1)v+Q$ is
$$
 D_{v,t}(p,Q)=\Delta((p+tV)\cup((t+1)v+Q))-\Delta(p+tV).
$$
As $t\to\infty$ it tends to
$$
 \sqrt{2\pi}\mathbb E_g\,
 \mathbf1_{\{g\text{ exposes }v\}}\,[h_V(g)-\langle p,g\rangle+h_Q(g)]_+ .
                                                                    \tag{5}
$$
The integrand before the limit inside the positive part
has the additional term $t(\langle v,g\rangle-h_V(g))$.
It tends to minus infinity off the chamber, and its positive
part is dominated by a constant times $\|g\|$.

**Proof of (2).** Apply (3) with offsets $tV$ to M tensor
powers of Y. Use f equal to $h_Y$ in this paragraph.
For each order and coordinate j take a function of the
M symbols at j with output length at most
$\lceil M(a_j(g)+\epsilon)\rceil$ bits. There exist such
functions so that $1-o(1)$ of the support words are
uniquely determined by the outputs in **every** order,
even against words outside that fraction.

To see this, choose functions independently with uniform
random values. For a random support word, the actual next
string given the preceding strings has conditional
probability at least $2^{-M(a_j(g)+\epsilon/2)}$ with
probability $1-o(1)$, by the law of large numbers for
the negative log conditional probabilities. Among all
strings meeting this threshold given those preceding
strings the chance of a collision with the actual one
is at most $2^{-M\epsilon/2}$. Thus a decoder that uses
only the outputs and successively decodes within these
candidate lists fails on a fraction tending to zero,
averaged over the functions. For fixed functions make
the decoder deterministic, allowing rejection. Each
successful word whose outputs are also attained by a
different word can be charged to **one failure** on
those outputs. Different such successes have disjoint
output tuples. Hence the average fraction lacking
uniqueness also tends to zero. Sum over the finitely
many orders to choose good functions.

Send the output at each j for v's order from $x_j+tV$
to $(t+1)v$, costing at most $D_{v,t}(x_j,\{0\})$
per bit. At every outer vertex decode if the word is
among the uniquely determined ones for all orders, and
otherwise reject. Every retained word is distinguishable
from all omitted words at each vertex. Cancel its
coefficient by a local scalar at one outer vertex and
erase the old registers. This gives a diagonal on
$(t+1)V$ of size $(1-o(1))|\operatorname{supp}Y|^M$.
Its value, together with (3) and additivity, gives on
division by M and taking $M\to\infty$ and $\epsilon\to0$
$$
 \Delta(V) f(J)
     \le H(Y;x)+\sum_{v,j}a_j^v D_{v,t}(x_j,\{0\}),
$$
where $a_j^v$ is the increment for v's order.
By (5) and $\sum_j a_j^v=f(J)$ the sum tends to
$\Delta(V) f(J)-W_x(f)$. This proves (2).

## 3. A small fundamental domain

Write $B=\prod_j[-B_j,B_j]$. For an integer $P\ge2m$
choose a maximal independent list of vectors
$b_1,\ldots,b_r$ in $\Lambda\cap (B/P)$. Among such lists
of largest size choose one maximizing r-dimensional volume.
The span E is independent of this choice. Put
$$
            K=\sum_s \mathbb Z b_s,\qquad
            \Gamma=E\cap\Lambda,\qquad U=(m/P)B.
$$
The group $\Gamma/K$ is finite, with a representative of
every coset in U by rounding coefficients in the basis.
This includes $r=0$ with the trivial group.

Use a translation invariant lexicographic order on K. For
each $z\in\Gamma$, among all $k\in K$ with $z-k\in U$
choose the least. This choice commutes with translation by
K. The set D of remainders is a transversal for $\Gamma/K$,
given explicitly by
$$
 D=\Gamma\cap U\ \setminus\
       \bigcup_{k\in K\cap 2U,\ k<0}(k+U).
                                                                    \tag{6}
$$
In fact $\Gamma\cap U=\Lambda\cap U$ need not hold, so
membership in the appropriate affine span will be
handled separately.

Here are counting and communication facts about this
construction. Constants in $O_m$ and exponents of P below
can depend only on m.

* The number of elements of K in $B/P$ is at most $3^r$.
  Indeed a coefficient in the chosen basis has absolute
  value at most one by replacing the corresponding basis
  vector and using maximal volume. Partitioning a constant
  multiple of B into $O_m(P^m)$ axis boxes of difference
  contained in $B/P$ gives $P^{O_m(1)}$ elements of K
  there. In particular $|K\cap 2U|=O_m(1)$, using only a
  constant number of such boxes.
* Partition C into those same small axis boxes. Any two
  elements in one box differ by an element of $\Gamma$.
  Thus at most $P^{O_m(1)}$ cosets of $\Gamma$ meet C.
  For each such coset choose a representative $z_0$ in C.
  The disjoint cells $\ell+D$ for $\ell\in z_0+K$ cover
  $z_0+\Gamma$. At most $P^{O_m(1)}$ cells meet C in all,
  since their centers are in $B+U$. The cell containing
  $z\in C$ is computable from $O_m(\log P)$ bits exchanged
  among the coordinates. First compute $z_0+\Gamma$ by
  the small box address. Then use the list of candidate
  centers in this coset and the tests $z\in\ell+U$ to
  choose the least possible center. For all these tests
  taken together, each coordinate only needs to say where
  it lies among $P^{O_m(1)}$ thresholds, distinguishing
  equality. This costs $O_m(\log P)$ bits.
* For each center, $C\cap(\ell+D)$ is obtained from
  D by translation and axis restrictions. The spectral
  sum bound therefore gives
  $$
               H(T_C;x)\le H(T_D;x)+O_x(\log P).                  \tag{7}
  $$
  The function D in this inequality is the same for
  every center at this scale.

When a computation at $x_1,\ldots,x_m$ uses $O_m(\log P)$
bits of this kind, we may supply these bits by shared
indices on $\{0,x_1,\ldots,x_m\}$ at cost $O_x(\log P)$.
Guess the transcript, check each reading at its origin,
and perform local maps using it. On each basis word the
transcript is unique, so erasing it causes no coefficient
factor. The identical cost holds in any translate, even
very far away.

### Copying D along segments

Suppose V is a fixed number of offsets of arbitrary size,
and v is any vector. For simplicity write $V'=V+\{0,v\}$.
We claim
$$
 H(T_D^{V'}(x))\ \ge\
 H(T_D^V(x))+\|v\|\log|D|-O_x(|V|\log P).                         \tag{8}
$$
The constant is independent of the offsets and v. As
usual repeated copies at the same location can be erased
or restored locally. The argument modifies the preprint's
[segment extrusion](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L7090-L7161).

Chain L copies of the left tensor translated by $iv$,
$0\le i<L$, with independent words $z_i\in D$. At each
interior layer $0<i<L$ and each offset in V, replace the
pair $z_{i-1},z_i$ with the representative $d_i\in D$
of their difference in $\Gamma/K$. Indeed
$z_i-z_{i-1}\in\Gamma\cap 2U$. Use the same comparison
protocol with candidate shifts in $K\cap3U$ to select the
representative, then subtract the chosen shift locally.
This costs $O_x(|V|\log P)$ per layer. Crucially this bound
uses a separate transcript on **each translate** of the
fixed placement x.

Gather both end words at $0,Lv$ using wire cost independent
of L, erasing extra end copies. The map from the original
words to $z_0,d_1,\ldots,d_{L-1}$ is bijective. The final
word is their group sum. Fourier transform the two end
registers in opposite bases over the finite abelian group,
giving a common character label $\chi$ of size $|D|$ and
a coefficient $\prod_i\chi(d_i)$. To see the identity,
map the right basis element z to its vector of character
values. Send the left basis through the inverse transpose
of that matrix. Orthogonality leaves equal character
indices at the ends and the stated factors.

Copy the character label to all interior points. The
convex hull is inside $[0,Lv]+\operatorname{conv}
(\{0\}\cup\{x_j+w:j\in J,\ w\in V\})$, so the width
increase is bounded independently of L. Remove each factor
locally. Indeed each character, pulled back to $\Gamma$,
is the restriction of a product of characters on the
integer coordinates. Choose an integer basis of this
free subgroup and a real linear form taking its basis
to the corresponding arguments divided by $2\pi$, then
exponentiate. Use just one offset per layer to remove the
factor, and erase the interior labels. We obtain a wire of
value $L\|v\|\log |D|$ and $L-1$ independent copies of
$T_D^V(x)$ up to translation. Divide by L and take
$L\to\infty$ to obtain (8).

For any fixed number of segments with endpoint-sum set V,
iterating (8) starting from a single offset gives
$$
 H(T_D^V(x))\ge
 H(T_D;x)+\Delta(V)\log|D|-O_x(\log P).                            \tag{9}
$$
The constant can also depend on the number of segments,
**independently of their lengths**. Width is additive on
Minkowski sums. Offsets inside the convex hull of others
can be erased and restored at zero increase in H, by the
readable-label rule applied to each coordinate. Thus (9)
holds for the vertex set alone.

## 4. Accounting for every point

We next prove for such a vertex set V
$$
 H(T_C^V(x))\ \ge\
 H(T_C;x)+\Delta(V)\log|C|-O_x(1),                               \tag{10}
$$
again uniformly in the segment lengths. Keeping only one
scale of cells from §3 and losing a small fraction of C
would incur an error proportional to the segment length.
Instead we use increasingly fine scales **only on the
remainder**, with summable average cost.

Take integers $P_1\ge2m,\ P_{k+1}=P_k^A$ with A a sufficiently
large constant depending only on m. Start with $R_0=C$.
At step k use §3 for $P=P_k$ on the original C. Take all
cells $\ell+D_k$ entirely contained in $R_{k-1}$ and remove
them to leave $R_k$. For all sufficiently large k the only
vector in $B/P_k$ is zero among lattice vectors, the cells
are singletons, and $R_k$ is empty.

We give a bound for the earlier remainders. On $\Lambda$,
membership in $R_{k-1}$ is determined by comparisons of
individual coordinates to at most $P_{k-1}^{O_m(1)}$
thresholds, with a fixed number when $k=1$. Indeed C has
such a description. Inside C, removing each earlier layer
of cells only requires the small box and center tests of
§3. Summing the bounds over earlier scales keeps the same
form with exponent independent of A for $A\ge2$.

For a coordinate j let $w_j=\max_{d\in D_k}|d_j|$.
Each remaining point of $R_k$ is within $2w_j$ of one
of the preceding thresholds on some coordinate j with
$w_j>0$. Its cell contains both that point and a point
outside $R_{k-1}$, and two members differ by at most
$2w_j$ on j. For each such threshold the number of
points of C in this slab is $O_m(|C|/P_k)$. In fact
take $d\in D_k$ attaining $w_j$ and translate the slab's
points by $5s d$ for $0\le s\le P_k/(5m)$ integral.
The translates are disjoint by their j coordinates,
and lie in $\Lambda\cap2B$. The latter set has at most
$O_m(|C|)$ points by partitioning $2B$ into a constant
number of boxes of difference contained in B and
subtracting a representative in each nonempty box.
Consequently for A large enough
$$
  |R_k|/|C|=O_m(P_k^{-1/2}),\qquad
  \sum_{k\ge1}\frac{|R_{k-1}|}{|C|}\log P_k=O_m(1).               \tag{11}
$$

Apply the following inequality from the
[readable-label corollary](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L745-L760)
at each step. If a label is readable on V and its nonzero
blocks have prescribed probabilities p, the tensor value
is at least $\Delta(V)\mathsf h(p)$ plus the p average
of the block values. Here use $T_{R_{k-1}}^V(x)$ and
append the label of the removed cell, or one common value
for the whole remaining $R_k$, at each offset in V.
The cost is $O_x(\log P_k)$ by §3 separately per offset,
absorbing the bounded number of offsets. Cell acceptance
and the fallback label are precomputed tables on centers.
This operation retains the original words. On each block
the appended label is constant, so its registers can be
erased and restored freely.

Use probabilities proportional to block cardinality,
and expand recursively only on $R_k$. By the entropy chain
rule the label terms total
$$
 \Delta(V)\left[\log |C|-\sum_{F} \frac{|F|}{|C|}\log|F|\right],
$$
where F ranges over all removed cells. The total cost
is $O_x(1)$ by (11). On a cell at step k the value
of the copied tensor is at least
$$
 H(T_C;x)+\Delta(V)\log|F|-O_x(\log P_k)
$$
by translation of basis labels, (9) and (7). Averaging
over cells and applying (11) proves (10).

## 5. Distributing the words

For any $I\subseteq J$, a fibre on fixed I values has
size at most
$$
                        O_m(1)|C|/|\pi_I C|.                       \tag{12}
$$
Subtract one member of the fibre, then add these differences
to one chosen lift for each element of $\pi_I C$.
This gives distinct points in $\Lambda\cap 3B$, whose size
is at most $O_m(|C|)$ as in §4. In particular
$0\le f(I)-h(I)\le O_m(1)$ by the maximum point probability
bound. For a coordinate j outside I, the number of possible
next symbols at j given any feasible prefix I satisfies
$$
                     \#\text{choices}\le
          O_m(1)|\pi_{I\cup\{j\}} C|/|\pi_I C|.                   \tag{13}
$$
Use the same construction keeping just one extension per
different next symbol, then project to $I\cup\{j\}$. In
each small box partitioning $3B$, the projection of its
lattice points lies in a translate of $\pi_{I\cup\{j\}} C$.

Use V from §2. Begin with one shared index on $tV$ listing
the full word in C. For v's order, record the digit at j
that enumerates its symbol given the previous symbols.
By (13) the digit takes at most $a_j^v+O_m(1)$ bits,
with f as in (1). Send it from $tV$ to
$(t+1)v+Q_{v,j}$ where $Q_{v,j}$ contains $x_j$ and
all later positions in v's order. Each recipient can
decode its symbol from the digits up to that point.
Erasing old registers therefore produces $T_C^{(t+1)V}(x)$.
By (10) and the copying cost we have
$$
 H(T_C;x)+(t+1)\Delta(V)f(J)
 \le t\Delta(V)f(J)+\sum_{v,j}a_j^v D_{v,t}(0,Q_{v,j})+O_x(1).
$$
The $D_{v,t}$ are uniformly bounded by (5) and its
dominating estimate. On v's chamber $h_{Q_{v,j}}(g)=u_j$,
so letting t increase and applying (5) and (4) proves
$H(T_C;x)\le W_x(f)+O_x(1)$. The other inequality follows
from (2) and (12). This proves (1).
