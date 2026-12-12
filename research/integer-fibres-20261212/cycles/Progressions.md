# Generic arithmetic progressions of lags preserve the full temporal entropy

**Proposed written theorem and quantitative version.** As in
[AllColumns](AllColumns.md), let \(p\to\infty\) be least odd
periods of positive cycles of minimum s, all states below \(4s\).
Use the tag tape \(c_i=2\) for \(x_i<2s\), 1 otherwise,
or the native valuations \(a_i=v_2(3x_i+1)\). Denote the
chosen tape by X, its alphabet size by a (2 or 3),
and a uniform cyclic date by I. Use binary entropy.

Take **any** interval of L consecutive lags, at any location,
with \(L\to\infty\) arbitrarily slowly. These are integer
lags, interpreted cyclically, with repetitions counted.
Write
\[
      R_{m,u}(l)=(X_{I+t+jl})_{0\le t<u,\ 0\le j<m},
          \qquad K=\min(L,\log_2 p).
\]
Then, outside \(o(L)\) exceptional lags, **simultaneously**
for all positive integers m,u with
\[
                2^m m u\log_2 a\ \le\ \tfrac1{50}\log_2 K ,
\]
one has
\[
              \boxed{\quad H(R_{m,u}(l))\ge
                   \big(\tfrac13\log_2 3-o(1)\big)mu .\quad}       \tag{1}
\]
For a single choice of m,u, possibly varying along the
cycles, the factor \(1/50\) can be replaced by \(1/10\).
For fixed width m this reaches words of length a positive
multiple of \(\log\log p\) when \(L\ge\log_2 p\).

Suppose the single-tape laws converge on fixed windows to
a law of temporal rate h. There is a choice of exceptional
sets of size \(o(L)\) such that **every** limiting array
law of
\[
                        (X_{I+t+jl})_{t,j\in\mathbb Z}
\]
along the remaining lags has temporal rate exactly **mh**
on each m consecutive columns. Consequently the entropy
per site for the two shifts is h. One can use the same
exceptional sets for tags and native valuations on any
subsequence with both single-tape laws converging.
Here \(h\ge(\log_2 3)/3\).

One may also prescribe **any limiting rank angle**
\(\beta\in\mathbb R/\mathbb Z\). There is a choice of lags
in the interval with the above conclusions and
\(le/p\to\beta\bmod1\), where e is the rank increment of
AllColumns. In particular this includes lags approaching
a return, with the full entropy per site. This is an
existence statement for the angle, without specifying
the speed of angular convergence.

The proof is elementary apart from the cycle inputs.
It works by testing the next-symbol prediction error
against the other columns using only small translations.
The lag is selected once for the whole array. In particular
the m shifts are related by an arithmetic progression,
unlike independent choices in
[ConditionalMoves](ConditionalMoves.md).

## 1. A local correlation test on an arbitrary cyclic word

Start with any finite cyclic word X on an alphabet of size
\(a\ge2\) fixed independently of p. Define, for \(T\ge0\),
\[
       P_T(x,i)=\Pr(X_I=x\mid X_{I+[-T,0)}=X_{i+[-T,0)}),
       \qquad
       h_T=H(X_I\mid X_{I+[-T,0)}).
\]
The \(h_T\) are nonincreasing. For \(r\ge0\),
\[
         \mathbb E_i|P_{T+r}(x,i)-P_T(x,i)|
             \ \le\ \sqrt{2\ln(2)\,(h_T-h_{T+r})}.                 \tag{2}
\]
Indeed \(h_T-h_{T+r}\) is the mean relative entropy in bits
of the longer conditional distributions against the shorter.
For probabilities \(s,t\in[0,1]\) with \(t>0\),
\(s\ln(s/t)-s+t\ge (s-t)^2/2\) by the second derivative
\(1/s\ge1\), with continuity at zero. Terms with \(t=0\)
vanish almost surely. Sum over the symbols and use Cauchy.

Let \(d_1,\ldots,d_{m-1}\) be nonzero integers of absolute
value at most \(m-1\). For any functions bounded by one
in absolute value, consider
\[
       B=\mathbb E_{i,l}\,
          f(i)w(l)\prod_{\nu=1}^{m-1}g_\nu(i+d_\nu l).
\]
Here i is uniform cyclic, l uniform on the interval of length
L independently, and the functions on cyclic indices may
depend on p. The weight w on integer lags may be arbitrary.
Use real functions. Suppose
\[
       f(i)=\big(\mathbf1_{X_i=x}-P_T(x,i)\big)b(i),
\]
where b is any function of the preceding T symbols bounded
by one. For each positive integer \(H\le L\), set \(r=m^2 H\).
Then
\[
        |B|^{2^m}\ \le\
           \frac mH+2^{m+1}\frac H L+
                    \sqrt{2\ln(2)\,(h_T-h_{T+r})}.                 \tag{3}
\]

To prove (3), eliminate the m other factors in order by
Cauchy. At each step each remaining factor may already be
a product over the earlier random translates, all of
absolute value at most one. For w use the direction
\((i,l)\mapsto(i+t,l)\). For \(g_\nu\) use
\((i,l)\mapsto(i-d_\nu t,l+t)\).
These translations leave the corresponding factor fixed.
Average the integrand over \(1\le t\le H\). With a bounded
extension of w, the change in the expectation is at most
\(2H/L\) by the interval endpoints, and is zero on the
first step. Cauchy removes the fixed factor. Expanding
the square replaces the other factors by their two copies
using two independent uniform t's. Previous translate
variables are also averaged by this Cauchy step.
More precisely if B and \(B'\) are the successive averages,
\(|B|^2\le B'+4H/L\), \(B'\ge0\), by the difference of
squares estimate. Iterating, using that both averages
have absolute value at most one and the first error is zero,
gives total error at most \(2^{m+1}H/L\).

At the end there are just \(2^m\) factors f with indices
\[
          i+\sum_{\nu=0}^{m-1}\alpha_\nu t_{\nu,\epsilon_\nu},
       \qquad
          \alpha_0=1,\quad\alpha_\nu=-d_\nu\quad(\nu>0),\quad
          \epsilon_\nu\in\{0,1\}.
\]
With probability at least \(1-m/H\), every pair of t's
has different entries. The largest integer translate is
then unique since every \(\alpha_\nu\) is nonzero. All
others are strictly earlier and within r dates. At the
largest translate the factor b and all the earlier factors
are functions of the preceding \(T+r\) symbols.
Averaging in i therefore permits replacement of the
indicator at this last position by \(P_{T+r}\).
Apply (2) and bound all other factors by one. This proves
(3), without assumptions of independence between symbols
in the original word.

## 2. From correlations to a rectangular entropy bound

We use \(K\to\infty\), \(K\le\min(L,\log_2 p)\), allowing a
smaller K for the limiting assertion. Suppose
\(2^m m u\log_2 a\le c\log_2 K\) with \(0<c\le1/10\).
Put
\[
      H=\lfloor K^{1/3}\rfloor,\qquad r=m^2 H,\qquad
                                      D=\lfloor K^{19/20}\rfloor .
\]
There exists \(T\ge u\), \(T+r\le D\), such that
\(h_T-h_{T+r}=O_a(r/D)\). In fact use the consecutive
intervals of length r starting at u, whose total decrease
is at most \(\log_2 a\). There are \(\gg D/r\) such intervals.
Since \(2^m\le\log_2 K\), the three terms in (3) together
are at most \(K^{-1/4}\) for large K, uniformly over the
stated sizes. In the last term one uses
\((1/3-19/20)/2=-37/120<-1/4\).

Expose the sites of \(R_{m,u}(l)\) in any order increasing
in time, breaking ties by column index. Let E be the
already exposed symbols before a given site, and i its
time index including its column shift. For fixed l, compare
the actual joint law of the new symbol and E to the joint
law obtained by drawing the new symbol from \(P_T(\cdot,i)\)
after taking the same original i and E. For a given x and
a given value of E the signed difference of the two masses
is a correlation as in §1 without w, with the following
choices.

* In the new site's own column the indicated earlier
  symbols form a function b of its preceding T symbols.
* In every other column the indicated symbols are a
  function of the cyclic index \(i+d_\nu l\) for the
  corresponding nonzero column difference \(d_\nu\).
  The fixed differences of the time indices are included
  in that function.

Taking w to be the sign of the correlation for each l
gives a bound for its mean absolute value over l.
There are at most \(a^{mu}\) mass comparisons for this
site. Consequently if \(\tau_l\) denotes total variation
distance between the two joint laws at the site,
\[
          \mathbb E_l \tau_l
             \le a^{mu}K^{-1/(4\cdot 2^m)}
             \le K^{-(1/4-c)/2^m}.                                \tag{4}
\]
Both laws have the same E marginal. The comparison law
has conditional entropy at least \(h_T\), by concavity
of entropy and uniformity of i for fixed l. The actual
conditional entropy is at least
\(h_T-\mathcal B(\tau_l)-\tau_l\log_2 a\)
where \(\mathcal B\) is binary entropy. Indeed couple
the two symbols given E by matching the common part of
their conditional probabilities. The resulting mismatch
probability is \(\tau_l\). Supply its flag and, if needed,
the other symbol.

For a single choice of m,u with \(c=1/10\) the last bound
in (4) tends to zero, since \((\log K)/2^m\to\infty\)
whether m stays bounded or goes to infinity. By averaging
over the sites and Markov's inequality, outside \(o(L)\)
lags the mean of these distances over the sites is \(o(1)\).
Use concavity of binary entropy and the chain rule to get
\[
                       H(R_{m,u}(l))/(mu)\ge h_D-o(1) .           \tag{5}
\]
For \(c=1/50\) this holds outside one exceptional set
simultaneously. To check this, write \(W=\log_2 K\).
If \(m\le(\log_2 W)/2\) the bound in (4) is at most
\(2^{-0.23\sqrt W}\). Otherwise
\(W/2^m\ge50m>25\log_2 W\), so the bound is at most
\(W^{-5.75}\). There are at most \(W^2\) sizes. Apply
Markov to the sum over all sizes of the corresponding
mean distances over their sites. This proves the claim.


## 3. Cycles and fixed-window limits

For the cycles take \(K=\min(L,\log_2 p)\). By (2) of
[AllColumns](AllColumns.md), including the bound
\(s\le p^{3+o(1)}\) obtained using
[G. Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079)
without local replay of its formalization, the single
tag word of length \(J=(3+o(1))\log_3 p\), with
\(3^J/s\to\infty\), identifies I given its winding
calendar. Indeed subtraction of two matching words
gives a label difference divisible by
\(2^{\sum_{t<J}b_{I+t}}\asymp3^J\). The calendar costs
\(O(\log J)\) from the rank thresholds. The same applies
to the native valuations, supplying one extra tag since
\(a_i=b_i+c_{i+1}-c_i\). Thus the J-word entropy is at
least \(\log_2 p-O(\log J)\) for either tape. Since
\(D=o(\log p)\), monotonicity gives
\[
         \log_2 p-O(\log J)
                \le D\log_2 a+(J-D)h_D,\qquad
                    h_D\ge(\log_2 3)/3-o(1) .
\]
Together with (5) this proves (1).

When single-tape laws converge, take a slower \(K\to\infty\)
so that \(h_D\to h\), possible by convergence for each
fixed conditioning length and the entropy rate formula.
This step works for **any** converging sequence of finite
cyclic words. In (5) use \(c=1/50\). Outside its single
exceptional set, any limiting array law thus has rectangular
entropy at least \(m u h\) on every fixed \(m\times u\)
rectangle. Dividing by u and taking the temporal limit
gives a rate at least mh. The marginal upper bound is
mh by subadditivity. This proves the fixed-window
assertion. One may unite the exceptional sets for the
original and slower K and for both tapes. The larger K
still gives (1). The two marginal limiting rates agree
by the calendar and endpoint conversion. In particular
the area entropy is positive. This does not mean that
the entire column processes are independent. For instance
they can share information of zero temporal rate.

Finally over any interval of L consecutive lags the rank
phases \(le/p\) are asymptotically uniform modulo one,
since \(e/p\to\gamma-1\) irrational. For each fixed
nonzero integer frequency the normalized exponential sum
is \(O(1/L)\) by the geometric series, with a constant
depending only on the frequency. Removing \(o(L)\) lags
preserves equidistribution. Select a phase in a shrinking
neighborhood of the target by letting the neighborhood
shrink sufficiently slowly. This gives the angular assertion.

The exceptional lags here are measured by their proportion
in intervals. For a prescribed individual nonresonant
sequence of lags, see the different bounds and hypotheses
of AllColumns. The generic rate theorem gives no contradiction
for a fourfold cycle.


## Finite verification

[Progressions.lean](Progressions.lean) verifies the
translation invariance used in the elimination, a weighted
Cauchy step with two independent draws, the accumulated
error at every depth, the unique latest vertex in arbitrary
dimension, exact replacement by a conditional mean and
the exponent comparisons. The iteration on translated
functions, entropy estimates and limits are written
arguments. Lean 4.36.0 with Mathlib and warnings as errors
reports only standard logical axioms on the printed results.

[test_progressions.py](test_progressions.py) checks
3,066 conditional mean identities, 5,910 cubes and 80 full
elimination inequalities with cyclic lags using exact
rational arithmetic.

~~~sh
lean -DwarningAsError=true Progressions.lean
python -OB test_progressions.py
~~~
