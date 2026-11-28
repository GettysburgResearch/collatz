# Ordered grade spectra and a stabilized gap between dyadic balanced mates

Suppose \(C\) is an escaping component of positive integers. Write \(U\)
for the accelerated odd map and give its positive odd vertices an integer
grade \(g\) satisfying \(g(Ux)=g(x)+1\). Such a grading exists since the
forward rays meet and have no repeats. Fix its additive origin once.
An even source has the grade of its odd part. Let \(\xi\) be corrected
height and \(F(x)=x/\xi(x)\), equal to the product of the odd survival
factors \(3u/(3u+1)\) over the entire future. Initial halvings preserve
\(F\). Every odd forward ray has \(F(U^k x)\uparrow1\).
[Corrected height and common grade](ESCAPE_GAIN_SPECTRUM.md) ·
[grade entrance profiles](GRADE_ENTRANCE_PROFILE.md).

PR 193 previously established the full unit grade closure, its exact
finite and infinite Cantor–Bendixson derivatives, and uniqueness of
each ordinary unit mark. Its all-dilation central class floor is also
an earlier result. The bounded-depth argument here keeps the
one-sided order of approximation, includes nonunit leaves, and
identifies the resulting entire dyadic class spectrum and its
stabilized next point.
[PR 193, GRADED_CORRECTION_SETS, pin 100ba857](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/GRADED_CORRECTION_SETS.md).

## The closed set at and above one grade

For integer \(j\) define
\[
 S_j=\{1\}\cup\{F(x):x\in C\text{ odd},\ g(x)\ge j\}.
\]
Then \(S_j\) is compact, countable and well-ordered by the usual
increasing order of real numbers. In particular each one of its points
below one has a next point separated from it by a strictly positive
gap. If \(S'\) denotes the set of accumulation points, then for each
finite integer \(r\ge1\),
\[
 S_j^{(r)}=\{1\}\cup
   \{F(x):x\in C\text{ odd},\ 3\nmid x,\ g(x)\ge j+r\}.             \tag{1}
\]
Its derivative at the first infinite ordinal is the singleton \(\{1\}\);
the next derivative is empty. The use of ordinary order, which fixes
the side of all the accumulating sequences below one, is important.

Here are details of the compactness argument. For every \(\varepsilon>0\),
each ordinary path with mark at most \(1-\varepsilon\) visits some odd
\(a\le B(\varepsilon)\) for a cutoff independent of the source. Indeed
on a simple path avoiding all states up to \(B\), uniform distinct-orbit
reciprocal packing gives \(-\log F\le C B^{-\sigma}\).
[Closed ordinary fibre theorem, physical cutoff](ORDINARY_REAL_FIBRE_SUPPORT.md).

Take a sequence of distinct mark values with \(g(x)\ge j\), converging
to \(t<1\). After taking a subsequence its finite forward segments all
reach one such \(a\). Their odd depths \(d=g(a)-g(x)\) are bounded, so
take a further subsequence with common \(d\). Read the \(d\) exponents
outward from \(a\). At some first index \(k\) the exponents can be sent
to infinity on a subsequence, with every earlier exponent held constant.
Otherwise the word, and hence its initial source, would eventually be
constant on a subsequence. Write \(v\) for the common state just
before this diverging inverse exponent. It is a unit since the next
odd parent exists. The partial gain there is fixed, the next gain tends
to zero as \(2^{-e_k}\), and each of the remaining at most \(d\) steps
can enlarge a gain by at most \(3/2\). The real intercept of that
remaining nonempty segment, the sum of its prefix gains divided by
three, tends to zero and is strictly positive at every finite word.
Consequently
\[
                   F(x)\longrightarrow F(v)
                       \quad\hbox{strictly from below},\qquad
                   g(v)\ge j+1.                                    \tag{2}
\]
This proves compactness and excludes every infinite strictly decreasing
sequence, which gives the well-order. Conversely a unit \(v\) with
\(g(v)\ge j+1\) has odd unit parents \((2^e v-1)/3\) for arbitrarily
large \(e\). Their marks approach \(F(v)\) strictly from below. The
point one is an accumulation point by the ordinary escaping spine.
This proves (1) for \(r=1\). The same proof with unit sources imposed
gives (1) by induction. The packing cutoff bounds the grade of every
possible mark at most \(1-\varepsilon\) by
\(\max\{g(a): a\in C\text{ odd},a\le B(\varepsilon)\}\) when that set
is nonempty. Intersection over the finite derivatives gives the
assertion at the infinite stage.

The full component spectrum is a compact null set of Hausdorff
dimension one. Each finite lower grade truncation above is countable.
If an ordinary mark below one is approached strictly from above by
distinct marks in the full component, their grades tend to minus
infinity. Every unattained point of the full component spectrum other
than one also requires grades tending to minus infinity.

## Exact grade and dilations of an ordinary balanced class

Let \(K(x)\) be the set of sources whose shortcut orbit meets that of
\(x\) at equal raw clock and cumulative odd count. In an escaping
component this is exactly the level set of \(\xi(x)\): a common future
expresses the ratio of corrected heights as \(2^p3^q\), and equality
forces both clock differences to vanish. For fixed odd grade \(j\) put
\[
 D_j=\overline{\{F(v):v\in C\ \text{odd},\ g(v)=j\}}.
\]
Its exact description is
\[
 D_j=\{1\}\cup\{F(v):g(v)=j,\ v\text{ odd}\}
        \cup\{F(v):g(v)>j,\ v\text{ odd and a ternary unit}\}.        \tag{3}
\]
The inclusion from left to right follows from (2). For the reverse
inclusion, take a higher-grade unit \(v\) and prescribe
\(d=g(v)-j\) inverse odd steps. Choose the first unit parent with
exponent arbitrarily large, then any unit parents at the remaining
\(d-1\) steps. Uniformly in those remaining choices their gains are
at most \((3/2)^d\) times the first gain. The total suffix intercept
tends to zero, while the exact-depth sources have grade \(j\).
This also puts one in \(D_j\) using the unbounded grades on a spine.
In particular \(D_j\) inherits the well-order, and (1) gives its
successive derivatives as well.

For any fixed positive \(x\in C\) of grade \(j\) one has
\[
    D_j=\frac1{\xi(x)}\,
      \overline{\bigcup_{a\ge0}2^{-a}K(2^a x)}.                     \tag{4}
\]
Indeed every mate on the right has grade \(j\), since its height
matches and its grade difference is the exponent of three in its
height ratio with \(x\). Conversely for every ordinary \(v\) of this
grade the height ratio \(\xi(v)/\xi(x)=2^p\) for some integer \(p\).
For all \(a\ge\max(0,p)\), \(2^{a-p}v\) belongs to \(K(2^a x)\)
and its normalized value divided by \(\xi(x)\) is \(F(v)\).
These finite normalized class sets increase with \(a\), by doubling
a balanced witness. Equation (4) extends the earlier equality for
their maximum to the entire closed set.
[PR 221, balanced-class variational identity and equal-height criterion, cb3fb6a1](https://github.com/GettysburgResearch/collatz/blob/cb3fb6a19de26cb55f5564a8907c325a5f00d8b4/research/astra-nine-hour-resolution-20261128/wild/BALANCED_CLASS_EXTREMA.md).

In particular, **for each escaping positive integer \(x\) there is a
strictly positive dyadic rational \(\delta_x\) such that for every
sufficiently large \(a\), the nearest strictly larger balanced mate of
\(2^a x\) is exactly \(2^a(x+\delta_x)\)**. To see this, take the
immediate successor \(t\) of \(F(x)\) in \(D_j\). There are exact-grade
points arbitrarily near one, so \(t<1\). If \(t\) were not an actual
exact-grade mark, (2) and (3) would approximate it from strictly
below by exact-grade points, contradicting its being the successor
of \(F(x)\). Equation (4) therefore realizes \(t\) at some finite
dilation and at every later one. Thus
\(\delta_x=\xi(x)t-x\) is positive dyadic and no other member can
lie between the two displayed points. In particular
\(\delta_{2x}=2\delta_x\). For odd \(x\), the sources \(4x\) and
\(4x+1\) meet after three shortcut steps with one odd input, so
\(0<\delta_x\le1/4\). The argument gives an existential onset for
each fixed source, with no uniform bound on it.

The result restricts approaches based on producing infinitesimally
larger balanced mates inside the family of pure dyadic dilations of a
fixed escaping input. Every prospective larger-mate construction of
relative displacement tending to zero at such a fixed input would
rule out its escape. The order proof neither constructs those mates
nor excludes positively separated dilations on an ordinary path.
