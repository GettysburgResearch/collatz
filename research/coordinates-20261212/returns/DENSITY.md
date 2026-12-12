# Positive density of shift disagreements in a bounded range

**PROPOSED, source-qualified written theorem.** Let \(x_i\) be a
primitive positive ordinary odd cycle, \(p\) its period,
\(s=\min x_i\), \(R=\max x_i/s\), and
\[
 2^{a_i}x_{i+1}=3x_i+1,\qquad
 K(h)=\#\{i\bmod p:a_i\ne a_{i+h}\},\qquad
 r(h)=p/\gcd(p,h).
\]
There is an absolute \(c>0\) such that for all sufficiently large
\(s\) and every \(0<h<p\),
\[
 \boxed{\quad K(h)\ge cp\quad}
\]
in either of these regimes.

* \(R\le 6.5\), with **no condition** on the shift.
* \(R\le 12\) and \(r(h)\ge51200\). In particular this applies
  to every coprime shift on sufficiently large cycles in this range.

In fact take \(m=\lceil s^{.333}\rceil\). For \(R\le6.5\) the
disagreement bound \(cm\) holds on **every** interval of \(m\)
dates, even on two distinct positive odd tracks in \([s,6.5s]\)
with no aligned equal states. For \(R\le12\), on any interval
of \(m\) dates and any 51,200 such tracks, some pair has at
least \(cm\) disagreements. Only these intervals of bounded
states, including their final successors, are needed.

The bounds use \(\mu(\log_2 3)\le 3\) as stated by
[Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11).
They strengthen the general lower estimates in [ORDER](ORDER.md)
and [LIFT](LIFT.md) within their indicated ranges. No positive
density statement for arbitrary heights or exclusion of all
bounded-ratio cycles is proved here.

The idea is to charge the information required by **several different
integer differences of columns**. If the exponents usually agree,
the relative powers of two are usually frozen. On such a stretch
the forcing in a chosen difference can vanish identically. Even
a difference much smaller than the original states will still
require a positive rate, at its own length scale.

## 1. A common clock

Assume towards contradiction that all shift disagreements among
the indicated tracks have density tending to zero on intervals of
\(m\) dates, with \(s\to\infty\). Use either two tracks with
\(R=6.5\), or 51,200 with \(R=12\), using R for the fixed
upper ratio in this proof. In the latter case retain 128 tracks
whose starting phases
\(\beta_j=\{\log_2(x_{j,0}/(Rs))\}\) are in one interval of
length \(1/400\), by pigeonholing. Number the retained tracks so
that \(\theta=\beta_1=\min_j\beta_j\). Put
\[
 \alpha_j=\beta_j-\theta,\quad k_j=-\lfloor\log_2(x_{j,0}/(Rs))\rfloor,
 \quad \gamma=\log_2 3,\quad L=\log_2 R,
\]
\[
 B_t=\lfloor\theta+t\gamma\rfloor,\quad b_t=B_{t+1}-B_t,\quad
 \phi_t=\{\theta+t\gamma\},\qquad
 e_{j,t}=k_j+\sum_{u<t}a_{j,u}-B_t .
\]
The labels \(U_{j,t}=2^{e_{j,t}}x_{j,t}\) obey
\[
 \begin{split}
 U_{j,t}&=Rs\,2^{\phi_t+\alpha_j+\epsilon_{j,t}},
       &\epsilon_{j,t}&=\sum_{u<t}\log_2(1+1/(3x_{j,u}))=O(m/s),\\
 2^{b_t}U_{j,t+1}&=3U_{j,t}+2^{e_{j,t}},\qquad
       &\phi_t+\alpha_j&\le e_{j,t}\le\phi_t+\alpha_j+L+O(m/s).
 \end{split}                                                       \tag{1}
\]
In particular the grades \(e_{j,t}\) are bounded nonnegative
integers. Let \(r_{j,t}=e_{j,t}-e_{1,t}\). These vectors r change
only \(o(m)\) times by assumption. Call an interval on which the
vector is constant a plateau. On a plateau the first grade \(e_t\)
is constrained by
\[
   \phi_t+z\le e_t\le\phi_t+z+V,\qquad b_t+e_{t+1}-e_t\ge1,         \tag{2}
\]
where \(z=\max_j(\alpha_j-r_j)\) and V can be any upper bound for
\[
                  L+O(m/s)-\operatorname{span}_j(\alpha_j-r_j).
\]
The second condition need only hold internally on the plateau.

We will use finitely many projections, each of the form
\[
 \begin{split}
  Z_t&=u U_{j,t}-v U_{i,t},\qquad
  d_t=u 2^{e_{j,t}}-v2^{e_{i,t}},\\
               2^{b_t}Z_{t+1}&=3Z_t+d_t,                            \tag{3}
 \end{split}
\]
where \(i\ne j\) and \(u,v\) are fixed positive powers of two,
including 1. Since the two original states are distinct and odd,
\(Z_t\) is a **nonzero integer** at every date. All tags \(d_t\)
are bounded. If \(u2^{r_j}=v2^{r_i}\), the tag is identically zero
on this plateau, costing zero bits. Otherwise we charge the rate
for the single common grade in (2).

## 2. The minimum cost of a difference

Here and below a cost \(C(r)\ge0\) for a projection means that
on any plateau of length n with this r, the number of possible
tag words is at most
\[
                        2^{n(C(r)+\epsilon)+O_\epsilon(1)}          \tag{4}
\]
for every fixed \(\epsilon>0\), uniformly over the starting phase.
The parameters of the tracks and their starting phase differences
can be held fixed in counting words at different dates. All bounds
we use are uniform over their possible values. A cost may depend
on them.

We show for **each** projection with bounded costs that
\[
         \liminf_{s\to\infty}\frac1m\sum_{t<m} C(r_t)
                     \ \ge\ .332\gamma>.525 .                       \tag{5}
\]

First, for fixed \(A>0\), only \(o(m)\) dates have \(|Z_t|\le A\).
To see this, on a plateau divide \(Z_t\) by \(2^{e_{1,t}}\)
and multiply by a fixed sufficiently large power of two to obtain
a nonzero integer
\(D_t=\lambda x_{j,t}-\nu x_{i,t}\) with \(\lambda,\nu\)
fixed on the plateau from a finite positive integer set.
Internally,
\[
                      2^{a_{1,t}}D_{t+1}=3D_t+\lambda-\nu .
\]
If \(\lambda=\nu\), a run of length l forces \(2^l\mid D_t\)
at its start by oddness of 3. Thus two small visits are at most
\(O_A(1)\) steps apart. If \(\lambda\ne\nu\), the coefficient of
an initial \(D_t\) after any number of steps is between \(1/(2R)\)
and R by the actual first track and (1). Each summand from
\(\lambda-\nu\) has the same sign and magnitude at least
\(1/(6R)\), by the same bound on the corresponding subinterval.
Again two small visits are at distance \(O_A(1)\). There are
\(o(m)\) plateaus, proving the assertion.

### Counting at the size of the difference

Starting at a date T with \(H=|Z_T|\) large, take a block of
\(l=\lfloor H^{.332}\rfloor\) dates if available. All values there
are comparable to H, with magnitude \(\le3H\).
Indeed any subinterval of length k in (3) has coefficient of
its initial value between \(1/2\) and 2, and additive error \(O(k)\),
since \(\sum b=k\gamma+O(1)\) with error less than one.
These values of Z are distinct. A repetition at distance
\(1\le k\le l\) would give
\[
          |2^{\sum b}/3^k-1|\ll k/H,\qquad
                     |\gamma-(\sum b)/k|\ll1/H .
\]
The stated irrationality exponent gives the opposite lower bound
\(\gg k^{-3.005}\), which is much larger since
\(.332\cdot3.005<1\).

Let \(N=\lceil\log_3(20H)\rceil\). The b word and the d word of
length N at any start with that window in the block identify Z
at the start. A tie forces divisibility of the difference by
\(2^{\sum b}>3^N/2\) via (3), beyond its magnitude.

Fix \(\epsilon>0\). Windows with at most \(\eta N\) changes of
r and average cost below \(.332\gamma-\epsilon\) account for only
\(o(l)\) starts as \(H\to\infty\), if \(\eta>0\) is chosen
sufficiently small. Indeed there are \(O(N)\) possible b words
by cutting the rotation at the translated thresholds. The number
of r words with at most \(\eta N\) changes is at most
\[
            F^{1+\eta N}\sum_{k\le\eta N}\binom Nk
\]
with F the fixed alphabet size. Its log divided by N is arbitrarily
small as \(\eta\downarrow0\) and \(N\to\infty\).
Use (4) with \(\epsilon/4\) on the at most \(1+\eta N\) pieces,
and choose \(\eta\) small enough also to absorb their endpoint
costs. The resulting count is at most
\(2^{(.332\gamma-\epsilon/2)N}=o(l)\).
The distinctness and divisibility just proved convert this count
into a bound on starts.

The other low-cost windows, with many changes, number at most
\(J/\eta\) where J counts changes of r in the block, by charging
each change to at most N windows. Summing the window costs and
using nonnegativity gives a total cost on the block at least
\[
                (.332\gamma-\epsilon)(l-o(l)-J/\eta),
\]
absorbing the \(O(N)\) end losses. We may take \(\epsilon\) small
throughout.

Scan the length m interval from left to right, skipping dates
with \(|Z_t|\le A\) and otherwise taking the block just described.
The last incomplete block costs \(O(s^{.332})=o(m)\) dates, since
all \(|Z_t|\ll s\). For fixed large A the skips total \(o(m)\),
and the changes total \(o(m)\). The relative \(o(l)\) errors
are uniformly small when A is large. Taking limits in s, then A,
then \(\epsilon\), proves (5).

## 3. Rates for one grade

Put \(g=\gamma-1,\ b=2-\gamma\), so the frequencies of winding
one and two are \(b,g\), respectively. In (2) write \(V=n+\xi\),
\(0\le\xi<1\). Subtract \(\lfloor\phi_t+z+\xi\rfloor\) from
the grade and write \(\psi_t=\{\phi_t+z+\xi\}\).
The possible grades become \(1,\ldots,n\) and also 0 when
\(\psi_t\le\xi\). The new winding is \(\lfloor\psi_t+\gamma\rfloor\),
with the same positive exponent condition. The changes of chart
or winding words cost only \(O(\log l)\) bits over l dates,
by cutting the initial phase at \(O(l)\) translated thresholds.
In particular, counting over all initial phases adds only this
cost when the allowable letters also depend on phase thresholds.
All interval frequencies below have uniform \(o(1)\) errors in
the starting phase and thresholds by irrational rotation averages
and approximation by a fixed finite mesh.

For \(V\le1\) the rate is zero. A boundary equality can add an
extra choice at only one date. Empty alphabets can be ignored.
The following costs work for \(1\le V<3\):
\[
 H(V)=
 \begin{cases}
 V-1, &1\le V\le\gamma,\\
 g(V-\gamma+1), &\gamma\le V\le2,\\
 1-b^2+\log_2(5/3)\min(\xi,b)
    +g(\min(\xi,g)-b)_+ +\log_2(6/5)(\xi-g)_+,
                       &2<V<3,\quad \xi=V-2 .
 \end{cases}                                                       \tag{6}
\]
For \(V<2\) only dates with \(\psi\le V-1\) admit two choices.
A winding one and its successor form a pair, disjoint from other
such pairs. When both dates admit two choices the positive
exponent rule saves \(2-\gamma=b\) bits, because only three of
four choices remain. This happens at frequency \((V-1-g)_+\).
For \(V\ge2\), with no extra zero grades there are three choices
per winding-one pair and two per remaining singleton, giving
\(1-b^2\). In a pair the phases are \(\psi,\psi+g\)
with \(0\le\psi<b\). Permitting the extra grade at its first
date raises three choices to five. Permitting it on both raises
five to six. The singleton phases lie in \([b,g)\), and an
extra zero raises two choices to three. This proves (6)
even when other restrictions are dropped.

### A sharper rate at \(V=1+\gamma\)

Here the winding-one pairs have five choices and the singletons
have three. Incorporate the restriction between groups, that the
last grade 2 cannot be followed by 0 across a winding two.
There are no consecutive singletons since a phase in \([b,g)\)
goes to \([0,g-b)\subset[0,b)\).

Suppose n histories reach a group boundary with x ending in
grade 2. Appending a pair changes the counts \((n,x)\) to
\((5n-2x,3n-x)\). Appending a singleton first, then a pair,
gives \((13n-5x,8n-3x)\). In both cases the new fraction
ending in 2 is at least \(3/5\). Thus after the first such
group, a pair alone costs a factor at most \(19/5\), and a
singleton with its following pair at most 10. The frequencies
are \(2b-g\) and \(g-b\), respectively. Boundary pieces cost
\(O(1)\) bits. We obtain
\[
                   (2b-g)\log_2(19/5)+(g-b)\log_2 10 <1.037 .        \tag{7}
\]
At \(V=1+\gamma+.004\), replace each extra zero in the
newly allowed phase interval \((g,g+.004]\) by 1.
This preserves positivity, because each such date has winding
two and any incoming edge to zero is also legal into 1.
With the phase threshold pattern fixed, one bit per such date
recovers the word. Thus **1.041** works in (4) at that width.

## 4. Contradiction for two tracks

Take \(W=2.701>\log_2(6.5)\), and write
\(\delta=\alpha_2\in[0,1)\). For each integer a in the possible
range of \(r=r_2\), take (3) with \(j=2,i=1\) and \(v/u=2^a\).
A valid cost on a plateau with relative grade r is
\[
             1_{r\ne a}h_r,\qquad
             h_r=H(W-|\delta-r|),
\]
with \(H=0\) on arguments \(\le1\). This follows from (2) and
(6) for all sufficiently large s.

We can average these projections to get a cost at most .525
on **each** plateau. Indeed put \(c_0=.525\) and assign at least
\((1-c_0/h_a)_+\) of the weight to a whenever \(h_a>0\).
This works provided the required weights sum to at most one,
and any spare weight may be assigned arbitrarily.

To check the sum, only indices with \(h_a>c_0\) matter.
Each is at distance less than \(2.701-1.525=1.176\) from
\(\delta\), so there are at most three. The case of zero or
one is immediate. For two we need \(1/h_a+1/h_{a'}\ge1/c_0\).
By (6), \(H(2)<.828,\ H(2.701)<1.266\). If either argument
is \(\le2\), the sum of the two h's is less than
\(.828+1.266<4c_0\). If both arguments are \(\ge2\), their
average is at most \(2.201\), and H is concave and increasing
on \([2,2.701]\). Thus the sum is at most
\(2H(2.201)<2\cdot.977<4c_0\). In either case the reciprocal
bound follows by arithmetic and harmonic means.

For three, they are consecutive and the distance from the central
one is less than .176. The outside two arguments average 1.701
and are both in \([1,2]\), where H is again increasing and
concave. Each of the three may be charged using
\[
           \sum_a 1/h_a\ \ge\
           1/1.266+2/H(1.701)>1/1.266+2/.653>2/c_0 ,
\]
where the sum runs over the three indices. This proves the required
weight inequality in every case. The finite number of projections
permits varying the weights along the sequence, since (5) holds
simultaneously for all of them. Their average now contradicts (5).

## 5. Contradiction for the 128 tracks and passage to cycles

Take one projection \(U_j-U_i\) for each unordered pair of
retained columns. On a plateau let \(D=\max r_j-\min r_j\).
The width V in (2) may be taken to be
\[
                        \log_2(12)+.004-D
\]
for all sufficiently large s, since the \(\alpha_j\) occupy an
interval of length \(1/400\). If \(D=0\) all tag differences
vanish. If \(D\ge3\) there is at most one possible common grade
since \(V<1\), hence cost zero again.

If \(D=1\) use the rate 1.041 in §3 on pairs with different
relative grades. At most \(64^2\) pairs join the two groups.
The average cost over all pairs is at most
\[
                           1.041\cdot64/127<.525.
\]
If \(D=2\), only three groups are possible. At most \(128^2/3\)
pairs join different groups by the sum of squares bound. Even
the crude cost \(V-1<.590\) on those pairs gives an average
\(<.4\). The uniform average cost is thus again too small for
(5). This finishes the two interval theorems. The contradiction
to sequences with disagreement density tending to zero gives
an absolute positive constant, without an explicit value here.

For a cycle take the consecutive shifts \(0,h,\ldots,(k-1)h\),
with \(k=2\) or \(k=51200\). The order condition guarantees
pairwise distinct states at every aligned date. On every interval
of m dates some two tracks disagree at \(\ge cm\) dates. Thus
the sum of the disagreement counts of the \(k-1\) adjacent
tracks is at least \(cm\), by the triangle inequality for Hamming
distance. Sum over all p starting dates. The left side becomes
\((k-1)mK(h)\), giving the claimed result after adjusting c.

## 6. Checks

Run `lean -DwarningAsError=true Density.lean` with Lean 4.36.0
and Std. [Density.lean](Density.lean) checks the finite count
inequalities used in (7), the two-group pair bound and cleared
numerical margins. The first two theorems use `propext` and
`Quot.sound`, and the first also uses `Classical.choice`.
The closed comparisons use no axioms. The clock, counting and
projection arguments are written mathematics.

Run `python -B test_density.py`. This derives the transition
counts of (7) by enumerating allowed edges, compares the counting
recursion to direct word enumeration, and checks the projection
weight requirement numerically on 10,001 offsets. These numerical
checks supplement the continuous estimates in the proof.
