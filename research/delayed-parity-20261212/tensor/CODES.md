# Two simultaneous errors on abelian codes

**PROPOSED extension, conditional on results of
[OpenAI, Arithmetic tensor geometry](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex).**
This is a general tensor lemma motivated by the congruences
in [WIRES](WIRES.md). The preprint computes the Gaussian cut
formula for exact finite abelian codes and proves a stability
theorem with two errors for products of shared labels. We
propose that the same stability theorem holds for **all**
finite abelian codes. The lattice proof below follows its
[modular approximation argument](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L2000-L2353).
The new part is the choice and orientation of the local checks.
We use the pinned preprint as external input, without independent
verification of its proofs.

## 1. Statement and inputs

All logarithms are binary. Fix a finite set S of points of
$\mathbb R^d$, $d\ge1$, and finite abelian groups $A_j$ placed
at $x_j\in S$. Group all registers at a point. For a subgroup
$C\le\prod_j A_j$ let
$$
 Y=\sum_{c\in C}\bigotimes_j e_{c_j},\qquad
 h(U)=\log|\pi_U C|,\qquad
 r(U)=2^{h(U)+h(U^c)-h(\mathrm{all})}.
$$
The tensor has squared Frobenius norm $|C|$. The flattening
rank at U is $r(U)$, by grouping rows and columns into cosets
of words supported entirely on one side. Its proposed robust
lower bound is built from the same number
$$
 w=\frac{\sqrt{2\pi}}2\mathbb E_{g\sim N(0,I_d)}
       \int_{\mathbb R}\log r(\{j:g\cdot x_j>t\})\,dt               \tag{1}
$$
as in the preprint's
[Gaussian cut formula](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L6991-L7045).

Write $\mathcal P$ for the pointwise supremum of ordinary
whole-flat spectral values on complex tensors in dimension d,
with a binary wire priced at its length. Write
$\Delta(S)=\sqrt{2\pi}\mathbb E_g\max_{x\in S}g\cdot x$.
The relevant rules are given in
[the preprint's spectral setup](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L591-L750).
In particular each such value adds on products, is monotone
under local linear maps and charges $\Delta(I)\log m$ for a
shared m-letter index on I. Sums of M tensors increase the
maximum by at most $\Delta(S)\log M$.

Suppose $Y=Z+L+G$ with $Z\in D^{-b}\mathbb Z$ and
$G\in D^q\mathbb Z$ entrywise, where $D\ge2$ is an even
integer, $b\ge0$ and $q\ge1$ integers. Put
$$
 \epsilon=\|L\|_F/\|Y\|_F,\quad
 \alpha=\log(1+3\epsilon),\quad\beta=b/(b+q),\quad
 \theta=1-\alpha-\beta .
$$
We can alternatively take $G=0$, arbitrary complex Z and L,
and $\beta=0$. Let $K_U=\max(0,\mathcal P(U)-w)$, taking
$K_0=0$. Let $\mathsf h$ denote Shannon entropy in bits.

**Theorem.** If $\theta>0$, then
$$
 \boxed{\theta(w-\mathcal P(Z))\le
       \alpha K_L+\beta K_G+\Delta(S)\mathsf h(\theta,\alpha,\beta).}       \tag{2}
$$
The same holds for a translate by local relabeling. In particular
an integral tensor congruent to Y modulo two costs at least w.
For a sequence on fixed points with $\sum_j\log |A_j|=O(n)$
and $\epsilon+\beta=o(1)$ we get $\mathcal P(Z)\ge w-o(n)$.
Indeed any tensor in the format can be prepared by gathering
all local indices at one point along wires costing $O(n)$.

We use the following additional results of the preprint.

* [Existence of modular flats](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L1279-L1291),
  [uniform bounds for networks and the boundary flux lemma](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L1707-L1764),
  with its [high precision hypotheses](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L1483-L1505).
  A uniform bound is a bound at all nonexpansive images in
  ordinary spectral spaces. Such bounds add through contractions,
  and rescaling the placement scales them. For a tensor of
  entries $0,\pm1$ on fixed terminals with $O(N)$ boundary
  bits, suppose in each chamber of a fixed directional
  hyperplane arrangement some incoming legs project its support
  bijectively onto all their words. Its flux is the integral of
  the sum of projected positions times bits on the incoming
  legs. Integrate over the unit sphere with rotation-invariant
  measure $\sigma$ normalized by
  $\int\max_{x\in S} g\cdot x\,d\sigma(g)=\Delta(S)$ for all S.
  The lemma requires a uniform bound on an approximation to
  be at least flux minus $o(N)$ when the maximum norm error
  is $D^{-\omega(N)}$, even with an additional entrywise
  $D^{\omega(N)}$-divisible error if the small error clears
  denominators by $D^H$ with $\log(2+H)=o(N)$.
* [Testing an upper bound by wires](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L2066-L2108).
  For a fixed finite list of tensors a common product P of
  binary wire probes on a finite superset gives uniform bounds
  on $U\otimes P$ by $\mathcal P(U)+w(P)+\eta$,
  for arbitrary fixed $\eta>0$. Here $w(P)$ is the sum of
  wire lengths.

## 2. The dual local check

Resolve each abelian coordinate into cyclic prime-power
coordinates and order axes j by decreasing $g\cdot x_j$, with
a fixed tie break. Different axes at one point can be treated
separately. This resolution does not change (1), which takes
cuts by physical positions. A cyclic axis is
$\mathbb Z/p_j^{k_j}\mathbb Z$, encoded in its ordinary
$k_j$ base-$p_j$ digits starting with the least significant.
For each axis put
$$
              b_j=h(\le j)-h(<j)=d_j\log p_j .
$$
In C, once preceding symbols are given consistently, the
choices at j are a coset of the projection of the kernel of the
preceding coordinates. This is the subgroup of size $p_j^{d_j}$.
Thus the **high** $d_j$ digits are free and the low
$k_j-d_j$ digits are forced solely by preceding coordinates.
Successive free digits enumerate C bijectively.

Use the annihilator $C^\perp$ under the pairing
$\sum_j u_j v_j/p_j^{k_j}\bmod1$ as the check in place of C.
For every subset U of axes,
$$
  \log|\pi_U C^\perp|=\sum_{j\in U} k_j\log p_j
                                 -h(\mathrm{all})+h(U^c).
$$
Indeed the annihilator of this projection consists of the
members of C supported on U, by finite abelian duality.
In **reverse** axis order the free high digits of the check
at j therefore number $k_j-d_j$. Connect each tile digit
to the **reverse digit position** at the check on its axis.
This wiring is fixed independently of g. In every direction
the free digits at one end of each wire are the forced digits
at the other. Reversing the digit positions matters when
a projection kernel is a proper nontrivial subgroup.

## 3. The box and its flux

The following construction also applies to the product of
C with independent probe wires, using binary diagonal groups.
Write $C_*$ for that enlarged code, and use all axes of
$C_*$ in this section. Let r be their number and
$\pi(e_j)=x_j$ on the abstract lattice $\mathbb Z^r$.
Use one tile at each $o\in[1,R]^r$ (integer points).
Place its j-th port at $\pi(o+e_j)$. For each reached
$y=o+e_j$ place a complete dual check at $\pi(y)$ connecting
its port j to that tile with digit reversal. Missing ports of
checks are external legs, split into digits. All positions are
now divided by R.

Orient every digit into the tile or check for which it is
free. The support of the ideal boundary tensor projects
bijectively onto all incoming external digits, even with
arbitrary independent signed permutations on the digits at
both ends of each internal edge and on the external legs.
To see this, choose strictly decreasing real numbers $u_j$
in the ordered list of axes. Process tiles in descending order
of $u\cdot o$. For an input of tile o on axis j, the dual
check there forces this digit from the check's preceding
axes i in reverse order. Their free inputs are external or
come from tiles $o+e_j-e_i$ with $u_j>u_i$, already processed.
All incoming digits for o can thus be calculated. Compute
the tile's other digits using §2. Finish the boundary checks
once all tiles have been processed. Permutations on individual
digits preserve this calculation, and every completed assignment
has coefficient $+1$ or $-1$ with a unique internal assignment.

Take $t=R^3$ copies in parallel and write $N=tR^{r-1}$.
There are $n_*=RN$ tiles in total. There are $O(N)$
external bits since only a bounded layer of lattice sites
meets the boundary. If M checks occur in a single copy, the
number of incoming bits is
$$
          A=t(M-R^r)\log|C_*^\perp|.
$$
Indeed the free digits of all checks include the forced digits
of every tile as their internal inputs. The number A does not
depend on the chamber. Projection order changes only at the
finitely many hyperplanes perpendicular to nonzero differences
of axis positions.

In the flux integral all inputs to a given check, before
excluding internal ones, contribute a linear function of g
since their total bit count is fixed. Subtract the internal
ones, the forced digits of each tile. Modulo linear functions
the result per tile is
$$
                     R^{-1}\sum_j b_j (g\cdot x_j).                 \tag{3}
$$
The $b_j$ here are for $C_*$. To evaluate the integral, take
$v_j=g\cdot x_j$ sorted decreasingly. The numerator of (3)
is $v_r h(\mathrm{all})+\sum_{j<r}(v_j-v_{j+1})h(\le j)$.
Adding the analogous value for $-g$ gives exactly
$\int_{\mathbb R}\log r(\{j:v_j>z\})\,dz$ using the cut
rank of $C_*$, even with ties. By spherical symmetry and
the normalization of $\sigma$, integration of the numerator
of (3) gives (1) for $C_*$. Thus the total flux is $Nw_*$
where $w_*$ equals w plus the cost of the probes, by additivity of
log cut rank and (1) for a wire.

## 4. Errors and spectral bounds

We spell out how the rest of the preprint's lattice argument
applies. A singleton placement is trivial. For $\theta>0$ the
tensor Z is nonzero, since otherwise every target one costs
at least one in absolute error. If (2) fails, put
$d_0=w-\mathcal P(Z)>0$. Add common probes P for $Z,L,G$
with tolerance $\eta$, and two copies of probes $P_0$
for the binary selector shared on S with the same tolerance.
Thus $w_*=w+w(P)+2w(P_0)$.
Use the box of §3, all data here fixed before increasing R.

Choose cutoffs $l>\alpha,\ u>\beta,\ l+u<1$.
First expand every original tile as $L+(Y-L)$, leaving probes
alone. Randomize each digit port of the tiles and checks by
independent uniform signed permutations, the same choices in
all terms of the expansion. A term using j copies of L has
root mean square boundary Frobenius norm at most
$$
               2^{A/2}\epsilon^j(1+\epsilon)^{n_*-j}.
$$
For clarity, sum the squared norm over boundary assignments
and two sets of internal assignments. Independent signs kill
every term where the internal assignments differ. For a fixed
assignment the symbols seen at the unpermuted ports are
independent uniform symbols, so the mean square is the
product of squared tensor norms divided by the product of
their numbers of entries. Summing assignments, the result for
ideal tiles and checks is $2^A$ by §3. Replacing an ideal tile
changes this factor by the ratio of squared Frobenius norms.
This argument does not require a directional sweep of the
*perturbed* tensors.

Discard terms with $j>ln_*$. The triangle inequality in
mean square bounds their sum by
$2^{A/2}((1+3\epsilon)2^{-l})^{n_*}$ in root mean square,
using the binomial expansion with a factor $2^{j-ln_*}$.
Fix permutations meeting this bound. The discarded sum
is $D^{-\omega(N)}$ in maximum norm. In the lattice case
it clears denominators with exponent $bn_*$ since all
checks and relabelings are integral. In the retained terms
expand $Y-L=Z+G$ and discard those with more than $un_*$
copies of G. Each is divisible by
$D^{\lceil(uq-(1-u)b)n_*\rceil}=D^{\omega(N)}$.
These are the two errors allowed by the flux lemma, since
$\log(2+bn_*)=o(N)$. For $G=0$ and no grid the second
discard is unnecessary.

At each site o collect the three multiplicities among its t
parallel tiles. If their proportions are p, the number of
orders is at most $2^{t\mathsf h(p)}$. A shared selector on
S of that dimension realizes the sum over orders by local
maps. The probes stay factored out since their permutations
do not depend on the summands. At any nonexpansive image the
selector of size m costs the image value of the binary
selector times $\log m$. The two $P_0$ copies per tile cover
this using the tested selector bound and $\mathsf h(p)<2$.
More explicitly, put $v=\log(m)/t$. The selectors and $P_0$
probes per tile cost at most
$$
 v(\Delta(S)+w(P_0)+\eta)+(2-v)w(P_0).
$$
The other terms use the three tested upper bounds with P.
The digit permutations are local bijections, and each check
is colocated. By concavity of entropy, the uniform bound on
each fixed set of site counts after scaling is at most
$$
 N\left(w_*-p_Z d_0+p_LK_L+p_GK_G+
                   \Delta(S)\mathsf h(p)+3\eta\right)
$$
where p now denotes the aggregate proportions. In particular
$p_L\le l,\ p_G\le u$. The positive correction terms divided
by $p_Z$ are nondecreasing in each of $p_L,p_G$ separately.
For example the derivative of $\mathsf h(p)/p_Z$ in $p_L$
has numerator $-(1-p_G)\log p_L-p_G\log p_G$ over $p_Z^2$.
By strict failure of (2) choose l and u sufficiently close
to their lower limits, then $\eta$ sufficiently small, so this
uniform bound is at most $N(w_*-\delta)$ with fixed $\delta>0$.

Finally move the boundary legs to a fixed fine mesh in the
bounded region containing the scaled box. Their $O(N)$ bits
permit both the change in flux and the transport cost to be
at most $\delta N/4$. The chamber arrangement stays the same
since the original incoming sets are retained. Sum over the
site counts on this mesh. There are at most $(t+1)^{3R^r}$
choices, so a selector routed along a fixed tree costs
$O(R^r\log(t+1))=o(N)$ uniformly. The flux lemma is now
contradicted. This proves (2).

## 5. Correlation without a lattice assumption

For any complex array X of this format, if
$\gamma=|\langle X,Y\rangle|/(\|X\|_F\|Y\|_F)>0$, then
$$
                  \mathcal P(X)+\Delta(S)\log(\gamma^{-2})\ge w.   \tag{4}
$$
As in the preprint's
[correlation theorem for shared labels](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L2373-L2425),
average local unitary images on tensor powers. For this version
the projection onto the line through Y is obtained by first
averaging multiplication by a character in $C^\perp$ and
then averaging translations by C. Character orthogonality
kills precisely the entries outside C and translation averages
the rest. Each operation is a product of local unitaries.

At tensor power k, apply the same argument to $C^k$. Scale
$X^{\otimes k}$ so its projection is $Y^{\otimes k}$. Average
$\lceil k^2\gamma^{-2k}\rceil$ independent unitary images.
By the variance bound some average has relative error at
most $1/k$. Its value is at most
$k\mathcal P(X)+\Delta(S)\log\lceil k^2\gamma^{-2k}\rceil$.
By (2) in the case $G=0$ its value is at least $kw-o(k)$.
Divide by k to obtain (4).
