# Beyond the binary entropy exponent for the ordinary minimum

**PROPOSED written theorem, conditional on the cited analytic inputs.**
Use \(T(2u)=u,\ T(2u+1)=3u+2\), let \(q_j\) count odd departures
through j steps, and put
\[
   \alpha=\log_3 2,\qquad
   \kappa=1-H_2(\alpha)=0.050044\ldots ,
\]
where \(H_2\) is binary entropy in bits. Other unmarked logarithms
are natural. We obtain an exponent \(\eta>\kappa\) for the following
uniform estimates. All scales are at least one.

* For \(M(x)=\min_{j\ge0}T^jx\),
  \[
   \boxed{\displaystyle
      \#\{1\le x\le X:M(x)\ge m\}\ll X m^{-\eta}.}                 \tag{1}
  \]
  The same bound holds for the union of all components whose
  least member is at least m. For every \(0<s<\eta\) the ordinary
  averages of \(M(x)^s\) are uniformly bounded.
* Any simple path of T has \(O(Y^{1-\eta})\) states at most Y.
  This bound also applies to **any set** on which T acts injectively
  and into itself, with one common constant. One may take all
  periodic points together with disjoint rays from every escaping
  component.
* Write \(H_y=\{x:T^j x=y\text{ for some }j\ge0\}\),
  \(m_y=\min H_y\). For the row h in [FLUX](FLUX.md),
  \[
  \begin{split}
    \#(H_y\cap[1,X])&\ll X m_y^{-\eta} \qquad(y\ge1),\\
    h(y)&\ll m_y^{-\eta}\qquad(y\text{ nonperiodic}),\\
    \sum_{\substack{y\ge Y\\y\ {\rm nonperiodic}}}\frac{h(y)}y
      +\sum_{y\ge Y}\frac{\min(h(y),1)}y &\ll Y^{-\eta}.           \tag{2}
  \end{split}
  \]

The proportional input is [PR231, SOURCE (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/proportional/SOURCE.md)
with its stated dependencies, including the p-adic Subspace Theorem.
We may take **any** \(0<\eta<\kappa(1+c)\) with \(0<c<1\)
admissible there for fixed \(D=1,c_0=1/16\). The onset is ineffective.
Without the proportional input the elementary parity bijection gives
all \(0<\eta<\kappa\) in the same proof. The record argument is adapted
from [PR231, RECORD_CONES §§1–6](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
We give the upper bound at any fixed slope below \(\alpha\) using
[TAO (1)](../harmonic/TAO.md) as the only additional analytic estimate.

## 1. Prepending odd steps on translated intervals

Fix \(0<c'<c\) such that \(\kappa(1+c')>\eta\).
For \(Y\ge2\), set \(k=\lceil\log_2 Y\rceil\),
\(n=\lfloor(1+c')k\rfloor\). There is a fixed \(\delta>0\)
such that on every interval I of at most \(2^k\) positive integers,
\[
 \#\{z\in I:q_j(z)\ge\alpha j-\delta k\text{ for }1\le j\le n\}
           \ll Y^{1-\eta}.                                         \tag{3}
\]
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
This proves (3). In the elementary version take \(n=k\) and use
the binomial tail for \(q_k\ge(\alpha-\delta)k\) on a full period.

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

Let \(F(Y)\) be the supremum of the count at most Y over all
finite simple paths and all the injective sets in the statement.
Use n from §1. On a finite path discard the last n starts.
For the others with \(x\le Y\), if the next n steps stay at
least \(Y^{1-a}\) including x, then
\[
       (\alpha j-q_j(x))\log3
               \le a\log Y+n/(3Y^{1-a}) \quad (1\le j\le n).
\]
Take \(a>0\) small enough for (3). All remaining starts have a
date from zero to n with state below \(Y^{1-a}\). Each fixed
date shift is injective. Consequently
\[
        F(Y)\le n+O(Y^{1-\eta})+(n+1)F(Y^{1-a}).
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

If y is nonperiodic, the sets of precursors at distinct dates
are disjoint. By the endpoint identity of [FLUX](FLUX.md),
\[
 \sum_{j<N} h_j(y)\le
    \sum_{\substack{x\in H_y\\x\le2^Ny}}\frac1x
     \ll (1+N+\log y)\sum_{z\leadsto y}\frac1z .
\]
Divide by N and take the limit. This proves the bound on h.
Equivalently \(h(y)\ll(\Lambda_y/y)^\eta\), where
\(\Lambda_y=\sup_{T^j x=y}3^{q_j(x)}2^{-j}\).
Indeed this multiplier equals \(yU_j(x)/x\) and the survival
product is bounded below uniformly on simple paths by §3.

To sum \(h(y)/y\) over nonperiodic \(y\ge Y\), sum first over z
in the bound just proved. In a z-octave the long case \(r\ge n\)
costs \(O(Z^{-\eta}Y^{-\eta})\). Use the count from (3) and the
reciprocal bound of §3 along the nonperiodic part of each path.
For \(r<n\), one has \(y\ge z e^{-\gamma r}\gg Z^{3/4}\).
Even allowing all z the octave costs \(O((1+\log Z)/\max(Y,Z^{3/4}))\).
This sums to \(O((1+\log Y)^2/Y)\). Finally the set of all periodic
vertices satisfies the injectivity condition of §3, proving the
last estimate of (2). No uniform bound on h itself on cycles
is used here.

These bounds leave open both a fixed exceptional minimum and a
fixed escaping ray. Along such a ray \(m_y\) stays bounded and the
reciprocal sum of the states is already finite.

[Finite checks](check_floor.py) cover the translated interval
construction, record cuts and the elementary cell inequalities.
They do not check any asymptotic or the proportional input.
