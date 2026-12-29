# Moving all real escape sets, uniformly in the components

**Explore · PROPOSED, source-qualified written proof.** For
the positive shortcut $T(2u)=u,T(2u+1)=3u+2$ use **any**
union A of escaping components. These are the classes of
eventually meeting trajectories, allowing different times,
whose states tend to infinity. Write
$$
 U(x)=\prod_{y\ {\rm odd\ on\ trajectory\ of}\ x}
                  \frac{3y}{3y+1},\qquad
 K_A=\overline{\{\log_2 U(x):x\in A\}} .
$$
Write $\lambda_A$ for the natural limiting measure of
$\log_2 U$ on A, with mass the ordinary density of A.
These measures exist by [Flux §§1–3][flux]. The sets and
measures lie in one compact interval by [elementary
packing][pack]. Use $V_r$ for the open r-neighborhood,
$n=\log_2(1/r)$,
$$
   C_*=\frac{2(1-(\log_2 3)/2)^{3/2}}{\sqrt\pi},\qquad
   d_n(s)=\left[-\frac{\log_2|s|}{n}\right]_0^1,\qquad
   F(d)=\frac4\pi\arctan\sqrt d ,
$$
where the brackets clip to $[0,1]$ and $d_n(0)=1$.

### Theorem

Uniformly in **both unions A and B** of escaping components
and **all real shifts s**, against each fixed continuous
test function as $r\downarrow0$,
$$
 \boxed{\displaystyle
  \sqrt n\,\mathbf1_{V_r(K_A)\cap (V_r(K_B)-s)}(z)\,dz
       = C_* F(d_n(s))\,\lambda_{A\cap B}+o(1).}                  \tag{1}
$$
The formula also holds uniformly over tests bounded by one
with Lipschitz constant at most one by compact approximation.
In particular the entire neighborhood measure converges
at $A=B,s=0$, not just the contribution of typical starts.
For disjoint unions the scaled neighborhood overlap goes
to zero even under the best possible choices after seeing
the sets at each resolution.

We use [Moving][moving], [Content][content],
[Shape](Shape.md) and the inputs named there. Moving (1)
and (9) already give a sharp budget on disjoint copies of
the line. The point is to account for the actual overlaps
after all continuations and translations.

## 1. A uniform upper estimate on the unlabelled sets

We first claim
$$
      \limsup_{r\downarrow0}\ \sup_A
       \left(\sqrt n\, |V_r(K_A)|-C_*\lambda_A(\mathbb R)\right)
                                                               \le0. \tag{2}
$$
Fix $\epsilon>0$. Choose a finite list of absolute minima
a carrying in total at least $1-\epsilon$ of ordinary mass,
using the full minimum law in [Moving §4][moving]. Write
$p_a$ for the mass of the minimum a. All starts with that
minimum lie in the component of a.

Take $h=\lfloor\sqrt n\rfloor$ and the tagged sets in
Moving (1). That is, each $x\ge2^h$ first falling below
$2^h$ has a landing state $y\in[2^{h-1},2^h)$.
In the copy for y put the base-two log product accumulated
strictly before landing and take the closure. The sum
$W_h(r)$ of the lengths of the r-neighborhoods of these
sets satisfies $\sqrt n W_h(r)\to C_*$.

For each listed a outside A, the copies with landing
state having absolute minimum a charge at least
$$
                    (C_* p_a-o(1))/\sqrt n
$$
to this sum. Indeed for large n we have $a<2^{h-1}$.
The continuation to the first visit of a adds a fixed
log product in each such copy. Their translated sets
together with the marks from starts below $2^h$ therefore
cover all first-minimum marks with minimum a. The latter
small starts cost at most $2^{h+1}r$ and Moving (9)
gives the claimed lower charge. These groups of copies
are disjoint across a. Their errors are uniform over the
finitely many sublists of the fixed list.

All starts in A landing in the indicated octave have
y in A. Their marks thus use only the remaining copies,
again with a fixed translation per copy, now by $\log_2 U(y)$.
Starts below $2^h$ cost at most $2^{h+1}r$, and starts
never falling below $2^h$ have marks within
$O(2^{-\eta h})$ of zero for some absolute $\eta>0$
by packing. Their combined neighborhoods have length
$o(n^{-1/2})$. Open neighborhoods charge the same length
after closure. Subtracting all the listed outside charges
therefore gives
$$
 \sqrt n |V_r(K_A)|\le
       C_*\left(1-\sum_{a\ {\rm listed},\,a\notin A}p_a\right)+o(1)
       \le C_*(\lambda_A(\mathbb R)+\epsilon)+o(1).
$$
This proves (2).

## 2. Finite approximation simultaneous for all translations

Choose finitely many escaping components carrying all
but at most $\epsilon$ of escaping density. In each such
component C choose one odd unit target $b_C$ sufficiently
far out on an escaping trajectory. By Flux §3 the total
density, in these selected components, of starts omitting
their corresponding target can be made at most $\epsilon$.
This is a fixed finite choice, independent of r, s and
the two unions.

For each C use the closed ordinary first-hit set
$K_{b_C}$ from Shape, translated by
$-\log_2(b_C/U(b_C))$, and denote this set by $H_C$.
Use $\nu_C$ for the same translation of the ordinary
first-hit measure. For every start visiting $b_C$ one
has exactly
$$
   \log_2 U(x)=z_{b_C}(x)-\log_2(b_C/U(b_C)).
$$
Thus $H_C\subset K_C$ and $\nu_C\le\lambda_C$.
By [Content][content] the scaled neighborhoods of $H_C$
converge to $C_*\nu_C$. Two distinct selected components
have neighborhood overlap of scaled length $o(1)$
uniformly over translations by Shape (1), since no start
can visit both targets.

For a union A write $H(A)$ for the union over the selected
$C\subset A$ of $H_C$, and similarly $\nu(A)$ for the
sum of their measures. Then
$$
 \begin{split}
   0\le\lambda_A-\nu(A),\qquad
            \|\lambda_A-\nu(A)\|&\le 2\epsilon,\\
   \sqrt n\,|V_r(K_A)\setminus V_r(H(A))|
                            &\le 2 C_*\epsilon+o(1)
 \end{split}
$$
uniformly by (2), finite additivity up to the negligible
overlaps and the fixed choices. Here the norm is total
mass of the positive difference.

For the finite sets $H(A),H(B)$ sum the finitely many
pair intersections. Distinct-component terms have
negligible scaled length uniformly. Multiple counting
also costs $o(1)$, for it requires an overlap of distinct
components on at least one side. For each common component
the fixed target paired with itself has precisely the
zero displacement in Shape, with full first-hit mass.
After the fixed translation, the result for these finite
sets is exactly the right side of (1) with
$\nu(A\cap B)$ in place of $\lambda_{A\cap B}$. Returning
to the full sets costs $O(\epsilon)$ in limsup uniformly
in A, B and s. This proves (1).

## 3. Conditional consequences

Taking A equal to all escaping starts, (1) identifies
their density from the length of a single neighborhood.
More precisely their density is the limit of
$\sqrt n |V_r(K_A)|/C_*$. Every nonempty escaping component
has positive density by Flux, so absence of escapes
is equivalent to this limit being zero. No argument here
makes it zero.

There is also a separation statement for individual
closed sets. For fixed disjoint A,B and any real s,
$\lambda_A(K_B-s)=0$. Indeed, with
$D=K_A\cap(K_B-s)$, all grid cells of mesh r meeting D
lie in both neighborhoods up to endpoints. By [Radial](Radial.md)
at time one, sampling $\lambda_A$ on D and truncating the
reciprocal as in Content §4 gives scaled lower length
at least $C_*\lambda_A(D)$, whereas (1) gives zero.
Here if $\lambda_A=0$ the claim holds directly. The same
argument gives $\lambda_A(K_A-s)=0$ for every fixed
$s\ne0$. Exceptional points such as zero can still be
common to the closed sets.

[content]: https://github.com/GettysburgResearch/collatz/blob/0599976860d7e1038086a4d59bd1afc5650f3806/research/integer-fibres-20261212/spectrum/CONTENT.md
[flux]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md
[moving]: https://github.com/GettysburgResearch/collatz/blob/622548b61c4a476971ddce24f1afaf0e11b351a5/research/closure-20261214/coordinator/MOVING.md
[pack]: https://github.com/GettysburgResearch/collatz/blob/881c9bd995d2e8b003dec79cd2b9c505cad4e30e/research/closure-20261214/coordinator/ENVELOPE.md#elementary-packing
