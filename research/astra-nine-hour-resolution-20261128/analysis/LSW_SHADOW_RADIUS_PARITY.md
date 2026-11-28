# An ordinary binary parity address in the real shadow radius

Use the entire function G in LSW_REAL_INTEGER_CAPTURE.md. Fix d=1/4. For m≥2 and either sign, let r_m^± be the largest initial displacement u∈[0,d] for which every point between m and m±u remains at distance ≤d from the successive true positive integers T^j(m), at every future time. Use the right side only at m=1. This is a radius of the specified ordinary shadow event. No assertion about the nearest complex Julia point is needed.

Put P(m)=Σ_{j≥0} ε(T^jm)2^(−j−1), where ε(x)=x mod 2. Uniformly in both sides as m→∞,

    m r_m^± = (8/π²) 3^(−P(m)) (1+O((1+log m)/m)).                  (1)

This identifies the continuous scale factor in an actual real-neighborhood observable with the binary forward parity address. The address concerns the actual ordinary orbit to all future times.

## Exact nesting and quadratic scale

Write m'=T(m) and σ=(−1)^m. Both one-sided real pieces near m map to the same side σ of m'; they are increasing in positive distance from the anchor. This follows from G′=sin(πx)B(x) with positive B for x≥1. If m'=1, the only possible positive start m≥1 with that image is 2, for which σ is the right side as required. Write s_m^±(u)=|G(m±u)−m'|. The surviving displacements form a closed interval by monotonicity of the finite-itinerary restrictions. Its endpoint solves s_m^±(r_m^±)=r_(m')^σ unless the cap d itself is reached before that level. At large m, s_m^±(d)>d, so equality always holds.

For 0≤u≤d the derivative formula gives s_m^±(u)≍(m+1)u², with absolute constants: sin(πu)≍u and the bracket B(m±u) is comparable to m+1 on all eligible cells. The trapping disks from the capture theorem give r_m^±≥c/(m+1). For any surviving orbit of displacements, v_j=(1+T^jm)u_j obeys v_(j+1)≥c v_j² since 1+Tn≥(1+n)/2. If v_0>1/c, this implies double-exponential growth, incompatible with v_j≤d(1+T^jm)≤d 2^j(m+1). Thus r_m^±≤C/(m+1).

At either side of a high integer the same explicit derivative gives

    s_m^±(u) = (π²/8)(2m+1)u² [1+O(u/m+u²)].

Indeed sin(πu)=πu+O(u³), and B(m±u)=π(m/2+1/4)+O(u). At u=r_m^± the relative error is O(m^−2). Let L_m^±=log(m r_m^±), a uniformly bounded quantity on eligible m and sides. Since m'/m=(3^ε(m)/2)(1+O(1/m)), the nesting equality gives

    L_m^± = (1/2)L_(m')^σ − (1/2)log(π²/8) − (1/2) ε(m)log3 + O(1/m).

The finitely many small cells obey the same estimate after increasing its absolute constant, since the logarithms are bounded. Iterate this discounted relation, changing the side to the genuine output side at every step. The final remainder vanishes. The overall error is bounded by

    Σ_{j≥0} 2^(−j)/T^jm ≪ (1+log m)/m:

for j≤log₂m use T^jm≥m/2^j, and afterwards use the positive-integer bound T^jm≥1. This proves (1).

For m sampled in any long consecutive ordinary interval going to infinity, these normalized radii consequently approach the distribution of (8/π²)3^(−U) with U uniform on [0,1]. Indeed the first k parity bits of m permute the classes modulo 2^k, while the tail of P is at most 2^(−k). Each full residue period gives one address in each dyadic interval of that length, counting by assigned prefix at a dyadic endpoint if necessary. An incomplete period costs at most 2^k divided by the interval length; take k and then the length to infinity. This distributional statement samples ordinary sites uniformly. It does not give the corresponding marginal on actual, inverse-density-weighted occupation of a hypothetical escaping spine.
