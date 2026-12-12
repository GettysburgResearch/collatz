# Quantitative control for arbitrary stopping sets and for the minimum of each orbit

**Proposed written theorem.** Work on the positive integers with the shortcut map T. Fix any subset S of them. From every start x that reaches S use the path up to its first visit. From every start that avoids S and never repeats a state use the whole infinite path. Exclude starts that both avoid S and eventually repeat. Define
\[
  R_S(x)=1-\prod_{v\ {\rm odd\ departure\ on\ the\ path}}\frac{3v}{3v+1},
  \qquad K(S)=\overline{\{R_S(x)\}} .
\]
For the empty path \(R_S=0\). An infinite path uses the ordinary limit of the products. For \(0<r<e^{-4}\) and \(J=\log(1/r)\),
\[
           \sup_{S\subset\mathbb N_{>0}} |K(S)_r|
                   \ll (1+\log J)/\sqrt J .                         \tag{1}
\]
Here the bars denote length of the open r-neighborhood. The input is the external counted pair synchronization estimate in [the fixed-target argument](TUBES.md). The assignment of S can change with r. There is no restriction on the density of S, the counts of different targets or the durations. The supremum is taken **after** measuring each set, so (1) does not estimate the neighborhood of the union as S varies.

For example take
\[
                    S=\{a:\ T^j a\ge a\text{ for all }j\ge0\}.
\]
Every positive orbit has a least value. Its first occurrence is exactly the first hit of S. Indeed, once a member of S appears, the least value is attained no later than that date, and an occurrence of the least value itself belongs to S. [Lean proves the equivalence](Stops.lean) in both directions. Consequently (1) controls **one closed set containing the corrections to the individual minima of every positive orbit**, even if there are arbitrarily many distinct minima. Taking S to be the periodic states instead gives preperiod corrections on every eventually periodic path together with all the infinite escape corrections. Taking S empty isolates the latter.

## Arbitrary values on a large initial interval

Let \(H\ge1\) be an integer. Assign arbitrary numbers \(0\le R_a<1\) to \(1\le a\le H\), independently for each a. Stop an orbit at the first visit to \([1,H]\) and consider only starts that hit. If the first hit is a at clock h and odd count n, put
\[
               b_x=\frac{1-R_a}{a}\frac{3^n}{2^h},\qquad
               R_x=1-b_xx.
\]
These definitions agree with the assignments on the interval. The affine equation gives \(0<b_x\le1/x\). For \(x>H\),
\[
          R_x-R_{Tx}=
                \begin{cases}
                  b_x/3 & x\ {\rm odd},\\
                  0 & x\ {\rm even}.
                \end{cases}                                       \tag{2}
\]
Equivalently the quantity \(1-R_x\) is multiplied by the indicated path product when pulled back from a to x. If \(H<1/r\), the closure K of all these values satisfies
\[
       |K_r|\ll \sqrt{Hr}+
                \frac{\sqrt J(1+\log J)}{\log(1/(Hr))}.             \tag{3}
\]
In particular one can prescribe the values up to \(r^{-1/2}\) separately at each resolution while retaining the rate in (1).

## Simultaneous cover

Use the argument of [TUBES](TUBES.md), now with **one depth index n across all landings a**. For \(Q\ge2,\ u\ge1\) put
\[
       V_{n,Q}(u)=\bigcup_{x\le Q:\ {\rm hit\ at\ odd\ count}\ n}
                         [R_x,R_x+ub_x] .
\]
Then, uniformly in all assignments,
\[
             \sum_{n\ge1}|V_{n,Q}(u)|\ll u\sqrt{\log(2Q)}.          \tag{4}
\]
To see this, take a representative of least h at a covered point and its depth n. As \(n>0\), it is larger than H. Group representatives in \([2^jH,2^{j+1}H)\) for \(j\ge0\). The first two ranges cost \(O(u)\) by summing \(u/x\). For \(j\ge2\), take \(m=\lfloor j/2\rfloor\). Neither x nor \(x+1\) can hit by m, since each step retains at least half the current integer. If the two agree in state and odd count at m, halving the even start gives \(z\le x\) with the same first landing a, the same n and time \(h-1\). Thus \(b_z=2b_x\), and \(R_z=R_x-(2z-x)b_x\). As \(2z-x\) is zero or one, its interval still covers the point, contradicting minimality. See the [Lean replacement theorem](Stops.lean) and [interval calculation](Tubes.lean).

The failures of agreement in range j number \(O(2^j H/\sqrt j)\) by the counted synchronization input, since this interval has a whole number of residue periods modulo \(2^m\). Each such x has just **one** first landing and gives only one interval across the sum. Multiplying by \(u/(2^j H)\) and summing proves (4).

Use the same elementary simple-path reciprocal tail, ordinary and exceptional starts, and \(\sigma>0\) as in equations (4)–(5) of [TUBES](TUBES.md), with \(Q=\lceil r^{-1/\sigma}\rceil\). The number of possible depths for ordinary starts up to Q is still polynomial in J. At a small state reached within \(Cj'\) steps from the usual octave \([2^{j'},2^{j'+1})\), either the landing already occurred or the remaining odd count is a function of that small state alone, even when H varies. This is [Stops.compress](Stops.lean). The anchor values do not enter this count.

For \(0<y<2\) take \(p_x(y)=\log(1+b_x/(3(y-R_x)))\) when \(y>R_x\) and zero otherwise. As before form P by summing the maxima at each positive depth over ordinary first-hit starts up to Q and adding all remaining exceptional first-hit terms up to Q individually. The integration in [TUBES](TUBES.md) uses only (4), the polynomial number of depths, \(b_x\le1/x\) and summability of \((1+\log x)/x\) over the exceptional starts. It gives
\[
                      \int_0^2 P(y)\,dy\ll \sqrt J(1+\log J).       \tag{5}
\]

## Telescope with many starting values

For \(z\in K_r\) take \(y=z+2r\) and some x with \(|z-R_x|<r\). Then \(r<y-R_x<3r\). From (2), telescoping along the path from x to its landing a gives
\[
       \log\frac{y-R_a}{y-R_x}
          =\sum_{v\ {\rm odd\ departure}}p_v(y)\le P(y)+O(1).
\]
The odd departures have distinct positive remaining depths. The terms with \(v>Q\) cost \(O(Q^{-\sigma}/r)=O(1)\) by simplicity up to the first landing. Exclude y within distance \(\sqrt{r/H}\) of any of the H values \(R_a\). This costs at most \(2\sqrt{Hr}\) in length. Elsewhere the logarithm is at least \(\tfrac12\log(1/(Hr))-\log 3\). Integration with (5) proves (3) when the logarithmic denominator is large. For bounded positive denominator the trivial length bound suffices.

## An arbitrary stopping set

Take \(H=\lfloor r^{-1/2}\rfloor\). Whenever the path used in (1) visits \([1,H]\), at its first landing a use \(R_a=R_S(a)\), assigning zero to unused points. This assignment is consistent because the original stopping rule depends only on membership in S. Infinite simple paths have a strictly positive product by the reciprocal tail. Therefore all corrections of these paths are covered by (3). If the chosen path never visits \([1,H]\), its departures are distinct, even in the finite case, and
\[
       0\le R_S(x)\le\sum_{v\ {\rm odd\ departure}}\frac1{3v}
                        \ll H^{-\sigma}
\]
by the same tail, using limits of finite prefixes. Such values and their closure add length \(O(H^{-\sigma}+r)\). This proves (1). In particular every \(K(S)\) has Hausdorff measure zero for each gauge \(t(\log(1/t))^s\) with \(0\le s<1/2\).

The first-hit comparisons, compression of odd counts and minimum predicate are kernel checked. The estimates, limiting arguments and external input are written. Every conjectured exceptional orbit is compatible with this bound.
