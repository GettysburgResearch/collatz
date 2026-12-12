# The reciprocal of the smallest positive odd lift

**Proposed written theorems.** Let \(G_i\) be independent positive
gaps with probabilities \(2^{-g}\) at g and put
\[
   S_i=G_1+\cdots+G_i,\qquad
   Z_j=\sum_{i=1}^j3^{i-1}2^{-S_i}.
\]
Let \(X_j\) be the unique odd integer in \([1,2\cdot3^j]\)
congruent to \(Z_j\) modulo \(3^j\). Write
\[
   v_j=\frac{X_j-Z_j}{2\cdot3^j},\qquad
   B_j(t)=\mathbb E\frac1{v_j+t/(2\cdot3^j)},\qquad
   D=\ln(4/3).
\]
Then \(v_j>0\), and for every fixed A,
\[
              B_j(0)=2j\ln2+\gamma_{\rm E}+2\ln2+O_A(j^{-A})       \tag{1}
\]
with Euler's constant \(\gamma_{\rm E}\).

For \(t=e^{-\eta j}\), \(\eta\ge0\) fixed, the leading coefficient
instead has a contribution from **each positive cycle**. Let
\(C\) range over the cyclic components of the positive integers
and let \(h_C\) be their respective logarithmic densities.
Using the positive odd map \(U(y)=\operatorname{oddpart}(3y+1)\),
write
\[
             d_C=\operatorname{mean}_{y\text{ on the odd cycle}}
                                    \ln(1+1/(3y)).
\]
We propose
\[
  \boxed{\displaystyle
  \lim_{j\to\infty}\frac{B_j(e^{-\eta j})}{j}
              =2\ln2-D\sum_C h_C(1-\eta/d_C)_+.}                 \tag{2}
\]
In particular at \(\eta=0\) the limit is \(\ln3+D h_{\rm esc}\)
where \(h_{\rm esc}\) is the total logarithmic density of
escaping starts. At \(\eta=D/2\) only the cycle of 1 contributes.
Indeed every other positive odd cycle has \(d_C\le\ln(10/9)<D/2\).
Thus
\[
   \lim_{j\to\infty}\frac{B_j((3/4)^{j/2})}{j}
        =\frac{2\ln2+\ln3}2+\frac D2 (1-h_1).                     \tag{3}
\]
An upper bound of \((2\ln2+\ln3)/2\) for the lower limit would
prove the full conjecture by [One bit, §2](../arithmetic/ONEBIT.md).
We do not have this bound. The formula uses no assumed frequency
or escape speed on a nonperiodic path.

The arithmetic is related to
[the annulus at a fixed target](../arithmetic/ANNULUS.md).
Here the terminal target is the **least odd representative**
of the random residue for each word. We use joint smoothing from
[Weaver, Paper 5 v3](https://rstation.ai/problems/collatz/papers/5)
as recalled in [Horizon, §5](Symbolic63Horizon.md), the
[transfer estimate](Symbolic63Transfer.md) and the component
identity of [One bit](../arithmetic/ONEBIT.md).

## 1. Exact cutoffs

For an odd positive start y write \(E_j(y)\) for its total
halving count through j odd steps, including the halvings to the
next odd state, and \(\lambda_j(y)=2^{E_j(y)}/3^j\).
For each word and any positive odd x in its terminal residue,
[Diagonal, §2](../arithmetic/DIAGONAL.md) gives exactly one
positive odd start
\[
          y=(2^{S_j}x-2^{S_j}Z_j)/3^j,\qquad
                     U^j y=x,\quad E_j(y)=S_j .                  \tag{4}
\]
Positivity follows at each inverse step because the current
integer is positive and \(2^g x-1\ge1\) for positive g.
Conversely every odd y arises exactly once when all such x are
used. Increasing x by \(2\cdot3^j\) increases y by
\(2^{S_j+1}\). The first representative x gives
\(0<y<2^{S_j+1}\), directly by (4), since
\(x\le 2\cdot3^j-1\) and \(Z_j\ge0\).
Every further representative gives \(y>2^{S_j+1}\).
This verifies both endpoints of the cut without using negative
starts. Also \(v_j=y/2^{S_j+1}\) at the first representative.
The probability of the word is \(2^{-S_j}\), hence
\[
     B_j(t)=2\sum_{\substack{y>0\text{ odd}\\ y<2^{E_j(y)+1}}}
                   \frac1{y+\lambda_j(y)t}.                       \tag{5}
\]
At binary rank m, \(2^m\le y<2^{m+1}\), the restriction is
exactly \(E_j(y)\ge m\). Counting odd departures on the raw
shortcut map \(T\), this is \(Q_m(y)\le j\), because the
\((j+1)\)-st one has zero-based position \(E_j(y)\).
The rank-zero octave contains y equal to 1 only.

## 2. A sharp total before regularization

Write \(H_m\) for the sum of \(2/y\) over odd y in octave m.
For \(m\ge1\) let
\[
        p_m(j)=\Pr\big(1+\operatorname{Bin}(m-1,1/2)\le j\big).
\]
We have uniformly for \(m\ge1\) and all j,
\[
   \sum_{\substack{2^m\le y<2^{m+1},\ y\text{ odd}\\Q_m(y)\le j}}
            2/y=H_m p_m(j)+O_A(m^{-A}).                           \tag{6}
\]
Indeed each odd class modulo \(2^m\) occurs exactly once and
its parity word is uniform conditional on an initial one.
The probability without the harmonic weighting is exactly
\(p_m(j)\). To compare the weighting, take q ones and the
reversed gaps of the length m word. The gap total is exactly m
because of the initial one. The corresponding measure on gap
words is twice the independent geometric law restricted to
\(S_q=m\). The affine identity and \(z=Z_q\bmod3^q\), represented
in \([0,3^q)\), give
\[
  \frac{y}{2^m}-1\equiv\frac z{3^q}-\frac{Z_q}{3^q}\pmod1,
                   \qquad 0\le Z_q/3^q\le2^{-q}.
\]
The term on the left lies in \([0,1)\).
When \(q\ge m/3\) ordinary joint smoothing lets us replace z by
a uniform lift from depth \(\lfloor q/2\rfloor\) to q,
retaining \(S_q\), with error smaller than any power of
\(1/m\). This refers to the subprobability with \(S_q=m\),
so there is no division by a small probability. The shifted
uniform grid approximates the integral of \(1/(1+u)\) on
\([0,1)\), with exponentially small error, including the
possible wrap in subtracting \(Z_q/3^q\). Indeed that wrap
requires \(z/3^q\le 2^{-q}\). Thus one may first drop the
real correction at the stated cost and then use only the
joint law of z and the total. Sum over \(q\le j\), increasing
the power first. The omitted \(q<m/3\) have exponentially
small probability. Since \(H_m=\ln2+O(2^{-m})\) by the
ordinary odd-mesh Riemann sum, this proves (6).

The error in (6) vanishes identically for \(m\le j\).
Further, \(\sum_{m\ge1}p_m(j)=2j\), by the mean waiting time
for the j-th success in fresh fair bits after the initial one.
From (5),
\[
 B_j(0)=2+2j\ln2+\sum_{m\ge1}(H_m-\ln2)+O_A(j^{-A}).
\]
The constant term is \(\gamma_{\rm E}+2\ln2\), by evaluating
\(2\sum_{y<2^{M+1},\ y\text{ odd}}1/y-M\ln2\) and taking
\(M\to\infty\). Indeed with \(L_n=\sum_{i=1}^n1/i\), the doubled odd sum is
\(2L_{2^{M+1}}-L_{2^M}\). This proves (1).

## 3. The effect of a positive cutoff

For \(0<t\) and \(i\ge0\), put
\[
    b_i(y,t)=\frac{t\lambda_i(y)}{y+t\lambda_i(y)},\qquad
              C_i(t)=\sum_{y>0\text{ odd}}\frac{b_i(y,t)}y.
\]
Then
\[
              B_j(0)-B_j(t)=2C_j(t)+O(t3^{-j}).                  \tag{7}
\]
Indeed the terms missing in (5) are exactly the positive
translates in (4). For a fixed word of total s, at translate
number \(l\ge1\) we have \(y>l\,2^{s+1}\).
The omitted terms \(b_j(y,t)/y\) are at most
\(t2^s3^{-j}/(l2^{s+1})^2\). Sum over l and use that the word
probabilities \(2^{-s}\) sum to one. This also proves finiteness
of all the \(C_i\).

Set
\[
    e_*(z)=\sum_{Uy=z}1/y-1/z
           =\sum_{a\ge0}e(2^a z),\qquad
    e(v)=-\frac1{2v}+{\bf1}_{v\equiv2\bmod3}\frac3{2v-1},
\]
where z is odd. The equality follows by listing the odd
parents \((2^{a+1}z-1)/3\) when integral. The relation
\[
 b_{i+1}(y,t)=b_i\big(Uy,t(1+1/(3y))\big)
\]
gives
\[
 \begin{split}
 C_{i+1}(t)-C_i(t)
   &=\sum_{z\text{ odd}}e_*(z)b_i(z,t)+R_i(t),\\
 R_i(t)&=\sum_{y\text{ odd}}
        \frac{b_i(Uy,t(1+1/(3y)))-b_i(Uy,t)}y .                 \tag{8}
 \end{split}
\]
All the rearranged positive terms here are finite since
\(b_i\) increases in t and \(C_{i+1}(t)<\infty\).
The individual remainder terms are bounded by \(1/(3y^2)\).

### Uniform cancellation

For any \(A>0\), uniformly in \(0<t\le1, i\ge0\),
\[
       \left|\sum_{z>Y,\ z\text{ odd}}e_*(z)b_i(z,t)\right|
                        \ll_A(1+\ln Y)^{-A}.                      \tag{9}
\]
The same estimate holds with any bounded component label of
absolute value at most one. It suffices on binary rank m to
test a bounded mean-zero function of \(z\bmod3\), divided by z,
over odd z. Indeed \(e(2^a z)\) is of that form times \(2^{-a}\),
up to \(O(4^{-a}z^{-2})\), uniformly in a.

Use \(l=\lfloor m/16\rfloor\) raw steps and write
\(q=Q_l(z),\ u=T^l z\). Suppose \(q\le i\). Then
\[
  \frac{\lambda_i(z)}z
   =\frac{\lambda_{i-q}(\operatorname{oddpart}u)}
                {\operatorname{oddpart}u}\,(1+O(2^{l-m})).
\]
Indeed strip any remaining halvings at u and use
\(u=3^q z/2^l+Z_q\) with \(Z_q\le3^q\).
For positive odds z and \(l\ge1\) there has been at least one
odd departure. If \(q>i\) then \(E_i(z)<l\) and
\(b_i(z,t)\le2^{l-m}\). Thus in both cases the bounded test
is known up to \(O(2^{l-m})\) from the terminal pair alone.
A component label is known exactly.

To apply [Transfer](Symbolic63Transfer.md) on odds, first apply
one shortcut step, just as in [Annulus, §3](../arithmetic/ANNULUS.md).
The image of the odds on a source interval lies in one progression
modulo three. Prescribing the source residue modulo three selects
one progression modulo nine. On binary intervals of length
\(2^{\lfloor m/2\rfloor}\) in the image, the specified-residue
bound at \(l-1\) applies to both progressions, since the two
residue depths are fixed. A short remainder costs exponentially
little on any subinterval of the octave after normalization by
\(2^m\). Partial summation with \(1/z\) and then summation
over m gives (9), increasing the power as necessary.

For a bounded component label b, this proof also gives
\[
    \sum_{z\text{ odd}}e_*(z)b(z)
        =\sum_{v\ge1} e(v)b(v)=\frac D2\sum_C h_C b(C),           \tag{10}
\]
with C here ranging over **all** components.
In fact the rank estimates for the individual a above carry the
summable factor \(2^{-a}\). Consequently taking the limit over
odd z first and summing a gives the same result as a cutoff
\(2^a z\le Y\), by dominated convergence in a. The last equality
is [One bit, §2](../arithmetic/ONEBIT.md).

## 4. Summing the increments

Fix \(t_j=e^{-\eta j}\) and telescope (8) for \(0\le i<j\)
with this same t throughout. For y eventually in a cycle C,
\[
    \frac{\lambda_i(y)}y
       =\frac1{U^i y}\prod_{k<i}(1+1/(3U^k y))
       =\exp(i d_C+O_y(1)).
\]
Hence at \(i=\lfloor sj\rfloor\), for fixed \(0<s<1\) except
the boundary \(s d_C=\eta\), the value of \(b_i(y,t_j)\)
converges to the indicator of \(s d_C>\eta\).
Multiplying \(t_j\) by a fixed positive constant preserves this
limit. For y escaping, the product is bounded by the
[reciprocal bound on simple trajectories](../arithmetic/OCCUPATION.md),
and \(U^i y\to\infty\), so the limit is zero also at \(\eta=0\).

Integrating these bounded functions of s over \((0,1)\) evaluates
the averages of the j terms. Thus the average remainders vanish
by their summable majorant. The average of the first term of
(8) converges, by cutting off at fixed Y and then using (9), to
the left side of (10) for the component label
\((1-\eta/d_C)_+\) on cyclic components and zero on escapes.
Finally \(C_0(t_j)=O(1)\), so (7), (10) and (1) give (2).

## 5. Alternative proof by first visits

Here is a separate derivation of the regularization correction
from the first-visit layers of [Annulus](../arithmetic/ANNULUS.md)
and [Sides, §2](../arithmetic/SIDES.md). In fact one fixed
odd target per cycle suffices.

For a fixed odd target a let
\[
       m_k(a)=\sum_{y>0\text{ odd}:\ \text{first visit to }a
                                    \text{ at odd depth }k} 1/y .
\]
The two facts needed are
\[
 \sup_k m_k(a)<\infty,\qquad
   m_k(a)\to D h_C/2\quad\text{if a is on the odd cycle in C}.    \tag{11}
\]
For the second assertion use the mass statement of Sides.
For a nonperiodic target we spell out the first assertion.
Let \(a_k\) on all positives mark a visit to a by odd depth k.
Membership through this bounded depth has finite harmonic mass
by (4) at the given target. Indeed for a path to a
of depth k each factor \(1+1/(3U^i y)\le4/3\), so
\(y\ge a2^s/4^k\). Summing over words uses
\(\sum 2^{-s}=1\); initial halvings cost a factor two.
Now
\[
              \sum_v e(v)a_k(v)=m_{k+1}(a)-1/a
\]
for a nonperiodic target. Indeed at the source a itself the
visit is lost, and at every other source the only change occurs
upon an odd departure with exactly \(k+1\) odd steps to the
first visit. The left side is uniformly bounded by the same
short-prefix cancellation as in [Annulus, (8)](../arithmetic/ANNULUS.md).
At large binary rank m no path can visit the fixed a within
\(\lfloor m/4\rfloor\) steps because each step decreases the
state by at most a factor two. The terminal pair thus determines
the mark. This proves (11).

Choose one fixed periodic a in a cyclic component C. For starts
first arriving at a at depth \(k\le j\), the product formula
for \(\lambda_j(y)/y\) in §4 gives
\[
  b_j(y,t_j)=\frac1{1+\exp(\eta j-(j-k)d_C+O_C(1))}.              \tag{12}
\]
The error is uniform in y and k by the reciprocal bound for
the simple part before first visit, and fixed periodicity for
the remainder. In the sum of (12) with weights \(1/y\), one
may replace it by \({\bf1}_{(j-k)d_C>\eta j}\) at total cost
\(O_C(1)\), by (11) and geometric summation away from the
transition. This contributes exactly the desired limiting
\((D/2) h_C (1-\eta/d_C)_+\) after division by j.

For the remaining starts in this fixed component, and also for
escaping starts taken all together, the path through j steps
has no repetition. Thus \(b_j(y,t_j)\ll1/U^j y\).
Restrict to the first-representative cut (5), since the discarded
sum is negligible by (7). Above a fixed terminal height H the
cost is \(O(j/H)\) by (1). For each fixed terminal at most H
the visit is a first visit, hence costs \(O_H(1)\) by (11).
This proves a zero limit after division by j and then letting
H increase. It works also at \(\eta=0\).

Finally one can truncate the list of cyclic components.
In (5) the terms with \(y\ge2^{3j}\) contribute exponentially
little, by counting \(Q_m\le j\) in each complete octave
using the binomial tail and bounding \(1/y\le2^{-m}\).
Below that cutoff any union V of omitted components contributes
at most \(3j\ln2\, h_V+o_V(j)\) to \(C_j(t_j)\), by its
logarithmic density. The omitted density tends to zero by the
component mass identity of [One bit](../arithmetic/ONEBIT.md).
This completes the alternative proof.

## Verification boundary

[Symbolic63Baseline.lean](Symbolic63Baseline.lean) checks the finite
lift cutoff in (4)–(5), the octave endpoints, and a cleared form
of the positive translation tail estimate in (7). The arithmetic
of the ordinary word correspondence is also checked in
[Diagonal.lean](../arithmetic/Diagonal.lean).
The probability estimates, transfer, infinite sums and limits
are written proofs.
