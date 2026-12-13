# Rational blocks in both the binary and ternary expansions

**PROPOSED written theorem G24.** Use the positive odd map
\(2^{a_i}x_{i+1}=3x_i+1\), with all \(x_i\) odd, and
\(\gamma=\log_2 3\). We extend [FULL_DIGITS](FULL_DIGITS.md)
using its classical inputs, in particular the rational S-adic
Subspace Theorem. The thresholds are ineffective. No December 11
preprint is needed.

Take a block of l consecutive digits anywhere in the ordinary
base-\(b\) expansion of x, \(b=2\) or 3. Let w be the integer
represented by this block, retaining its length including any
initial zeros. Call it marked for parameters \(0<\delta<1\)
and \(\eta>0\) if
\[
          l\ge\delta\log_b x,\qquad
    \left|\frac{w}{b^l}-\frac{a}{D}\right|\le b^{-l}
    \quad\text{for some integers }0\le a\le D,\quad
                             1\le D\le x^\eta.                    \tag{1}
\]
Thus a marked block can agree with the first l fractional
digits of a rational number with small denominator. The
one-unit tolerance also includes a neighboring block value.
Count a date only once in each base even if there are many
marked blocks on that date.

## 1. Bounds

On any path of N distinct positive odd states put
\[
  H_i=\log_3 x_i,\qquad
  W=H_0+\sum_{i<N-1}(H_{i+1}-H_i)_+ .
\]
Let \(N_b\) count the dates with at least one marked block
in base b. For every fixed \(\delta\) and every \(\xi>0\)
there are \(\eta>0\) and \(N_0\) so that simultaneously on
all such paths of length \(N\ge N_0\),
\[
       \boxed{\quad N_2\le (1-\delta)W+\xi N,\qquad
                    N_3\le \gamma(1-\delta)W+\xi N .\quad}        \tag{2}
\]
The two bases use the same \(\eta\). For any fixed nonrepeating
positive odd orbit,
\[
             W=(1-1/\gamma)\#\{i<N-1:a_i=1\}+o(N)
\]
by FULL_DIGITS (2). Hence for every fixed \(\delta\) and
arbitrarily small \(\epsilon>0\), some \(\eta>0\) gives lower
density at least
\[
              1-(1-\delta)(\gamma-1/\gamma)-\epsilon              \tag{3}
\]
of dates with **no** marked block in **either** base. Here
\(1-\gamma+1/\gamma>0.0459\). For the binary digits alone
the lower density is at least
\(1-(1-\delta)(1-1/\gamma)-\epsilon\).

For example, on the simultaneous good dates, every block
of length at least \(\delta\log_b x_i\) in each of the two
bases has no period at most \(\eta\log_b x_i\). Indeed repeating
a period of length r gives a rational expansion with denominator
at most \(b^r-1\). The same argument excludes an initial
nonperiodic part followed by a periodic part if their preperiod
and period lengths sum to at most \(\eta\log_b x_i\).
In particular any two occurrences of the same block of length
at least \(\delta\log_b x_i\) must start more than
\(\eta\log_b x_i\) positions apart. Their joint span otherwise
has a period equal to the displacement. One may decrease
\(\eta\) below \(\delta\) throughout.

These conditions concern a hypothetical escape and give no
criterion forcing it to descend. In particular a large
denominator requirement is compatible with many digit strings.

## 2. Local argument for the two bases

We follow FULL_DIGITS §§1–3, retaining the local notation there
except that the normalized exponent B/M will be written
\(\beta\) to distinguish it from the digit base b.
Fix \(1<q<K,\ 0<\epsilon<\delta\). Take a window of length
at most \(KM\) with selected dates \(M\le H_i<qM\), numbered
locally starting at the first such date. Let
\(L=\lfloor\log_2 x_0\rfloor,\ E_i=\sum_{j<i}a_j\) locally.
With \(t=i/M,\ y=H_i/M\) write
\[
       e_i=(E_i-L)/(\gamma M)=t-y+o(1),\qquad
       X_i=2^{E_i-L}3^{-i}x_i .
\]
In the local proof take \(M\to\infty\) and \(\eta\to0\)
jointly, so every \(D\) in (1) on the selected dates has
\(\log D\le\eta q\gamma M=o(M)\).

Fix one base. At each marked selected date choose a single
witness in (1), with upper position F in that base, meaning
the digit positions of the block are \(F-l,\ldots,F-1\).
Put \(P=\lfloor x_i/b^F\rfloor\) and \(c=P+a/D\).
Then
\[
             |x_i-b^F c|\le 2b^{F-l},\qquad c>0
\]
for large M. Indeed the digits below the block contribute
less than one additional unit at its lower end, and the error
is \(o(x_i)\) since \(b^F\le b x_i\).

Use the rational center
\[
       Y=2^{E_i-L}3^{-i} b^F c=2^A3^{-B}u,\qquad v_2(u)=v_3(u)=0 .
\]
Set
\[
       h=A/(\gamma M),\quad \beta=B/M,\quad r=\beta-h,\qquad
       p(i,Y)=\min(y,-M^{-1}\log_3|X_i-Y|),
\]
with the usual cap at equality. Here \(u>0\) is rational,
with denominator dividing D after removing powers of two
and three. Its log height and the exponents A,B are
\(O_{q,K}(M)\) in magnitude. The lower bound
\(v_j(c)\ge-\log_j D\) for \(j=2,3\) gives
\(h\ge e_i-o(1),\ \beta\le t+o(1)\).
Also \(Y=3^{o(M)}\), since its relative error from \(X_i\)
is exponentially small and \(X_i=3^{o(M)}\).
As \(u\ge1/D\), this gives \(r\ge-o(1)\).

Put \(f=F\log_3 b/M\) and \(l'=l\log_3 b/M\).
By the approximation above
\[
             p(i,Y)\ge y-f+l'-o(1),\qquad l'\ge\delta y.
\]
The cap respects the bound because \(l\le F\).
We use the resulting inequalities in the two bases separately.

* In base two \(h\ge e_i+f-o(1)\), so
  \(p(i,Y)\ge t-h+\delta y-o(1)\).
  Hence \(p(i,Y)-r\ge\delta-o(1)\) and
  \[
                   \beta-o(1)\le t
                       \le h+(1-\delta)p(i,Y)+o(1).
  \]
* In base three \(\beta\le t-f+o(1)\), so
  \(p(i,Y)\ge\beta-e_i+\delta y-o(1)\).
  Again \(p(i,Y)-r\ge\delta-o(1)\), now with
  \[
               \beta-(1-\delta)p(i,Y)-o(1)
                           \le e_i\le h+o(1).
  \]

Group the dates by identical Y, taking a representative of
maximal \(p(i,Y)=p\) and \(d=p-r\). In each case the displayed
range has length at most \((1-\delta)d+o(1)\), since \(r\ge-o(1)\).
The t coordinates have spacing \(1/M\), whereas the \(e_i\)
increase by at least \(1/(\gamma M)\) per step. This explains
the factor \(\gamma\) in the second bound of (2). The resulting
group counts are at most \(M(1-\delta)d+o(M)\) for base two
and \(\gamma M(1-\delta)d+o(M)\) for base three.

## 3. Why the rank and variation arguments still apply

All remaining estimates in FULL_DIGITS §§1–3 apply with the
following details.

1. Factoring the common two- and three-powers from a difference
   of distinct centers leaves a nonzero rational with denominator
   at most the product of the two corresponding D's. Thus the
   lower bound on the left in FULL_DIGITS (9) loses only
   \(3^{o(M)}\). It gives the same uniform finite group bound
   and the same limiting separation inside each active class.
2. For the comparison between two different components in
   FULL_DIGITS §2, every \(\beta\) is still at most its date t
   in the limit. Earlier non-anchor h values are therefore
   at most \(t_*-s\), with \(t_*\) the intermediate dip time
   at layer s. In the later class use \(h\ge t-y\). Since the
   dip height \(y_*\) satisfies \(y_*<s\) strictly at the
   chosen generic layer, \(y\le y_*+t-t_*\) gives
   \(h\ge t_*-y_*>t_*-s\). This proves the same independence
   of active differences in both bases.
3. On any extracted fixed list the common outside denominator
   clearing factor is at most \(\prod D_i=3^{o(M)}\), taking
   one denominator per group. This can increase the product
   in the Subspace Theorem comparison by at most \(3^{o(M)}\)
   since dimension is fixed. The three limiting log bounds
   are unchanged. The normalized binary and ternary orders
   are exact by the definition of u.

Consequently the rank integral gives FULL_DIGITS (14) with
\(d\ge\delta\) on each group. Dropping the lowest \(\epsilon\)
layers gives the factor \(1-\epsilon/\delta\) as there. We
obtain the local estimate FULL_DIGITS (3) for the number of
marked dates, with the extra factor \(\gamma\) on its right
for base three. The error divided by M tends to zero jointly
as M tends to infinity and \(\eta\) to zero. Indeed a failure
of such uniformity gives a violating sequence with
\(M\to\infty,\ \eta\to0\), to which the preceding extraction
applies.

To finish, use the bin partition and averaging of FULL_DIGITS
§4. If \(H_0\) is bigger than \(N/(1-\delta)\), (2) is
immediate, so assume \(H_0=O_\delta(N)\).
First take \(\epsilon\) and the allowed local relative error
small in terms of \(\delta,\xi\), then q large and K large
relative to q. The local conclusion gives a single sufficiently
small positive \(\eta\) and a sufficiently large scale cutoff
valid simultaneously in both bases. Summing and averaging
with these fixed choices gives (2), since discarded bounded
heights contribute only a bounded number of dates.
This proves G24.
