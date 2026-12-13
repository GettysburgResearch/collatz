# A sharp inverse-square tail for the ternary density

**PROPOSED written theorem.** On the ternary integers with Haar
probability m, take \(R_n,W_k,D\) of [VARIATION](VARIATION.md).
Thus \(W_k\) is the density of the geometric-gap law at depth k,
\(R_n\) the row for n raw steps, and D their common pointwise
limit. We obtain a sharp weak \(L^2\) bound,
\[
 \boxed{\displaystyle
              m\{D>x\}\asymp x^{-2}\qquad(x\ge1).}                \tag{1}
\]
The upper estimate also holds on every trit cylinder B after
normalizing by the average. In detail,
\[
     m\left\{z\in B:D(z)>x\fint_B D\,dm\right\}
                                   \ll m(B)x^{-2}\quad(x\ge1).   \tag{2}
\]
Here and below an identically zero average gives an empty
exceptional set up to a null set.

There are corresponding sharp orders for the finite moments.
For any \(0<p<2\), \(\int W_k^p\,dm\asymp_p1\) and
\(\int R_n^p\,dm\asymp_p1\). At and above two,
\[
 \boxed{\begin{aligned}
 \int W_k^2\,dm&\asymp1+k,&\qquad
 \int R_n^2\,dm&\asymp1+n,\\
 \int W_k^p\,dm&\asymp_p
                 \left(\frac{3^{p-1}}{2^p-1}\right)^k,&
 \int R_n^p\,dm&\asymp_p
                 \left(\frac{1+3^{p-1}}{2^p}\right)^n
                 &&(p>2).
 \end{aligned}}                                                    \tag{3}
\]
In fact each order in (3) gives a finite positive limit on
division. At two, the geometric row has leading constant
**four thirds** that of the raw row, see §7. The same raw
constant determines the exact tail equivalent in §8.
All constants are independent of the depths. The \(p>2\)
estimates are elementary. The other estimates use the comparison
in VARIATION, hence the analytic input of [TAO](TAO.md).
These are Haar estimates. They do not give a vanishing upper
bound along a prescribed positive trajectory.

## 1. A decomposition by the number of odd bits

Use binary words w in chronological order, of length t, grade q
and slope \(a_w=3^q2^{-t}\). Legality at z is the single
congruence in VARIATION §1 of measure \(3^{-q}\). A **root**
is a word with \(q_i\ge\beta i\) in all its prefixes, where
\(\beta=11/20\). Put
\[
       F_j(z)=\sum_{\substack{w\ \mathrm{root}\\q(w)=j}}
                 a_w\mathbf1_{w\ \mathrm{legal\ at}\ z},\qquad
       S_j=\sum_{i=0}^j F_i .
\]
Thus \(F_0=1\). With \({\cal F}_j\) the first j trits,
\(F_j\) is \({\cal F}_j\)-measurable. By
[VARIATION (7)–(8)](VARIATION.md), on units
\[
  S_j\asymp W_j,\qquad S_\infty\asymp D,\qquad
              S_{\lfloor\beta n\rfloor}\ll R_n\ll S_n .           \tag{4}
\]
For the last relation use \(\beta t\le q\le t\) on roots.
On nonunits \(S_j=1\), so \(W_j\ll S_j\) holds everywhere.
The martingale property gives \(W_j\le3W_{j-1}\), and hence
\(S_j\ll S_{j-1}\) for \(j\ge1\).

An important fact is the conditional estimate
\[
       \mathbb E(F_{j+h}\mid{\cal F}_j)\ll e^{-c h} S_j
                                   \qquad(h\ge1).                \tag{5}
\]
To prove this write a root of grade \(j+h\) as a prefix u
of grade h and a suffix v of grade j, cutting for instance
immediately after the h-th odd bit. Then u is a root.
Allow all words v. On a trit cylinder of depth j legal for v,
\(I_v z\) is Haar distributed, because its affine scale is
a unit times \(3^{-j}\). Summing over v therefore bounds
the conditional expectation by \(2W_j\int F_h\,dm\).
Now \(\int F_h\,dm\) is the sum of \(2^{-t}\) over root words
of grade h. At each \(t\ge h\) such words require at least
\(\beta t\) ones, so the fair binomial tail proves (5).

## 2. A tilted estimate on individual words

Let \(\mathbb P_*\) be the law of independent chronological
bits of mean \(3/4\), so the probability of w as a prefix is
\(3^q4^{-t}=a_w2^{-t}\). Let \(a_i\) be the slope through
bit i on this random path, with \(a_0=1\). Define
\[
         V_w=\tfrac12\sum_{1\le i\le t:\ w_i=1}a_i^{-1}
\]
using indices beginning at one. This is the normalized real
intercept of [SPECTRUM §2](SPECTRUM.md). For some
\(\epsilon>0\), uniformly in real b, we claim
\[
 \sum_{t\ge0}\mathbb E_*
 \left[(1+V_w)^{1+\epsilon}
       \mathbf1_{\{w\ \mathrm{root},\ b\le\log a_t<b+1\}}\right]
                                 \ll1 ,                           \tag{6}
\]
where w denotes the prefix of length t. Logs in this section
are natural.

The walk \(\log a_t\) has positive drift
\(\mu=\tfrac34\log3-\log2\). Its expected occupation of any
unit interval is bounded uniformly, also when restarted at
any point. Indeed the binomial bound at \(t\ge1\) gives
\(O(t^{-1/2}\exp(-c(t-b/\mu)^2/t))\) for the probability
of the stated interval. The sum is bounded by splitting at
half and twice \(b/\mu\) for positive b and using a Gaussian
sum in between. For nonpositive b use exponential decay.

By weighted Hölder with summable weights \((i+1)^{-2}\),
taking \(0<\epsilon<1\),
\[
       (1+V_w)^{1+\epsilon}
                \ll_\epsilon\sum_{i=0}^t(i+1)^2 a_i^{-1-\epsilon}.
\]
In the i-th term retain only the root condition \(q_i\ge\beta i\).
Condition on those i bits. The sum over \(t\ge i\) of the
remaining interval probabilities is bounded by the occupation
estimate. Finally
\[
   \mathbb E_*[a_i^{-1-\epsilon}\mathbf1_{q_i\ge\beta i}]
                  \le 2^{\epsilon i}\Pr\{\mathrm{Bin}(i,1/2)
                                                  \ge\beta i\}.
\]
This is the exact change of measure by \(a_i^{-1}\) followed
by \(a_i^{-\epsilon}\le2^{\epsilon i}\). For \(\epsilon\)
small enough this decays exponentially. This proves (6).

## 3. Sharp tail for the sum over all grades

First we prove the summable distribution bound
\[
                \sum_{j\ge0}m\{F_j>x\}\ll x^{-2}\qquad(x>0).      \tag{7}
\]
Group the words of \(F_j\) by
\(2^l\le1+V_w<2^{l+1}\), \(l\ge0\).
At a fixed slope there are at most \(C2^l\) words in such
a group legal at any one z, by spacing in SPECTRUM §2.
The slopes at fixed j form a geometric progression with
ratio two. Thus the part with \(a_w<B\) in this group is
at most \(C'2^l B\), pointwise in z.

Take \(c_l>0\) proportional to \((1+l)^{-2}\), summing to
one, and set \(B_l=c_l x/(2C'2^l)\). If \(F_j>x\),
some group l has contribution \(>c_l x/2\) from slopes
\(a_w\ge B_l\). Markov's inequality and legality give
\[
   \sum_j m\{F_j>x\}
     \le \sum_l\frac{2}{c_l x}
       \sum_{\substack{w\ \mathrm{root},\ 1+V_w\ge2^l\\
                       a_w\ge B_l}} 2^{-|w|}.
\]
Replace \(2^{-|w|}\) by \(\mathbb P_*(w)/a_w\).
On the successive unit intervals of \(\log a_w\) above
\(\log B_l\), (6) gives a geometric series bounded by
\(C B_l^{-1}2^{-l(1+\epsilon)}\) for the inner sum.
After substitution the sum is \(O(x^{-2})\) as claimed.

For \(x>1\) let \(\tau\) be the first grade with \(S_\tau>x\),
infinite if absent. At a finite crossing \(S_\tau\ll x\)
by (4) and the bounded one-step ratio. Equation (5) gives
\[
 \int_{\tau<\infty}\sum_{j>\tau+H} F_j\,dm
                      \ll e^{-cH}x\,m\{\tau<\infty\},
                       \qquad H\ge0 .                            \tag{8}
\]
Indeed apply (5) on each event \(\{\tau=i\}\) and sum.

Fix a large constant H and let \(\delta=1/(2H+2)\).
If no \(F_j>\delta x\) occurs, then at a crossing
\(S_{\tau+H}\le3x/2\). Hence by (7)–(8)
\[
 m\{S_\infty>2x\}
     \le C_\delta x^{-2}+\tfrac18 m\{S_\infty>x\}
\]
for H sufficiently large. Iteration yields the upper bound
\(m\{S_\infty>x\}\ll x^{-2}\).

For the lower bound retain chronological prefixes of the
tilted walk that are roots and whose slopes first reach
\(2x\), with length at most k. There are constants \(c_0,c_1>0\)
such that for all large k and \(1<x\le e^{c_0 k}\) their
total tilted probability is at least \(c_1\).
Indeed there is positive probability that \(q_i-\beta i\)
never becomes negative: prescribe a long initial run of
ones and use the exponential moment estimate for negative
deviations on the remaining steps. Also \(\log a_k\ge
\mu k/2\) except on an exponentially small event. Take
\(c_0<\mu/2\).

Every retained word has \(2x\le a_w<3x\) and belongs
to some \(F_j\) with \(j\le k\). Thus
\[
     \sum_{j\le k}\int F_j\mathbf1_{F_j>x}\,dm
          \ge\sum_{w\ \mathrm{retained}}2^{-|w|}
          \ge c_1/(3x).
\]
On the other hand that sum is at most
\(C x\,m\{\tau\le k\}\) by \(S_\tau\ll x\)
and (8) restricted to \(\tau\le k\), with \(H=0\).
This proves
\[
       m\{S_k>x\}\gg x^{-2}
                         \qquad(1<x\le e^{c_0 k}).                \tag{9}
\]
The matching upper bound holds at all x. By (4) and the
fact that \(S_j=1\) on nonunits, this proves (1).
It also gives the finite moment estimates through \(p=2\).
Indeed integrate the tail up to \(e^{c_0 k}\) for the lower
bound at two, and use \(W_k\le3^k\) and \(R_n\ll S_n\ll 3^n\)
for the upper bound there. At smaller positive powers the
uniform lower bounds on units suffice.

## 4. Relative distribution on cylinders

For \(B\) a cylinder of depth k and \(E\subset B\) measurable,
we have
\[
       \int_E D\,dm
                   \ll\sqrt{m(E)m(B)}\,\fint_B D\,dm.             \tag{10}
\]
Indeed the global upper bound in (1) integrated over any
subset G gives \(\int_G D\,dm\ll\sqrt{m(G)}\).
On B expand \(W_{k+j}\) at the last k geometric gaps.
Each suffix v involved begins with an odd bit if \(k>0\);
its coefficient is \(a_v\), and the remaining factor is
\(W_j(I_v z)\). Legality of v is constant on B, and
\(I_v\) sends normalized Haar there bijectively to Haar.
These coefficients sum to \(W_k(B)\). We may pass to D
on both sides in \(L^1\) on B, by
[VARIATION §4](VARIATION.md), since the sum of coefficients
is finite. Apply the global subset bound to each term on E.
This gives (10) since \(W_k(B)=\fint_B D\,dm\).
Taking E to be the exceptional set proves (2).
Consequently every finite point of D is an \(L^p\) Lebesgue
point for \(1\le p<2\). Indeed the cylinder averages at such
a point are bounded by convergence. Thus (2) gives uniform
integrability of the p-th powers on the successive normalized
cylinders. Use the averaged absolute convergence of VARIATION (4).

## 5. Moments above two

Fix \(p>2\) and put
\[
         b=(3^{p-1}/(2^p-1))^{1/p},\qquad
         c=((1+3^{p-1})/2^p)^{1/p}.
\]
Both exceed one: \(3^{p-1}>2^p-1\) follows for \(p>2\)
by comparing logarithmic derivatives and equality at two.
For the lower estimates retain the diagonal terms using
\((\sum x_i)^p\ge\sum x_i^p\) on nonnegative summands.
Indeed over all words of grade k the sum of \(a_w^p3^{-k}\)
is \(b^{pk}/(1-2^{-p})\), by the binomial series. The factor one half
in the definition of \(W_k\) contributes \(2^{-p}\) to the
corresponding diagonal bound. Over all words of length n the sum of \(a_w^p 3^{-q(w)}\) is \(c^{pn}\).

For the upper estimates choose a new slope
\(\beta'>\alpha=\log_3 2\) sufficiently close that
\[
                 3^{1-\alpha/\beta'}<b,\qquad
                 3^{\beta'}/2<c .
\]
Use the strict prefix and root suffix cut with score
\(\beta' t-q\). In a root, \(V_w\) is bounded by an absolute
constant depending on \(\beta'\), since every prefix of length
i has slope at least \((3^{\beta'}/2)^i\). At fixed length
and grade, spacing gives bounded multiplicity at any z.
At fixed grade or at fixed length the possible slopes are
geometrically separated. Consequently the sum of root
weights at a given grade k or length n has p-norm
\(O_p(b^k)\) or \(O_p(c^n)\), respectively. Indeed its
p-th power is bounded by a constant times the sum of
individual p-th powers by summing down from the largest
present slope. Integrate and use the diagonal computations.

The weight of all strict prefixes at fixed grade j and
endpoint is
\(O((1+j)^5 3^{(1-\alpha/\beta')j})\).
At length t the analogous bound is
\(O((1+t)^5(3^{\beta'}/2)^t)\).
To verify both bounds apply exactly the zero drift cut of
[SPECTRUM §2](SPECTRUM.md) within each strict prefix.
Every suffix there has grade less than \(\beta'\) times
its length, so the slope of any suffix of grade at most j
or length at most t is bounded by the respective exponential
factor. The spacing argument and the tail at lengths \(>16j\)
are unchanged. These upper bounds hold also on nonunits.

Finally sum over possible cuts using triangle inequality
in \(L^p\). For instance the geometric row costs at most
\[
      C_p\sum_{j=0}^k (1+j)^5 3^{(1-\alpha/\beta')j} b^{k-j}
                                    \ll_p b^k .
\]
The raw estimate follows identically using c and the raw
strict-prefix bound. This proves (3).

## 6. A sharp tail also for a single path

For comparison with
[PR225, Ternary maximum](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/TERNARY_MAXIMUM_AND_RATIONAL_LEBESGUE_VALUES.md),
on units consider the maximum real intercept
\[
        B(z)=\sup_w F_w(0)
             =\sup_w a_w V_w .
\]
Use only chronological gap words w, meaning binary words
beginning with one or empty, legal at z and with \(I_w z\)
a ternary unit. This agrees with the unit restriction on
every inverse gap since the image after any complete gap is
automatically a unit. Extend B by zero on nonunits and write
\(B_k\) for the same maximum through k gaps. A supremum
suffices throughout. PR225 gave the \(L^p\) estimate for
\(1<p<2\) and \(L^p\) differentiation at rational nonpoles.
We have
\[
         m\{B>x\}\asymp x^{-2},\qquad
         \dim\{B=\infty\}=H_2(\log_3 2),                          \tag{11}
\]
the first assertion for \(x\ge1\). Both assertions also hold
for the supremum of the slopes over the same words.

Indeed \(B\ll D\) by [VARIATION (10)](VARIATION.md).
For each nonempty word in this supremum,
\(a_w V_w\ge a_w/3\) from its first odd departure, so the
slope supremum has the same upper bound on units. For the
lower bound in measure retain the first slope crossings
in §3 now at \(4x\) instead of \(2x\). A nonempty root begins
with one. Restrict its cylinder to unit inverse input, retaining
two thirds of the measure. On the union E of the retained sets
both maxima exceed x. The calculation before (9) gives
\[
  \int_E D\,dm\gg\sum_{w\ \mathrm{retained}}
      a_w\,\tfrac23 3^{-q(w)}\gg1/x
\]
by \(D\gg S_\infty\) on units, even in the presence of
overlaps. The upper estimate in (1) bounds the integral
by \(O(\sqrt{m(E)})\), proving the matching lower bound.

For dimension use the coding of [SPECTRUM §4](SPECTRUM.md)
at \(r=\alpha\). Almost surely the sampled slopes reach
arbitrarily high levels, with each first crossing obtained
by adding a one on the left. At every finite prefix the
inverse input is a unit, because the remaining infinite
backwards sequence contains an odd bit. Thus both suprema
are infinite on a set of dimension at least \(H_2(\alpha)\).
The upper bound follows from \(D=\infty\) there.

There is also endpoint differentiation of the maximum
in weak \(L^2\). For fixed unit y with \(D(y)<\infty\), put
\[
  C_k=\{z:z\equiv y\bmod3^{k+1}\},\qquad
  \|f\|_{2,\infty;C_k}^2
      =\sup_{t>0} t^2\,m\{z\in C_k:|f(z)|>t\}/m(C_k).
\]
Then
\[
 \sum_{k\ge0}\|B-B_k(y)\|_{2,\infty;C_k}^2\ll D(y)^2,\qquad
             \|B-B(y)\|_{2,\infty;C_k}\longrightarrow0.           \tag{12}
\]
In particular every positive ordinary unit is covered.
To see this, all k-gap words and the extra unit restriction
at their inverse inputs are fixed on \(C_k\), and
\(B_k(z)=B_k(y)\) there. Splitting off these last k gaps
in any longer path gives
\[
         0\le B(z)-B_k(y)\le\sup_{w} a_w B(I_w z)
\]
where w ranges over the permitted k-gap words at y.
Each inverse input under normalized Haar on \(C_k\)
is Haar on a single residue class modulo three, so (11)
and the union bound give a squared weak norm at most
\(C\sum_w a_w^2\).

Finally the sum of squared slopes over **all** legal binary
words at y is \(O(D(y)^2)\). At each length n the sum of
slopes is \(R_n(y)\ll D(y)\). The largest slope there is
at most
\[
     \sum_{\substack{v\ \mathrm{legal\ root\ at}\ y\\|v|\le n}}
                (3^\beta/2)^{n-|v|}a_v
\]
by the strict prefix decomposition at \(\beta=11/20\).
Summing over n costs \(O(S_\infty(y))\), proving the claim.
The k-gap words above are disjoint lists as k varies, so
the sum bound in (12) follows. Since \(B_k(y)\uparrow B(y)\)
is finite, the limit follows by separating the constant
difference. The same reasoning applies to the slope supremum.

## 7. Leading constants and the mean square of an increment

There is a finite \(K>0\) with
\[
 \boxed{\displaystyle
 \begin{aligned}
   \lim_n\frac1n\int R_n^2\,dm &= K,\\
   \lim_k\frac1k\int W_k^2\,dm &=
       \lim_k\int(W_{k+1}-W_k)^2\,dm=\tfrac43 K .
 \end{aligned}}                                                    \tag{13}
\]
Thus the mean square of a single geometric increment stays
away from zero even though the sum of their first absolute
moments is finite.

Write
\[
     A f(z)=\tfrac12 f(2z),\qquad
     C f(z)=\tfrac32\mathbf1_{z\equiv2\bmod3}
                          f((2z-1)/3),\qquad
     C_g=A^{g-1}C\quad(g\ge1).
\]
The rows obey
\(R_{n+1}=A R_n+C R_n\) and
\(W_{k+1}=\sum_{g\ge1} C_g W_k\). These follow by removing
the last bit or the last gap. By change of variables, for
nonnegative f and \(p\ge1\),
\[
 \int((Af)^p+(Cf)^p)\,dm=\frac{1+3^{p-1}}{2^p}\int f^p\,dm,
 \quad
 \sum_{g\ge1}\int(C_g f)^p\,dm=\frac{3^{p-1}}{2^p-1}\int f^p\,dm .
\]
For \(p>2\) this already proves that both ratios in the
second line of (3) are nondecreasing in depth. Hence they
converge, by the upper bounds. At \(0<p<2\), both moments
converge to \(\int D^p\,dm\) by (1), (4) and dominated
convergence, taking account of the exact raw row on nonunits.

At \(p=2\) both factors equal one. Thus consecutive
differences of raw second moments are exactly
\[
             2\int (A R_n)(C R_n)\,dm .
\]
These nonnegative quantities have bounded averages by (3).
Fatou's lemma along a bounded subsequence therefore gives
\(K:=2\int (AD)(CD)\,dm<\infty\).
Moreover \(R_n\ll1+D\) everywhere by (4) and the nonunit
formula. Since \(\int D\,dm=1\), the resulting product
majorant \(O(A(1+D)\,C(1+D))\) is integrable. Thus the
differences converge to K by dominated convergence, giving
the first line of (13) by averaging. In particular \(K>0\)
by the lower bound in (3).

Similarly the geometric differences are the sums of all
off-diagonal overlaps of the functions \(C_g W_k\).
We have
\[
       D=\sum_{g\ge1} C_g D,\qquad
       AD=\sum_{d\ge1} A^d C D
                  \quad\text{almost everywhere}
\]
by passing to the limit in \(L^1\) in the geometric update,
since the sum operator preserves integrals of nonnegative
functions. Therefore
\[
 \begin{aligned}
 2\sum_{g<h}\int(C_gD)(C_hD)\,dm
    &=2\sum_{g\ge1}4^{-(g-1)}
            \int(CD)\sum_{d\ge1} A^d CD\,dm\\
    &=\tfrac43 K .
 \end{aligned}
\]
Here the common factor \(A^{g-1}\) contributes
\(4^{-(g-1)}\) after changing variables by a power of two.
This is an integrable majorant up to a constant for the
overlap sum with \(W_k\) in place of D, since \(W_k\ll D\)
for \(k\ge1\), also on nonunits. Hence the differences of
geometric moments tend to \(4K/3\). These differences equal
the mean squares of the increments by the Haar martingale
property. This proves (13).

## 8. The exact tail equivalent

Writing K for the raw constant in (13) and
\(\mu=\tfrac34\log3-\log2\), we have
\[
                \boxed{\displaystyle
      \lim_{x\to\infty}x^2 m\{D>x\}=\frac K{2\mu}.}                \tag{14}
\]
We include a direct proof using smoothing and the two possible
translations, in the spirit of [FIRST §4](FIRST.md).

Use the two nonnegative functions \(a=AD,\ b=CD\) of §7,
so \(D=a+b\) almost everywhere by the raw row recurrence.
Put \(F(t)=e^{2t}m\{D>e^t\}\),
\(u=\log2,\ v=\log3\), and
\[
 G(t)=e^{2t}\int
    (\mathbf1_{a+b>e^t}-\mathbf1_{a>e^t}-\mathbf1_{b>e^t})\,dm .
\]
By change of variables
\[
        F(t)=\tfrac14 F(t+u)+\tfrac34 F(t+u-v)+G(t).
\]
The function F is bounded by (1) and decays exponentially
at minus infinity. We have \(G\in L^1(\mathbb R)\) and
\(\int G=K/2\). Indeed at any fixed finite nonnegative
a,b, integration in t of the weighted signed difference gives
\(((a+b)^2-a^2-b^2)/2=ab\). Integration with an absolute
value inside gives \(ab+\min(a,b)^2\le2ab\), which is
integrable in the address by §7.

For any \(h>0\) average F and G over \([t,t+h]\), denoting
the results by \(F_h,G_h\). They satisfy the same recurrence.
Now \(G_h(t)\to0\) as \(t\to+\infty\), and \(F_h\) is
bounded and Lipschitz. For any \(t_i\to+\infty\) extract
a locally uniform subsequential limit f of \(F_h(t_i+\cdot)\).
It is bounded and continuous and satisfies
\[
             f(t)=\tfrac14 f(t+u)+\tfrac34 f(t+u-v).
\]
Iterate n times and compare the values at t and \(t+v\).
The difference is bounded by \(\|f\|_\infty\) times the sum
norm of the first difference of a binomial row of bias
\(3/4\), which tends to zero by unimodality and the
\(O(n^{-1/2})\) maximum. Hence f has period v and then
period u by its equation. Irrationality makes it constant.

To determine this constant integrate the smoothed recurrence
from minus infinity to \(t_i\). The integral of \(G_h\) there
equals
\[
      -\tfrac14\int_{t_i}^{t_i+u} F_h
           +\tfrac34\int_{t_i+u-v}^{t_i} F_h .
\]
The left side tends to \(K/2\), and the right side to
\((3v/4-u)f(0)=\mu f(0)\). This fixes every subsequential
limit, proving \(F_h(t)\to K/(2\mu)\).
By monotonicity of the original tail,
\(e^{-2h}F_h(t)\le F(t)\le e^{2h}F_h(t-h)\).
Letting h decrease to zero proves (14).

[Finite controls](check_tail.py) check the conditional bound
with a finite suffix list, its stopped form and the diagonal
comparison on short raw rows. They do not check the asymptotic
estimates or the analytic input.
