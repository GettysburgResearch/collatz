# Congruence localization of a two-sided constant-color interface

Let \(f:\mathbb N\to\{0,1\}\) be invariant under the positive shortcut map. Call \(n\) an interface of width \(H\) if \(n\ge H\), the colors on \([n-H+1,n]\) and \([n+1,n+H]\) are separately constant, and those constants differ. Write \(\ell=\log_2 3\).

**Theorem.** For every fixed rational \(L>\max(\ell,1/\Theta_\infty)\), put \(\kappa=L/(L-\ell)\). There are a fixed positive integer \(A_0\) and fixed constants such that, for every sufficiently large \(H\), each interface satisfies
\[
                  2^{j(H)}\mid A_0 n-b,\qquad
          |b|\le C,\qquad 2^{j(H)}\asymp H^\kappa .                  \tag{1}
\]
The constants and the common exponent \(j(H)\) are independent of \(f,n\). In particular the number of such centers in an arbitrary interval of length \(X\) is \(O_L(1+X/H^\kappa)\). Here \(\Theta_\infty\ge0.567427\) is the published worst-root inverse frequency used in the [bounded-correction extremal theorem](UNIFORM_BOUNDED_CORRECTION_EXTREMA.md). For instance \(L=2\) gives \(\kappa>4.8\), and \(L=441/250\) gives \(\kappa>9.8\). An elementary construction without the worst-root theorem gives (1) with \(L=6\), still with \(\kappa>1\).

## Two actual sources across a specified real cut

For every odd unit \(z>0\) and every nonnegative odd depth \(t\), there is an outward unit word whose total is at most \(Lt+C_L\) and whose real intercept is at most \(B_L\). Use the block construction (2) of the [bounded-correction extremal theorem](UNIFORM_BOUNDED_CORRECTION_EXTREMA.md) on the largest available complete blocks, then at most one block's worth of remaining unit parents with exponent at most four. The earlier multiplier stays bounded since \(L>\ell\), so the bounded remainder changes the real-intercept cap by a constant. For the elementary version take every outward exponent between three and six: in each parity class the two available candidates spaced two apart cannot both give a ternary nonunit. Every multiplier is then at most \(3/8\), giving \(L=6\) and \(B_L=1/5\).

Choose a fixed \(e_0\) with \(2^{-e_0}(1+3B_L)<1/20\). Adding one preparatory outward exponent between \(e_0\) and \(e_0+3\) gives a legal unit child and caps the whole subsequent intercept by \(1/20\). Now fix an actual odd positive \(y\equiv-1\bmod27\). Two consecutive outward unit exponents one are legal, since at each such step \(I_1(y)+1=2(y+1)/3\). They have intercept \(5/4\). By using the preparatory exponent and bounded tail either immediately at \(y\), or after these two steps, every depth \(d\ge3\) admits two ordinary words with
\[
 \beta_-<1/20,\qquad 5/4\le\beta_+<5/4+9/80,\qquad
                              S_\pm\le Ld+C'_L.                       \tag{2}
\]
For any integer \(s\ge Ld+C'_L\), multiply the respective true sources by \(2^{s-S_\pm}\). These positive integer sources \(u_\pm\) are in the same component as \(y\), and satisfy
\[
                        u_\pm=\frac{y-\beta_\pm}{a},
                           \qquad a=3^d2^{-s}.
\]
The extra initial even steps supply the exact requested clock and preserve both offsets.

If \(a\ge4/H\) and \(1/4<y-an<1/2\), one of these positive integers is strictly above \(n\) and the other is strictly below \(n\), both at distance less than \(H/2\). An interface at \(n\) would give opposite colors to these two actual predecessors of the same target. Therefore all admissible \(d,s\) with \(a\ge4/H\) avoid the same open arc
\[
         an/54\bmod 1\ \notin\ 
                          I=((53-1/2)/54,(53-1/4)/54).                \tag{3}
\]
Indeed an arc hit gives precisely such a \(y\equiv53\bmod54\), positive since \(an>0\).

## Many consecutive integer roundings

The closed set of circle points avoiding \(I\) under every \(2^i3^h\), \(i,h\ge0\), is finite by Furstenberg's closed-set theorem, and consists of rationals by doubling invariance. Take a common denominator \(K\), or take one if the set is empty. For any \(\varepsilon>0\), compactness gives \(R<\infty\) such that avoidance under \(0\le i,h\le R\) already forces \(\|K t\|<\varepsilon\). [Furstenberg, Part IV](https://doi.org/10.1007/BF01692494).

Write \(L=p/q\) with positive integers \(p,q\). Choose \(\varepsilon<1/(2^p+3^q)\). Fix \(d_0=3\) and then \(s_0\) large enough that for every \(v\ge0,\ i,h\le R\),
\[
              s_0+pv-i\ \ge\ L(d_0+qv+h)+C'_L.
\]
Set \(a_v=3^{d_0+qv}2^{-s_0-pv}\). For every \(a_v\ge4/H\), all \(2^i3^h a_v\) are allowed in (3). Hence \(K a_v n/54\) is within \(\varepsilon\) of an integer \(m_v\). For large \(H\), these dates are exactly \(0\le v\le D\), with
\[
                 2^{pD}\asymp H^{p\log2/(p\log2-q\log3)}
                             =H^\kappa .
\]
The unrounded numbers satisfy \(2^p a_{v+1}=3^q a_v\). The rounding error in that identity is less than one, so \(2^p m_{v+1}=3^q m_v\) exactly. Coprimality gives \(2^{pD}\mid m_0\). Since \(|K3^{d_0}n-54\cdot2^{s_0}m_0|<54\cdot2^{s_0}\varepsilon\), this proves (1) with \(A_0=K3^{d_0}\) and \(j(H)=pD\). Each of the boundedly many remainders imposes a progression of modulus \(\gg_L2^{pD}\).

This localization concerns a single center with two *constant* shoulders. A set of many short alternating runs between two long opposite-color intervals can avoid that hypothesis. It does not bound all adjacent disagreements. The explicit ordinary observable of visiting 5 has one exceptional low edge and can satisfy the same high-scale localization away from paths touching it. In (2) all chosen inverse partial multipliers are uniformly bounded, with bounded offsets, so for \(n/H\) sufficiently large all sites in the constructed paths exceed 5. The statement therefore leaves the low-root contribution unresolved. [Native dyadic boundary addresses with arbitrary neighboring colors](https://github.com/GettysburgResearch/collatz/blob/0df68e7ceedacf7d8e12c741e87a80da83a6a455/research/astra-nine-hour-resolution-20261128/wild/DYADIC_BOUNDARY_ADDRESSES.md).
