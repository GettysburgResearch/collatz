# A simultaneous-error bound from the entropy of an arbitrary support

**PROPOSED, conditional on results of
[OpenAI, Arithmetic tensor geometry](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex).**
We propose a way to remove the subgroup hypothesis of
[CODES](CODES.md). The same numerical bound uses ordinary
Shannon mutual information in the uniform support law.
In particular the target can be the ordinary parity test
itself. We do not claim an independent verification of the
external preprint. The precise inputs here are the flat,
probe and uniform-bound results listed in CODES §1, the
interpolation, copying and high precision inputs in
[FLUX](FLUX.md), and the spectral rules used there.

Two changes from the lattice argument for subgroup codes
are important. First, a bounded supply of auxiliary shared
indices per copy makes the entropy function exactly a
nonnegative combination of shared-index entropy functions.
They add the same amount to both sides of the proposed
comparison. Second, we count alternative assignments in
the lattice after matching a random family of permutations
to one given assignment. Exact directional decoding of
each individual tile is unnecessary.

## 1. Statement

Use base-two logs. Let S be a finite nonempty set in
$\mathbb R^d$, $d\ge1$. Group registers at the same point.
Let $Y\ne0$ be **any** array of entries $0,\pm1$, with a
fixed basis at each point. For a random word uniformly
distributed on $\operatorname{supp}Y$ let $h(J)$ be the
entropy of its coordinates in $J\subseteq S$. Define
$$
 w=\frac{\sqrt{2\pi}}2\mathbb E_{g\sim N(0,I_d)}
   \int_{\mathbb R}
   [h(J_{g,t})+h(S\setminus J_{g,t})-h(S)]\,dt,\qquad
 J_{g,t}=\{x\in S:\langle g,x\rangle>t\}.                           \tag{1}
$$
Thus w integrates the mutual information of two parts of
a support word. It is nonnegative. For an abelian subgroup
code the projections are uniform on their images, so w
equals the Gaussian cut value in CODES.

Write $\mathcal P$ for the supremum of the ordinary complex
whole-flat spectral values in dimension d. Let
$$
 Y=Z+L+G,\qquad Z\in D^{-b}\mathbb Z,\qquad G\in D^q\mathbb Z
$$
entrywise, with D an even integer at least two and $b\ge0$,
$q\ge1$ integers. Set
$$
 \epsilon=\|L\|_F/\|Y\|_F,\quad
 \alpha=\log(1+3\epsilon),\quad
 \beta=b/(b+q),\quad\theta=1-\alpha-\beta.
$$
One may instead take arbitrary complex Z,L and $G=0$ with
$\beta=0$. In that case the nonzero entries of Y may have
arbitrary unit phases. Write $K_X=\max(0,\mathcal P(X)-w)$
with $K_0=0$, $\Delta(S)=\sqrt{2\pi}\mathbb E\max_{x\in S}
\langle g,x\rangle$ and $\mathsf h$ for Shannon entropy.

**Proposed theorem.** Whenever $\theta>0$,
$$
 \boxed{\displaystyle
 \theta(w-\mathcal P(Z))
 \le \alpha K_L+\beta K_G+\Delta(S)\mathsf h(\theta,\alpha,\beta).} \tag{2}
$$
In particular $\mathcal P(Z)\ge w$ for every integral tensor
congruent to Y modulo two. For a sequence on fixed points
with $O(n)$ bits in total and $\epsilon+\beta=o(1)$, the
conclusion is $\mathcal P(Z)\ge w-o(n)$. Here $K_L,K_G=O(n)$
by gathering all registers at a single point.

## 2. Balancing the entropy by shared labels

For a nonempty subset U put
$f_U(J)=\mathbf1_{\{U\cap J\ne\varnothing\}}$. These functions
are a basis of the functions on subsets vanishing at the empty
set. Indeed $f_U(S)-f_U(S\setminus J)=\mathbf1_{\{U\subseteq J\}}$,
and both the complement-difference map and the resulting
subset inclusion matrix are invertible.
Expand $h=\sum_U c_U f_U$. The coefficients $c_U$ can have
either sign. The contribution of $f_U$ to (1) is $\Delta(U)$,
since the integrand is one exactly on cuts separating U.

Let B be a product of $s_U=\max(0,\lceil-c_U\rceil)$ binary
indices shared on U for each U, allowing singleton indices.
Their uniform support laws are independent, so $Y\otimes B$
has entropy function $\sum_U(c_U+s_U) f_U$ with nonnegative
coefficients. Its width (1) increases by the common spectral
value $w(B)=\sum_U s_U\Delta(U)$. Every approximating tensor
$X\otimes B$ has $\mathcal P(X\otimes B)=\mathcal P(X)+w(B)$
for $X\ne0$ by multiplicativity, with the original grouping.
This identity avoids any loss for supplying B.

Suppose (2) fails. Then Z is nonzero since each target entry
in its support is at distance at least one from the divisible
grid and $\epsilon<1$. Put $d_0=w-\mathcal P(Z)>0$. Choose
common probes P for $Z\otimes B,L\otimes B,G\otimes B$
and probes $P_0$ for the binary selector on S with a fixed
small tolerance $\eta>0$, as in CODES §4. Throughout the
proof adjoin
$$
      B'=B\otimes P\otimes P_0^{\otimes 2},\qquad Y_*=Y\otimes B'.
$$
List the distinct points after adjoining these probes as
$x_1,\ldots,x_r$. Give each point one joint alphabet of
size $D_i$, including every register there. Put
$d_i=\log D_i$. Write $\mathcal A=\operatorname{supp}Y_*$
and $h_*$ for the entropy function of its uniform law.
On this enlarged list of points
$$
 h_*=\sum_U a_U f_U,\qquad a_U\ge0,\qquad
 w_*=w+w(B')=\sum_U a_U\Delta(U).                                  \tag{3}
$$
All quantities through (3) are fixed before taking the
lattice limit. In particular the supply B can be chosen
separately for each finite Y.

For a direction g order the points by decreasing
$\langle x_i,g\rangle$, off the finitely many tie hyperplanes.
Define the increments
$$
       b_i(g)=h_*(\le i)-h_*(<i)
             =\sum_{U:\,i\text{ first in }U}a_U .
$$
Consequently $0\le b_i(g)\le d_i$, the sum of $b_i(g)$ on any
subset J is at most $h_*(J)$, and
$$
              \int\sum_i b_i(g)\langle x_i,g\rangle\,d\sigma(g)
                        =w_* ,                                    \tag{4}
$$
using the sphere measure of FLUX. These facts follow directly
from (3).

## 3. Local checks and boundary rates

Use the abstract lattice $\mathbb Z^r$ with $\pi(e_i)=x_i$.
For an integer R increasing to infinity take
$$
         m=\lceil R^{12(r+1)}\rceil,\qquad N=mR^{r-1}.
$$
At each of the $R^r$ sites $o\in[1,R]^r$ place a tile group
$Y_*^{\otimes m}$. Its port i at $\pi(o+e_i)$ has alphabet
size $D_i^m$. At each of the M reached sites $y=o+e_i$
place one check at $\pi(y)$, with one port of each type i.
Join its port i to the corresponding tile port if
$y-e_i\in[1,R]^r$. Leave all its other ports external.
Divide all positions by R. There are $R^r$ internal edges
and $M-R^r=O(R^{r-1})$ external ports **of each type**.

The check is a binary subgroup code Q. Use
$l_i=\lfloor m d_i\rfloor$ bits at i and embed this alphabet
in the alphabet of size $D_i^m$. For each U use
$k_U=\lfloor m a_U\rfloor$ independent parity equations
over the field of two elements, each equating the sum of a
fresh bit at each of the points of U to zero. There is room
since $\sum_{U\ni i} k_U\le l_i$. Leave all unused bits free.
Write
$$
 \begin{aligned}
    u &=\log|Q|=\sum_i l_i-\sum_U k_U
              =m\left(\sum_i d_i-\log|\mathcal A|\right)+O(1),\\
    v_i(g)&=l_i-\sum_{U:\,i\text{ first in }U}k_U
              =m(d_i-b_i(g))+O(1).
 \end{aligned}                                                     \tag{5}
$$
In **reverse** order the entropy increments in Q are
$v_i(g)$. A parity constraint first costs a bit when its
last position in that reverse order is reached. The
increments sum to u. For any J the number of completions
of fixed feasible symbols on J in Q is at most
$2^{\sum_{i\notin J}v_i(g)}$. Indeed its log is u less the
entropy of the J projection by uniformity of subgroup fibres,
and the entropy of that projection is at least the sum
of the increments there by submodularity.

For each external port i and each chamber, plan a local
message of $v_i(g)$ bits. The total rate is
$A=(M-R^r)u=O(N)$, independent of direction, and the flux is
$$
                         Nw_*+o(N).                               \tag{6}
$$
To see this, sum the projected positions times $v_i(g)$
over all check ports. Their integral is zero since each
check is colocated and $\sum_i v_i(g)=u$ is constant.
Subtract all internal ports. For each tile group this
contributes, modulo terms linear in g,
$-R^{-1}\sum_i v_i(g)\langle x_i,g\rangle$. Apply (5)
and (4), then sum over $R^r$ sites. The rounding loss is
$O(R^{r-1})=o(N)$.

## 4. Finding many uniquely decodable assignments

On every internal edge independently choose a uniform
permutation matching the tile symbols to check symbols.
Until signs are introduced only the supports matter.
A complete assignment gives a word in $\mathcal A^m$ at
each group and a word in Q at each check, compatible with
all the edge permutations. For their number X we have
$$
 \mathbb E X=|\mathcal A|^{mR^r}|Q|^M
                     \prod_i D_i^{-mR^r}=2^{A+O(R^r)}.             \tag{7}
$$
For any specified compatible assignment the external
symbols are the symbols at the unconnected check ports.

Choose the messages of §3 as independent uniform random
functions on each external alphabet, separately per chamber.
Also choose independent random color functions on each
internal edge and external port with
$$
                       L_0=\lceil m^{3/4}R^r\rceil
$$
bits per color. Evaluate colors on the check-side symbols.
The number of possible full color lists is $2^{o(N)}$
because $R^r L_0=o(N)$. The color functions, messages and
permutations are independent.

**Counting with one specified assignment.** Begin by choosing
all local tile and check words independently and uniformly
from their supports. Then choose each edge permutation
uniformly subject to matching the selected two symbols.
Call the selected assignment the planted assignment. Under
this law the expectation of an event about this assignment
equals the expected number of satisfying assignments having
the event in the original experiment divided by $\mathbb E X$.
Indeed each fixed list of local words has the same matching
probability $\prod_i D_i^{-mR^r}$, and the conditional
permutation law is exactly the one just specified.
All other random functions retain their original laws.

With probability $1-o(1)$ under planting, for every tile
group and every subset J of its ports the number of elements
of $\mathcal A^m$ agreeing with the chosen symbols on J is
at most
$$
                  2^{m(h_*(\mathrm{all})-h_*(J))+m^{2/3}} .       \tag{8}
$$
The log completion count is a sum of m independent bounded
variables with mean $h_*(\mathrm{all})-h_*(J)$ per variable.
This follows by counting completions of one projected word
under the uniform law. Hoeffding's inequality and a union
bound over $R^r2^r$ events give (8). The constants may depend
on the fixed tile. No type restriction is imposed on the
other assignments.

**Alternatives with the same messages.** Condition on all
planted words satisfying (8) and fix a chamber. Classify a
second complete assignment by the internal edges and external
ports on which its symbols differ. Both ends of an internal
edge must agree on whether they changed. There are only
$2^{O(R^r)}$ patterns. For each pattern the following
estimates are upper bounds, so inconsistent lists can be
discarded.

* At each tile group, if J is the set of unchanged ports,
  (8) gives at most $2^{m\sum_{i\notin J} b_i(g)+m^{2/3}}$
  choices. This uses $\sum_{i\in J} b_i(g)\le h_*(J)$.
* At each check the corresponding count is at most
  $2^{\sum_{i\notin J}v_i(g)}$ by (5).
* Every changed internal edge of type i costs a conditional
  matching probability $1/(D_i^m-1)\le 2^{1-md_i}$.
  When $D_i=1$ no change is possible. For a changed external
  symbol the probability of matching the message in this
  chamber is $2^{-v_i(g)}$. These factors multiply by the
  independent choices of permutations and functions.

On each changed internal edge the two choice exponents
$m b_i(g)+v_i(g)$ equal $m d_i+O(1)$, cancelling the
matching cost up to a bounded term. On each changed external
port the message exactly cancels the choice exponent.
Consequently the conditional expected number of alternatives
with the same messages, before imposing colors, is at most
$$
                       2^{O(m^{2/3}R^r)}.                          \tag{9}
$$
If the message restriction is dropped, the bound is at
most $2^{A+O(m^{2/3}R^r)}$. Both counts may include the
planted assignment itself.

Each genuinely different assignment differs at a check-side
symbol somewhere. The chance of matching **all** colors is
therefore at most $2^{-L_0}$ independently of the message
and matching conditions. By (9) the planted assignment,
with probability $1-o(1)$, has no other assignment matching
its colors and its messages in even one of the finitely
many chambers. Also $X\le2^{A+L_0}$ with probability
$1-o(1)$ under planting, by the bound without message
restrictions and Markov's inequality.

Call an assignment good when the uniqueness and total-count
conditions just obtained hold. Returning to the original
experiment, the expected good count is
$(1-o(1))\mathbb E X$ by planting. The good count is
always at most $2^{A+L_0}$. We will use this upper bound
to satisfy a simultaneous error requirement.

## 5. Approximation on the same network

Introduce independent signs per internal edge symbol with
values $+1,-1$ equiprobably. They do not affect any of the
preceding counts. For each color list one can restrict all
check ports to their specified colors by local zero-one
projections. The signed boundary for the ideal network
with this restriction sums the products of assigned entries
and signs over internal assignments.

Choose $l>\alpha,\ u_0>\beta,\ l+u_0<1$. As in
[CODES §4](CODES.md), expand in L and $Y-L$ across the
$n_*=mR^r=RN$ individual tiles, keeping $B'$ on each tile.
For a fixed term using j copies of L the expected squared
Frobenius norm on the boundary, even with any prescribed
color restrictions, is at most
$$
                  \mathbb E X\,\epsilon^{2j}
                         (1+\epsilon)^{2(n_*-j)} .                \tag{10}
$$
Indeed in the squared norm the signs remove all terms
with different internal symbols, for fixed permutations.
The external symbols already agree. Thus one can drop the
color restrictions for an upper bound, term by term after
sign averaging. Now each complete list of local symbols
contributes with the matching probability from (7). Summing
the squared local entries multiplies their squared Frobenius
norms. The ratios to ideal squared norms are at most
$\epsilon^2$ for L and $(1+\epsilon)^2$ for $Y-L$.
This proves (10) for permutations acting on **entire m-fold
port alphabets**, even if the permutations mix the copies.

Discard terms with $j>ln_*$. The root mean square Frobenius
norm of the discarded sum is bounded by
$$
         (\mathbb E X)^{1/2}\bigl((1+3\epsilon)2^{-l}\bigr)^{n_*}
$$
by the triangle inequality and the binomial theorem.
The bracket is strictly below one. By Markov's inequality
and a union bound over the $2^{o(N)}$ lists, except with
probability $2^{-\Omega(n_*)}$ every color list has this
discarded sum bounded by $2^{-\Omega(n_*)}$ in maximum
norm. In the lattice version it clears denominators with
exponent $b n_*$.

Since the good count is always at most $2^{A+L_0}$, the
exceptional probability just estimated loses $o(\mathbb E X)$
in its expectation. Thus some permutations, functions and
signs meet the error bound and have $2^{A-o(N)}$ or more
good assignments. Choose a color list retaining at least
$2^{A-o(N)}$ of them, at a loss of at most $2^{o(N)}$.
The support of the ideal boundary then has size at most
$2^{A+L_0}$ since the total-count condition holds.
Each good assignment gives a different boundary word with
coefficient of modulus one, a sign in the lattice case.
Indeed even its messages in any one chamber distinguish
it among all assignments of that color. Any other support
word also arises from at least one such assignment, so the
uniqueness in [FLUX §1](FLUX.md) holds. The coefficients
away from these good words need no bound.

In the remaining terms expand $Y-L=Z+G$ and discard those
using more than $u_0 n_*$ copies of G. As in CODES §4
this gives divisibility by $D^{\Omega(n_*)}$ since
$u_0 q-(1-u_0)b>0$. Skip this second discard when there is
no grid and $G=0$. The first discarded sum is small enough
for FLUX because $n_*/N=R\to\infty$ and
$\log(2+b n_*)=o(N)$.

## 6. Bounding the retained preparation

Apply the local sum bound from CODES §4 with t there equal
to m here. For clarity, fix the counts of $Z,L,G$ among
the m individual tiles at each site, but sum over their
orders. If the local proportions are p, the number of
orders is at most $2^{m\mathsf h(p)}$. A common selector
on S realizes this sum by local maps. It needs at most
$m\mathsf h(p)$ bits, so the two copies of $P_0$ per tile
cover its tested bound using $\mathsf h(p)<2$. The other
probes test $Z\otimes B,L\otimes B,G\otimes B$. All these
estimates can be applied **before** the group permutations,
edge signs, checks and color restrictions, since the latter
are local operations or contractions at a single point.
In particular the ordering sum still factors out the probes.
The common cost $w(B')$ of the auxiliaries is exactly the
one in (3).

The uniform bound after rescaling, for any fixed list of
counts, is at most
$$
 N\left(w_*-p_Z d_0+p_LK_L+p_GK_G+
                       \Delta(S)\mathsf h(p)+3\eta\right),
$$
where p now gives the aggregate proportions by concavity.
Here $p_L\le l,\ p_G\le u_0$. As shown in CODES §4, the
correction terms divided by $p_Z$ are nondecreasing in
the two correction proportions. By the strict violation
of (2), choose $l,u_0$ sufficiently close to $\alpha,\beta$
and then $\eta$ sufficiently small to save a fixed positive
multiple of N below $Nw_*$. All choices precede R.

Finally move the boundary ports to a fixed sufficiently
fine mesh, grouping messages at each mesh point by tuple.
There are $O(N)$ bits in total since each external alphabet
uses $O(m)$ bits and there are $O(R^{r-1})$ external ports.
The cost of moving and the change in flux can each be made
less than a quarter of the saving. Sum over the site counts
on this mesh at a cost $O(R^r\log(m+1))=o(N)$, using a
selector along a fixed spanning tree. The original chambers
and local messages are still available. By (6) the resulting
uniform bound violates [FLUX (1)](FLUX.md). This proves (2).
