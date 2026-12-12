# Binary entropy and sharp multiplicities on a band of flat clocks

**Proposed written theorem.** Use the flat fixed-target multiplicity
exponent \(\beta(r)\) of [FLAT](FLAT.md), with
\(a=\log2,\ b=\log3,\ 0<r<a/b,\ c=a-br\), and natural logarithms.
Write h for binary entropy. Put
\[
        d=\max(r,1-r),\quad s=1-d,\quad d_0=3^{-r}.
\]
Then
\[
 \boxed{\displaystyle
 \beta(r)\le
 \begin{cases}
   h(r)-br & d\le d_0,\\
   s\log(1/(3^r-1)) & d>d_0 .
 \end{cases}}                                                     \tag{1}
\]
In the first range the answer is **exact**, by the averaging
lower bound in FLAT. In particular for \(1/2\le r\le r_0\),
where \(3^{-r_0}=r_0\), the central multiplicity estimate
\(\beta=h(r)-br\) holds for arbitrary flat clocks. This allows
the errors of the partial one counts to grow as any sublinear
function of the word length. We impose no stationarity or
empirical convergence hypothesis.

For example, at \(r=3/5\) the second upper bound is about
0.02766 per shortcut step. It lies strictly below the width
\(c\) but still above the average exponent \(h(r)-br\).
A flat clock need not represent an arbitrary strict bridge,
whose cumulative one count can differ from the linear slope
by a positive fraction of the full length.

## 1. A word, its trit and its integer numerator

Read the shortcut words in physical order. For a word w of
length m let \(Q_i\) count ones before date i and let \(q=Q_m\).
Set
\[
 D(w)=\sum_{i:w_i=1}2^i3^{q-Q_i-1},\qquad
     Z(w)=2^{-m}D(w)\pmod{3^q}.
\]
Use the least nonnegative representative of Z and regard q
as fixed whenever using the residue. The endpoint \(X_m\)
of a legal word satisfies
\(2^m X_m=3^q X_0+D(w)\).
An integer lift of Z gives a legal inverse word, and all
resulting states are positive upon lifting sufficiently high.
Indeed inverse divisibility follows from the congruence,
working back one step at a time. For a concatenation P V,
\[
 \begin{split}
  D(P V)&=3^{q_V}D(P)+2^{|P|}D(V),\\
  Z(P V)&\equiv Z(V)\pmod {3^{q_V}},\\
  Z(P)&\equiv
   (2^{|V|} Z(P V)-D(V))/3^{q_V}\pmod {3^{q_P}}.                \tag{2}
 \end{split}
\]
In particular the trit of a full word and its final segment
give the remaining trit.

We use two properties of flat words. On lengths n we require
\(\max_i|Q_i-ri|=o(n)\) uniformly. Subwords of length
comparable with n are themselves flat. Thus every fixed-grade
such interval of length m, at any one trit, has at most
\(\exp(\beta m+o(n))\) possible words by definition of
\(\beta=\beta(r)\). Also \(0\le D(w)\le \exp(am+o(m))\)
for flat words of length m, by the sum defining D and \(br<a\).

## 2. Selecting an interval on which terminal conditioning is cheap

Here we explain a selection argument using **random terminal
trits**. The aim is to obtain both of the following on one
interval I, with some rate u.

* Unconditioned substring entropies have rate u throughout I
  and on its concatenation with the remaining suffix.
* Conditioning its word on the *whole* terminal trit costs
  \(o(|I|)\) entropy on I.

The terminal trit cost could be large on the whole word.

Call a sequence of random flat words W of fixed total grades
**saturated** if
\[
                      H(W\mid Z(W))=\beta n+o(n).
\]
It exists by taking uniform extremal families at fixed trits.
For each rational cut of \([0,1]\) specify a date in
\([0,n]\) in nondecreasing order, scaled to the cut up to
\(o(n)\), using the actual endpoints at 0 and 1. Require the
grade at each fixed rational cut to be deterministic for all
sufficiently large n. Use \(W_J,Z_J\) for the word and trit
on any rational interval J. By the reverse chain rule, (2)
and the fixed-target count, saturation gives
\[
             H(W_J\mid Z_J)=\beta |J| n+o(n)                     \tag{3}
\]
for each fixed J, where \(|J|\) denotes normalized length in
this section. In fact the three segments cut at its endpoints
have these upper bounds and their sum bounds the full
conditional entropy. Also
\(H(Z_J)=H(W_J)-H(W_J\mid Z_J)\).

We require a regularity of the laws. For every finite tuple L
of variables \(W_J,Z_J\) at rational cuts, require that
\[
      \tfrac1n\log|\operatorname{supp}L|,\qquad
      -\tfrac1n\log\max_x{\Pr}(L=x)
\]
converge to the same limit. This gives that limit for
\(H(L)/n\) too. The regularity can be attained in the
fixed-trit example. Pigeonhole the grades for a slowly
increasing finite list of cuts. Bin the information values
\(-\log\Pr(L=x)\) into unit intervals for a slowly increasing
list of tuples under that law. There are \(O(n)\) bins per
tuple, since the sample is uniform on at most \(2^n\)
words. Keep one joint bin of probability \(\exp(-o(n))\).
For a bin beginning at j the remaining support is at most
\(e^{j+1}\) and the largest mass after conditioning at most
\(e^{-j+o(n)}\). The two pigeonholings cost \(o(n)\) in log
size and preserve saturation. Pass to a diagonal subsequence.

Let \(\mathcal F\) consist of all limits
\(F(J)=\lim H(W_J)/n\) at rational intervals obtained from
regular saturated laws. It is closed under pointwise limits
by diagonal selection, taking the date maps along with the
laws. It is also closed under restriction to any rational
interval of positive length, rescaling both dates and entropy
by that length. This follows by (3) and using the inherited
date map for the relative rational cuts. For any
\(F\in\mathcal F\) put
\[
                     D_F=\sup_J F(J)/|J|.
\]
Then \(J\mapsto D_F|J|\) belongs to \(\mathcal F\). Indeed
take restrictions on intervals approaching the supremum.
Subadditivity implies that the deficiency
\(D_F|J|-F(J)\) on any subinterval is at most that on its
parent, so the rescaled restrictions tend to this linear law.

Choose the **least** u for which \(J\mapsto u|J|\) belongs
to \(\mathcal F\), and take corresponding laws. Such a
minimum exists by closedness and the preceding argument.
We have \(\beta\le u\le h(r)\) by (3) and binomial counting.
Let \(Z_*=Z(W)\) and put
\[
                    G(J)=\lim H(W_J\mid Z_*)/n .
\]
Crucially \(G\in\mathcal F\) as well. To see this, restrict
the laws to a single value of \(Z_*\). With probability
tending to one such a value z has
\(\Pr(Z_*=z)=\exp(-H(Z_*)+o(n))\) by regularity.
For each fixed tuple L, with probability tending to one it
also has conditional support of size at most
\(\exp(H(L\mid Z_*)+o(n))\). Indeed for a fixed tolerance
\(\delta>0\) the number of z whose conditional support
exceeds \(\exp(H(L\mid Z_*)+\delta n)\) is at most
\(\exp(H(Z_*)-\delta n+o(n))\) by the joint support bound,
and their total probability tends to zero. Diagonalize the
tolerances and lists. After selecting such values, the
largest conditional mass for L is at most
\(\exp(-H(L\mid Z_*)+o(n))\) by the joint maximum mass
bound. The restricted law is regular and has normalized
entropy profile G. It is saturated since its full word
entropy is \(\beta n+o(n)\) and the trit is now fixed.

As \(G(J)\le u|J|\), minimality of u gives \(D_G=u\).
Thus there are rational intervals I with
\[
                 G(I)\ge (u-o(1))|I|.                            \tag{4}
\]
We use (4) for the original laws with linear unconditioned
profile. For each interval choose rational cuts for
\(I=P V\) approaching the proportions
\[
                  |V|/|I|=br/a,\qquad |P|/|I|=1-br/a.           \tag{5}
\]
Use R for the suffix after I through the end of the whole
word. Choose sequence members so large that errors for all
the finitely many cuts and tuples used below are negligible
relative to the actual length \(m\) of V, tending to infinity.
This includes regularity estimates and the discrepancies
of the flat words. One first fixes the interval and its
cuts and then takes n large. Henceforth write \(|I|,|P|\)
and \(|R|\) for **actual step counts**, with all little-oh
errors measured against m.

## 3. The trit of I has a large subset with small sumsets

Set
\[
     A=Z_I,\quad z=Z_R,\quad Q_I=3^{q_I},\quad Q_R=3^{q_R},
    \qquad L=(u-\beta)|I|.
\]
In the cyclic group modulo \(Q_I\), write
\[
          A=U+Y,\quad
     U=2^{|R|}(Z_{I R}-z)/Q_R,\quad
     Y=(2^{|R|}z-D(R))/Q_R .                                    \tag{6}
\]
By (2), \(Z_{I R}\) is equivalent to \((z,U)\) and is a
function of \(Z_*\). By (3) and the linear entropy profile,
\[
       H(A)=L+o(m),\qquad H(U\mid z)=L+o(m).
\]
The unconditional word entropies add in rate on I and R,
so \(I(A;W_R)=o(m)\), using \(I(\cdot\,;\cdot)\) for
mutual information. Also
\[
 \begin{split}
  I(U;Y\mid z)&\le I(Z_{I R};W_R\mid z)=o(m),\\
  I(A;U,z)&\le I(W_I;Z_*)=o(m).                                 \tag{7}
 \end{split}
\]
For the first equality use (3) on \(I R\), I and R,
and \(H(W_{I R}\mid Z_{I R})\le
H(W_R\mid Z_{I R})+H(W_I\mid A)\).
For the second line use (4). Since \(I(A;Y,z)\le
I(A;W_R)=o(m)\), (6)–(7) in particular yield
\[
       H(Y\mid z)=H(Y\mid z,U)+o(m)=H(A\mid z,U)+o(m)=L+o(m).
\]

Here are the support details needed to apply the elementary
graph lemma of [SUMSETS §1](SUMSETS.md). Write \(i_{B|C}\)
for the random variable \(-\log\Pr(B\mid C)\).
Regularity gives \(i_A=L+o(m)\) and \(i_{U|z}=L+o(m)\)
in probability, the latter by taking the difference of
the information of \(Z_{I R}\) and z. In general a mutual
information \(o(m)\) implies a log likelihood ratio \(o(m)\)
in probability, also in the conditional version. The
negative tail below \(-t\) has probability at most \(e^{-t}\),
so the expected absolute value is \(o(m)+O(1)\).
It follows that
\[
 \begin{split}
   i_{A,U|z}&=i_A+i_{U|z}+o(m)=2L+o(m),\\
   i_{A,Y|z}&=i_{A,U|z}=i_A+i_{Y|z}+o(m)
 \end{split}
\]
in probability, by (6) and the two small mutual informations
of A. Thus \(i_{Y|z}=L+o(m)\) there too.

Choose one z for which these typical estimates, including
the **original** marginal information \(i_A\), hold on a
conditional event of probability at least \(1/2\), with
tolerances tending to zero slowly. On that event use A and
\(-Y\) as vertices and U as edge sums. Each set has size
at most \(\exp(L+o(m))\), and there are at least
\(\exp(2L-o(m))\) edges by the joint information bound.
SUMSETS §1 therefore gives a subset \(\mathcal A\)
of the first vertices with
\[
  |\mathcal A|=\exp(L+o(m)),\qquad
       |K\mathcal A|\le\exp(L+o(m))\quad(K\text{ fixed}) .         \tag{8}
\]
The sums in (8) are cyclic. Since every retained A has
original marginal probability at least \(\exp(-L-o(m))\),
the event \(A\in\mathcal A\) in the original law has
probability \(\exp(-o(m))\).

## 4. Integer numerators of many words now have small sumsets

Let \(B=Z_P\). Linearity of the entropy profile and (3)
give \(H(B,W_V)=(u-\beta)|P|+um+o(m)\) since the words
P and V are independent up to \(o(m)\) mutual information.
By regularity the event \(A\in\mathcal A\) therefore retains
at least \(\exp((u-\beta)|P|+um-o(m))\) pairs
\((B,W_V)\). There are at most \(\exp((u-\beta)|P|+o(m))\)
values of B. Fix **one** such value retaining
\(\exp(um+o(m))\) distinct words V, and call their numerator
set \(\mathcal D\). By (2),
\[
                    D(V)\equiv2^m A-3^{q_V}B\pmod {Q_I}.
\]
Now \(\log Q_I=am+o(m)\) by (5) and flatness. Ordinary
K-fold sums of the numerators lie in an interval of length
\(\exp(am+o(m))\) for each fixed K, so have at most
\(\exp(o(m))\) lifts per residue. With
\[
                          p=(u-\beta)/(br)
\]
we have \(0\le p\le1\) by the trit count and (3). The
numerators are distinct, since their bits are triangular in
the word at fixed grade, as detailed below. Thus
\[
     \log|\mathcal D|=um+o(m),\qquad
     \log|K\mathcal D|\le p a m+o(m)
                        \quad\text{for each fixed K}.             \tag{9}
\]

## 5. Adding binary digits

Let V be uniform on the retained words of §4. The lowest
i bits of D exactly determine \(V_{<i}\), and conversely.
In fact the contributions before date i are known from
the prefix and the total grade. The i-th binary digit then
differs from \(V_i\) by a known bit modulo two, since an
extra odd departure contributes \(2^i\) times an odd
coefficient. Define
\[
       x_i=\Pr(V_i=1\mid V_{<i}),\qquad
       t_i=\mathbb E\min(x_i,1-x_i).
\]
For K independent copies, condition the i-th bit of their
integer sum of D's on the **individual** lower i bits.
This fixes all carries into that position and the bit is
an XOR of conditionally independent bits up to a known
flip. Its conditional absolute bias is the product of
the absolute biases \(|1-2x_i|\) in each copy. Since
\(h(t)\ge a(1-|1-2t|)\), the chain rule gives
\[
          \log|K\mathcal D|\ \ge\
                  a\sum_{i<m}\big[1-(1-2t_i)^K\big].             \tag{10}
\]
Indeed conditioning on the individual lower bits gives at
least as much information as conditioning on just the low
bits of the sum.

Fix \(0<\delta<1/2\). By (9)–(10) the upper limiting fraction
of dates with \(t_i\ge\delta\) is at most p, taking K fixed
first and then arbitrarily large. The other dates contribute
at most \(h(\delta)\) entropy per date by concavity.
The less frequent symbol in the limiting word has total
expected count \(sm+o(m)\). On any fraction f of the dates
the entropy sum is at most
\[
               m f h(\min(1/2,(s+o(1))/f))
\]
by concavity. The expression is increasing in f and is
interpreted as zero at f zero. Apply it to the dates with
\(t_i\ge\delta\) and let \(\delta\downarrow0\). By the chain
rule and (9) this proves
\[
        u\le p h(\min(1/2,s/p)),\qquad
        \beta\le p\,[h(\min(1/2,s/p))-br].                       \tag{11}
\]
The function of p on the right increases up to \(p=2s\);
above \(2s\) its derivative is \(-\log(1-s/p)-br\).
It achieves its maximum on \([0,1]\) at p equal to one if
\(d\le3^{-r}\), and otherwise at \(p=s/(1-3^{-r})\).
Substitution proves (1).

The second branch still allows a loss of binary entropy on a
positive fraction of dates. In particular a potential
extremizer there can concentrate most occurrences of the
less frequent symbol on the remaining dates. The argument
does not identify which such schedules are possible for
actual numerators.
