# Uniform bounds for the ordinary minimum and maximal precursor weights

**PROPOSED written theorem, conditional on the cited analytic inputs.**
Use \(T(2u)=u,\ T(2u+1)=3u+2\), let \(q_j\) count odd departures
through j steps, and put
\[
   \alpha=\log_3 2,\qquad
   \kappa=1-H_2(\alpha)=0.050044\ldots ,
\]
where \(H_2\) is binary entropy in bits. Other unmarked logarithms
are natural. We take \(\eta=0.08873>\kappa\) for the following
uniform estimates. All scales are at least one.

* For \(M(x)=\min_{j\ge0}T^jx\),
  \[
   \boxed{\displaystyle
      \#\{1\le x\le X:M(x)\ge m\}\ll X m^{-\eta}.}                 \tag{1}
  \]
  The same bound holds for the union of all components whose
  least member is at least m. For every \(0<s<\eta\) the ordinary
  averages of \(M(x)^s\) are uniformly bounded.
* Any simple path of T has \(O(Y^{1-\eta})\) states in any interval
  I of Y consecutive positive integers.
  This bound also applies to **any set** on which T acts injectively
  and into itself, with one common constant. One may take all
  periodic points together with disjoint rays from every escaping
  component.
* Write \(H_y=\{x:T^j x=y\text{ for some }j\ge0\}\),
  \(m_y=\min H_y\), \(B(y)=\sup_X\#(H_y\cap[1,X])/X\).
  Take \(h^*(y)=\sup_{n\ge0} h_n(y)\) for the rows
  in [FLUX](FLUX.md), so \(h(y)\le h^*(y)\). Put
  \(W(y)=B(y)+h^*(y)\) at nonperiodic y, replacing the second
  term by \(\min(h^*(y),1)\) at periodic y. Then
  \[
  \begin{split}
    B(y)&\ll m_y^{-\eta}\qquad(y\ge1),\\
    h^*(y)&\ll m_y^{-\eta}\qquad(y\text{ nonperiodic}),\\
    \sum_{y\in I} W(y)&\ll Y^{1-\eta},\qquad
    \sum_{y\ge Y}\frac{W(y)}y\ll Y^{-\eta}.                       \tag{2}
  \end{split}
  \]
  Each output may choose its own date and source cutoff.

The translated interval estimate uses the [barrier count](../tensor/GAPS.md)
and [finite certificate](../tensor/SORTED.md), improving
the numerical constants in
[PR234, CARRY_MARGIN](https://github.com/GettysburgResearch/collatz/blob/1aec311038e8e896d6873e11f5689331ed4f4aeb/research/integer-fibres-20261212/bands/CARRY_MARGIN.md)
and [KERNEL (1)](https://github.com/GettysburgResearch/collatz/blob/1aec311038e8e896d6873e11f5689331ed4f4aeb/research/integer-fibres-20261212/bands/KERNEL.md)
with their dependencies, including the p-adic Subspace Theorem.
They give the individual trajectory estimate with \(0.06412\)
and obtain (1) with \(0.06411\) using a separate transfer theorem.
Here we retain the improved finite exponent in (1), include the maximal
estimates (2), and give the transfer directly. See also
[PR231, LABELS](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/LABELS.md)
for translated counts on forward invariant injective sets and
minimum tails with any exponent below \(0.06102\).
The constants here are ineffective. The record argument is adapted
from [PR231, RECORD_CONES §§1–6](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
We give the upper bound at any fixed slope below \(\alpha\) using
[TAO (1)](../harmonic/TAO.md) as the only additional analytic estimate.

## 1. The translated interval input

For \(Y\ge2\), set \(k=\lceil\log_2 Y\rceil\),
\(n=170k\). By [GAPS (1)](../tensor/GAPS.md) there is a fixed
\(\delta=\alpha\,10^{-7}>0\)
such that on every interval I of at most \(2^k\) positive integers,
\[
 \#\{z\in I:q_j(z)\ge\alpha j-\delta k\text{ for }1\le j\le n\}
           \ll Y^{1-\eta}.                                         \tag{3}
\]
The same argument at $n=8k$ gives $\eta=0.0840$.
[BALANCE (1)](../tensor/BALANCE.md) gives $\eta=0.07570$
using only the date $\lfloor41k/25\rfloor$.
[TEN (1)](../tensor/TEN.md) gives $\eta=0.07022$
with a shorter barrier and fewer moment inputs.
[SIXTH (1)](../tensor/SIXTH.md) gives $\eta=0.06770$
using the barrier through $k+2\lfloor k/5\rfloor$.
[FOURTH (1)](../tensor/FOURTH.md) gives $\eta=0.06618$
using only dates $\lfloor k/3\rfloor$ and
$k+\lfloor k/3\rfloor$. [FOLD (1)](FOLD.md) gives (3) with
$\eta=0.06538$ and the same $\delta$ without that certificate.

We record two further alternative inputs. For **any** \(0<\eta<\kappa\)
take \(n=k\), choose \(\delta>0\) small, and use the binomial
tail for \(q_k\ge(\alpha-\delta)k\) on a full parity period.
One can also use [PR231, SOURCE (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/proportional/SOURCE.md)
for any \(0<\eta<\kappa(1+c)\) with \(0<c<1\) admissible there
for fixed \(D=1,c_0=1/16\). Fix \(0<c'<c\) with
\(\kappa(1+c')>\eta\), set \(n=\lfloor(1+c')k\rfloor\),
and choose \(\delta\) sufficiently small.
Indeed SOURCE gives \(O(2^{K-\kappa N})\) starts in any interval of
\(2^K\) consecutive positive integers satisfying strict
\(q_i>\alpha i\) up to date N, whenever \(K\le N\le(1+c)K\).
Use modulus one at both ends. The strict inequalities suffice
for no descent by the nonnegative affine correction. The word count
needed for this upper bound follows even from the last binomial tail.

Take \(\ell=1+\lfloor\delta k/(1-\alpha)\rfloor\). On each class
of z modulo \(3^\ell\), choose the same \(a\in[0,3^\ell)\) integral
such that \(w=z+a2^n\equiv-1\bmod 3^\ell\). Put
\[
                  x=2^\ell (w+1)/3^\ell-1 .
\]
This is positive, has \(\ell\) initial odd departures and satisfies
\(T^\ell x=w\), by the identity \(T(u)+1=3(u+1)/2\) for odd u.
The next n parities agree with those from z. Hence every retained
z gives a strict word through \(N=n+\ell\) from x. On each class
the transformation is injective and the images fit in a translated
interval of length \(2^K\) for \(K=\lceil k-\ell\log_2(3/2)\rceil\).
No bound on the left endpoint is required. Take \(\delta\)
sufficiently small that for large k both \(K\le N\le(1+c)K\)
and \(\kappa n-(1-\kappa)\ell\ge\eta k\).
Summing the preceding estimate on the \(3^\ell\) classes costs
\[
          O(3^\ell 2^{K-\kappa N})
             =O(2^{k+\ell-\kappa(n+\ell)})=O(Y^{1-\eta}).
\]
This gives (3) under the alternative proportional input.

Choose a fixed \(1/2<\beta<\alpha\) sufficiently close to
\(\alpha\) that \((\alpha-\beta)n\le\delta k\) and, writing
\(\gamma=\log2-\beta\log3>0\), that \(e^{\gamma n}\ll Y^{1/4}\).
In particular (3) applies to all starts satisfying
\(q_j\ge\beta j\) through n.

## 2. One record cone

Put \(D_j=\beta j-q_j\). For terminal y let \(A_y(t,q)\) be
the starts x with \(T^t x=y,\ q_t=q\) and \(D_t>D_i\)
for all \(0\le i<t\), including the empty path. Write
\[
    R=2^t3^{-q},\qquad L_y(t,q)=\# A_y(t,q)/R .
\]
Every nonempty suffix of such a word has odd fraction below
\(\beta\). Thus \(R\ge e^{\gamma t}\) and \(R(y-C_\beta)\le x\le Ry\)
on a nonempty cell. Indeed the additive corrections at the end
sum to at most \(C_\beta=\tfrac12\sum_{l\ge0}e^{-\gamma l}\).

We claim uniformly in y that
\[
             \#\big((\bigcup_{t,q} A_y(t,q))\cap[1,X]\big)
                        \ll X/y .                                 \tag{4}
\]
Use \(d(x)=3\mathbf1_{x\equiv2\bmod3}-1\). For every B,
\[
     E_y(t,q):=\frac1{2R}\left|\sum_{x\in A_y(t,q)}d(x)\right|
                          \ll_B(1+t)^{-B}.                         \tag{5}
\]
Here and below constants can depend on \(\beta\).
For large t take \(r=\lfloor a t\rfloor\) with a small enough
that \(2^r/R\) is exponentially small on any nonempty cell.
If \(D_t\le b t\) for sufficiently small fixed \(b>0\),
then \(q_r>\beta r-bt>(1/2+\epsilon)r\) for some fixed
\(\epsilon>0\). Complete periods on the enclosing interval
give an unsigned count \(O(R e^{-c_1 t}+2^r)\).
Otherwise take \(r'=\lfloor a't\rfloor\) with
\(0<a'<\min(a,b)\). The record inequalities through \(r'\)
hold automatically for paths with the specified final grade,
so membership is a test of \((q_{r'},T^{r'}x)\).
Apply TAO (1) on subintervals of length \(2^{r'}\) and bound
one remainder trivially. This proves (5).

Prepending an even step contributes half the old normalized weight.
An odd step contributes at most three halves when \(x\equiv2\bmod3\)
and zero otherwise. Thus
\[
 L_y(t+1,q)\le\tfrac12(L_y(t,q)+L_y(t,q-1))+E_y(t,q-1).
\]
Iteration bounds L by a convolution of the fair binomial kernel
\(2^{-t}\binom tq\) with the initial unit mass and the shifted E.
The latter have bounded total mass by (5). The kernel has uniformly
bounded mass in any strip \(s\le t\log2-q\log3<s+1\). Indeed
there are boundedly many q per t, and at \(t\ge1\) the Gaussian
binomial bound gives \(O(t^{-1/2}e^{-c_2(t-s/\nu)^2/t})\) with
\(\nu=\log2-\frac12\log3\). This sums uniformly by splitting
at half and twice \(s/\nu\) for positive s. The same strip bound
holds for L. If \(y\ge2C_\beta\), a contributing cell has
\(R\le2X/y\). Sum \(R L_y(t,q)\) on successive unit strips down
from this upper log bound. The geometric sum proves (4), which
is trivial for smaller y.
We also have \(\sum_q L_y(t,q)\ll1\) uniformly in t,y,
by the same convolution using binomial row sums.

## 3. Ordinary minima and simple paths

For \(M(x)\ge m\) we have
\[
   \gamma j+(\log3)D_j=\log(2^j3^{-q_j})
         \le \log(x/m)+j/(3m)
\]
by multiplying the real step corrections. Assume \(m>1/\gamma\),
as smaller m are harmless. At the **first** global maximum of D
the vertex y is at least m. The preceding part belongs to its
record cone, and \(q_i(y)\ge\beta i\) for every i. In each dyadic
octave \([Y,2Y)\) there are \(O(Y^{1-\eta})\) candidates by (3).
Apply (4) at each one and sum the geometric tail to get (1).
The moment assertion follows by another dyadic sum.

For clarity we give the translated compression of KERNEL §5 for
the full class in the statement. Let \(F(Y)\) be the supremum
of the count on any interval I of Y integers over all finite
simple paths and all the injective sets above. Use n from §1.
On a finite path discard the last n starts. Unless (3) applies,
there is a first date \(r\le n\) with \(R_r=2^r3^{-q_r}>Y^a\)
for a sufficiently small fixed \(a>0\). At that date
\(Y^a<R_r\le2Y^a\), so \(q_r\) is determined by r. We have
\[
        T^r x=\frac x{R_r}+
             \sum_{\substack{i<r\\T^i x\ {\rm odd}}}
                      \frac{R_{i+1}}{2R_r}\in I/R_r+[0,n].
\]
This width estimate is independent of the left endpoint. Each fixed
date shift is injective on the selected states. Consequently
\[
        F(Y)\le n+O(Y^{1-\eta})+nF(\lceil Y^{1-a}+n+2\rceil).
\]
Iteration gives \(F(Y)\ll Y^{1-\eta}\) since
\((n+1)Y^{-a(1-\eta)}\to0\). In particular the reciprocal sum
of states at least Y on any simple path is \(O(Y^{-\eta})\).

In particular [PR234, HEAT (1)](https://github.com/GettysburgResearch/collatz/blob/1aec311038e8e896d6873e11f5689331ed4f4aeb/research/integer-fibres-20261212/bands/HEAT.md)
holds for every subset of the union of \(X^b\) prescribed trajectories,
for any fixed \(0<b<\eta\). Each orbit's set of distinct states is
covered by a simple path. For \(Y\ge X^{1-u}\) take \(u>0\)
small enough that \(b/(1-u)<\eta\). The count \(O(X^bY^{1-\eta})\)
then saves a power of Y. This permits the uniform entrance
conclusions there with that note's additional inputs.

## 4. Precursors and the stationary row

Cut any finite trajectory ending at y at the first maximum of D
up to that endpoint. The cut state z belongs to \(H_y\) and
reaches y after some r with \(q_i(z)\ge\beta i\) for every
\(1\le i\le r\). Denote this relation by \(z\leadsto y\).
Thus (4) bounds the count of precursors through X by
\(CX\sum_{z\leadsto y}1/z\).

In \([Z,2Z)\), use the n of §1 at scale Z. For \(r\ge n\)
there are \(O(Z^{1-\eta})\) candidate z by (3), even with the
endpoint unspecified. For \(r<n\) use the short segment estimate
suggested by the harmonic calculation. At fixed r and \(q=q_r(z)\),
\[
       0\le 2^r3^{-q}y-z
          =\sum_{\substack{0\le i<r\\T^i z\ {\rm odd}}}
               2^i3^{-q_{i+1}(z)}
          \ll_\beta e^{\gamma r}\ll Z^{1/4}.                       \tag{6}
\]
There are \(O(n^2)\) pairs. Their total count also fits the
bound \(O(Z^{1-\eta})\). Summing octaves above \(m_y\) proves
the precursor estimate in (2).

If y is nonperiodic, for any \(z\leadsto y\) the date r is unique.
In \(h_n(y)\), paths cut at z therefore use cells at the one
duration \(t=n-r\). On such a cell \(U_t(x)/x=1/(Rz)\).
The remaining survival weight is at most one. The binomial row
bound at the end of §2 now gives
\[
     h^*(y)\ll\sum_{z\leadsto y}1/z\ll m_y^{-\eta}.
\]
Equivalently \(h^*(y)\ll(\Lambda_y/y)^\eta\), where
\(\Lambda_y=\sup_{T^j x=y}3^{q_j(x)}2^{-j}\).
Indeed this multiplier equals \(yU_j(x)/x\) and the survival
product is bounded below uniformly on simple paths by §3.

To sum \(W(y)\) over nonperiodic \(y\in I\), sum first over z.
In a z-octave the long case \(r\ge n\) costs
\(O(Z^{-\eta}Y^{1-\eta})\) by (3) and the translated count of §3
along the nonperiodic part of each path.
For \(r<n\), at each pair \(r,q\), the set of possible z lies
in an interval of length \(O(Y Z^{1/4})\) by (6) since
\(2^r3^{-q}\le e^{\gamma r}\). Each z determines y at this date.
The octave thus costs \(O((1+\log Z)^2\min(1,YZ^{-3/4}))\).
This sums to \(O((1+\log Y)^3)\). The bounded octave with \(Z=1\)
can simply use the long case without (3). Finally the set of all
periodic vertices satisfies §3, and W is bounded by two there.
This proves the interval estimate. Dyadic summation proves the
reciprocal tail. No uniform bound on h itself on cycles is used.

These bounds leave open both a fixed exceptional minimum and a
fixed escaping ray. Along such a ray \(m_y\) stays bounded and the
reciprocal sum of the states is already finite.

[Finite checks](check_floor.py) cover the translated interval
construction, record cuts and the elementary cell inequalities.
They do not check any asymptotic or the proportional input.
