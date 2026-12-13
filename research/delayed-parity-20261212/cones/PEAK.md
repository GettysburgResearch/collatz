# The exact peak of the trit rows

**PROPOSED theorem with a finite integer certificate.** For every
depth the largest trit density and the largest *positive* increment
are both attained at the fixed signed address \(-1\). This gives
an exact limiting coefficient for the test one ternary block
above a positive integer. The coefficient measures a synchronized
family of positive orbits. Its vanishing remains open.

Use the notation of [SIBLINGS](SIBLINGS.md). In particular
\[
 f_l=(2/3)^l W_l,\qquad b_l=(2/3)^l\Delta_l
                    =\tfrac32 f_{l+1}-f_l,\qquad F_l=f_l(-1).
\]
Both rows propagate by the positive operator
\[
 {\cal L}h(z)=\sum_{g\ge1:\,2^g z\equiv1\bmod3}
               2^{1-g}h((2^g z-1)/3),\qquad z\in\mathbb Z_3,
\]
from \(f_0=1\) and \(b_0=(W_1-1)\) respectively. The operator
is on bounded functions and has norm \(4/3\).
The first result, with no LP or ordinary orbit assumption, is
\[
 \boxed{\quad
  \max_z f_l(z)=F_l,\qquad
  \max_z b_l(z)=c_l:=b_l(-1),\qquad l\ge0 .
 \quad}                                                         \tag{1}
\]
There is a constant \(1<F<3/2\) with
\[
            F_l=F+O((7/10)^l),\qquad
            c_l=c+O((7/10)^l),\qquad c=F/2 .
\]
Thus \(c_l\ge1/2\) and \(c<3/4\). The peak assertion is
one-sided. For example \(-\min b_l\) can exceed \(c_l\).

## 1. The value at the signed fixed point

Put \(c_g'=(-1-2^g)/3\) for odd g. The recursion gives
\[
       F_{l+1}-F_l=\sum_{g\ge3\ {\rm odd}} 2^{1-g} f_l(c_g')
                   \ge0 .                                      \tag{2}
\]
There is also an interpretation by **first hits**. Use the same
odd map on negative odd integers with its actual binary valuations.
A legal inverse word at \(-1\) of depth l gives a negative odd
integer start, unique to that word at this depth. Conversely these
words are all the negative odd starts reaching \(-1\) in at most l
odd steps, padding with gap one after arrival. The weight
\(2^{-r}\), where r is total gap excess over one, is unchanged
by padding. Hence \(F_j-F_{j-1}\) is the total weight of starts
with first hit at odd step j.

Suppose such a start is \(-x\), with \(x\ge3\). Its j pre-hit
magnitudes are distinct odd integers at least three. The negative
version of the product identity gives
\[
  2^{-r}=\frac{(2/3)^j}{x}
        \prod_{\rm pre\!-\!hit\ v}\frac{3v}{3v-1}
       \le \frac{a_j}{x},\qquad
  a_j=(2/3)^j\prod_{i=1}^j\frac{6i+3}{6i+2}.                    \tag{3}
\]
Here v denotes positive magnitude. For \(j\ge17\) use
\(a_j\le s_j=(17/25)^{j-17}/600\), by the first value and
the decreasing successive ratios. For \(r\le3j\), (3) implies
\(x\le X_j=s_j2^{3j}\).

For \(r>3j\), sum over all legal words, tilting by
\((3/2)^r\). At any inverse step only one parity of g is
available, giving tilted sum at most
\[
     \sum_{i\ge0}(3/4)^{2i}=16/7.
\]
Thus this part of the first-hit weight is at most
\(q^j\), where \(q=(2/3)^3(16/7)=128/189\).
The part with \(r\le3j\) is at most
\(s_j(\log X_j)/2\), since
\(\sum_{3\le x\le X,\ x\ {\rm odd}}1/x\le(\log X)/2\)
for \(X\ge1\), by integration on the intervals \([x-2,x]\).
These estimates give convergence \(F_l\uparrow F\)
with the stated exponential error.

For a sharper numerical upper bound sum the part \(r\le3j\)
over \(j\ge17\) **using each x only once**. On \(x\le X_{17}<2^{42}\)
use \(s_{17}/x\), for a total at most \((147/10)s_{17}\)
by \(\log2<7/10\). For \(X_{j-1}<x\le X_j,\ j>17\), the
first-hit depth is at least j, so use \(s_j/x\).
The reciprocal sum over those odds is at most
\(1+\tfrac12\log8<41/20\), by separating the first term.
Consequently
\[
        F\le F_{16}+
           \frac{147/10+(41/20)(17/8)}{600}
                    +\frac{q^{17}}{1-q}
                         <3/2,                                  \tag{4}
\]
using \(F_{16}<1463/1000\) as certified in §3.

## 2. The first discrepant trit

Fix \(k\ge1\) and write
\(P=\max_{0\le i\le k,z} f_i(z)\).
For \(1\le i\le k\), \(f_i(u)=0\) if \(3\mid u\), and
\[
                   f_i(u)=\tfrac12 f_i(2u)
                    \qquad(u\equiv1\bmod3)
\]
by shifting each even g down by one. We claim that for all
\(z\not\equiv-1\bmod3^i\),
\[
                       f_i(z)\le(119/128)P.                     \tag{5}
\]
Put \(d=v_3(z+1)<i\), \(z_t=-1+(2/3)^t(z+1)\) for \(0\le t\le d\).
For \(d=0\) the bound follows from the preceding observation.
Otherwise expand along d successive inverses of gap one.
Writing \(h=d-t-1\) for an alternative gap g after t such
inverses, we obtain
\[
 f_i(z)= f_{i-d}(z_d)
   +\sum_{h=0}^{d-1}\sum_{g\ge3\ {\rm odd}}2^{1-g}
       f_{i-d+h}\big(c_g'+2^{g-1}(3/2)^h(z_d+1)\big).
\]
The inner value is at most \(P f_h(c_g')\), by exposing the
outer h gaps and bounding the rest by P. Their legality depends
only on the first h trits. By (2) the double sum is at most
\(P(F_d-1)\le P/2\).

If \(z_d\equiv0\bmod3\) the leading term vanishes. Otherwise
\(z_d\equiv1\bmod3\), so the leading term is at most \(P/2\).
In this case we improve the double sum at \(h=0\).
For \(g=5\), the shifted argument is zero modulo three,
saving \(2^{-4}P\) from the bound. For \(g=7\), it is one
modulo three, saving \(\tfrac12\,2^{-6}P\). These savings apply
because \(i-d\ge1\). This proves (5).
A maximizing point for P must therefore belong to the
\(-1\) residue at its row depth. Hence \(P=F_k\) by monotonicity.

For the increment use the finite estimate
\(b_3\le (107/200) f_3\) from §3. It propagates to every
\(l\ge3\) by positivity of \({\cal L}\). Taking \(k=l\)
in (5), when \(z\not\equiv-1\bmod3^l\) we have
\[
       b_l(z)\le (107/200)(119/128) F_l
                        < F_l/2 \le b_l(-1).
\]
For \(z\equiv-1\bmod3^l\) the three lifts have \(f_{l+1}\)
summing to \(2F_l\) by the trit martingale identity. The
\(-1\) lift has value at least \(F_l\), so it maximizes
\(b_l\) there as well. The smaller rows are checked in §3.
This proves (1).

## 3. Reproducible finite certificate

Run [certify_peak.py](certify_peak.py) by
~~~sh
python -X utf8 -B certify_peak.py
~~~
It uses only standard-library rational and integer arithmetic.
The first four rows are evaluated exactly, grouping gaps into
periods \(2\cdot3^{j-1}\) at row j. It checks the small maxima
in §2 and
\[
 \max_{f_3(z)>0}\frac{b_3(z)}{f_3(z)}
     =\frac{105517966613436}{197523436123621}<107/200 ,
 \qquad b_3(z)=0\quad\text{if }f_3(z)=0.
\]
For the longer computation it certifies
\[
                 F_{16}\le\frac{3139757017}{2147483648}
                             <1463/1000 .
\]
Here are details of the upper rounding. Use units \(2^{-32}\).
For \(z\equiv2\bmod3\) the exact recursion is
\[
           f_j(z)= f_{j-1}((2z-1)/3)+\tfrac14 f_j(4z).
\]
For each \(j\le13\), start the right-hand row-j bound at
\(2^j\) and iterate along \(z\mapsto z/4\bmod 3^j\), rounding
each division up. The first 40 iterations reduce the starting
error. The final \(3^{j-1}\) iterations traverse all residues
congruent to two, since 4 has order \(3^{j-1}\) there by
\(v_3(4^{3^h}-1)=h+1\). Each also supplies the upper bound on
the residue \(z/2\) by halving with upward rounding. The other
residues have value zero. For \(j=14,15,16\) it suffices to
sum individual gaps \(g\le64\) recursively at needed addresses
and add one rounding unit for the tail, since
\(2^{j-1}\sum_{g>64}2^{1-g}\le 2^{-32}\).
The script also checks the rational inequalities used in (3)–(4).
This finite computation is part of the proof, independent of
the LP and ordinary-orbit inputs used below.

## 4. A sharp maximum over refinements

Use [SIBLINGS §§1–5](SIBLINGS.md), including its LP input and
the partial final gap convention for even y. The ordinary shortcut
is \(T(2u)=u,\ T(2u+1)=3u+2\), and \(Q_n\) counts odd departures
in n steps. For \(j\ge1,\ 1\le y\le3^j\), the precursor pairs are
\[
          (x,n),\qquad x>0\ {\rm odd},\quad Q_n(x)=j,\quad T^n x=y.
\]
The final gap may end at any halving after the last odd departure
up to and including the next odd state. Write \(n_0\) for the
shortest duration among these pairs and put
\[
 \begin{split}
 \lambda&=3^j2^{-n_0}/y,\\
 K_j(y)&=\max_{(x,n_0)}
           \sum_{\substack{d\ge0:\\(2^d(x+1)-1,n_0+d)
                              \ {\rm a\ precursor\ pair}}}2^{-d}.
 \end{split}
\]
If there is no pair, set both to zero. Otherwise \(1\le K_j(y)\le2\).
Then for every \(B>0\) we have uniformly in \(j,y,l\ge1\)
in the indicated range
\[
 \boxed{\quad
    P_{j,l}(y):=\max_{s\bmod3^{l+1}}
       (2/3)^l \frac{\Delta_{j+l}(y+3^j s)}{y}
      = c\,\lambda K_j(y) + O_B((1+l)^{-B}).
 \quad}                                                         \tag{6}
\]
In particular the maximizing lifts in SIBLINGS (3), using an x
attaining \(K_j(y)\), give the true maximum up to a rapidly
decreasing additive error. The weighted group of precursors must
also have the prescribed elapsed time in the sum for \(K_j\).

The lower bound follows from SIBLINGS (3) and \(c_l\to c\)
with exponential error. For the upper bound fix s and use
SIBLINGS (8). If \(\lambda<l^{-B}\), the upper estimate in
SIBLINGS (2) suffices. Otherwise assume \(l\) large and write
\(d=n-n_0\). The expression before maximization is
\[
             \lambda\sum_{(x,n)}2^{-d} b_l(x+2^n s).            \tag{7}
\]
We may retain just \(d\le D\), with \(D=O_B(\log l)\) sufficiently
large, at cost \(O_B(l^{-B})\) by SIBLINGS §3 and (9).
Indeed all such pairs have \(x\le 2^D/\lambda\), of polynomial
size in l, and meet the intermediate cutoffs there.
The signed large-source cancellation in that note is necessary.

Use chronological words u of l gaps for each remaining \(b_l\).
Write \(F_g(z)=(3z+1)2^{-g}\), \(F_u\) for the chronological
composition and \(r(u)\) for the total number of extra halvings
beyond the mandatory one per gap. Here the subscript u always
denotes a word, in distinction to \(F_l=f_l(-1)\) with a
depth subscript. Each legal u at \(x+2^n s\) contributes
\[
       \lambda 2^{-d-r(u)}
             b_0\big(F_u^{-1}(x+2^n s)\big).
\]
Keep \(r(u)\le R\) with \(R=O_B(\log l)\) sufficiently large.
This costs \(O_B(l^{-B})\) by SIBLINGS (6) and
\(\sum_{d\le D,\,(x,n)}\lambda2^{-d}\le\sum_{x\le 2^D/\lambda}1/x
\ll_B\log l\). No x is repeated here.
The remaining unsigned mass, replacing \(b_0\) by one, is
\(O(\lambda)\). Indeed SIBLINGS (5) applies to the full legal
word uv, where v is the j-gap outer word taking x to y.
At each n its bound after summing in r is
\(O(\lambda 2^{-d}+(1+R)(2/3)^l)\), as in SIBLINGS §4.
Summing over \(d\le D\) gives the claim.

### A common block and the geometric sum

Take a positive integer \(H=O_B(\log l)\) with
\[
                         3^H>2^{R+D+3}l^B .
\]
Among disjoint H-blocks in the middle third of the l gaps there
is one which consists entirely of gaps one except for words
of unsigned mass \(O_B(\lambda(\log l)^2/l)\).
This follows by weighted averaging, since each word has at most
R exceptional gaps. Let b be the final position of this block,
\(k=l-b\), and write \(u=u_0 w\) with \(|u_0|=b\).
Take the family of suffixes wv for which at least one such good
word occurs. Use **all** prefixes for these suffixes in (7).
This only omits mass \(O_B(\lambda(\log l)^2/l)\) from the
retained words, and adds back some terms of excess \(>R\)
whose total absolute cost is \(O_B(l^{-B})\).

For all suffixes in this family \(F_{wv}(-1)\) is the same
real dyadic. Indeed each is congruent to \(y+3^j s\) modulo
\(3^{k+j+H}\) by its good prefix. Since
\[
       |F_{wv}(-1)|\le2y(3/2)^k,\qquad
       2^{n+k+r(w)}\le 2^{k+R+D}3^j/(\lambda y),
\]
clearing the larger binary denominator makes the difference
of two such values an integer of magnitude \(<3^{k+j+H}\).
As in SIBLINGS §6, for a given
\[
                          e=d+r(w)
\]
there is at most one such suffix. Its length in raw steps and
its number of odd departures are fixed by e. Distinct words
with those data have distinct intercepts. Grouping all prefixes
therefore gives the upper bound
\[
        c_b\lambda\sum_{e\ {\rm present}}2^{-e}
                 +O_B(\lambda(\log l)^2/l)+O_B(l^{-B})             \tag{8}
\]
by (1) applied to the remaining \(b_b\).
If 0 is absent and either 1 or 3 is absent, the sum is at most
\(7/8\). For sufficiently large l the first error is then
absorbed by the fixed margin, since \(K_j(y)\ge1\)
and \(c_b=c+O((7/10)^b)\).

### The small exceptional indices

Suppose instead that 0 is present or both 1 and 3 are present.
We show that one of the suffixes has
\[
    z=F_w(-1),\qquad
    |z|\le l^{O_B(1)},\qquad
    2^h z\in\mathbb Z\ \text{for some }0\le h\ll_B\log l .       \tag{9}
\]
If 0 is present or if \(e=1\) has \(d=1\), take the suffix with
\(r(w)=0\), giving \(z=-1\).
In the remaining case \(e=1,\ d=0\) has one extra halving a gaps
from the output end, so \(z+1=L=(3/2)^a/2\). The suffix of index
3, with data \(d',x',w'\), satisfies
\[
     F_{w'}(-1)+1=2^{d'} L+x'+1-2^{d'}(x+1),
                          \qquad d'\le3.                        \tag{10}
\]
This follows from the common value at the full suffix and
\(F_v(u)=y+3^j2^{-n}(u-x)\). The integer term is \(O(l^B)\)
since \(x,x'\le 8/\lambda\).

Here are two elementary facts about signed dyadic values. Starting
at \(-1\), any initial raw ones leave it fixed. The first zero
takes it to \(-1/2\). Each subsequent raw step doubles the
reduced binary denominator, because the numerator remains odd.
Thus, for a nontrivial value, the log base two of its denominator
is precisely the number of raw steps starting with the first zero.
With that number equal to t, the maximum output **plus one**
is \((3/2)^{t-1}/2\). The second step, if present, gives
\(-1/4\) under either raw rule. Afterwards the larger rule is
always \(v\mapsto(3v+1)/2\), and both rules are increasing.
If the word has at least three zeros, the bound improves by a
factor \(7/9\). At the first zero after the first two steps
the current value v is at least \(-1/4\), so
\[
           \frac{v/2+1}{(3v+1)/2+1}
                =\frac13+\frac{1}{3(v+1)}\le7/9.
\]
Continuing with the maximal rule preserves that factor.

When \(a\ge3\) the right side of (10) has exact denominator
\(2^{a+1-d'}\). If \(d'\ge1\), the left side is at most
\((2/3)^{d'}L\) by the maximum just proved. If \(d'=0\),
the word has three zeros and the left side is at most
\((7/9)L\). In both cases (10) implies \(L\ll l^B\).
Hence \(a\ll_B\log l\), proving (9).

### Removing the averaging error

Use the suffix of (9) with data \(x,n,d,w\). For every
retained pair \(x',n_0+d'\) in (7), its inner address agrees
modulo \(3^k\) with the dyadic
\[
                  z'=x'+2^{d'-d}(z-x).
\]
Both its magnitude and reduced denominator are at most
\(l^{O_B(1)}\), by (9). We return to **all** the retained
words before the common-block selection.

Set \(m=\lfloor l/4\rfloor\) and \(p=\lfloor m/2\rfloor\).
Every retained inner word for this pair has a final p-gap
suffix \(w'\) satisfying \(F_{w'}(-1)=z'\) exactly.
To see this, consider its last m gaps, legal at \(z'\) since
\(k\ge m\). Among the first \(\lfloor m/2\rfloor\) of these
there must be H consecutive gaps one since \(R,H=O_B(\log l)\).
The suffix u after those H gaps has length \(a'\ge p\), and
\[
                         F_u(-1)\equiv z'\pmod{3^{a'+H}}.
\]
Multiplication by \(2^{a'+r(u)}\) clears both denominators.
The absolute difference after multiplication is at most
\(2^R3^{a'}(1+(2/3)^{a'}|z'|)<3^{a'+H}\).
Therefore \(F_u(-1)=z'\). If u has any extra halving, its
first one lies within the last \(O_B(\log l)\) raw steps by
the denominator fact following (10). All earlier gaps are one.
Thus even the last p gaps give \(F_{w'}(-1)=z'\).

Group by the resulting suffixes \(w'v'\) and restore all
prefixes, at a cost only of \(O_B(l^{-B})\) by the original
excess cutoff. Again \(F_{w'v'}(-1)\) is common, here directly
from the formula for \(z'\). Thus each \(e'=d'+r(w')\)
occurs at most once. The bound is now
\[
               c_{l-p}\lambda\sum_{e'\ {\rm present}}2^{-e'}
                          +O_B(l^{-B}).
\]
If 0 is absent the geometric sum is at most one. If it is
present, its precursor \(x_*\) is shortest, with inner
dyadic \(-1\). For every other contributing suffix its
corresponding dyadic is \(x'-2^{d'}(x_*+1)\), an integer.
The only integer obtainable from \(-1\) is \(-1\) itself,
so all \(r(w')=0\) and \(x'=2^{d'}(x_*+1)-1\).
The sum is then at most \(K_j(y)\).
This proves (6) in all cases.

## 5. An ordinary limit for the prescribed block

Let \(Sx=(3x+1)2^{-v_2(3x+1)}\) on positive odd integers, with
\(n_i(x)\) the total duration to \(S^i x\). Put
\[
  m(x)=\frac1x\prod_{i\ge0}\frac{3S^i x}{3S^i x+1},\quad
  x_d=2^d(x+1)-1,\quad
  G(x)=\sum_{\substack{d\ge0:\ \exists i\ge0,\\
                      S^i x_d=S^i x,\ n_i(x_d)=n_i(x)+d}}2^{-d},
 \qquad {\cal M}=\sup_{x>0\ {\rm odd}}m(x)G(x).
\]
In particular \(M\le{\cal M}\le2M\) with M from SIBLINGS §5.
The proposed exact limits are
\[
 \boxed{\begin{aligned}
     \lim_{J,l\to\infty} B_{J,l}(s)&=c\,{\cal M}
                  &&\text{uniformly for all ternary units }s,\\
     \lim_{j,l\to\infty}\ \max_{\substack{1\le y\le3^j\\y\ {\rm odd}}}
                      P_{j,l}(y)&=c\,{\cal M}.
 \end{aligned}}                                                  \tag{11}
\]
All double limits allow independent growth of the two indices.
Here \(B_{J,l}(s)\) is the largest positive part of the entries
in (6) with s held fixed, over \(J\le j<J+2\cdot3^l\)
and all \(1\le y\le3^j\), including even y.

For the upper bounds take a shortest x giving \(K_j(y)\).
Each d counted there also contributes to \(G(x)\), by completing
any remaining halvings at y. Thus
\[
           \lambda K_j(y)
             \le \frac{G(x)}x
                    \prod_{i<j}\frac{3S^i x}{3S^i x+1}.
\]
The supremum on the right converges to \({\cal M}\) as
\(j\to\infty\), by discarding \(x>X\) at cost \(2/X\)
and then taking the limit on a fixed finite set. Apply (6).

Assume \({\cal M}>0\). Choose a maximizing x, breaking ties by
the largest \(m(x)\), possible since \(m(x)G(x)\le2/x\).
There can never be an alternative precursor at a common
odd depth with shorter duration. Indeed a shortening by d
would give \(m(x')=2^d m(x)\) by attaching the same future.
This contradicts maximality or the tie rule since \(1\le G\le2\).
Also \(x+1\) is a ternary unit. Otherwise \(u=(2x-1)/3\)
is a positive odd integer with first gap one to x, and every
\(u_d=2^d(u+1)-1\) has first gap one to \(x_d\). This gives
\(G(u)\ge G(x)\) and \(m(u)=(3/2)m(x)\), a contradiction.

At sufficiently late common depth j, the pair from x at \(S^j x\)
is shortest, the target is at most \(3^j\), and its sum of
weights in (6) tends to \(G(x)\), since each qualifying d lasts
forever after the synchronized meeting. This proves the second
lower bound. For the first, start at the first raw date with
\(Q_t(x)=J\). Within \(2\cdot3^l\) consecutive dates select t
with
\[
                   2^t s\equiv-(x+1)\pmod{3^{l+1}},
\]
as in SIBLINGS §5. At the resulting \(j=Q_t(x),\ y=T^t x\)
the pair \((x,t)\) is shortest by completing the remaining
halvings. As J grows, its weighted sum tends to \(G(x)\)
uniformly in the selected date, since every meeting strictly
before depth J qualifies. The chosen s is the prescribed lift
of SIBLINGS (3), so that identity gives the first lower bound.

Under the simple-path product estimate cited in SIBLINGS §1
the limit is positive exactly when some positive orbit escapes.
The finite peak theorem and (11) do not bound that ordinary
quantity away from positive values. Establishing its vanishing
remains the open step.
