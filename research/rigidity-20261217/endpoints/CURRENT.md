# The signed trit current on both coordinates

Use [SECTIONS](SECTIONS.md) throughout, including its conditional setting and its reliance on
[PR 231, RECORD_CONES](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
Write \(\nu=\log2-(\log3)/2\). In an escaping component let \(R_{a,b}=P(y)2^{-a}3^b\), using the anchor y of SECTIONS. At a lattice point w with these two coordinates write
\[
 V(w)=\sum_{x:w(x)=w}\frac{U(x)^q}{x},\qquad
 J(w)=\frac12\sum_{x:w(x)=w}\left[3\,1_{x\equiv2\ (3)}
       (1-1/(2x))^{q-1}-1\right]\frac{U(x)^q}{x}.
\]
Here \(w(x)=(a(x),b(x))\). The sums are finite since \(x\le R_w\). Fix \(q\ge2\).

## 1. Uniform estimates and exact transport

The following hold with absolute constants and with any lattice line L of primitive direction \((u,v)\).
\[
 \begin{gathered}
 \sum_w|J(w)|\ll D_C(q),\qquad \sum_w J(w)=\nu D_C(q),\qquad
 \sum_w J(w)/R_w=0,                                                \tag{1}\\
 q\sum_{w\in L}|J(w)|\ll 1+|u\log2-v\log3|^{-1},\qquad
 q\sup_w V(w)\ll1.                                                \tag{2}
 \end{gathered}
\]
More explicitly, with \(K(t,j)=2^{-t}\binom tj\) for \(0\le j\le t\),
\[
 V(a,b)=\sum_{r\ge1}\sum_{j=0}^{r-1}
           K(r-1,j) J(a+r,b+1+j).                                 \tag{3}
\]
This identity holds absolutely after summation in b. In particular
\[
 \begin{aligned}
 \sum_b V(a,b)&=\sum_{c>a}\sum_b J(c,b),\\
 \sum_b V(a,b)/R_{a,b}&=\tfrac32\sum_{c>a}\sum_b J(c,b)/R_{c,b}.     \tag{4}
 \end{aligned}
\]
Every right side in (4) is strictly positive. The first cumulative current tends to \(\nu D_C(q)\) at the negative end, and the second tends to zero at both ends. These signs constrain cancellations ignored by the absolute estimates.

For the proof, split J as a signed trit part with bracket \(3\,1_{x\equiv2\ (3)}-1\), and a nonpositive correction. On the strict record cell at terminal root z of date t and grade j relative to its start, all the starts have the same pair \(w(z)-(t,j)\). RECORD_CONES (4) with monotone summation as in its §8 shows that the signed trit part of each cell is
\[
            O_B((1+t)^{-B}U(z)^q/z)
\]
for every fixed B. The same holds after intersecting with an arbitrary interval. This proves its absolute summability after grouping by w, with bound \(O(D_C(q))\) by SECTIONS (1). The interval version permits summation in the order used in RECORD_CONES (20). That balance gives the total \(\nu D_C(q)\) after subtracting the correction, so the absolute sum of the correction is also \(O(D_C(q))\).

On a fixed line L, for each pair \((t,j)\), the contributing roots have to lie on the translated line \(L+(t,j)\). Thus SECTIONS (3) and the cell bound with \(B=4\) give the first estimate in (2) for the signed trit part. For the correction, on one level \(R=R_w\) use
\[
 1-(1-1/(2x))^{q-1}\ll\min(1,q/R),
\]
by \(x\gg R\). The proof of SECTIONS (4) with all integers and the exponent one in place of \(\rho\) gives \(q V(w)\ll e^{-c q/R}\). The extra factor \(\min(1,q/R)\) allows the same geometric summation on L. This finishes (2).

The two possible predecessors of x are \(2x\) and, when \(x\equiv2\pmod 3\), \((2x-1)/3\). The latter has survival \((1-1/(2x))U(x)\). Thus
\[
 V(a,b)=\tfrac12V(a+1,b)+\tfrac12 V(a+1,b+1)+J(a+1,b+1).           \tag{5}
\]
The row sum \(M(a)=\sum_b V(a,b)\) is bounded uniformly by
\[
 M(a)\ll \sum_{z\in C\cap E,\ a(z)\ge a} U(z)^q/z.
\]
Indeed each such root uses date \(t=a(z)-a\) and summing over j costs a bounded factor by RECORD_CONES (2). In particular M tends to zero at the positive end. Iterating (5), the error in row sum norm after r dates is exactly \(M(a+r)\). This proves (3) and the first line of (4). Dividing (5) by \(R_{a,b}\) changes the two coefficients to \(1/4,3/4\) and the coefficient of the last term to \(3/2\) when expressed with the new denominators. Sum over b and telescope. The row sum with these denominators tends to zero at both ends, since \(\min_{w(x)=(a,*)}P(x)\to\infty\) as \(|a|\to\infty\). This proves the rest of (1) and (4).

## 2. Cancellations in the entire interval of real powers

The two identities at exponents zero and one belong to the family
\[
 \sum_w R_w^{-s}J(w)=
    (2/3)^s\left(1-\frac{1+3^s}{2^{1+s}}\right)
                             \sum_w R_w^{-s}V(w),\qquad s>0 .       \tag{6}
\]
This follows by summing (5), with absolute convergence since \(R_w\ge x\) on the support. Thus the sign is positive at every \(0<s<1\), strictly negative at every \(s>1\). Strict convexity of \(((1/2)^s+(3/2)^s)/2\) gives both signs. In the limit \(s\downarrow0\), the vanishing scalar prefactor is compensated by a pole in the positive sum.

For a fixed q one more limit follows. For \(a\to-\infty\) the row of V in b is within \(o(1)\) in sum norm of
\[
                     \nu D_C(q) K(-a,-b)
\]
where K is zero outside its support. Indeed each fixed source in (3) yields a binomial row with a fixed date and grade shift. The sum norm difference from the unshifted row tends to zero by the unimodality and \(O((-a)^{-1/2})\) maximal atom of the binomial law, using Pascal's rule for fixed changes of date. Absolute summability of J proves the result. No uniform tail in the source dates as q varies is claimed.

## 3. A check independent of the survival at infinity

For any odd positive c prime to three replace the odd branch by \((3x+c)/2\). On a finite inverse tree of positive starts ending at z with a prescribed length and grade, use \(U_h(x)=x/(2^h3^{-Q_h(x)}z)\). Then (5) holds with the odd condition \(x\equiv2c\pmod3,\ 2x>c\) and factor \((1-c/(2x))^{q-1}\). Include all initial states at the chosen length, allowing earlier visits. One may take \(z=19,c=5\), including the nonstandard cycle \(19,31,49,76,38\). At a fixed length and grade containing at least one odd departure, \(R-x\ge c/3\), by keeping only the first displacement. Hence the single-level estimates for V and for the part of V restricted to a high-grade initial test still follow by strips and the parity dictionary. A test of t dates costs the exponent \(\rho\) for intervals of width at most \(2^t\) if the lower grade bound holds at every prefix through t. In the correction estimate on an unrestricted finite tree one need not assume \(x\gg R\). For \(x<R/2\) there is an extra factor \((x/R)^{q-1}\), which alone does not yield the factor \(q/R\) for fixed q and arbitrarily large R. Instead use \(1-(1-c/(2x))^{q-1}\ll_c q/x\) on valid odd entrances and sum \((x/R)^{q-2}\) directly.

The tree analogue checks the arithmetic only. The terminal-root density argument was applied to c equal to one. With fixed c the estimates here require no exceptional positivity of the integer one. [check_current.py](check_current.py) checks the finite recursion and the two example cycles for \(c=5\).
