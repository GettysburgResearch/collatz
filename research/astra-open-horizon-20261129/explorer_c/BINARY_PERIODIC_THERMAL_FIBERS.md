# Binary periodic thermal fibers, ternary entrances and denominator primes

Use the actual unrestricted critical law \(\nu(d,z)\) for one hypothetical escaping positive component from [the Mellin construction](CRITICAL_THERMAL_DIAGONAL.md). Write \(s=s_*(p)>0\), \(z=(z_2,z_3,z')\), \(z'\in Z'=\prod_{\ell\ge5}\mathbb Z_\ell\) over primes. A periodic binary point need not be periodic in the full profinite completion. This distinction gives an explicit decomposition on every such binary fiber.

Fix a phase \(a\in\mathbb Z_2\) of a periodic raw parity tape, with lap \(G(z)=D z+B\), \(D=3^j/2^k\ne1\). Then \(a=B/(1-D)\) is a rational number; its reduced denominator is coprime to six if \(j>0\), and the word with \(j=0\) has \(a=0\). The fixed point lies in \(\mathbb Z_3\) whenever \(j>0\). Other primes can divide its denominator.

**Source-qualified written classification.** For \(D<1\) the whole binary fiber has zero mass, irrespective of the other coordinates or defect. Suppose \(D>1\), so \(a<0\) and \(j>0\). At finite defect, the fiber has \(w=d+a\ge0\). Its portion with \(z_3=a\) is possible only at \(s=p\) and \(d=-a\). There its auxiliary law on \(Z'\) is invariant under \(G\). At each prime dividing the reduced denominator of \(a\), its marginal is Haar on the cosets specified below. The ternary entrance layers \(z_3\ne a\) have the explicit weights (1), and their mass is allowed, including when \(s<p\).

## Exact ternary layers

The finite-defect measure \(\theta=d^s\nu\) is locally finite in \(d\). On this binary fiber its forward lap sends
\[
   (w,z_3,z')\longmapsto (Dw,\ a+D(z_3-a),\ Dz'+B).
\]
The inverse is legal exactly when \(z_3-a\) is divisible by \(3^j\). Indeed the lap has full ternary image \(a+3^j\mathbb Z_3\); the intervening ternary divisibilities for each inverse step follow by peeling this word, since two is a ternary unit. The binary preimage for the fixed word is unique, and on this tape it returns to \(a\). At all auxiliary places the map is an affine bijection. Put \(E_0=\{z_3-a\notin3^j\mathbb Z_3\}\), and \(E_h=G^h E_0\), with the indicated changes to the other coordinates. On the ternary place these are exactly \(jh\le v_3(z_3-a)<j(h+1)\). In all forward images of measures below one uses the full lap, retaining any correlation with \(z'\) and \(w\).

The inverse law on finite defects and its forward version give
\[
 \theta|_{E_h}=D^{(s-p)h}(G^h)_*(\theta|_{E_0}),\qquad
 \nu|_{E_h,d=\infty}=D^{-ph}(G^h)_*(\nu|_{E_0,d=\infty}).          \tag{1}
\]
For the first identity, future iterates must keep \(D^h w-a\ge1\), since the native measure assigns positive multiples to corresponding sets on finite bounded intervals. Thus \(w<0\) is excluded for \(D>1\). At each finite step the inverse of a point in layer \(h\) may a priori have \(d<1\); such points have zero measure by the native inverse branch equation, which gives zero to the forbidden source region. These identities classify restrictions of the true law. An arbitrary entrance measure would also have to meet the other branches of the full graph.

On \(z_3=a\) the lap is a bijection in the profinite variables of this fiber. At infinite defect its mass equals \(D^{-p}\) times itself and hence vanishes. On finite defects, after summing over \(z'\), \(\theta_a(DE)=D^{s-p}\theta_a(E)\) for the \(w\)-coordinate. Any positive mass at finite \(d\) forces \(s\le p\) by the original counting argument. If \(s<p\), dilation toward zero makes any annular mass increase in a compact interval and forbids an atom at zero too. If \(s=p\), all repeated annuli have the same mass and hence are empty. Thus only \(s=p,\ w=0\) can carry locked mass. For \(D<1\), any finite-defect forward lap tends to \(d=-a\le0\), and no such mass exists. A nonzero infinite-defect entrance in (1) would have unbounded mass in its layers. The locked sector there vanishes by the same lap identity, also at the all-even point when \(j=0\).

For \(D>1\), condition on positive finite mass with \(z_2=a,\ d=-a\), if it occurs. On this complete real level the lap simply preserves \(d\). Its exact image has ternary precision \(3^{jh}\). Therefore
\[
 \Pr\{z_3\equiv a\bmod3^{jh}\mid z_2=a,\ d=-a\}
                          =D^{(s-p)h}.                                \tag{2}
\]
If \(s<p\), the number of available full inverse laps on that level has the resulting geometric law, and the locked point has zero mass. If \(s=p\), its ternary coordinate equals \(a\) almost surely. For \(d=1\), all future binary departures must be odd: an even step would put \(d=1/2\), while an odd step fixes one. Thus (2) applies to the entire \(d=1\) atom with \(a=-1,D=3/2,j=1\), independently of any condition on the auxiliary primes. In particular the [centered critical theorem](CENTERED_CRITICAL_ORDINARY_FAMILIES.md) only needs a charged \(d=1\) sector and \(s=p\); under these assumptions its proofs and conclusions hold even if there is no single atom on the full profinite completion. This is an implication, with neither starting condition asserted.

## Auxiliary-prime law at the locked finite-defect sector

On \(s=p,\ w=0,\ z_2=z_3=a\), the measure of \(z'\) is exactly invariant under the bijection \(G\), by the native equation. Let \(\ell\) divide the reduced denominator of \(a\). Write \(k_\ell=v_\ell(D-1)\), \(b_\ell=v_\ell(B)\); then \(0\le b_\ell<k_\ell\), since \(a=B/(1-D)\) and \(B\) is dyadic. For every \(z_\ell\in\mathbb Z_\ell\) and \(m\ge1\), ordinary lifting of the exponent at this odd prime gives
\[
 v_\ell(G^m z_\ell-z_\ell)
    =v_\ell(D^m-1)+v_\ell(z_\ell-a)=b_\ell+v_\ell(m).                \tag{3}
\]
Hence modulo \(\ell^{b_\ell+h}\) the lap acts as one cycle of length \(\ell^h\) on every coset modulo \(\ell^{b_\ell}\). The cosets are invariant. For the finite set of such denominator primes, the product of the cycles is transitive at simultaneous refinements by the Chinese remainder theorem. Its invariant probability is uniform on each product after conditioning on the vector of initial cosets, and passage to every depth gives the product Haar law there. In particular a nonintegral rational binary phase on the locked sector necessarily gives a nonatomic full-profinite distribution, even though the two active places and the real defect are fixed. This comparison makes no assertion of independence after arbitrary conditioning on the remaining primes. A genuine full-profinite periodic *point* still has to be an ordinary integer, as in the original theorem.

For example the word with four odd departures followed by one even departure has multiplier \(81/32\), intercept \(65/32\) and pin \(a=-65/49\). Since \(v_7(65)=0\) and \(v_7(81-32)=2\), any locked critical mass there has uniform marginal on all of \(\mathbb Z_7\). The same statements transport to preperiodic binary ancestors with their actual branch restrictions. The graph need not assign any mass to these fibers.
